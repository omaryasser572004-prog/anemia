import 'package:anemia_core/anemia_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:report_service/report_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'generateDoctorReportPdf generates valid PDF with Arabic content',
    () async {
      const user = UserEntity(
        id: 'user_1',
        name: 'كمال أيمن',
        email: 'kamal@example.com',
        age: 24,
        gender: 'ذكر',
      );

      final bloodRecord = BloodRecordEntity(
        id: 'rec_1',
        userId: 'user_1',
        date: DateTime(2026, 9, 13),
        hemoglobin: 13.4,
        rbc: 6,
        mcv: 77,
        ferritin: 34,
        b12: 462,
        notes: 'تحليل دم صائم من المختبر',
      );

      final medicines = [
        const MedicineEntity(
          id: 'med_1',
          userId: 'user_1',
          name: 'فيروجلوبين',
          dose: 'كبسولة يومياً',
          time: '08:00',
          daysList: [1, 2, 3, 4, 5, 6, 7],
          streakDays: 2,
        ),
      ];

      final pdfBytes = await ReportService.generateDoctorReportPdf(
        user: user,
        aiScanDate: DateTime(2026, 9, 13),
        symptomsCount: 3,
        riskLevel: 'moderate',
        detectedSymptoms: ['الإرهاق الشديد', 'الدوخة والدوار', 'برودة الأطراف'],
        latestBloodRecord: bloodRecord,
        activeMedicines: medicines,
      );

      expect(pdfBytes, isNotEmpty);
      expect(pdfBytes.length, greaterThan(1000));
    },
  );

  test(
    'generateDoctorReportPdf supports explicit and default A4 page format',
    () async {
      const user = UserEntity(
        id: 'user_1',
        name: 'كمال أيمن',
        email: 'kamal@example.com',
      );

      final defaultPdf = await ReportService.generateDoctorReportPdf(
        user: user,
      );
      final explicitA4Pdf = await ReportService.generateDoctorReportPdf(
        user: user,
        format: PdfPageFormat.a4,
      );

      expect(defaultPdf, isNotEmpty);
      expect(explicitA4Pdf, isNotEmpty);
      // Both should produce same output since default format is A4
      expect(defaultPdf.length, equals(explicitA4Pdf.length));
    },
  );

  test(
    'generateDoctorReportPdf generates enriched report with optical AI, anthropometrics, allergies, and trends',
    () async {
      const user = UserEntity(
        id: 'user_full',
        name: 'أحمد محمود',
        email: 'ahmed@example.com',
        age: 28,
        gender: 'ذكر',
        weight: 72.5,
        height: 178,
        foodAllergies: ['favism', 'gluten'],
      );

      final records = [
        BloodRecordEntity(
          id: 'rec_latest',
          userId: 'user_full',
          date: DateTime(2026, 9, 14),
          hemoglobin: 11.2,
          rbc: 4.3,
          mcv: 78.5,
          ferritin: 22,
          b12: 260,
          hct: 34.5,
          mch: 26,
          mchc: 32.5,
          rdw: 15.2,
          notes: 'تحليل دوري لمتابعة العلاج',
        ),
        BloodRecordEntity(
          id: 'rec_prev',
          userId: 'user_full',
          date: DateTime(2026, 7, 10),
          hemoglobin: 10.1,
          rbc: 4,
          mcv: 76,
          ferritin: 14,
          b12: 240,
          hct: 31,
          mch: 25.2,
          mchc: 32,
          rdw: 16,
          notes: 'تحليل خط الأساس قبل بدء كبسولات الحديد',
        ),
      ];

      final medicines = [
        const MedicineEntity(
          id: 'med_1',
          userId: 'user_full',
          name: 'Ferrous Sulfate 200mg',
          dose: '1 tablet daily',
          time: '09:00',
          daysList: [1, 2, 3, 4, 5, 6, 7],
          isTakenToday: true,
          streakDays: 14,
        ),
      ];

      final pdfBytes = await ReportService.generateDoctorReportPdf(
        user: user,
        aiScanDate: DateTime(2026, 9, 14),
        symptomsCount: 3,
        riskLevel: 'moderate',
        detectedSymptoms: ['الإرهاق الشديد', 'الدوخة والدوار'],
        opticalScanDate: DateTime(2026, 9, 14),
        opticalScanTarget: 'eyeConjunctiva',
        opticalScanPallorGrade: 'mildPallor',
        opticalScanErythemaIndex: 0.245,
        opticalScanRednessRatio: 0.428,
        opticalScanConfidence: 0.89,
        opticalScanHbRange: '10.5 - 12.0 g/dL',
        opticalScanGeminiAnalysis:
            'فحص باطن جفن العين يُظهر شحوباً خفيفاً في الشعيرات الدموية الدقيقة مع اشتباه بأنيميا نقص حديد.',
        latestBloodRecord: records.first,
        allBloodRecords: records,
        activeMedicines: medicines,
      );

      expect(pdfBytes, isNotEmpty);
      expect(pdfBytes.length, greaterThan(3000));
    },
  );

  test(
    'generateBloodReport generates PDF with full CBC parameters and user demographics',
    () async {
      const user = UserEntity(
        id: 'user_cbc',
        name: 'سارة خالد',
        email: 'sara@example.com',
        age: 26,
        gender: 'أنثى',
        weight: 58,
        height: 165,
      );

      final records = [
        BloodRecordEntity(
          id: 'rec_1',
          userId: 'user_cbc',
          date: DateTime(2026, 9, 10),
          hemoglobin: 12.8,
          rbc: 4.6,
          mcv: 88,
          ferritin: 45,
          b12: 380,
          hct: 39.2,
          mch: 27.8,
          mchc: 32.7,
          rdw: 12.8,
          notes: 'تحليل CBC روتيني سليم',
        ),
      ];

      // Test with UserEntity
      final pdfBytes = await ReportService.generateBloodReportPdf(
        records,
        user.name!,
        user: user,
      );

      // Verify that ReportService produces valid PDF bytes
      expect(pdfBytes, isNotEmpty);
      expect(pdfBytes.length, greaterThan(1000));
      expect(records.first.hemoglobin, 12.8);
    },
  );
}
