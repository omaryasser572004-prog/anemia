import 'dart:async';
import 'package:anemia/features/blood/bloc/blood_bloc.dart';
import 'package:anemia_core/anemia_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:report_service/report_service.dart';

final class FakeReportService implements ReportService {
  @override
  Future<void> shareBloodReport({
    required UserEntity user,
    required List<BloodRecordEntity> records,
    PdfPageFormat format = PdfPageFormat.a4,
  }) async {}

  @override
  Future<void> previewComprehensiveDoctorReport({
    required UserEntity user,
    DateTime? aiScanDate,
    int? symptomsCount,
    String? riskLevel,
    List<String>? detectedSymptoms,
    DateTime? opticalScanDate,
    String? opticalScanTarget,
    String? opticalScanPallorGrade,
    double? opticalScanErythemaIndex,
    double? opticalScanRednessRatio,
    double? opticalScanConfidence,
    String? opticalScanHbRange,
    String? opticalScanGeminiAnalysis,
    BloodRecordEntity? latestBloodRecord,
    List<BloodRecordEntity>? allBloodRecords,
    List<MedicineEntity>? activeMedicines,
    PdfPageFormat format = PdfPageFormat.a4,
  }) async {}

  @override
  Future<void> shareComprehensiveDoctorReport({
    required UserEntity user,
    DateTime? aiScanDate,
    int? symptomsCount,
    String? riskLevel,
    List<String>? detectedSymptoms,
    DateTime? opticalScanDate,
    String? opticalScanTarget,
    String? opticalScanPallorGrade,
    double? opticalScanErythemaIndex,
    double? opticalScanRednessRatio,
    double? opticalScanConfidence,
    String? opticalScanHbRange,
    String? opticalScanGeminiAnalysis,
    BloodRecordEntity? latestBloodRecord,
    List<BloodRecordEntity>? allBloodRecords,
    List<MedicineEntity>? activeMedicines,
    PdfPageFormat format = PdfPageFormat.a4,
  }) async {}
}

final class FakeBloodRepo implements BloodRepository {
  List<BloodRecordEntity> records = [];
  final _controller = StreamController<void>.broadcast();

  @override
  Stream<void> get changes => _controller.stream;

  @override
  Future<void> initialize() async {}
  @override
  Future<void> addBloodRecord({required BloodRecordEntity record}) async =>
      records.add(record);
  @override
  Future<void> deleteBloodRecord({required String id}) async =>
      records.removeWhere((r) => r.id == id);
  @override
  Future<List<BloodRecordEntity>> getBloodRecords({
    required String userId,
  }) async => records;
  @override
  Future<List<BloodRecordEntity>> getLatestRecords({
    required String userId,
    int limit = 5,
  }) async => records.take(limit).toList();
  @override
  Future<void> updateBloodRecord({required BloodRecordEntity record}) async {}
}

void main() {
  late FakeBloodRepo repo;
  late FakeReportService reportService;
  late BloodBloc bloc;

  setUp(() {
    repo = FakeBloodRepo();
    reportService = FakeReportService();
    bloc = BloodBloc(bloodRepository: repo, reportService: reportService);
  });

  tearDown(() {
    bloc.close();
  });

  group('BloodBloc Optimistic UI', () {
    test(
      'optimistically removes deleted blood record immediately from list',
      () async {
        final rec1 = BloodRecordEntity(
          id: 'rec_1',
          userId: 'u1',
          date: DateTime.now(),
          hemoglobin: 11.5,
          rbc: 4.2,
          mcv: 82,
          ferritin: 25,
          b12: 280,
        );
        final rec2 = BloodRecordEntity(
          id: 'rec_2',
          userId: 'u1',
          date: DateTime.now(),
          hemoglobin: 12,
          rbc: 4.5,
          mcv: 85,
          ferritin: 30,
          b12: 300,
        );
        repo.records.addAll([rec1, rec2]);

        bloc.add(const BloodRecordsRequested(userId: 'u1'));
        await expectLater(
          bloc.stream,
          emitsThrough(
            isA<BloodState>().having((s) => s.records.length, 'length', 2),
          ),
        );

        bloc.add(const BloodRecordDeleted(recordId: 'rec_1', userId: 'u1'));
        await expectLater(
          bloc.stream,
          emitsThrough(
            isA<BloodState>()
                .having((s) => s.records.length, 'length after delete', 1)
                .having((s) => s.records.first.id, 'remaining record', 'rec_2'),
          ),
        );
      },
    );
  });
}
