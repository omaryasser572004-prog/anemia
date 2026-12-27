import 'package:anemia/core/blocs/blocs.dart';
import 'package:anemia_core/anemia_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_notification_service/local_notification_service.dart';

final class MockMedicineRepository implements MedicineRepository {
  List<MedicineEntity> medicines = [];

  @override
  Future<void> initialize() async {}

  @override
  Future<List<MedicineEntity>> getMedicines({required String userId}) async =>
      List.from(medicines);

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

final class MockNotificationService implements LocalNotificationService {
  int scheduledCount = 0;
  int cancelledCount = 0;
  int syncedCount = 0;

  @override
  String snoozeTitle = 'Snoozed reminder';

  @override
  String snoozeBody = 'Time for your medication';

  @override
  String snoozeActionTitle = 'Snooze';

  @override
  Future<void> init({
    String? snoozeTitle,
    String? snoozeBody,
    String? snoozeActionTitle,
  }) async {}

  @override
  Future<bool> requestPermissions() async => true;

  @override
  Future<void> scheduleMedicineReminder({
    required int id,
    required String title,
    required String body,
    required int hour,
    required int minute,
    required List<int> days,
    String? snoozeActionTitle,
  }) async {
    scheduledCount++;
  }

  @override
  Future<void> cancelMedicineReminder(int id, List<int> days) async {
    cancelledCount++;
  }

  @override
  Future<void> cancelAllNotifications() async {}

  @override
  Future<void> syncMedicineReminders(List<MedicineEntity> medicines) async {
    syncedCount += medicines.length;
  }
}

void main() {
  group('AppMedicinesCubit Global State & Optimistic Reminders', () {
    late MockMedicineRepository repository;
    late MockNotificationService notificationService;
    late AppMedicinesCubit cubit;

    final initialMedicine = MedicineEntity(
      id: 'med_1',
      userId: 'user_1',
      name: 'Iron Tablets',
      dose: '1 tablet',
      time: '08:00',
      daysList: [DateTime.now().weekday],
      isTakenToday: false,
    );

    setUp(() {
      repository = MockMedicineRepository()..medicines = [initialMedicine];
      notificationService = MockNotificationService();
      cubit = AppMedicinesCubit(
        medicineRepository: repository,
        notificationService: notificationService,
      );
    });

    tearDown(() async {
      await cubit.close();
    });

    test(
      'loadMedicines loads medicines and synchronizes reminders on device',
      () async {
        await cubit.loadMedicines(userId: 'user_1');

        expect(cubit.state.status, AppMedicinesStatus.success);
        expect(cubit.state.medicines.length, 1);
        expect(cubit.state.todayMedicines.length, 1);
        expect(notificationService.syncedCount, 1);
      },
    );

    test(
      'toggleMedicineTaken optimistically updates in-memory state with zero latency',
      () async {
        await cubit.loadMedicines(userId: 'user_1');

        final toggleFuture = cubit.toggleMedicineTaken(
          medicineId: 'med_1',
          isTaken: true,
          userId: 'user_1',
        );

        // Immediate 0ms in-memory update
        expect(cubit.state.medicines.first.isTakenToday, isTrue);
        expect(cubit.state.todayMedicines.first.isTakenToday, isTrue);

        await toggleFuture;
        expect(repository.medicines.first.isTakenToday, isTrue);
      },
    );

    test(
      'addMedicine optimistically adds medicine and schedules reminder',
      () async {
        const newMed = MedicineEntity(
          id: 'med_2',
          userId: 'user_1',
          name: 'Vitamin C',
          dose: '500mg',
          time: '12:00',
          daysList: [1, 2, 3, 4, 5, 6, 7],
        );

        final addFuture = cubit.addMedicine(
          medicine: newMed,
          hour: 12,
          minute: 0,
          days: [1, 2, 3, 4, 5, 6, 7],
        );

        // Immediately present in state
        expect(cubit.state.medicines.any((m) => m.id == 'med_2'), isTrue);

        await addFuture;
        expect(repository.medicines.length, 2);
        expect(notificationService.scheduledCount, 1);
      },
    );

    test(
      'deleteMedicine optimistically removes medicine and cancels reminder',
      () async {
        await cubit.loadMedicines(userId: 'user_1');

        final deleteFuture = cubit.deleteMedicine(
          id: 'med_1',
          userId: 'user_1',
        );

        // Immediately disappears from state
        expect(cubit.state.medicines.isEmpty, isTrue);

        await deleteFuture;
        expect(repository.medicines.isEmpty, isTrue);
        expect(notificationService.cancelledCount, 1);
      },
    );

    test(
      'toggleMedicineTaken sets lastTakenAt and increments streak',
      () async {
        await cubit.loadMedicines(userId: 'user_1');
        await cubit.toggleMedicineTaken(
          medicineId: 'med_1',
          isTaken: true,
          userId: 'user_1',
        );

        final med = cubit.state.medicines.first;
        expect(med.isTakenToday, isTrue);
        expect(med.streakDays, 1);
        expect(med.lastTakenAt, isNotNull);

        // Untoggle
        await cubit.toggleMedicineTaken(
          medicineId: 'med_1',
          isTaken: false,
          userId: 'user_1',
        );
        final untoggledMed = cubit.state.medicines.first;
        expect(untoggledMed.isTakenToday, isFalse);
        expect(untoggledMed.streakDays, 0);
        expect(untoggledMed.lastTakenAt, isNull);
      },
    );

    test(
      'loadMedicines normalizes isTakenToday to false if lastTakenAt was yesterday',
      () async {
        final yesterday = DateTime.now().subtract(const Duration(days: 1));
        final yesterdayMedicine = MedicineEntity(
          id: 'med_yesterday',
          userId: 'user_1',
          name: 'Iron',
          dose: '1 tab',
          time: '08:00',
          daysList: const [1, 2, 3, 4, 5, 6, 7],
          isTakenToday: true, // was stored as true yesterday in database
          streakDays: 3,
          lastTakenAt: yesterday,
        );

        repository.medicines = [yesterdayMedicine];
        await cubit.loadMedicines(userId: 'user_1');

        // Normalized to false because lastTakenAt was yesterday
        expect(cubit.state.medicines.first.isTakenToday, isFalse);
        expect(cubit.state.medicines.first.streakDays, 3);
      },
    );
  });
}
