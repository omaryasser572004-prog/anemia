import 'package:anemia_core/anemia_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_notification_service/local_notification_service.dart';

import 'app_medicines_state.dart';

export 'app_medicines_state.dart';

final class AppMedicinesCubit extends Cubit<AppMedicinesState> {
  final MedicineRepository _medicineRepository;
  final LocalNotificationService _notificationService;

  AppMedicinesCubit({
    required MedicineRepository medicineRepository,
    LocalNotificationService? notificationService,
    AppMedicinesState initialState = const AppMedicinesState(),
  }) : _medicineRepository = medicineRepository,
       _notificationService = notificationService ?? LocalNotificationService(),
       super(initialState);

  /// Loads medicines from repository and synchronizes local reminder notifications.
  Future<void> loadMedicines({
    required String userId,
    bool silent = false,
  }) async {
    if (!silent && state.medicines.isEmpty) {
      emit(state.copyWith(status: AppMedicinesStatus.loading));
    }
    try {
      final rawMedicines = await _medicineRepository.getMedicines(
        userId: userId,
      );
      final now = DateTime.now();
      // Normalize medicines so isTakenToday is accurately synced with the calendar date
      final medicines = rawMedicines.map((m) {
        if (m.lastTakenAt != null) {
          final isToday =
              m.lastTakenAt!.year == now.year &&
              m.lastTakenAt!.month == now.month &&
              m.lastTakenAt!.day == now.day;
          return m.copyWith(isTakenToday: isToday);
        }
        return m;
      }).toList();

      emit(
        state.copyWith(
          status: AppMedicinesStatus.success,
          medicines: medicines,
        ),
      );
      // Synchronize reminders on device
      try {
        await _notificationService.syncMedicineReminders(medicines);
      } catch (_) {
        // Continue if local notification scheduling faces a platform constraint
      }
    } catch (e) {
      emit(
        state.copyWith(
          status: AppMedicinesStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  /// Optimistically updates medicine taken state with zero latency, then persists in background.
  Future<void> toggleMedicineTaken({
    required String medicineId,
    required bool isTaken,
    required String userId,
  }) async {
    final previousMedicines = state.medicines;
    final now = DateTime.now();
    final updatedMedicines = state.medicines.map((m) {
      if (m.id == medicineId) {
        final newStreak = isTaken
            ? m.calculateStreakOnTaken(takenAt: now)
            : (m.streakDays > 0 ? m.streakDays - 1 : 0);
        return m.copyWith(
          isTakenToday: isTaken,
          streakDays: newStreak,
          lastTakenAt: isTaken ? now : null,
          clearLastTakenAt: !isTaken,
        );
      }
      return m;
    }).toList();

    // 0ms optimistic UI update across both Home and Medicine pages
    emit(state.copyWith(medicines: updatedMedicines));

    try {
      await _medicineRepository.toggleMedicineTaken(
        id: medicineId,
        isTaken: isTaken,
      );
    } catch (e) {
      // Revert on failure
      emit(
        state.copyWith(
          medicines: previousMedicines,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  /// Optimistically adds a new medicine with zero latency, then persists and schedules reminders.
  Future<void> addMedicine({
    required MedicineEntity medicine,
    required int hour,
    required int minute,
    required List<int> days,
    String? title,
    String? body,
    String? snoozeActionTitle,
  }) async {
    final previousMedicines = state.medicines;
    final updatedMedicines = [...state.medicines, medicine];

    // 0ms optimistic UI update across both Home and Medicine pages
    emit(
      state.copyWith(
        status: AppMedicinesStatus.success,
        medicines: updatedMedicines,
      ),
    );

    try {
      await _medicineRepository.addMedicine(medicine: medicine);
      try {
        final notifId = medicine.id.hashCode.abs() % 100000;
        await _notificationService.scheduleMedicineReminder(
          id: notifId,
          title: title ?? '💊 ${medicine.name}',
          body: body ?? medicine.dose,
          hour: hour,
          minute: minute,
          days: days,
          snoozeActionTitle: snoozeActionTitle,
        );
      } catch (_) {
        // Notification scheduling failed, but medicine was successfully saved.
      }
    } catch (e) {
      // Revert on failure
      emit(
        state.copyWith(
          medicines: previousMedicines,
          errorMessage: e.toString(),
        ),
      );
      rethrow;
    }
  }

  /// Optimistically deletes a medicine with zero latency, then deletes from repository and cancels notification.
  Future<void> deleteMedicine({
    required String id,
    required String userId,
  }) async {
    final previousMedicines = state.medicines;
    final medicineToDelete = state.medicines
        .where((m) => m.id == id)
        .firstOrNull;
    final updatedMedicines = state.medicines.where((m) => m.id != id).toList();

    // 0ms optimistic UI update across both Home and Medicine pages
    emit(state.copyWith(medicines: updatedMedicines));

    try {
      if (medicineToDelete != null) {
        try {
          final notifId = medicineToDelete.id.hashCode.abs() % 100000;
          await _notificationService.cancelMedicineReminder(
            notifId,
            medicineToDelete.daysList,
          );
        } catch (_) {}
      }
      await _medicineRepository.deleteMedicine(id: id, userId: userId);
    } catch (e) {
      // Revert on failure
      emit(
        state.copyWith(
          medicines: previousMedicines,
          errorMessage: e.toString(),
        ),
      );
      rethrow;
    }
  }
}
