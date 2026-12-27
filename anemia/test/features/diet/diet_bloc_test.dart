import 'dart:async';

import 'package:anemia/features/diet/bloc/diet_bloc.dart';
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

final class FakeDietRepository implements DietRepository {
  List<DietItemEntity> foods = const [
    DietItemEntity(
      id: '1',
      name: 'الكبدة',
      ironContent: '6.5 mg',
      category: 'لحوم',
      benefits: 'غنية بالحديد',
      icon: '🥩',
    ),
  ];
  String planToReturn = 'خطة غذائية تجريبية مخصصة للأنيميا';

  @override
  Future<void> initialize() async {}

  @override
  Future<List<DietItemEntity>> getIronRichFoods() async => foods;

  UserEntity? lastReceivedUser;

  @override
  Future<String> generateAiDietPlan({
    required List<BloodRecordEntity> records,
    UserEntity? user,
  }) async {
    lastReceivedUser = user;
    return planToReturn;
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

void main() {
  late FakeDietRepository dietRepo;
  late FakeBloodRepository bloodRepo;
  late InMemoryCacheRepository cacheRepo;
  late DietBloc bloc;

  setUp(() {
    dietRepo = FakeDietRepository();
    bloodRepo = FakeBloodRepository();
    cacheRepo = InMemoryCacheRepository();
    bloc = DietBloc(
      dietRepository: dietRepo,
      bloodRepository: bloodRepo,
      cacheRepository: cacheRepo,
    );
  });

  tearDown(() {
    bloc.close();
  });

  test('initial state has initial status and null aiPlan', () {
    expect(bloc.state.status, equals(DietStatus.initial));
    expect(bloc.state.aiPlan, isNull);
  });

  test(
    'DietFoodsRequested restores cached AI plan from CacheRepository',
    () async {
      await cacheRepo.put(
        'cached_diet_ai_plan_user1',
        'خطة غذائية محفوظة محلياً',
      );

      bloc.add(const DietFoodsRequested(userId: 'user1'));

      await expectLater(
        bloc.stream,
        emitsInOrder([
          const DietState(status: DietStatus.loading),
          predicate<DietState>(
            (s) =>
                s.status == DietStatus.success &&
                s.foods.isNotEmpty &&
                s.aiPlan == 'خطة غذائية محفوظة محلياً',
          ),
        ]),
      );
    },
  );

  test(
    'DietAiPlanRequested generates plan, caches it locally, and updates state',
    () async {
      bloc.add(const DietAiPlanRequested(userId: 'user1'));

      await expectLater(
        bloc.stream,
        emitsInOrder([
          const DietState(isGeneratingAi: true),
          predicate<DietState>(
            (s) =>
                !s.isGeneratingAi &&
                s.aiPlan == 'خطة غذائية تجريبية مخصصة للأنيميا',
          ),
        ]),
      );

      expect(
        await cacheRepo.get('cached_diet_ai_plan_user1'),
        equals('خطة غذائية تجريبية مخصصة للأنيميا'),
      );
      expect(
        await cacheRepo.get('last_diet_ai_plan'),
        equals('خطة غذائية تجريبية مخصصة للأنيميا'),
      );
    },
  );

  test(
    'DietAiPlanRequested forwards UserEntity data (gender, age, metrics) to DietRepository',
    () async {
      const testUser = UserEntity(
        id: 'user_female_1',
        email: 'user@example.com',
        gender: 'أنثى',
        age: 28,
        weight: 62,
        height: 165,
      );

      bloc.add(
        const DietAiPlanRequested(userId: 'user_female_1', user: testUser),
      );

      await expectLater(
        bloc.stream,
        emitsInOrder([
          const DietState(isGeneratingAi: true),
          predicate<DietState>((s) => !s.isGeneratingAi),
        ]),
      );

      expect(dietRepo.lastReceivedUser, isNotNull);
      expect(dietRepo.lastReceivedUser?.gender, equals('أنثى'));
      expect(dietRepo.lastReceivedUser?.age, equals(28));
      expect(dietRepo.lastReceivedUser?.weight, equals(62));
      expect(dietRepo.lastReceivedUser?.height, equals(165));
    },
  );
}
