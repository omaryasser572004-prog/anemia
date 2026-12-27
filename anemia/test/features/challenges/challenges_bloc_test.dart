import 'package:anemia/features/challenges/bloc/challenges_bloc.dart';
import 'package:anemia_core/anemia_core.dart';
import 'package:flutter_test/flutter_test.dart';

final class FakeChallengeRepo implements ChallengeRepository {
  List<ChallengeEntity> challenges = [];

  @override
  Future<void> initialize() async {}

  @override
  Future<List<ChallengeEntity>> getChallenges({required String userId}) async =>
      challenges;

  @override
  Future<void> updateProgress({
    required String userId,
    required ChallengeType type,
    required double increment,
  }) async {
    challenges = challenges.map((c) {
      if (c.type == type) {
        final newVal = c.currentValue + increment;
        return c.copyWith(
          currentValue: newVal,
          isCompleted: newVal >= c.targetValue,
        );
      }
      return c;
    }).toList();
  }

  @override
  Future<void> setProgress({
    required String userId,
    required ChallengeType type,
    required double value,
  }) async {
    challenges = challenges.map((c) {
      if (c.type == type) {
        return c.copyWith(
          currentValue: value,
          isCompleted: value >= c.targetValue,
        );
      }
      return c;
    }).toList();
  }
}

final class FakeBloodRepo implements BloodRepository {
  List<BloodRecordEntity> records = [];

  @override
  Stream<void> get changes => const Stream.empty();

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

final class FakeMedicineRepo implements MedicineRepository {
  List<MedicineEntity> medicines = [];

  @override
  Future<void> initialize() async {}

  @override
  Future<void> addMedicine({required MedicineEntity medicine}) async =>
      medicines.add(medicine);

  @override
  Future<void> deleteMedicine({
    required String id,
    required String userId,
  }) async => medicines.removeWhere((m) => m.id == id);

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
  late FakeChallengeRepo challengeRepo;
  late FakeBloodRepo bloodRepo;
  late FakeMedicineRepo medicineRepo;
  late ChallengesBloc bloc;

  setUp(() {
    challengeRepo = FakeChallengeRepo();
    bloodRepo = FakeBloodRepo();
    medicineRepo = FakeMedicineRepo();

    challengeRepo.challenges = [
      const ChallengeEntity(
        id: 'ch_blood',
        title: 'Blood Tracker',
        description: 'Record 3 blood tests',
        targetValue: 3,
        currentValue: 0,
        isCompleted: false,
        type: ChallengeType.bloodTest,
        badgeIcon: '🩸',
      ),
      const ChallengeEntity(
        id: 'ch_med',
        title: 'Medicine Champion',
        description: 'Take medicine 7 days',
        targetValue: 7,
        currentValue: 0,
        isCompleted: false,
        type: ChallengeType.medicine,
        badgeIcon: '💊',
      ),
      const ChallengeEntity(
        id: 'ch_hb',
        title: 'Hb Improver',
        description: 'Improve Hb by 1.0',
        targetValue: 1,
        currentValue: 0,
        isCompleted: false,
        type: ChallengeType.hbImprovement,
        badgeIcon: '📈',
      ),
    ];

    bloc = ChallengesBloc(
      challengeRepository: challengeRepo,
      bloodRepository: bloodRepo,
      medicineRepository: medicineRepo,
    );
  });

  tearDown(() {
    bloc.close();
  });

  test(
    'synchronizes challenges based on real blood records and medicine streak',
    () async {
      bloodRepo.records = [
        BloodRecordEntity(
          id: 'b1',
          userId: 'u1',
          hemoglobin: 11,
          rbc: 4.2,
          mcv: 84,
          ferritin: 30,
          b12: 250,
          date: DateTime(2026, 1, 1),
        ),
        BloodRecordEntity(
          id: 'b2',
          userId: 'u1',
          hemoglobin: 12.5,
          rbc: 4.8,
          mcv: 88,
          ferritin: 45,
          b12: 310,
          date: DateTime(2026, 2, 1),
        ),
      ];

      medicineRepo.medicines = const [
        MedicineEntity(
          id: 'm1',
          userId: 'u1',
          name: 'Feroglobin',
          dose: '1 pill',
          time: '08:00',
          daysList: [1, 2, 3, 4, 5, 6, 7],
          streakDays: 4,
        ),
        MedicineEntity(
          id: 'm2',
          userId: 'u1',
          name: 'Vitamin C',
          dose: '1 pill',
          time: '12:00',
          daysList: [1, 2, 3, 4, 5, 6, 7],
          streakDays: 2,
        ),
      ];

      bloc.add(const ChallengesRequested(userId: 'u1'));

      await expectLater(
        bloc.stream,
        emitsInOrder([
          const ChallengesState(status: ChallengesStatus.loading),
          predicate<ChallengesState>((state) {
            if (state.status != ChallengesStatus.success) return false;
            final bloodCh = state.challenges.firstWhere(
              (c) => c.type == ChallengeType.bloodTest,
            );
            final medCh = state.challenges.firstWhere(
              (c) => c.type == ChallengeType.medicine,
            );
            final hbCh = state.challenges.firstWhere(
              (c) => c.type == ChallengeType.hbImprovement,
            );

            return bloodCh.currentValue == 2.0 &&
                !bloodCh.isCompleted &&
                medCh.currentValue == 4.0 &&
                !medCh.isCompleted &&
                hbCh.currentValue == 1.5 &&
                hbCh.isCompleted;
          }),
        ]),
      );
    },
  );
}
