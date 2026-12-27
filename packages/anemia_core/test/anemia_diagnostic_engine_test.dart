import 'package:anemia_core/anemia_core.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const engine = AnemiaDiagnosticEngine();

  group('AnemiaDiagnosticEngine Symptoms Screening', () {
    test('predicts low risk when no symptoms selected', () {
      final result = engine.predictFromSymptoms(selectedSymptomIndices: []);

      expect(result.riskLevel, AnemiaRiskLevel.low);
      expect(result.conditionType, AnemiaConditionType.normal);
      expect(result.confidence, greaterThanOrEqualTo(0.90));
    });

    test('predicts moderate risk when 2 symptoms selected', () {
      final result = engine.predictFromSymptoms(
        selectedSymptomIndices: [0, 4], // Fatigue, Cold hands
      );

      expect(result.riskLevel, AnemiaRiskLevel.moderate);
      expect(result.confidence, greaterThanOrEqualTo(0.80));
    });

    test('predicts high risk when 4+ symptoms selected', () {
      final result = engine.predictFromSymptoms(
        selectedSymptomIndices: [
          0,
          1,
          2,
          3,
        ], // Fatigue, Dizziness, Weakness, Shortness of breath
      );

      expect(result.riskLevel, AnemiaRiskLevel.high);
      expect(result.confidence, greaterThanOrEqualTo(0.85));
      expect(result.contributingFactors.isNotEmpty, isTrue);
    });
  });

  group('AnemiaDiagnosticEngine Comprehensive Lab Diagnostics', () {
    test('classifies normal healthy male with Hb 14.5 and normal indices', () {
      final result = engine.predictComprehensive(
        hemoglobin: 14.5,
        rbc: 4.8,
        mcv: 88.0,
        ferritin: 90.0,
        b12: 450.0,
        gender: 'male',
      );

      expect(result.riskLevel, AnemiaRiskLevel.low);
      expect(result.conditionType, AnemiaConditionType.normal);
      expect(result.confidence, greaterThanOrEqualTo(0.95));
    });

    test(
      'classifies Iron Deficiency Anemia when Hb is low, MCV is microcytic, and Ferritin is low',
      () {
        final result = engine.predictComprehensive(
          hemoglobin: 9.8,
          rbc: 3.8,
          mcv: 72.0, // microcytic (< 80)
          ferritin: 11.0, // low (< 15)
          gender: 'female',
        );

        expect(result.riskLevel, AnemiaRiskLevel.moderate);
        expect(result.conditionType, AnemiaConditionType.ironDeficiency);
        expect(result.confidence, greaterThanOrEqualTo(0.95));
        expect(
          result.contributingFactors.any((f) => f.contains('MCV')),
          isTrue,
        );
      },
    );

    test(
      'classifies Macrocytic B12 Deficiency when MCV is high and B12 is low',
      () {
        final result = engine.predictComprehensive(
          hemoglobin: 9.2,
          mcv: 108.0, // macrocytic (> 100)
          b12: 120.0, // deficient (< 200)
        );

        expect(result.conditionType, AnemiaConditionType.b12Deficiency);
        expect(result.confidence, greaterThanOrEqualTo(0.90));
      },
    );

    test('flags high risk when hemoglobin is critically low (< 8.0)', () {
      final result = engine.predictComprehensive(
        hemoglobin: 7.2,
        mcv: 68.0,
        ferritin: 5.0,
      );

      expect(result.riskLevel, AnemiaRiskLevel.high);
      expect(result.conditionType, AnemiaConditionType.ironDeficiency);
    });

    test(
      'classifies Thalassemia Trait when MCV is low and Mentzer index < 13 with normal ferritin',
      () {
        final result = engine.predictComprehensive(
          hemoglobin: 10.5,
          rbc: 5.8,
          mcv: 65.0, // Mentzer: 65 / 5.8 = 11.2 < 13
          ferritin: 45.0,
        );

        expect(result.conditionType, AnemiaConditionType.thalassemiaTrait);
        expect(
          result.contributingFactors.any((f) => f.contains('مينتزر')),
          isTrue,
        );
      },
    );

    test(
      'flags isCritical true and urgent red alert when hemoglobin is < 7.0',
      () {
        final result = engine.predictComprehensive(
          hemoglobin: 6.5,
          mcv: 70.0,
          rbc: 3.2,
        );

        expect(result.isCritical, isTrue);
        expect(result.riskLevel, AnemiaRiskLevel.high);
        expect(result.clinicalSummaryAr.contains('🚨 تنبيه طبي حرج'), isTrue);
        expect(
          result.clinicalSummaryEn.contains('CRITICAL MEDICAL ALERT'),
          isTrue,
        );
      },
    );
  });

  group('AnemiaDiagnosticEngine Optical Colorimetry Screening', () {
    test(
      'classifies healthy conjunctiva when erythema index and redness ratio are high',
      () {
        final result = AnemiaDiagnosticEngine.evaluateOpticalColorimetry(
          target: OpticalScreeningTarget.eyeConjunctiva,
          erythemaIndex: 0.32,
          rednessRatio: 0.44,
        );

        expect(result.target, OpticalScreeningTarget.eyeConjunctiva);
        expect(result.pallorGrade, OpticalPallorGrade.normal);
        expect(result.isPallorDetected, isFalse);
        expect(result.estimatedHbRange, '> 12.0 g/dL');
        expect(result.confidence, greaterThanOrEqualTo(0.85));
      },
    );

    test(
      'classifies severe conjunctival pallor when erythema index is depleted',
      () {
        final result = AnemiaDiagnosticEngine.evaluateOpticalColorimetry(
          target: OpticalScreeningTarget.eyeConjunctiva,
          erythemaIndex: 0.10,
          rednessRatio: 0.28,
        );

        expect(result.pallorGrade, OpticalPallorGrade.severePallor);
        expect(result.isPallorDetected, isTrue);
        expect(result.estimatedHbRange, '< 8.5 g/dL');
        expect(result.clinicalInterpretationAr.contains('شحوب شديد'), isTrue);
      },
    );

    test(
      'classifies fingernail bed normal vs mild vs moderate pallor correctly',
      () {
        final normal = AnemiaDiagnosticEngine.evaluateOpticalColorimetry(
          target: OpticalScreeningTarget.fingernail,
          erythemaIndex: 0.25,
          rednessRatio: 0.40,
        );
        expect(normal.pallorGrade, OpticalPallorGrade.normal);
        expect(normal.isPallorDetected, isFalse);

        final mild = AnemiaDiagnosticEngine.evaluateOpticalColorimetry(
          target: OpticalScreeningTarget.fingernail,
          erythemaIndex: 0.18,
          rednessRatio: 0.36,
        );
        expect(mild.pallorGrade, OpticalPallorGrade.mildPallor);
        expect(mild.isPallorDetected, isTrue);

        final moderate = AnemiaDiagnosticEngine.evaluateOpticalColorimetry(
          target: OpticalScreeningTarget.fingernail,
          erythemaIndex: 0.13,
          rednessRatio: 0.32,
        );
        expect(moderate.pallorGrade, OpticalPallorGrade.moderatePallor);
        expect(moderate.isPallorDetected, isTrue);
      },
    );

    test(
      'classifies facial pallor normal vs mild vs moderate vs severe correctly',
      () {
        final normal = AnemiaDiagnosticEngine.evaluateOpticalColorimetry(
          target: OpticalScreeningTarget.face,
          erythemaIndex: 0.22,
          rednessRatio: 0.40,
        );
        expect(normal.target, OpticalScreeningTarget.face);
        expect(normal.pallorGrade, OpticalPallorGrade.normal);
        expect(normal.isPallorDetected, isFalse);
        expect(normal.clinicalInterpretationAr, contains('بشرة الوجه'));

        final mild = AnemiaDiagnosticEngine.evaluateOpticalColorimetry(
          target: OpticalScreeningTarget.face,
          erythemaIndex: 0.16,
          rednessRatio: 0.34,
        );
        expect(mild.pallorGrade, OpticalPallorGrade.mildPallor);
        expect(mild.isPallorDetected, isTrue);

        final moderate = AnemiaDiagnosticEngine.evaluateOpticalColorimetry(
          target: OpticalScreeningTarget.face,
          erythemaIndex: 0.11,
          rednessRatio: 0.30,
        );
        expect(moderate.pallorGrade, OpticalPallorGrade.moderatePallor);
        expect(moderate.isPallorDetected, isTrue);

        final severe = AnemiaDiagnosticEngine.evaluateOpticalColorimetry(
          target: OpticalScreeningTarget.face,
          erythemaIndex: 0.06,
          rednessRatio: 0.25,
        );
        expect(severe.pallorGrade, OpticalPallorGrade.severePallor);
        expect(severe.isPallorDetected, isTrue);
      },
    );
  });

  group('AnemiaDiagnosticResult TFLite & Probabilities Properties', () {
    test('supports classProbabilities and isTfliteInferred flag', () {
      const result = AnemiaDiagnosticResult(
        riskLevel: AnemiaRiskLevel.high,
        conditionType: AnemiaConditionType.ironDeficiency,
        confidence: 0.94,
        clinicalSummaryAr: 'ملخص سريري',
        clinicalSummaryEn: 'Clinical summary',
        classProbabilities: {
          'Iron Deficiency': 0.94,
          'Normal': 0.04,
          'Thalassemia Trait': 0.02,
        },
        isTfliteInferred: true,
      );

      expect(result.isTfliteInferred, isTrue);
      expect(result.classProbabilities.isNotEmpty, isTrue);
      expect(result.classProbabilities['Iron Deficiency'], equals(0.94));
      expect(result.classProbabilities.length, equals(3));
    });

    test(
      'defaults isTfliteInferred to false and classProbabilities to empty',
      () {
        const result = AnemiaDiagnosticResult(
          riskLevel: AnemiaRiskLevel.low,
          conditionType: AnemiaConditionType.normal,
          confidence: 0.99,
          clinicalSummaryAr: 'طبيعي',
          clinicalSummaryEn: 'Normal',
        );

        expect(result.isTfliteInferred, isFalse);
        expect(result.classProbabilities, isEmpty);
      },
    );
  });
}
