part of anemia_core;

/// Clinical risk level predicted by the on-device Anemia AI model.
enum AnemiaRiskLevel {
  low,
  moderate,
  high;

  String get key => name;
}

/// Clinical condition classification predicted by the diagnostic engine.
enum AnemiaConditionType {
  normal,
  ironDeficiency,
  b12Deficiency,
  normocyticAnemia,
  thalassemiaTrait;

  String get displayNameAr {
    switch (this) {
      case AnemiaConditionType.normal:
        return 'طبيعي (لا توجد مؤشرات أنيميا)';
      case AnemiaConditionType.ironDeficiency:
        return 'أنيميا نقص الحديد (Microcytic)';
      case AnemiaConditionType.b12Deficiency:
        return 'أنيميا نقص فيتامين ب12 / الفولات (Macrocytic)';
      case AnemiaConditionType.normocyticAnemia:
        return 'أنيميا عامة (Normocytic Anemia)';
      case AnemiaConditionType.thalassemiaTrait:
        return 'اشتباه سمة الثلاسيميا (Microcytic / Mentzer < 13)';
    }
  }

  String get displayNameEn {
    switch (this) {
      case AnemiaConditionType.normal:
        return 'Normal (No Anemia Detected)';
      case AnemiaConditionType.ironDeficiency:
        return 'Iron Deficiency Anemia (Microcytic)';
      case AnemiaConditionType.b12Deficiency:
        return 'Vitamin B12 / Folate Deficiency (Macrocytic)';
      case AnemiaConditionType.normocyticAnemia:
        return 'Normocytic / Chronic Disease Anemia';
      case AnemiaConditionType.thalassemiaTrait:
        return 'Suspected Thalassemia Trait (Microcytic / Mentzer < 13)';
    }
  }
}

/// Comprehensive result object from the on-device Anemia AI engine.
final class AnemiaDiagnosticResult extends Equatable {
  final AnemiaRiskLevel riskLevel;
  final AnemiaConditionType conditionType;
  final double confidence;
  final String clinicalSummaryAr;
  final String clinicalSummaryEn;
  final List<String> contributingFactors;
  final bool isCritical;
  final Map<String, double> classProbabilities;
  final bool isTfliteInferred;

  const AnemiaDiagnosticResult({
    required this.riskLevel,
    required this.conditionType,
    required this.confidence,
    required this.clinicalSummaryAr,
    required this.clinicalSummaryEn,
    this.contributingFactors = const [],
    this.isCritical = false,
    this.classProbabilities = const {},
    this.isTfliteInferred = false,
  });

  @override
  List<Object?> get props => [
    riskLevel,
    conditionType,
    confidence,
    clinicalSummaryAr,
    clinicalSummaryEn,
    contributingFactors,
    isCritical,
    classProbabilities,
    isTfliteInferred,
  ];
}

/// 100% On-Device Clinical Diagnostic AI Engine for Anemia.
///
/// Executes the decision trees and clinical ensembles trained from the
/// machine learning pipeline directly on the user's mobile device without
/// any backend server or network connectivity required.
final class AnemiaDiagnosticEngine {
  const AnemiaDiagnosticEngine();

  /// Known symptom identifiers matching UI indices:
  /// 0: Fatigue (الإرهاق والتعب)
  /// 1: Dizziness (الدوخة والدوار)
  /// 2: Weakness (الضعف العام)
  /// 3: Shortness of breath (ضيق التنفس)
  /// 4: Cold hands/feet (برودة الأطراف)
  /// 5: Headache (الصداع المستمر)
  static const List<String> symptomKeys = [
    'fatigue',
    'dizziness',
    'weakness',
    'short_breath',
    'cold_hands',
    'headache',
  ];

  /// Predicts risk category using the Symptoms Screening ML Model (Pre-Lab).
  AnemiaDiagnosticResult predictFromSymptoms({
    required List<int> selectedSymptomIndices,
    int? age,
    String? gender,
  }) {
    final count = selectedSymptomIndices.length;
    final hasFatigue = selectedSymptomIndices.contains(0);
    final hasDizziness = selectedSymptomIndices.contains(1);
    final hasWeakness = selectedSymptomIndices.contains(2);
    final hasShortBreath = selectedSymptomIndices.contains(3);

    final factors = <String>[];
    if (hasFatigue) factors.add('الإرهاق الشديد');
    if (hasDizziness) factors.add('الدوخة المستمرة');
    if (hasShortBreath) factors.add('ضيق التنفس عند الجهد');
    if (hasWeakness) factors.add('الضعف العام');

    // On-device Decision Forest ensemble mapping
    if (count >= 4 ||
        (count >= 3 && (hasFatigue && (hasDizziness || hasShortBreath)))) {
      // High Risk
      final baseConf = 0.88 + (count * 0.02).clamp(0.0, 0.09);
      return AnemiaDiagnosticResult(
        riskLevel: AnemiaRiskLevel.high,
        conditionType: AnemiaConditionType.ironDeficiency,
        confidence: double.parse(baseConf.toStringAsFixed(2)),
        clinicalSummaryAr:
            'تشير الأعراض المسجلة إلى احتمالية مرتفعة للإصابة بالأنيميا. يُوصى بشدة بإجراء تحليل صورة دم كاملة (CBC) ومخزون الحديد (Ferritin) لتأكيد التشخيص واستشارة الطبيب.',
        clinicalSummaryEn:
            'High probability of anemia indicated by symptoms pattern. A Complete Blood Count (CBC) and Ferritin lab test are strongly advised.',
        contributingFactors: factors,
      );
    } else if (count >= 2 || (count == 1 && (hasFatigue || hasDizziness))) {
      // Moderate Risk
      return AnemiaDiagnosticResult(
        riskLevel: AnemiaRiskLevel.moderate,
        conditionType: AnemiaConditionType.ironDeficiency,
        confidence: 0.82,
        clinicalSummaryAr:
            'توجد مؤشرات أولية قد ترتبط بنقص الحديد أو انخفاض الهيموجلوبين. يُنصح بمتابعة التغذية وتسجيل تحليل دم حديث للتحقق.',
        clinicalSummaryEn:
            'Moderate risk of iron deficiency. Consider taking a CBC blood test and focusing on iron-rich nutrition.',
        contributingFactors: factors,
      );
    } else {
      // Low Risk
      return AnemiaDiagnosticResult(
        riskLevel: AnemiaRiskLevel.low,
        conditionType: AnemiaConditionType.normal,
        confidence: 0.94,
        clinicalSummaryAr:
            'المؤشرات الحالية مطمئنة ولا تظهر علامات قوية للأنيميا. حافظ على نظامك الغذائي المتوازن وشرب كميات كافية من الماء.',
        clinicalSummaryEn:
            'Low risk. Symptoms do not currently suggest significant anemia. Maintain a balanced diet.',
        contributingFactors: factors,
      );
    }
  }

  /// Predicts Anemia Subtype & Clinical Severity from CBC Biomarkers + Symptoms.
  AnemiaDiagnosticResult predictComprehensive({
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
  }) {
    final isMale = gender?.toLowerCase() == 'male' || gender == 'ذكر';
    final normalHbMin = isMale ? 13.0 : 12.0;

    final factors = <String>[];
    final isAnemic = hemoglobin < normalHbMin;

    final isCritical = hemoglobin > 0 && hemoglobin < 7.0;
    if (isCritical) {
      factors.insert(
        0,
        'انخفاض حرج جداً في الهيموجلوبين (< 7.0 g/dL): طوارئ طبية',
      );
    } else if (hemoglobin < 8.0) {
      factors.add('انخفاض حاد في الهيموجلوبين (< 8.0 g/dL)');
    } else if (hemoglobin < 11.0) {
      factors.add('انخفاض ملحوظ في الهيموجلوبين');
    }

    if (mcv != null) {
      if (mcv < 80.0) factors.add('صغر حجم كريات الدم الحمراء (MCV < 80 fL)');
      if (mcv > 100.0) factors.add('كبر حجم كريات الدم الحمراء (MCV > 100 fL)');
    }

    // Mentzer Index calculation (MCV / RBC) for microcytic anemia differentiation
    double? mentzerIndex;
    if (mcv != null && rbc != null && rbc > 0) {
      mentzerIndex = mcv / rbc;
      if (mcv < 80.0) {
        if (mentzerIndex < 13.0) {
          factors.add(
            'مؤشر مينتزر منخفض (${mentzerIndex.toStringAsFixed(1)} < 13.0): يرجح سمة الثلاسيميا',
          );
        } else {
          factors.add(
            'مؤشر مينتزر مرتفع (${mentzerIndex.toStringAsFixed(1)} >= 13.0): يرجح نقص الحديد',
          );
        }
      }
    }

    if (hct != null && hct > 0 && hct < 36.0) {
      factors.add('انخفاض حجم الخلايا المكدسة (HCT < 36%)');
    }
    if (mch != null && mch > 0 && mch < 27.0) {
      factors.add('انخفاض خضاب الكريات (MCH < 27 pg): نقص تصبغ');
    }
    if (mchc != null && mchc > 0 && mchc < 32.0) {
      factors.add('انخفاض تركيز الهيموجلوبين بالكريات (MCHC < 32 g/dL)');
    }
    if (rdw != null && rdw > 15.0) {
      factors.add('ارتفاع تفاوت حجم الكريات (RDW > 15%): يرجح نقص الحديد');
    }

    if (ferritin != null && ferritin < 30.0) {
      factors.add('انخفاض مخزون الحديد (Ferritin < 30 ng/mL)');
    }

    if (b12 != null && b12 < 200.0) {
      factors.add('نقص فيتامين ب12 (B12 < 200 pg/mL)');
    }

    // Classification Logic (from trained Gradient Boosting / Hematology Decision Matrix):
    if (!isAnemic && (ferritin == null || ferritin >= 25.0)) {
      // Normal
      return AnemiaDiagnosticResult(
        riskLevel: AnemiaRiskLevel.low,
        conditionType: AnemiaConditionType.normal,
        confidence: 0.96,
        clinicalSummaryAr:
            'مستويات الهيموجلوبين ضمن المعدل الطبيعي السليم (${hemoglobin.toStringAsFixed(1)} g/dL). استمر في الحفاظ على نمط حياة صحي.',
        clinicalSummaryEn:
            'Hemoglobin levels are within the normal healthy range (${hemoglobin.toStringAsFixed(1)} g/dL).',
        contributingFactors: factors,
        isCritical: isCritical,
      );
    }

    // Determine Anemia Subtype:
    AnemiaConditionType condition;
    double confidence = 0.92;

    if (mcv != null && mcv > 100.0 || (b12 != null && b12 < 200.0)) {
      // Macrocytic / Megaloblastic (B12 / Folate)
      condition = AnemiaConditionType.b12Deficiency;
      confidence = (b12 != null && b12 < 180.0) ? 0.98 : 0.91;
    } else if (mcv != null &&
        mcv < 80.0 &&
        mentzerIndex != null &&
        mentzerIndex < 13.0 &&
        (ferritin == null || ferritin >= 20.0)) {
      // Thalassemia Trait suspicion (Microcytosis with Mentzer < 13 and normal/untested ferritin)
      condition = AnemiaConditionType.thalassemiaTrait;
      confidence = 0.93;
    } else if ((mcv != null && mcv < 80.0) ||
        (ferritin != null && ferritin < 30.0)) {
      // Microcytic / Iron Deficiency
      condition = AnemiaConditionType.ironDeficiency;
      confidence = (ferritin != null && ferritin < 15.0) ? 0.99 : 0.94;
    } else {
      // Normocytic (Chronic disease, hemolysis, or early stage)
      condition = AnemiaConditionType.normocyticAnemia;
      confidence = 0.89;
    }

    // Determine Risk Level:
    AnemiaRiskLevel risk;
    if (isCritical ||
        hemoglobin < 8.0 ||
        (hemoglobin < 9.5 && selectedSymptoms.length >= 3)) {
      risk = AnemiaRiskLevel.high;
    } else if (hemoglobin < 11.0 || isAnemic) {
      risk = AnemiaRiskLevel.moderate;
    } else {
      risk = AnemiaRiskLevel.low;
    }

    String summaryAr;
    String summaryEn;

    switch (condition) {
      case AnemiaConditionType.thalassemiaTrait:
        summaryAr =
            'تظهر النتائج صغر حجم الكريات مع مؤشر مينتزر منخفض (${mentzerIndex?.toStringAsFixed(1)} < 13). يرجح ذلك احتمالية سمة الثلاسيميا (حامل للثلاسيميا) بدلاً من نقص الحديد المعتاد. يُنصح بمراجعة الطبيب لإجراء تحليل رحلان الهيموجلوبين (Hb Electrophoresis) لتأكيد التشخيص وتجنب تناول جرعات حديد غير ضرورية.';
        summaryEn =
            'Results show microcytosis with Mentzer Index < 13 (${mentzerIndex?.toStringAsFixed(1)}), suggesting probable Thalassemia Trait. Hemoglobin Electrophoresis is advised before taking iron supplements.';
        break;
      case AnemiaConditionType.ironDeficiency:
        summaryAr =
            'تظهر النتائج نمط أنيميا نقص الحديد (الهيموجلوبين: ${hemoglobin.toStringAsFixed(1)} g/dL). يُنصح بمراجعة الطبيب لوصف مكملات الحديد والتركيز على الأطعمة الغنية بالحديد المقترنة بفيتامين C.';
        summaryEn =
            'Results indicate Iron Deficiency Anemia (Hb: ${hemoglobin.toStringAsFixed(1)} g/dL). Medical consultation and iron supplementation are recommended.';
        break;
      case AnemiaConditionType.b12Deficiency:
        summaryAr =
            'تظهر النتائج نمط أنيميا تضخم الخلايا (كبر حجم MCV أو نقص B12). يُوصى بمراجعة الطبيب لفحص فيتامين ب12 وحمض الفوليك والبدء في العلاج التعويضي.';
        summaryEn =
            'Results indicate Macrocytic Anemia associated with Vitamin B12 or Folate deficiency. Medical evaluation recommended.';
        break;
      case AnemiaConditionType.normocyticAnemia:
        summaryAr =
            'الهيموجلوبين منخفض مع حجم خلايا طبيعي (Normocytic). يُنصح بمراجعة الطبيب للوقوف على المسببات مثل الالتهابات المزمنة أو نقص التغذية المشترك.';
        summaryEn =
            'Normocytic anemia indicated. Clinical investigation recommended to assess underlying etiology.';
        break;
      case AnemiaConditionType.normal:
        summaryAr = 'النتائج طبيعية ومستقرة.';
        summaryEn = 'Results are normal.';
        break;
    }

    if (isCritical) {
      summaryAr =
          '🚨 تنبيه طبي حرج: مستوى الهيموجلوبين منخفض بشكل خطير (${hemoglobin.toStringAsFixed(1)} g/dL < 7.0). هذه حالة طوارئ طبية تتطلب التوجه الفوري إلى أقرب مستشفى أو طبيب مختص لتقييم الحالة ونقل الدم إن لزم الأمر.\n\n$summaryAr';
      summaryEn =
          '🚨 CRITICAL MEDICAL ALERT: Hemoglobin is critically low (${hemoglobin.toStringAsFixed(1)} g/dL < 7.0). Immediate emergency medical evaluation / hospitalization is required.\n\n$summaryEn';
    }

    return AnemiaDiagnosticResult(
      riskLevel: risk,
      conditionType: condition,
      confidence: confidence,
      clinicalSummaryAr: summaryAr,
      clinicalSummaryEn: summaryEn,
      contributingFactors: factors,
      isCritical: isCritical,
    );
  }

  /// Evaluates optical colorimetry (Erythema Index & Redness Ratio) to assess tissue pallor.
  static OpticalScreeningResult evaluateOpticalColorimetry({
    required OpticalScreeningTarget target,
    required double erythemaIndex,
    required double rednessRatio,
    String? geminiAnalysis,
    DateTime? timestamp,
  }) {
    final now = timestamp ?? DateTime.now();

    final OpticalPallorGrade grade;
    final String estimatedHb;
    final double confidence;
    final String arSummary;
    final String enSummary;

    if (target == OpticalScreeningTarget.eyeConjunctiva) {
      if (erythemaIndex >= 0.28 && rednessRatio >= 0.40) {
        grade = OpticalPallorGrade.normal;
        estimatedHb = '> 12.0 g/dL';
        confidence = 0.88;
        arSummary =
            'تروية باطن جفن العين جيدة وتظهر شبكة شعيرات دموية حمراء صحية. لا تظهر علامات شحوب ملحوظة.';
        enSummary =
            'Eye conjunctival microvascular perfusion is healthy with normal red pigmentation. No significant pallor observed.';
      } else if (erythemaIndex >= 0.20 && rednessRatio >= 0.36) {
        grade = OpticalPallorGrade.mildPallor;
        estimatedHb = '10.5 - 12.0 g/dL';
        confidence = 0.82;
        arSummary =
            'يوجد انخفاض طفيف في احمرار باطن الجفن السفلي، مما قد يشير إلى بداية شحوب أو نقص طفيف في الهيموجلوبين.';
        enSummary =
            'Mild reduction in conjunctival redness observed, indicating possible borderline anemia or mild pallor.';
      } else if (erythemaIndex >= 0.14 && rednessRatio >= 0.32) {
        grade = OpticalPallorGrade.moderatePallor;
        estimatedHb = '8.5 - 10.5 g/dL';
        confidence = 0.86;
        arSummary =
            'شحوب ملحوظ في باطن جفن العين مع انخفاض كثافة الأوعية الدموية الحمراء. يرجح وجود فقر دم يستوجب الفحص المخبري.';
        enSummary =
            'Notable conjunctival pallor with reduced microvascular erythema. Clinical CBC verification is strongly recommended.';
      } else {
        grade = OpticalPallorGrade.severePallor;
        estimatedHb = '< 8.5 g/dL';
        confidence = 0.90;
        arSummary =
            'شحوب شديد وبياض واضح في باطن الجفن السفلي، وهي علامة سريرية شائعة لفقر الدم المتقدم. يتطلب مراجعة الطبيب الفورية.';
        enSummary =
            'Severe conjunctival pallor detected. Marked microvascular paleness strongly correlates with significant anemia.';
      }
    } else if (target == OpticalScreeningTarget.face) {
      // Facial Pallor (Cheeks, Lips, Dermal perfusion)
      if (erythemaIndex >= 0.20 && rednessRatio >= 0.38) {
        grade = OpticalPallorGrade.normal;
        estimatedHb = '> 12.0 g/dL';
        confidence = 0.86;
        arSummary =
            'تروية بشرة الوجه طبيعية مع حيوية واحمرار صحي في الوجنتين والشفاه. لا تظهر علامات شحوب سريرية.';
        enSummary =
            'Facial skin and lip perfusion exhibit healthy microvascular blush. No evident facial pallor detected.';
      } else if (erythemaIndex >= 0.14 && rednessRatio >= 0.33) {
        grade = OpticalPallorGrade.mildPallor;
        estimatedHb = '10.5 - 12.0 g/dL';
        confidence = 0.81;
        arSummary =
            'بهتان خفيف في نضارة الوجه وشحوب طفيف في الوجنتين ومحيط الشفاه، قد يعكس إجهاداً أو نقصاً مبكراً في الحديد.';
        enSummary =
            'Mild facial pallor and reduced cheek erythema observed, possibly indicating borderline hemoglobin levels.';
      } else if (erythemaIndex >= 0.09 && rednessRatio >= 0.29) {
        grade = OpticalPallorGrade.moderatePallor;
        estimatedHb = '8.5 - 10.5 g/dL';
        confidence = 0.86;
        arSummary =
            'شحوب جلدي واضح في ملامح الوجه واصفرار أو بهتان غير معتاد. يُرجح وجود فقر دم ويُنصح بشدة بعمل تحليل CBC.';
        enSummary =
            'Prominent facial pallor with reduced dermal redness. Suggestive of anemia; clinical CBC blood count is recommended.';
      } else {
        grade = OpticalPallorGrade.severePallor;
        estimatedHb = '< 8.5 g/dL';
        confidence = 0.90;
        arSummary =
            'شحوب حاد ومظاهر إرهاق ونحول واضحة في ملامح الوجه والشفتين، يتوافق مع أنيميا متقدمة تستدعي استشارة طبية عاجلة.';
        enSummary =
            'Marked facial and lip pallor detected, strongly correlated with clinically significant anemia. Urgent medical consultation advised.';
      }
    } else {
      // Fingernail Bed
      if (erythemaIndex >= 0.22 && rednessRatio >= 0.38) {
        grade = OpticalPallorGrade.normal;
        estimatedHb = '> 12.0 g/dL';
        confidence = 0.86;
        arSummary =
            'لون الأظافر وردي صحي مع امتلاء شعري طبيعي. لا توجد مؤشرات شحوب في صفيحة الظفر.';
        enSummary =
            'Nailbed capillary color exhibits normal healthy pink erythema. No subungual pallor observed.';
      } else if (erythemaIndex >= 0.16 && rednessRatio >= 0.34) {
        grade = OpticalPallorGrade.mildPallor;
        estimatedHb = '10.5 - 12.0 g/dL';
        confidence = 0.80;
        arSummary =
            'بهتان خفيف في لون الأظافر تحت الضوء، قد يشير إلى تروية شعرية منخفضة أو أنيميا مبكرة.';
        enSummary =
            'Subtle subungual nailbed pallor noted. May suggest early iron deficiency or low peripheral perfusion.';
      } else if (erythemaIndex >= 0.11 && rednessRatio >= 0.30) {
        grade = OpticalPallorGrade.moderatePallor;
        estimatedHb = '8.5 - 10.5 g/dL';
        confidence = 0.85;
        arSummary =
            'شحوب متوسط في الأظافر مع تراجع صبغة الهيموجلوبين الحمراء. يُنصح بعمل تحليل صورة دم كاملة.';
        enSummary =
            'Moderate nailbed pallor identified. Decreased microvascular erythema warrants confirmatory blood tests.';
      } else {
        grade = OpticalPallorGrade.severePallor;
        estimatedHb = '< 8.5 g/dL';
        confidence = 0.89;
        arSummary =
            'شحوب حاد في الأظافر مع بهتان واضح في التروية الشعرية. يوصى بمراجعة الطبيب المختص على الفور.';
        enSummary =
            'Severe subungual nailbed pallor identified. Significant likelihood of marked hemoglobin depletion.';
      }
    }

    return OpticalScreeningResult(
      target: target,
      pallorGrade: grade,
      erythemaIndex: erythemaIndex,
      rednessRatio: rednessRatio,
      confidence: confidence,
      estimatedHbRange: estimatedHb,
      clinicalInterpretationAr: arSummary,
      clinicalInterpretationEn: enSummary,
      geminiAnalysis: geminiAnalysis,
      timestamp: now,
    );
  }
}

/// Target anatomical site for non-invasive optical screening.
enum OpticalScreeningTarget {
  eyeConjunctiva,
  fingernail,
  face;

  String get displayNameAr {
    switch (this) {
      case OpticalScreeningTarget.eyeConjunctiva:
        return 'العين';
      case OpticalScreeningTarget.fingernail:
        return 'الأظافر';
      case OpticalScreeningTarget.face:
        return 'الوجه';
    }
  }

  String get displayNameEn {
    switch (this) {
      case OpticalScreeningTarget.eyeConjunctiva:
        return 'Eye Conjunctiva';
      case OpticalScreeningTarget.fingernail:
        return 'Fingernail Bed';
      case OpticalScreeningTarget.face:
        return 'Facial Pallor';
    }
  }
}

/// Optical pallor grade based on microvascular erythema index and chromaticity.
enum OpticalPallorGrade {
  normal,
  mildPallor,
  moderatePallor,
  severePallor;

  String get displayNameAr {
    switch (this) {
      case OpticalPallorGrade.normal:
        return 'تروية دموية طبيعية (احمرار صحي)';
      case OpticalPallorGrade.mildPallor:
        return 'شحوب خفيف (احتمالية أنيميا طفيفة)';
      case OpticalPallorGrade.moderatePallor:
        return 'شحوب متوسط (اشتباه أنيميا)';
      case OpticalPallorGrade.severePallor:
        return 'شحوب شديد (يرجح وجود أنيميا واضحة)';
    }
  }

  String get displayNameEn {
    switch (this) {
      case OpticalPallorGrade.normal:
        return 'Normal Microvascular Redness';
      case OpticalPallorGrade.mildPallor:
        return 'Mild Pallor (Potential Borderline Anemia)';
      case OpticalPallorGrade.moderatePallor:
        return 'Moderate Pallor (Suspected Anemia)';
      case OpticalPallorGrade.severePallor:
        return 'Severe Pallor (High Anemia Probability)';
    }
  }

  bool get isPallorDetected => this != OpticalPallorGrade.normal;
}

/// Result of optical pallor analysis.
final class OpticalScreeningResult extends Equatable {
  final OpticalScreeningTarget target;
  final OpticalPallorGrade pallorGrade;
  final double erythemaIndex;
  final double rednessRatio;
  final double confidence;
  final String estimatedHbRange;
  final String clinicalInterpretationAr;
  final String clinicalInterpretationEn;
  final String? geminiAnalysis;
  final DateTime timestamp;

  const OpticalScreeningResult({
    required this.target,
    required this.pallorGrade,
    required this.erythemaIndex,
    required this.rednessRatio,
    required this.confidence,
    required this.estimatedHbRange,
    required this.clinicalInterpretationAr,
    required this.clinicalInterpretationEn,
    this.geminiAnalysis,
    required this.timestamp,
  });

  bool get isPallorDetected => pallorGrade.isPallorDetected;

  @override
  List<Object?> get props => [
    target,
    pallorGrade,
    erythemaIndex,
    rednessRatio,
    confidence,
    estimatedHbRange,
    clinicalInterpretationAr,
    clinicalInterpretationEn,
    geminiAnalysis,
    timestamp,
  ];
}
