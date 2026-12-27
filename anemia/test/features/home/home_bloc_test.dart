import 'dart:async';
import 'package:anemia/features/home/bloc/home_bloc.dart';
import 'package:anemia_core/anemia_core.dart';
import 'package:flutter_test/flutter_test.dart';

final class FakeHomeBloodRepository implements BloodRepository {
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

final class FakeHomeMedicineRepository implements MedicineRepository {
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
  }) async {
    medicines = medicines
        .map((m) => m.id == id ? m.copyWith(isTakenToday: isTaken) : m)
        .toList();
  }

  @override
  Future<void> updateMedicine({required MedicineEntity medicine}) async {}
}

final class FakeHomeSymptomRepository implements SymptomRepository {
  SymptomRecordEntity? todaySymptom;

  @override
  Future<void> initialize() async {}
  @override
  Future<SymptomRecordEntity?> getTodaySymptom({
    required String userId,
  }) async => todaySymptom;
  @override
  Future<void> logSymptom({
    required String userId,
    required String emoji,
    required String label,
  }) async {
    todaySymptom = SymptomRecordEntity(
      id: 'logged_1',
      userId: userId,
      date: DateTime.now(),
      emoji: emoji,
      label: label,
    );
  }
}

final class FakeHomeChallengeRepository implements ChallengeRepository {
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
  }) async {}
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

void main() {
  late FakeHomeBloodRepository bloodRepo;
  late FakeHomeMedicineRepository medicineRepo;
  late FakeHomeSymptomRepository symptomRepo;
  late FakeHomeChallengeRepository challengeRepo;
  late HomeBloc homeBloc;

  setUp(() {
    bloodRepo = FakeHomeBloodRepository();
    medicineRepo = FakeHomeMedicineRepository();
    symptomRepo = FakeHomeSymptomRepository();
    challengeRepo = FakeHomeChallengeRepository();
    homeBloc = HomeBloc(
      bloodRepository: bloodRepo,
      medicineRepository: medicineRepo,
      symptomRepository: symptomRepo,
      challengeRepository: challengeRepo,
    );
  });

  tearDown(() {
    homeBloc.close();
  });

  group('HomeBloc Optimistic UI', () {
    test(
      'optimistically updates todaySymptom with zero latency upon logging',
      () async {
        homeBloc.add(
          const HomeSymptomLogged(
            userId: 'user_1',
            emoji: '😴',
            label: 'إرهاق',
          ),
        );

        await expectLater(
          homeBloc.stream,
          emitsThrough(
            isA<HomeState>()
                .having((s) => s.todaySymptom?.emoji, 'emoji', '😴')
                .having((s) => s.todaySymptom?.label, 'label', 'إرهاق'),
          ),
        );
      },
    );

    test(
      'optimistically updates medicine checkbox state with zero latency upon toggle',
      () async {
        final todayWeekday = DateTime.now().weekday;
        final med = MedicineEntity(
          id: 'med_1',
          userId: 'user_1',
          name: 'Iron supplement',
          dose: '1 pill',
          time: '08:00',
          daysList: [todayWeekday],
          isTakenToday: false,
        );
        medicineRepo.medicines.add(med);

        homeBloc.add(const HomeDataRequested(userId: 'user_1'));
        await expectLater(
          homeBloc.stream,
          emitsThrough(
            isA<HomeState>().having(
              (s) => s.todayMedicines.first.isTakenToday,
              'initial isTakenToday',
              isFalse,
            ),
          ),
        );

        // Now toggle medicine optimistically
        homeBloc.add(
          const HomeMedicineToggled(
            medicineId: 'med_1',
            isTaken: true,
            userId: 'user_1',
          ),
        );

        await expectLater(
          homeBloc.stream,
          emitsThrough(
            isA<HomeState>().having(
              (s) => s.todayMedicines.first.isTakenToday,
              'optimistic isTakenToday',
              isTrue,
            ),
          ),
        );
      },
    );

    test(
      'loads and toggles daily challenge state optimistically',
      () async {
        const challenge = ChallengeEntity(
          id: 'c_1',
          title: 'Daily Vitamin C',
          description: 'Drink citrus juice with iron',
          targetValue: 1,
          currentValue: 0,
          isCompleted: false,
          type: ChallengeType.medicine,
          badgeIcon: '🍊',
        );
        challengeRepo.challenges.add(challenge);

        homeBloc.add(const HomeDataRequested(userId: 'user_1'));
        await expectLater(
          homeBloc.stream,
          emitsThrough(
            isA<HomeState>().having(
              (s) => s.dailyChallenge?.title,
              'dailyChallenge title',
              'Daily Vitamin C',
            ),
          ),
        );

        homeBloc.add(
          const HomeDailyChallengeToggled(
            challengeId: 'c_1',
            isCompleted: true,
            userId: 'user_1',
          ),
        );

        await expectLater(
          homeBloc.stream,
          emitsThrough(
            isA<HomeState>().having(
              (s) => s.dailyChallenge?.isCompleted,
              'optimistic challenge isCompleted',
              isTrue,
            ),
          ),
        );
      },
    );
  });
}
