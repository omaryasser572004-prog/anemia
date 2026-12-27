import 'package:flutter_test/flutter_test.dart';
import 'package:ml_kit_service/ml_kit_service.dart';

void main() {
  late MLKitService service;

  setUp(() {
    service = MLKitService();
  });

  group('MLKitService Text Extraction', () {
    test('extracts values from plain English text', () async {
      const text = '''
      COMPLETE BLOOD COUNT:
      Hemoglobin: 13.5 g/dL
      RBC: 4.8 million/uL
      MCV: 88.2 fL
      Ferritin: 45.0 ng/mL
      Vitamin B12: 350.0 pg/mL
      ''';

      final results = await service.extractBloodValuesFromText(text);

      expect(results['hemoglobin'], 13.5);
      expect(results['rbc'], 4.8);
      expect(results['mcv'], 88.2);
      expect(results['ferritin'], 45.0);
      expect(results['b12'], 350.0);
    });

    test(
      'extracts values correctly from numbered list without confusing list number',
      () async {
        const text = '''
      1. Hemoglobin: 12.8
      2. RBC: 4.5
      3. MCV: 85.0
      ''';

        final results = await service.extractBloodValuesFromText(text);

        expect(results['hemoglobin'], 12.8);
        expect(results['rbc'], 4.5);
        expect(results['mcv'], 85.0);
      },
    );

    test('extracts values with Arabic numbers and labels', () async {
      const text = '''
      هيموجلوبين: ١١.٥
      فيريتين: ٢٥.٠
      ''';

      final results = await service.extractBloodValuesFromText(text);

      expect(results['hemoglobin'], 11.5);
      expect(results['ferritin'], 25.0);
    });

    test('handles comma decimal separator', () async {
      const text = 'Hb: 14,2';

      final results = await service.extractBloodValuesFromText(text);

      expect(results['hemoglobin'], 14.2);
    });

    test('divides hemoglobin by 10 if reported in g/L (> 25)', () async {
      const text = 'Hemoglobin: 135';

      final results = await service.extractBloodValuesFromText(text);

      expect(results['hemoglobin'], 13.5);
    });

    test(
      'extracts values from real CBC table with Red cell count and x10^6 unit',
      () async {
        const text = '''
      Hemoglobin gm/dl 14.7 12.0 - 16.0
      Red cell count x10^6/cmm 4.83 3.5 - 5.5
      Haemtocrit(HCT)% 41.7 35 - 55
      MCV fl 86.0 80 - 100
      MCH pg 30.5 27 - 34
      MCHC gm/dl 35.5 32 - 37
      Platelets x10^3/cmm 214 150 - 450
      White cell count x10^3/cmm 4.40 4.0 - 10.0
      ''';

        final results = await service.extractBloodValuesFromText(text);

        expect(results['hemoglobin'], 14.7);
        expect(results['rbc'], 4.83);
        expect(results['mcv'], 86.0);
        expect(results['ferritin'], isNull);
        expect(results['b12'], isNull);
      },
    );

    test('extracts values when column-split by OCR', () async {
      const text = '''
      Hemoglobin gm/dl
      14.7
      Red cell count x10^6/cmm
      4.83
      MCV fl
      86.0
      ''';

      final results = await service.extractBloodValuesFromText(text);

      expect(results['hemoglobin'], 14.7);
      expect(results['rbc'], 4.83);
      expect(results['mcv'], 86.0);
    });

    test(
      'correctly ignores reference range when range appears before patient value',
      () async {
        const text = '''
      COMPLETE BLOOD COUNT:
      Hemoglobin (Ref: 12.0 - 16.0) 14.5 g/dL
      RBC 3.5 - 5.5 4.80
      MCV (80.0 - 100.0) 87.5
      ''';

        final results = await service.extractBloodValuesFromText(text);

        expect(results['hemoglobin'], 14.5);
        expect(results['rbc'], 4.80);
        expect(results['mcv'], 87.5);
      },
    );

    test(
      'extracts value correctly when flagged with asterisk and Low/High flags',
      () async {
        const text = '''
      * Hemoglobin 9.8 L (12.0-16.0)
      * MCV 68.4 Low [80-100]
      Serum Ferritin: 11.2 Low (30 - 200)
      ''';

        final results = await service.extractBloodValuesFromText(text);

        expect(results['hemoglobin'], 9.8);
        expect(results['mcv'], 68.4);
        expect(results['ferritin'], 11.2);
      },
    );

    test(
      'extracts values with Arabic terms, commas and reference ranges',
      () async {
        const text = '''
      خضاب الدم: 10,5 (المعدل الطبيعي: 12.0 - 16.0)
      مخزون الحديد: 14.2 (30.0 - 200.0)
      فيتامين ب 12: 320.0
      ''';

        final results = await service.extractBloodValuesFromText(text);

        expect(results['hemoglobin'], 10.5);
        expect(results['ferritin'], 14.2);
        expect(results['b12'], 320.0);
      },
    );

    test(
      'extracts all CBC values including HCT, RDW, MCH, and MCHC from lab picture format',
      () async {
        const text = '''
      ***COMPLETE BLOOD PICTURE***
      TEST RESULT REF.RANGE
      Hemoglobin gm/dl 14.7 12.0 - 16.0
      Red cell count x10^6/cmm 4.83 3.5 - 5.5
      Haemtocrit(HCT)% 41.7 35 - 55
      MCV fl 86.0 80 - 100
      MCH pg 30.5 27 - 34
      MCHC gm/dl 35.5 32 - 37
      Platelets x10^3/cmm 214 150 - 450
      White cell count x10^3/cmm 4.40 4.0 - 10.0
      RDW-CV % 11.7% 11 - 16
      ''';

        final results = await service.extractBloodValuesFromText(text);

        expect(results['hemoglobin'], 14.7);
        expect(results['rbc'], 4.83);
        expect(results['hct'], 41.7);
        expect(results['mcv'], 86.0);
        expect(results['mch'], 30.5);
        expect(results['mchc'], 35.5);
        expect(results['rdw'], 11.7);
        // Ensure non-anemia metrics are NOT parsed
        expect(results.containsKey('platelets'), isFalse);
        expect(results.containsKey('wbc'), isFalse);
      },
    );

    test('extracts report date from Arabic numerals in lab header', () {
      const text = '''
      د/ أحمد إسماعيل
      المعمل الحديث للتحاليل الطبية
      اسم المريض: م. / عمر ياسر
      التاريخ : ٢٠٢٦/٩/٣
      ***COMPLETE BLOOD PICTURE***
      Hemoglobin gm/dl 14.7
      ''';

      final date = service.extractReportDate(text);
      expect(date, isNotNull);
      expect(date!.year, 2026);
      expect(date.month, 9);
      expect(date.day, 3);
    });

    test(
      'extracts full report with date and metrics for user lab photo',
      () async {
        const text = '''
      المعمل الحديث
      اسم المريض : م / عمر ياسر
      التاريخ : ٢٠٢٦/٩/٣
      ***COMPLETE BLOOD PICTURE***
      TEST RESULT REF.RANGE
      Hemoglobin gm/dl 14.7 12.0 - 16.0
      Red cell count x10^6/cmm 4.83 3.5 - 5.5
      Haemtocrit(HCT)% 41.7 35 - 55
      MCV fl 86.0 80 - 100
      MCH pg 30.5 27 - 34
      MCHC gm/dl 35.5 32 - 37
      Platelets x10^3/cmm 214 150 - 450
      White cell count x10^3/cmm 4.40 4.0 - 10.0
      RDW-CV % 11.7% 11 - 16
      Differential white cell Count
      Neutrophils% 58.1% 50 - 70
      Lymphocytes% 34.8% 20 - 50
      Monocytes% 4.0% 2.0 - 10
      Eosinophil% 3.0% Up to 6.0
      Basophil% 0.1% Up to 2.0
      ''';

        final report = await service.extractFullReportFromText(text);

        expect(report.reportDate, DateTime(2026, 9, 3));
        expect(report.metrics['hemoglobin'], 14.7);
        expect(report.metrics['rbc'], 4.83);
        expect(report.metrics['hct'], 41.7);
        expect(report.metrics['mcv'], 86.0);
        expect(report.metrics['mch'], 30.5);
        expect(report.metrics['mchc'], 35.5);
        expect(report.metrics['rdw'], 11.7);
      },
    );

    test(
      'extracts report date with spaces around separators and trailing text',
      () {
        const text1 = 'التاريخ : ٢٠٢٦ / ٩ / ٣ م';
        final date1 = service.extractReportDate(text1);
        expect(date1, DateTime(2026, 9, 3));

        const text2 = 'Date: 03 / 09 / 2026';
        final date2 = service.extractReportDate(text2);
        expect(date2, DateTime(2026, 9, 3));

        const text3 = 'التاريخ :\n٢٠٢٦/٩/٣';
        final date3 = service.extractReportDate(text3);
        expect(date3, DateTime(2026, 9, 3));
      },
    );
  });
}
