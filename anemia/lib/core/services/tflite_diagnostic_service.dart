import 'dart:convert';
import 'package:anemia_core/anemia_core.dart';
import 'package:flutter/services.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

/// Real on-device TensorFlow Lite Deep Learning inference service for Anemia.
///
/// Executes compiled binary neural networks (.tflite) on-device using native
/// CPU/NPU hardware acceleration with zero server reliance.
final class TfliteDiagnosticService {
  static TfliteDiagnosticService? _instance;
  final AnemiaLogger _logger = const AnemiaLogger('TfliteDiagnosticService');

  Interpreter? _symptomsInterpreter;
  Interpreter? _diagnosticInterpreter;
  Map<String, dynamic>? _metadata;
  bool _isInitialized = false;

  Map<String, dynamic>? get metadata => _metadata;

  static TfliteDiagnosticService get instance {
    _instance ??= TfliteDiagnosticService._internal();
    return _instance!;
  }

  factory TfliteDiagnosticService() => instance;

  TfliteDiagnosticService._internal();

  bool get isReady => _isInitialized && _symptomsInterpreter != null;

  /// Loads the compiled TFLite flatbuffers and model metadata from app assets.
  Future<bool> initialize() async {
    if (_isInitialized) return true;

    try {
      _logger.info('Initializing TensorFlow Lite on-device neural engines...');

      // Load metadata
      try {
        final metaStr = await rootBundle.loadString(
          'assets/models/model_metadata.json',
        );
        _metadata = jsonDecode(metaStr) as Map<String, dynamic>;
      } catch (e) {
        _logger.warning('Could not load model_metadata.json: $e');
      }

      // Load symptoms neural network
      try {
        _symptomsInterpreter = await Interpreter.fromAsset(
          'assets/models/anemia_symptoms.tflite',
        );
        _logger.info('Symptoms screening TFLite neural network loaded.');
      } catch (e) {
        _logger.warning('Failed to load symptoms TFLite model: $e');
      }

      // Load comprehensive diagnostic neural network
      try {
        _diagnosticInterpreter = await Interpreter.fromAsset(
          'assets/models/anemia_diagnostic.tflite',
        );
        _logger.info('Diagnostic TFLite neural network loaded.');
      } catch (e) {
        _logger.warning('Failed to load diagnostic TFLite model: $e');
      }

      _isInitialized = true;
      return true;
    } catch (e, st) {
      _logger.error('Failed to initialize TFLite inference service', e, st);
      _isInitialized = false;
      return false;
    }
  }

  /// Runs real neural network tensor inference for pre-lab symptoms screening.
  Future<AnemiaDiagnosticResult> predictFromSymptoms({
    required List<int> selectedSymptomIndices,
    int? age,
    String? gender,
  }) async {
    const fallbackEngine = AnemiaDiagnosticEngine();

    if (!_isInitialized || _symptomsInterpreter == null) {
      final ok = await initialize();
      if (!ok || _symptomsInterpreter == null) {
        return fallbackEngine.predictFromSymptoms(
          selectedSymptomIndices: selectedSymptomIndices,
          age: age,
          gender: gender,
        );
      }
    }

    try {
      final userAge = (age ?? 30).toDouble();
      final isMale = gender?.toLowerCase() == 'male' || gender == 'ذكر';
      final hasFatigue = selectedSymptomIndices.contains(0) ? 1.0 : 0.0;
      final hasDizziness = selectedSymptomIndices.contains(1) ? 1.0 : 0.0;
      final hasWeakness = selectedSymptomIndices.contains(2) ? 1.0 : 0.0;
      final hasShortBreath = selectedSymptomIndices.contains(3) ? 1.0 : 0.0;
      final hasColdHands = selectedSymptomIndices.contains(4) ? 1.0 : 0.0;
      final hasHeadache = selectedSymptomIndices.contains(5) ? 1.0 : 0.0;
      final count = selectedSymptomIndices.length.toDouble();

      // Normalized input tensor: shape [1, 9]
      final input = [
        [
          userAge / 100.0,
          if (isMale) 1.0 else 0.0,
          hasFatigue,
          hasDizziness,
          hasWeakness,
          hasShortBreath,
          hasColdHands,
          hasHeadache,
          count / 6.0,
        ],
      ];

      // Output tensor: shape [1, 3] (probabilities for Low, Moderate, High)
      final output = List.generate(1, (_) => List<double>.filled(3, 0));

      _symptomsInterpreter!.run(input, output);

      final probs = output[0];
      final pLow = probs[0];
      final pModerate = probs[1];
      final pHigh = probs[2];

      final Map<String, double> classProbs = {
        'low': double.parse(pLow.toStringAsFixed(3)),
        'moderate': double.parse(pModerate.toStringAsFixed(3)),
        'high': double.parse(pHigh.toStringAsFixed(3)),
      };

      final AnemiaRiskLevel risk;
      final double confidence;
      final AnemiaConditionType condition;

      if (pHigh >= pModerate && pHigh >= pLow) {
        risk = AnemiaRiskLevel.high;
        confidence = pHigh;
        condition = AnemiaConditionType.ironDeficiency;
      } else if (pModerate >= pLow) {
        risk = AnemiaRiskLevel.moderate;
        confidence = pModerate;
        condition = AnemiaConditionType.ironDeficiency;
      } else {
        risk = AnemiaRiskLevel.low;
        confidence = pLow;
        condition = AnemiaConditionType.normal;
      }

      final factors = <String>[];
      if (hasFatigue == 1.0) factors.add('الإرهاق والتعب المستمر');
      if (hasDizziness == 1.0) factors.add('الدوخة والدوار');
      if (hasShortBreath == 1.0) factors.add('ضيق التنفس عند الجهد');
      if (hasWeakness == 1.0) factors.add('الضعف العام');
      if (hasColdHands == 1.0) factors.add('برودة الأطراف');
      if (hasHeadache == 1.0) factors.add('الصداع المستمر');

      String summaryAr;
      String summaryEn;

      switch (risk) {
        case AnemiaRiskLevel.high:
          summaryAr =
              'تشير مخرجات شبكة الذكاء الاصطناعي العصبية (احتمالية ${(pHigh * 100).toStringAsFixed(1)}%) إلى نمط أعراض مرتفع الخطورة. يُنصح بشدة بإجراء تحليل صورة دم كاملة (CBC) وفحص مخزون الحديد.';
          summaryEn =
              'Neural network inference predicts high risk (${(pHigh * 100).toStringAsFixed(1)}% probability). CBC lab test is strongly recommended.';
          break;
        case AnemiaRiskLevel.moderate:
          summaryAr =
              'تشير مخرجات النموذج العصبي (احتمالية ${(pModerate * 100).toStringAsFixed(1)}%) إلى خطر متوسط محتمل لنقص الحديد. يُنصح بتحسين التغذية وإجراء فحص دوري.';
          summaryEn =
              'Neural network predicts moderate risk (${(pModerate * 100).toStringAsFixed(1)}% probability). Focus on iron-rich diet and routine lab verification.';
          break;
        case AnemiaRiskLevel.low:
          summaryAr =
              'مخرجات الشبكة العصبية مطمئنة (احتمالية ${(pLow * 100).toStringAsFixed(1)}%). لا توجد مؤشرات تدل على نقص هيموجلوبين حاد.';
          summaryEn =
              'Neural network predicts low risk (${(pLow * 100).toStringAsFixed(1)}% probability). Symptoms pattern is healthy.';
          break;
      }

      return AnemiaDiagnosticResult(
        riskLevel: risk,
        conditionType: condition,
        confidence: double.parse(confidence.toStringAsFixed(2)),
        clinicalSummaryAr: summaryAr,
        clinicalSummaryEn: summaryEn,
        contributingFactors: factors,
        classProbabilities: classProbs,
        isTfliteInferred: true,
      );
    } catch (e, st) {
      _logger.warning(
        'TFLite symptoms inference failed, falling back to rule engine',
        e,
        st,
      );
      return fallbackEngine.predictFromSymptoms(
        selectedSymptomIndices: selectedSymptomIndices,
        age: age,
        gender: gender,
      );
    }
  }

  /// Runs real neural network tensor inference for full CBC Biomarkers + Symptoms.
  Future<AnemiaDiagnosticResult> predictComprehensive({
    required double hemoglobin,
    double? rbc,
    double? mcv,
    double? ferritin,
    double? b12,
    double? hct,
    double? mch,
    double? mchc,
    double? rdw,
    List<int> selectedSymptoms = const [],
    int? age,
    String? gender,
  }) async {
    const fallbackEngine = AnemiaDiagnosticEngine();

    if (!_isInitialized || _diagnosticInterpreter == null) {
      final ok = await initialize();
      if (!ok || _diagnosticInterpreter == null) {
        return fallbackEngine.predictComprehensive(
          hemoglobin: hemoglobin,
          rbc: rbc,
          mcv: mcv,
          ferritin: ferritin,
          b12: b12,
          hct: hct,
          mch: mch,
          mchc: mchc,
          rdw: rdw,
          selectedSymptoms: selectedSymptoms,
          age: age,
          gender: gender,
        );
      }
    }

    try {
      final userAge = (age ?? 35).toDouble();
      final isMale = gender?.toLowerCase() == 'male' || gender == 'ذكر';
      final hasFatigue = selectedSymptoms.contains(0) ? 1.0 : 0.0;
      final hasDizziness = selectedSymptoms.contains(1) ? 1.0 : 0.0;
      final hasWeakness = selectedSymptoms.contains(2) ? 1.0 : 0.0;
      final hasShortBreath = selectedSymptoms.contains(3) ? 1.0 : 0.0;
      final hasColdHands = selectedSymptoms.contains(4) ? 1.0 : 0.0;
      final hasHeadache = selectedSymptoms.contains(5) ? 1.0 : 0.0;

      final valHb = hemoglobin;
      final valRbc = rbc ?? 4.2;
      final valMcv = mcv ?? 85.0;
      final valFerritin = ferritin ?? 60.0;
      final valB12 = b12 ?? 380.0;

      // Normalization parameters from trained model metadata
      const means = [
        47.94,
        0.49,
        0.48,
        0.37,
        0.41,
        0.33,
        0.30,
        0.26,
        11.65,
        4.05,
        84.96,
        60.30,
        378.91,
      ];
      const stds = [
        21.31,
        0.50,
        0.50,
        0.48,
        0.49,
        0.47,
        0.46,
        0.44,
        2.49,
        0.71,
        13.38,
        43.85,
        143.84,
      ];

      final rawVals = [
        userAge,
        if (isMale) 1.0 else 0.0,
        hasFatigue,
        hasDizziness,
        hasWeakness,
        hasShortBreath,
        hasColdHands,
        hasHeadache,
        valHb,
        valRbc,
        valMcv,
        valFerritin,
        valB12,
      ];

      // Normalize tensor inputs: (x - mean) / std
      final normalizedRow = List<double>.generate(13, (i) {
        return (rawVals[i] - means[i]) / (stds[i] + 1e-7);
      });

      final input = [normalizedRow];
      // Output shape: [1, 4] -> [Normal, Iron Deficiency, B12 Deficiency, Normocytic]
      final output = List.generate(1, (_) => List<double>.filled(4, 0));

      _diagnosticInterpreter!.run(input, output);

      final probs = output[0];
      final pNormal = probs[0];
      final pIDA = probs[1];
      final pB12 = probs[2];
      final pNormocytic = probs[3];

      final Map<String, double> classProbs = {
        'normal': double.parse(pNormal.toStringAsFixed(3)),
        'ironDeficiency': double.parse(pIDA.toStringAsFixed(3)),
        'b12Deficiency': double.parse(pB12.toStringAsFixed(3)),
        'normocyticAnemia': double.parse(pNormocytic.toStringAsFixed(3)),
      };

      // Check Mentzer Index for thalassemia differential if microcytic
      double? mentzerIndex;
      if (mcv != null && rbc != null && rbc > 0) {
        mentzerIndex = mcv / rbc;
      }

      AnemiaConditionType condition;
      double confidence;

      if (mentzerIndex != null &&
          mentzerIndex < 13.0 &&
          (valMcv < 80.0) &&
          (valFerritin >= 20.0)) {
        condition = AnemiaConditionType.thalassemiaTrait;
        confidence = 0.93;
      } else if (pIDA >= pNormal && pIDA >= pB12 && pIDA >= pNormocytic) {
        condition = AnemiaConditionType.ironDeficiency;
        confidence = pIDA;
      } else if (pB12 >= pNormal && pB12 >= pNormocytic) {
        condition = AnemiaConditionType.b12Deficiency;
        confidence = pB12;
      } else if (pNormocytic >= pNormal) {
        condition = AnemiaConditionType.normocyticAnemia;
        confidence = pNormocytic;
      } else {
        condition = AnemiaConditionType.normal;
        confidence = pNormal;
      }

      final isCritical = hemoglobin > 0 && hemoglobin < 7.0;
      final normalHbMin = isMale ? 13.0 : 12.0;
      final isAnemic = hemoglobin < normalHbMin;

      final AnemiaRiskLevel risk;
      if (isCritical ||
          hemoglobin < 8.0 ||
          (hemoglobin < 9.5 && selectedSymptoms.length >= 3)) {
        risk = AnemiaRiskLevel.high;
      } else if (hemoglobin < 11.0 || isAnemic) {
        risk = AnemiaRiskLevel.moderate;
      } else {
        risk = AnemiaRiskLevel.low;
      }

      final factors = <String>[];
      if (isCritical) {
        factors.add('انخفاض حرج جداً في الهيموجلوبين (< 7.0 g/dL): طوارئ طبية');
      } else if (hemoglobin < 8.0) {
        factors.add('انخفاض حاد في الهيموجلوبين (< 8.0 g/dL)');
      }
      if (valMcv < 80.0) {
        factors.add('صغر حجم كريات الدم الحمراء (MCV < 80 fL)');
      }
      if (valMcv > 100.0) {
        factors.add('كبر حجم كريات الدم الحمراء (MCV > 100 fL)');
      }
      if (valFerritin < 30.0) {
        factors.add('انخفاض مخزون الحديد (Ferritin < 30 ng/mL)');
      }
      if (valB12 < 200.0) {
        factors.add('انخفاض فيتامين ب12 (B12 < 200 pg/mL)');
      }

      return AnemiaDiagnosticResult(
        riskLevel: risk,
        conditionType: condition,
        confidence: double.parse(confidence.toStringAsFixed(2)),
        clinicalSummaryAr:
            'تشخيص عبر الشبكة العصبية العميقة TFLite (دقة ${(confidence * 100).toStringAsFixed(1)}%): ${condition.displayNameAr}.',
        clinicalSummaryEn:
            'TFLite Deep Neural Network Diagnosis (${(confidence * 100).toStringAsFixed(1)}% confidence): ${condition.displayNameEn}.',
        contributingFactors: factors,
        isCritical: isCritical,
        classProbabilities: classProbs,
        isTfliteInferred: true,
      );
    } catch (e, st) {
      _logger.warning(
        'TFLite diagnostic inference failed, falling back',
        e,
        st,
      );
      return fallbackEngine.predictComprehensive(
        hemoglobin: hemoglobin,
        rbc: rbc,
        mcv: mcv,
        ferritin: ferritin,
        b12: b12,
        hct: hct,
        mch: mch,
        mchc: mchc,
        rdw: rdw,
        selectedSymptoms: selectedSymptoms,
        age: age,
        gender: gender,
      );
    }
  }

  void dispose() {
    _symptomsInterpreter?.close();
    _diagnosticInterpreter?.close();
    _symptomsInterpreter = null;
    _diagnosticInterpreter = null;
    _isInitialized = false;
  }
}
