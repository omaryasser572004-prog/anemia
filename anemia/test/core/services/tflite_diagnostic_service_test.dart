import 'package:anemia/core/services/tflite_diagnostic_service.dart';
import 'package:anemia_core/anemia_core.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late TfliteDiagnosticService service;

  setUp(() {
    service = TfliteDiagnosticService.instance;
  });

  tearDown(() {
    service.dispose();
  });

  group('TfliteDiagnosticService Initialization & Fallback', () {
    test('singleton returns the same instance', () {
      final s1 = TfliteDiagnosticService.instance;
      final s2 = TfliteDiagnosticService();
      expect(identical(s1, s2), isTrue);
    });

    test(
      'predictFromSymptoms falls back gracefully when uninitialized',
      () async {
        // In unit test environment, rootBundle / native tflite plugins are unmocked.
        // The service should gracefully fall back to the rule-based engine.
        final result = await service.predictFromSymptoms(
          selectedSymptomIndices: [],
        );

        expect(result.riskLevel, equals(AnemiaRiskLevel.low));
        expect(result.conditionType, equals(AnemiaConditionType.normal));
        expect(result.confidence, greaterThanOrEqualTo(0.80));
      },
    );

    test(
      'predictFromSymptoms classifies high risk when multiple severe symptoms selected',
      () async {
        final result = await service.predictFromSymptoms(
          selectedSymptomIndices: [
            0,
            1,
            2,
            3,
          ], // Fatigue, Dizziness, Weakness, Shortness of breath
        );

        expect(result.riskLevel, equals(AnemiaRiskLevel.high));
        expect(
          result.conditionType,
          equals(AnemiaConditionType.ironDeficiency),
        );
        expect(result.contributingFactors.isNotEmpty, isTrue);
      },
    );

    test(
      'predictFromSymptoms classifies moderate risk when 2 symptoms selected',
      () async {
        final result = await service.predictFromSymptoms(
          selectedSymptomIndices: [0, 4], // Fatigue, Cold hands
        );

        expect(result.riskLevel, equals(AnemiaRiskLevel.moderate));
        expect(result.confidence, greaterThanOrEqualTo(0.70));
      },
    );

    test(
      'predictComprehensive classifies normal healthy patient correctly',
      () async {
        final result = await service.predictComprehensive(
          hemoglobin: 14.5,
          rbc: 4.8,
          mcv: 88,
          ferritin: 90,
          b12: 450,
          gender: 'male',
        );

        expect(result.riskLevel, equals(AnemiaRiskLevel.low));
        expect(result.conditionType, equals(AnemiaConditionType.normal));
        expect(result.isCritical, isFalse);
      },
    );

    test(
      'predictComprehensive flags critical medical emergency when Hb < 7.0',
      () async {
        final result = await service.predictComprehensive(
          hemoglobin: 6.2,
          rbc: 2.5,
          mcv: 70,
          ferritin: 8,
          b12: 300,
          gender: 'female',
        );

        expect(result.isCritical, isTrue);
        expect(result.riskLevel, equals(AnemiaRiskLevel.high));
        expect(
          result.conditionType,
          equals(AnemiaConditionType.ironDeficiency),
        );
        expect(
          result.contributingFactors.any((f) => f.contains('7.0')),
          isTrue,
        );
      },
    );

    test(
      'predictComprehensive detects Thalassemia Trait suspicion with Mentzer Index < 13',
      () async {
        final result = await service.predictComprehensive(
          hemoglobin: 10.5,
          rbc: 5.8,
          mcv: 68, // Mentzer Index = 68 / 5.8 = 11.72 < 13
          ferritin: 45,
          gender: 'male',
        );

        expect(
          result.conditionType,
          equals(AnemiaConditionType.thalassemiaTrait),
        );
        expect(result.confidence, greaterThanOrEqualTo(0.90));
      },
    );

    test(
      'predictComprehensive detects B12 / Folate deficiency when MCV > 100 or B12 < 200',
      () async {
        final result = await service.predictComprehensive(
          hemoglobin: 9.2,
          rbc: 3.1,
          mcv: 110,
          b12: 140,
          gender: 'female',
        );

        expect(result.conditionType, equals(AnemiaConditionType.b12Deficiency));
        expect(result.riskLevel, equals(AnemiaRiskLevel.moderate));
      },
    );

    test(
      'predictComprehensive flags high risk when Hb is severely low (< 8.0)',
      () async {
        final result = await service.predictComprehensive(
          hemoglobin: 7.6,
          rbc: 2.9,
          mcv: 105,
          b12: 120,
          gender: 'female',
        );

        expect(result.conditionType, equals(AnemiaConditionType.b12Deficiency));
        expect(result.riskLevel, equals(AnemiaRiskLevel.high));
      },
    );

    test('dispose cleans up native handles cleanly', () {
      expect(() => service.dispose(), returnsNormally);
      expect(service.isReady, isFalse);
    });
  });
}
