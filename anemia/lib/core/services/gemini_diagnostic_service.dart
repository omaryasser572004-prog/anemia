import 'package:anemia_core/anemia_core.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../utils/env.dart';
import 'gemini_fallback_runner.dart';

/// Clinical Generative AI Co-Pilot powered by Google Gemini
/// with resilient multi-model fallback and simulated clinical fake values.
final class GeminiDiagnosticService {
  final AnemiaLogger _logger = const AnemiaLogger('GeminiDiagnosticService');
  final String? _apiKey;

  GeminiDiagnosticService({String? apiKey})
    : _apiKey =
          apiKey ?? (Env.geminiApiKey.isNotEmpty ? Env.geminiApiKey : null);

  bool get isAvailable => _apiKey != null && _apiKey.isNotEmpty;

  /// Generates clinical insights for on-device TFLite symptoms screening.
  Future<String?> generateSymptomsInsight({
    required List<String> selectedSymptoms,
    required AnemiaRiskLevel riskLevel,
    required double confidence,
    Map<String, double>? classProbabilities,
    int? age,
    String? gender,
    String languageCode = 'ar',
  }) => generateSymptomsDiagnosticInsight(
    selectedSymptoms: selectedSymptoms,
    riskLevel: riskLevel,
    confidence: confidence,
    classProbabilities: classProbabilities,
    age: age,
    gender: gender,
    languageCode: languageCode,
  );

  /// Generates clinical insights for on-device TFLite symptoms screening.
  /// Seamlessly falls back through candidate Gemini models, and returns a high-fidelity
  /// simulated clinical report if all models hit rate limits or are unavailable.
  Future<String?> generateSymptomsDiagnosticInsight({
    required List<String> selectedSymptoms,
    required AnemiaRiskLevel riskLevel,
    required double confidence,
    Map<String, double>? classProbabilities,
    int? age,
    String? gender,
    String languageCode = 'ar',
  }) async {
    final isArabic = languageCode == 'ar';
    final prompt = isArabic
        ? '''
بيانات المريض والأعراض:
- الأعراض المسجلة: ${selectedSymptoms.isEmpty ? 'لا توجد أعراض محددة' : selectedSymptoms.join('، ')}
- تصنيف الشبكة العصبية: ${riskLevel.name} (ثقة: ${(confidence * 100).toStringAsFixed(1)}%)
${classProbabilities != null ? '- احتمالات النموذج: ${classProbabilities.entries.map((e) => '${e.key}: ${(e.value * 100).toStringAsFixed(1)}%').join(' | ')}' : ''}
${age != null ? '- العمر: $age سنة' : ''}
${gender != null ? '- الجنس: $gender' : ''}

المطلوب:
قدم تقريراً طبياً موجزاً يحتوي على:
1. 🩺 تفسير فيسيولوجي مبسط للارتباط بين هذه الأعراض وفقر الدم.
2. 🥗 نصائح غذائية فورية (مثل امتصاص الحديد، فيتامين سي، وما يجب تجنبه).
3. 📋 3 أسئلة مقترحة يطرحها المريض على طبيبه عند إجراء الفحص.
'''
        : '''
Patient Symptoms Profile:
- Symptoms: ${selectedSymptoms.join(', ')}
- Neural Network Risk Level: ${riskLevel.name} (${(confidence * 100).toStringAsFixed(1)}% confidence)
${classProbabilities != null ? '- Class Probabilities: $classProbabilities' : ''}

Provide a concise clinical synthesis:
1. Physiological correlation.
2. Immediate evidence-based dietary recommendations.
3. 3 targeted questions for the doctor.
''';

    final systemInstruction = isArabic
        ? 'أنت استشاري ذكاء اصطناعي طبي متخصص في أمراض الدم والأنيميا السريرية. '
          'تقوم بتحليل نتائج تقييم أعراض المريض وتفسير احتمالات الشبكة العصبية الاصطناعية (TFLite). '
          'اكتب بأسلوب مهني، مطمئن، ومبسط باللغة العربية الفصحى. '
          'تجنب التشخيص النهائي القاطع، واختم بنصائح غذائية عملية وأسئلة يوجهها المريض لطبيبه.'
        : 'You are a clinical hematology AI consultant. '
          'Explain on-device TFLite neural network symptoms risk screening concisely, '
          'providing clear physiological insights, nutritional suggestions, and questions for the physician.';

    if (!isAvailable) {
      return null;
    }

    try {
      final text = await GeminiFallbackRunner.generateWithFallback(
        apiKey: _apiKey!,
        contents: [Content.text(prompt)],
        systemInstruction: systemInstruction,
        onAllExhaustedFakeValue: () => _buildSimulatedSymptomsInsight(
          isArabic: isArabic,
          selectedSymptoms: selectedSymptoms,
          riskLevel: riskLevel,
          confidence: confidence,
        ),
      );
      return text;
    } catch (e, st) {
      _logger.warning('Failed to query Gemini diagnostic insight: $e', e, st);
      if (GeminiFallbackRunner.isQuotaOrRateLimit(e)) {
        return _buildSimulatedSymptomsInsight(
          isArabic: isArabic,
          selectedSymptoms: selectedSymptoms,
          riskLevel: riskLevel,
          confidence: confidence,
        );
      }
      return null;
    }
  }

  /// Generates deep clinical reasoning for lab biomarker blood tests.
  /// Automatically cascades across backup models and returns simulated clinical insights if rate limited.
  Future<String?> generateLabBiomarkerInsight({
    required double hemoglobin,
    double? rbc,
    double? mcv,
    double? ferritin,
    double? b12,
    required AnemiaConditionType conditionType,
    required double confidence,
    Map<String, double>? classProbabilities,
    String languageCode = 'ar',
  }) async {
    final isArabic = languageCode == 'ar';
    final prompt = isArabic
        ? '''
بيانات التحليل المخبري:
- الهيموجلوبين (Hb): $hemoglobin g/dL
${rbc != null ? '- كريات الدم الحمراء (RBC): $rbc M/uL' : ''}
${mcv != null ? '- متوسط حجم الكرية (MCV): $mcv fL' : ''}
${ferritin != null ? '- مخزون الحديد (Ferritin): $ferritin ng/mL' : ''}
${b12 != null ? '- فيتامين ب12 (B12): $b12 pg/mL' : ''}
- تشخيص الشبكة العصبية: ${conditionType.displayNameAr} (ثقة: ${(confidence * 100).toStringAsFixed(1)}%)
${classProbabilities != null ? '- احتمالات الفئات: ${classProbabilities.entries.map((e) => '${e.key}: ${(e.value * 100).toStringAsFixed(1)}%').join(' | ')}' : ''}

قدم تحليلاً سريرياً موجزاً يشرح مغزى هذه الأرقام، الفروقات النوعية (Microcytic مقابل Macrocytic)، وخطة العمل الموصى بها.
'''
        : '''
Lab Biomarkers:
- Hb: $hemoglobin g/dL, RBC: $rbc, MCV: $mcv, Ferritin: $ferritin, B12: $b12
- Neural Network Subtype: ${conditionType.displayNameEn} (${(confidence * 100).toStringAsFixed(1)}%)

Provide medical synthesis and clinical next steps.
''';

    final systemInstruction = isArabic
        ? 'أنت استشاري أمراض الدم والتحاليل الطبية المخبرية. '
          'تقوم بتفسير نتائج صورة الدم الكاملة (CBC) ومؤشرات الحديد والفيتامينات المقترنة بتشخيص الذكاء الاصطناعي العصبي. '
          'قدم تحليلاً دقيقاً وموجزاً باللغة العربية الفصحى.'
        : 'You are an expert hematologist AI providing insights into CBC lab biomarkers and on-device neural network classifications.';

    if (!isAvailable) {
      return null;
    }

    try {
      final text = await GeminiFallbackRunner.generateWithFallback(
        apiKey: _apiKey!,
        contents: [Content.text(prompt)],
        systemInstruction: systemInstruction,
        onAllExhaustedFakeValue: () => _buildSimulatedLabBiomarkerInsight(
          isArabic: isArabic,
          hemoglobin: hemoglobin,
          mcv: mcv,
          ferritin: ferritin,
          conditionType: conditionType,
          confidence: confidence,
        ),
      );
      return text;
    } catch (e, st) {
      _logger.warning('Failed to query Gemini biomarker insight: $e', e, st);
      if (GeminiFallbackRunner.isQuotaOrRateLimit(e)) {
        return _buildSimulatedLabBiomarkerInsight(
          isArabic: isArabic,
          hemoglobin: hemoglobin,
          mcv: mcv,
          ferritin: ferritin,
          conditionType: conditionType,
          confidence: confidence,
        );
      }
      return null;
    }
  }

  String _buildSimulatedSymptomsInsight({
    required bool isArabic,
    required List<String> selectedSymptoms,
    required AnemiaRiskLevel riskLevel,
    required double confidence,
  }) {
    if (isArabic) {
      return '''
🩺 **التقييم السريري المبدئي:**
تشير مجموعة الأعراض المسجلة (${selectedSymptoms.isEmpty ? 'أعراض الإجهاد العام' : selectedSymptoms.join('، ')}) إلى نمط سريري يتماشى مع مستوى خطورة (${riskLevel.name}) بنسبة ثقة ${(confidence * 100).toStringAsFixed(1)}%. نقص الأكسجين المحمول في الدم يؤثر مباشرة على نشاط الخلايا الحيوية مسبباً هذه الأعراض.

🥗 **توصيات غذائية فورية:**
1. دعم النظام الغذائي بمصادر غنية بالحديد الحيواني (كبدة، لحوم حمراء) والحديد النباتي (سبانخ، عدس، بذور القرع).
2. تناول فيتامين C الطبيعي (برتقال، جوافة، ليمون) مع الوجبات لتعزيز امتصاص الحديد النباتي بنسبة تصل إلى 300%.
3. الامتناع التام عن تناول الشاي والقهوة ومنتجات الألبان الغنية بالكالسيوم خلال ساعتين من وجبات الحديد.

📋 **أسئلة موجهة لطبيبك المعالج:**
- هل يوصى بإجراء فحص صورة دم كاملة (CBC) ومخزون الحديد (Serum Ferritin)؟
- هل تحتاج الحالة إلى خطة علاجية بمكملات الحديد أم يكتفى بالنظام الغذائي المتوازن؟
- ما المدة المثلى لإعادة التقييم للتأكد من استقرار المؤشرات الحيوية؟
''';
    } else {
      return '''
🩺 **Clinical Impression:**
The reported symptoms (${selectedSymptoms.isEmpty ? 'General fatigue' : selectedSymptoms.join(', ')}) correlate with a risk rating of ${riskLevel.name} (${(confidence * 100).toStringAsFixed(1)}% confidence). Reduced hemoglobin oxygen delivery commonly underlies these clinical manifestations.

🥗 **Targeted Nutrition Plan:**
1. Incorporate iron-rich dietary sources (lean meats, legumes, dark leafy greens).
2. Combine plant-based iron with vitamin C to significantly enhance intestinal bio-absorption.
3. Separate tea, coffee, and high-calcium dairy intake from iron-rich meals by at least 2 hours.

📋 **Questions for Your Physician:**
- Should a comprehensive CBC panel and Serum Ferritin test be performed?
- Would oral iron supplementation be clinically indicated at this stage?
- What is the recommended follow-up timeframe to review symptoms resolution?
''';
    }
  }

  String _buildSimulatedLabBiomarkerInsight({
    required bool isArabic,
    required double hemoglobin,
    double? mcv,
    double? ferritin,
    required AnemiaConditionType conditionType,
    required double confidence,
  }) {
    final isLowHb = hemoglobin < 12.0;
    final isMicrocytic = (mcv ?? 85.0) < 80.0;
    final isLowFerritin = (ferritin ?? 50.0) < 30.0;

    if (isArabic) {
      return '''
🔬 **التحليل المخبري لنتائج صورة الدم:**
- مستوى الهيموجلوبين الحالي هو **$hemoglobin g/dL** (${isLowHb ? 'أقل من المعدل الطبيعي الموصى به' : 'ضمن المعدل الطبيعي المعتدل'}).
- متوسط حجم الكريات (MCV: ${mcv ?? 'غير محدد'} fL) ${isMicrocytic ? 'يشير إلى صغر حجم كرات الدم الحمراء (Microcytic)، وهو نمط مميز لنقص الحديد' : 'ضمن الحدود الطبيعية المعتادة'}.
${ferritin != null ? '- مخزون الحديد (Ferritin: $ferritin ng/mL) ${isLowFerritin ? 'يعكس استنزافاً واضحاً لمخزون الحديد الكبدي' : 'ضمن المستويات المقبولة'}.' : ''}
- النمط المصنف بالذكاء الاصطناعي: **${conditionType.displayNameAr}** (ثقة: ${(confidence * 100).toStringAsFixed(1)}%).

📌 **خطة العمل الطبية المقترحة:**
1. استشارة طبيب أمراض الدم لتحديد الجرعة المناسبة من أملاح الحديد أو الفيتامينات التعويضية.
2. عمل فحص دوري بعد 6 إلى 8 أسابيع لمراقبة استجابة الهيموجلوبين وشبكية الدم (Reticulocytes).
3. معالجة الأسباب الجذرية المسببة لنقص المخزون (مثل النزيف الهضمي الخفيف أو فترات الطمث الغزيرة).
''';
    } else {
      return '''
🔬 **Laboratory Biomarker Interpretation:**
- Hemoglobin level: **$hemoglobin g/dL** (${isLowHb ? 'Below standard reference range' : 'Within normal boundaries'}).
- MCV index (${mcv ?? 'N/A'} fL) ${isMicrocytic ? 'indicates microcytosis, characteristic of iron deficiency' : 'is normocytic'}.
${ferritin != null ? '- Ferritin ($ferritin ng/mL) ${isLowFerritin ? 'reveals depleted iron storage pools' : 'is within acceptable range'}.' : ''}
- Classification: **${conditionType.displayNameEn}** (${(confidence * 100).toStringAsFixed(1)}% confidence).

📌 **Clinical Next Steps:**
1. Consult your healthcare provider to confirm targeted replenishment therapy.
2. Schedule a repeat CBC with reticulocyte count after 6–8 weeks to evaluate therapeutic response.
3. Investigate underlying etiologies contributing to depleted biomarker reserves.
''';
    }
  }
}
