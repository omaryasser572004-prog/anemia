import 'dart:async';
import 'package:anemia/features/scan/pages/scan_history_page/bloc/bloc.dart';
import 'package:anemia_core/anemia_core.dart';
import 'package:flutter_test/flutter_test.dart';

final class InMemoryCacheRepository implements CacheRepository {
  final Map<String, String> _data = {};

  @override
  Future<void> clear() async => _data.clear();

  @override
  Future<void> clearUserData() async => _data.clear();

  @override
  Future<bool> containsKey(String key) async => _data.containsKey(key);

  @override
  Future<String?> get(String key) async => _data[key];

  @override
  Future<Map<String, String>> getAll() async => Map.from(_data);

  @override
  Future<List<String>> getAllKeys() async => _data.keys.toList();

  @override
  Future<void> initialize() async {}

  @override
  Future<void> put(String key, String value) async => _data[key] = value;

  @override
  Future<void> putAll(Map<String, String> data) async => _data.addAll(data);

  @override
  Future<void> remove(String key) async => _data.remove(key);

  @override
  Future<void> removeAll(List<String> keys) async {
    for (final k in keys) {
      _data.remove(k);
    }
  }
}

final class FakeBloodRepository implements BloodRepository {
  List<BloodRecordEntity> records = [];
  final _controller = StreamController<void>.broadcast();

  @override
  Stream<void> get changes => _controller.stream;

  @override
  Future<void> initialize() async {}

  @override
  Future<void> addBloodRecord({required BloodRecordEntity record}) async {
    records.add(record);
  }

  @override
  Future<void> deleteBloodRecord({required String id}) async {
    records.removeWhere((r) => r.id == id);
  }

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

final class FakeMedicineRepository implements MedicineRepository {
  List<MedicineEntity> medicines = [];

  @override
  Future<void> initialize() async {}

  @override
  Future<void> addMedicine({required MedicineEntity medicine}) async {
    medicines.add(medicine);
  }

  @override
  Future<void> deleteMedicine({
    required String id,
    required String userId,
  }) async {
    medicines.removeWhere((m) => m.id == id);
  }

  @override
  Future<List<MedicineEntity>> getMedicines({required String userId}) async =>
      medicines;

  @override
  Future<void> toggleMedicineTaken({
    required String id,
    required bool isTaken,
  }) async {}

  @override
  Future<void> updateMedicine({required MedicineEntity medicine}) async {}
}

void main() {
  late InMemoryCacheRepository cacheRepo;
  late FakeBloodRepository bloodRepo;
  late FakeMedicineRepository medicineRepo;
  late ScanHistoryBloc bloc;

  setUp(() {
    cacheRepo = InMemoryCacheRepository();
    bloodRepo = FakeBloodRepository();
    medicineRepo = FakeMedicineRepository();
    bloc = ScanHistoryBloc(
      cacheRepository: cacheRepo,
      bloodRepository: bloodRepo,
      medicineRepository: medicineRepo,
    );
  });

  tearDown(() {
    bloc.close();
  });

  group('ScanHistoryBloc Dynamic Cases', () {
    test(
      'Case 1: Initial state has no scans, no blood records, and no medicines',
      () async {
        bloc.add(const ScanHistoryStarted(userId: 'user_123'));
        await expectLater(
          bloc.stream,
          emitsInOrder([
            isA<ScanHistoryState>().having(
              (s) => s.status,
              'status',
              ScanHistoryStatus.loading,
            ),
            isA<ScanHistoryState>()
                .having((s) => s.status, 'status', ScanHistoryStatus.loaded)
                .having((s) => s.hasAiScan, 'hasAiScan', isFalse)
                .having((s) => s.hasBloodRecord, 'hasBloodRecord', isFalse)
                .having(
                  (s) => s.hasActiveMedicines,
                  'hasActiveMedicines',
                  isFalse,
                )
                .having(
                  (s) => s.isStage1Completed,
                  'isStage1Completed',
                  isFalse,
                )
                .having(
                  (s) => s.isStage2Completed,
                  'isStage2Completed',
                  isFalse,
                )
                .having(
                  (s) => s.isStage3Completed,
                  'isStage3Completed',
                  isFalse,
                )
                .having((s) => s.currentStage, 'currentStage', 1)
                .having(
                  (s) => s.completedStagesCount,
                  'completedStagesCount',
                  0,
                ),
          ]),
        );
      },
    );

    test(
      'Case 2: Saving AI scan completes Stage 1 and advances to Stage 2',
      () async {
        bloc.add(
          const ScanHistoryAiScanSaved(
            symptomsCount: 3,
            riskLevel: 'moderate',
            selectedSymptoms: [0, 1, 2],
            userId: 'user_123',
          ),
        );

        await expectLater(
          bloc.stream,
          emitsThrough(
            isA<ScanHistoryState>()
                .having((s) => s.status, 'status', ScanHistoryStatus.loaded)
                .having((s) => s.hasAiScan, 'hasAiScan', isTrue)
                .having((s) => s.aiScan?.symptomsCount, 'symptomsCount', 3)
                .having((s) => s.aiScan?.riskLevel, 'riskLevel', 'moderate')
                .having((s) => s.isStage1Completed, 'isStage1Completed', isTrue)
                .having(
                  (s) => s.isStage2Completed,
                  'isStage2Completed',
                  isFalse,
                )
                .having((s) => s.currentStage, 'currentStage', 2)
                .having(
                  (s) => s.completedStagesCount,
                  'completedStagesCount',
                  1,
                ),
          ),
        );

        // Verify persistence in CacheRepository
        final savedCount = await cacheRepo.get('last_ai_scan_symptoms_count');
        expect(savedCount, '3');
        final savedRisk = await cacheRepo.get('last_ai_scan_risk_level');
        expect(savedRisk, 'moderate');
      },
    );

    test('Case 3: When blood record is present, Stage 2 is verified', () async {
      await cacheRepo.put(
        'last_ai_scan_date',
        DateTime.now().toIso8601String(),
      );
      await cacheRepo.put('last_ai_scan_symptoms_count', '2');
      await cacheRepo.put('last_ai_scan_risk_level', 'moderate');

      bloodRepo.records.add(
        BloodRecordEntity(
          id: 'rec_1',
          userId: 'user_123',
          date: DateTime.now(),
          hemoglobin: 11.2,
          rbc: 4.2,
          mcv: 82,
          ferritin: 25,
          b12: 280,
        ),
      );

      bloc.add(const ScanHistoryStarted(userId: 'user_123'));

      await expectLater(
        bloc.stream,
        emitsThrough(
          isA<ScanHistoryState>()
              .having((s) => s.status, 'status', ScanHistoryStatus.loaded)
              .having((s) => s.isStage1Completed, 'isStage1Completed', isTrue)
              .having((s) => s.isStage2Completed, 'isStage2Completed', isTrue)
              .having((s) => s.latestBloodRecord?.hemoglobin, 'hb', 11.2)
              .having((s) => s.isStage3Completed, 'isStage3Completed', isFalse)
              .having((s) => s.currentStage, 'currentStage', 3)
              .having((s) => s.completedStagesCount, 'completedStagesCount', 2),
        ),
      );
    });

    test(
      'Case 4: When medicines are present, Stage 3 is active and all stages are complete',
      () async {
        await cacheRepo.put(
          'last_ai_scan_date',
          DateTime.now().toIso8601String(),
        );
        await cacheRepo.put('last_ai_scan_symptoms_count', '4');
        await cacheRepo.put('last_ai_scan_risk_level', 'high');

        bloodRepo.records.add(
          BloodRecordEntity(
            id: 'rec_1',
            userId: 'user_123',
            date: DateTime.now(),
            hemoglobin: 9.8,
            rbc: 3.8,
            mcv: 78,
            ferritin: 12,
            b12: 210,
          ),
        );

        medicineRepo.medicines.add(
          const MedicineEntity(
            id: 'med_1',
            userId: 'user_123',
            name: 'Ferrous Sulfate',
            dose: '200mg',
            time: '08:00',
            daysList: [1, 2, 3, 4, 5, 6, 7],
          ),
        );

        bloc.add(const ScanHistoryStarted(userId: 'user_123'));

        await expectLater(
          bloc.stream,
          emitsThrough(
            isA<ScanHistoryState>()
                .having((s) => s.status, 'status', ScanHistoryStatus.loaded)
                .having((s) => s.isStage1Completed, 'isStage1Completed', isTrue)
                .having((s) => s.isStage2Completed, 'isStage2Completed', isTrue)
                .having((s) => s.isStage3Completed, 'isStage3Completed', isTrue)
                .having((s) => s.activeMedicinesCount, 'activeMeds', 1)
                .having(
                  (s) => s.completedStagesCount,
                  'completedStagesCount',
                  3,
                ),
          ),
        );
      },
    );

    test(
      'Case 5: When AI scan is present and report is shared with doctor, Stage 2 is completed via report sharing',
      () async {
        await cacheRepo.put(
          'last_ai_scan_date',
          DateTime.now().toIso8601String(),
        );
        await cacheRepo.put('last_ai_scan_symptoms_count', '3');
        await cacheRepo.put('last_ai_scan_risk_level', 'moderate');

        bloc.add(const ScanHistoryStarted(userId: 'user_123'));
        await bloc.stream.firstWhere(
          (s) => s.status == ScanHistoryStatus.loaded,
        );

        expect(bloc.state.isStage1Completed, isTrue);
        expect(bloc.state.isStage2Completed, isFalse);
        expect(bloc.state.isReportShared, isFalse);
        expect(bloc.state.currentStage, 2);

        bloc.add(const ScanHistoryReportShared(userId: 'user_123'));

        await expectLater(
          bloc.stream,
          emitsThrough(
            isA<ScanHistoryState>()
                .having((s) => s.isReportShared, 'isReportShared', isTrue)
                .having(
                  (s) => s.lastReportSharedDate,
                  'lastReportSharedDate',
                  isNotNull,
                )
                .having((s) => s.isStage2Completed, 'isStage2Completed', isTrue)
                .having((s) => s.currentStage, 'currentStage', 3),
          ),
        );

        final savedSharedDate = await cacheRepo.get(
          'last_doctor_report_shared_date',
        );
        expect(savedSharedDate, isNotNull);
      },
    );

    test(
      'Case 6: ScanHistoryAiScanSaved emits loaded state without flashing loading',
      () async {
        bloc.add(
          const ScanHistoryAiScanSaved(
            symptomsCount: 2,
            riskLevel: 'moderate',
            selectedSymptoms: [0, 1],
            userId: 'user_123',
          ),
        );

        final states = <ScanHistoryState>[];
        final sub = bloc.stream.listen(states.add);

        await Future<void>.delayed(const Duration(milliseconds: 50));
        await sub.cancel();

        expect(states, hasLength(1));
        expect(states.first.status, ScanHistoryStatus.loaded);
        expect(states.first.hasAiScan, isTrue);
        expect(states.first.aiScan?.symptomsCount, 2);
      },
    );

    test('Case 7: Medicines are stored in activeMedicines in state', () async {
      medicineRepo.medicines.add(
        const MedicineEntity(
          id: 'med_1',
          userId: 'user_123',
          name: 'Ferrous Sulfate',
          dose: '200mg',
          time: '08:00',
          daysList: [1, 2, 3],
        ),
      );

      bloc.add(const ScanHistoryStarted(userId: 'user_123'));

      await expectLater(
        bloc.stream,
        emitsThrough(
          isA<ScanHistoryState>()
              .having((s) => s.status, 'status', ScanHistoryStatus.loaded)
              .having(
                (s) => s.activeMedicines.length,
                'activeMedicines.length',
                1,
              )
              .having(
                (s) => s.activeMedicines.first.name,
                'med name',
                'Ferrous Sulfate',
              )
              .having(
                (s) => s.hasActiveMedicines,
                'hasActiveMedicines',
                isTrue,
              ),
        ),
      );
    });

    test('Case 8: Optical scan data is loaded and completes Stage 1', () async {
      await cacheRepo.put('last_optical_scan_target', 'eyeConjunctiva');
      await cacheRepo.put('last_optical_scan_pallor_grade', 'mildPallor');
      await cacheRepo.put(
        'last_ai_scan_date',
        DateTime(2026, 4, 10).toIso8601String(),
      );

      bloc.add(const ScanHistoryStarted(userId: 'user_123'));

      await expectLater(
        bloc.stream,
        emitsThrough(
          isA<ScanHistoryState>()
              .having((s) => s.status, 'status', ScanHistoryStatus.loaded)
              .having((s) => s.hasAiScan, 'hasAiScan', isTrue)
              .having((s) => s.opticalScan?.target, 'target', 'eyeConjunctiva')
              .having(
                (s) => s.opticalScan?.pallorGrade,
                'pallorGrade',
                'mildPallor',
              )
              .having((s) => s.isStage1Completed, 'isStage1Completed', isTrue),
        ),
      );
    });

    test(
      'Case 9: All blood records are loaded and sorted descending',
      () async {
        bloodRepo.records = [
          BloodRecordEntity(
            id: 'rec_1',
            userId: 'user_123',
            hemoglobin: 10.5,
            rbc: 4.1,
            mcv: 82,
            ferritin: 25,
            b12: 250,
            date: DateTime(2026, 3, 1),
          ),
          BloodRecordEntity(
            id: 'rec_2',
            userId: 'user_123',
            hemoglobin: 12,
            rbc: 4.5,
            mcv: 86,
            ferritin: 45,
            b12: 320,
            date: DateTime(2026, 3, 15),
          ),
        ];

        bloc.add(const ScanHistoryStarted(userId: 'user_123'));

        await expectLater(
          bloc.stream,
          emitsThrough(
            isA<ScanHistoryState>()
                .having((s) => s.status, 'status', ScanHistoryStatus.loaded)
                .having((s) => s.allBloodRecords.length, 'allBloodRecords', 2)
                .having(
                  (s) => s.allBloodRecords.first.id,
                  'newest first',
                  'rec_2',
                )
                .having(
                  (s) => s.latestBloodRecord?.hemoglobin,
                  'latest Hb',
                  12.0,
                ),
          ),
        );
      },
    );
  });
}
