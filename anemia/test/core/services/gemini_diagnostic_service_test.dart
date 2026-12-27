import 'package:anemia/core/services/gemini_diagnostic_service.dart';
import 'package:anemia_core/anemia_core.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('GeminiDiagnosticService Availability & Edge Cases', () {
    test('isAvailable is false when initialized with null or empty key', () {
      final serviceNull = GeminiDiagnosticService(apiKey: null);
      expect(serviceNull.isAvailable, isFalse);

      final serviceEmpty = GeminiDiagnosticService(apiKey: '');
      expect(serviceEmpty.isAvailable, isFalse);
    });

    test('isAvailable is true when initialized with non-empty API key', () {
      final service = GeminiDiagnosticService(apiKey: 'AIzaSyFakeTestKey12345');
      expect(service.isAvailable, isTrue);
    });

    test(
      'generateSymptomsInsight returns null immediately when service is not available',
      () async {
        final service = GeminiDiagnosticService(apiKey: '');
        final result = await service.generateSymptomsInsight(
          selectedSymptoms: ['الإرهاق والتعب', 'الدوخة والدوار'],
          riskLevel: AnemiaRiskLevel.moderate,
          confidence: 0.85,
          age: 28,
          gender: 'female',
        );

        expect(result, isNull);
      },
    );

    test(
      'generateLabBiomarkerInsight returns null immediately when service is not available',
      () async {
        final service = GeminiDiagnosticService(apiKey: '');
        final result = await service.generateLabBiomarkerInsight(
          hemoglobin: 10.2,
          rbc: 3.8,
          mcv: 74,
          ferritin: 9,
          conditionType: AnemiaConditionType.ironDeficiency,
          confidence: 0.95,
        );

        expect(result, isNull);
      },
    );

    test(
      'generateSymptomsInsight handles exceptions gracefully without rethrowing',
      () async {
        // With a dummy key, network / authentication will fail, but the service must catch and log safely
        final service = GeminiDiagnosticService(apiKey: 'invalid_dummy_key');
        expect(service.isAvailable, isTrue);

        final result = await service.generateSymptomsInsight(
          selectedSymptoms: ['الإرهاق'],
          riskLevel: AnemiaRiskLevel.high,
          confidence: 0.92,
          classProbabilities: {'Iron Deficiency': 0.92, 'Normal': 0.08},
          languageCode: 'en',
        );

        expect(result, isNull);
      },
    );

    test(
      'generateLabBiomarkerInsight handles exceptions gracefully without rethrowing',
      () async {
        final service = GeminiDiagnosticService(apiKey: 'invalid_dummy_key');
        expect(service.isAvailable, isTrue);

        final result = await service.generateLabBiomarkerInsight(
          hemoglobin: 6.8,
          mcv: 68,
          conditionType: AnemiaConditionType.ironDeficiency,
          confidence: 0.98,
          languageCode: 'ar',
        );

        expect(result, isNull);
      },
    );
  });
}
