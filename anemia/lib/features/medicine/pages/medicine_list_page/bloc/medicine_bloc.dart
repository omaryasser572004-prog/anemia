import 'package:anemia_core/anemia_core.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_notification_service/local_notification_service.dart';

part 'medicine_event.dart';
part 'medicine_state.dart';

final class MedicineBloc extends Bloc<MedicineEvent, MedicineState>
    with BlocPresentationMixin<MedicineState, MedicinePresentationEvent> {
  final MedicineRepository _medicineRepository;
  final LocalNotificationService _notificationService;

  MedicineBloc({
    required MedicineRepository medicineRepository,
    LocalNotificationService? notificationService,
  }) : _medicineRepository = medicineRepository,
       _notificationService = notificationService ?? LocalNotificationService(),
       super(const MedicineState()) {
    on<MedicinesRequested>(_onMedicinesRequested);
    on<MedicineToggled>(_onMedicineToggled);
    on<MedicineDeleted>(_onMedicineDeleted);
  }

  Future<void> _onMedicinesRequested(
    MedicinesRequested event,
    Emitter<MedicineState> emit,
  ) async {
    emit(state.copyWith(status: MedicineStatus.loading));
    try {
      final medicines = await _medicineRepository.getMedicines(
        userId: event.userId,
      );
      emit(
        state.copyWith(status: MedicineStatus.success, medicines: medicines),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: MedicineStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onMedicineToggled(
    MedicineToggled event,
    Emitter<MedicineState> emit,
  ) async {
    final previousMedicines = state.medicines;
    // Optimistic immediate UI update
    final updatedMedicines = state.medicines.map((m) {
      if (m.id == event.id) {
        final newStreak = event.isTaken
            ? (m.isTakenToday ? m.streakDays : m.streakDays + 1)
            : (m.streakDays > 0 ? m.streakDays - 1 : 0);
        return m.copyWith(isTakenToday: event.isTaken, streakDays: newStreak);
      }
      return m;
    }).toList();
    emit(state.copyWith(medicines: updatedMedicines));

    // Background asynchronous database update
    try {
      await _medicineRepository.toggleMedicineTaken(
        id: event.id,
        isTaken: event.isTaken,
      );
    } catch (e) {
      // Revert on failure
      emit(state.copyWith(medicines: previousMedicines));
      emitPresentation(MedicineErrorPresentationEvent(e.toString()));
    }
  }

  Future<void> _onMedicineDeleted(
    MedicineDeleted event,
    Emitter<MedicineState> emit,
  ) async {
    final previousMedicines = state.medicines;
    final medicineToDelete = state.medicines
        .where((m) => m.id == event.id)
        .firstOrNull;

    // Optimistic immediate UI update: card disappears instantly
    final updatedMedicines = state.medicines
        .where((m) => m.id != event.id)
        .toList();
    emit(state.copyWith(medicines: updatedMedicines));
    emitPresentation(const MedicineDeletedPresentationEvent());

    // Background asynchronous cancellation & deletion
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

      await _medicineRepository.deleteMedicine(
        id: event.id,
        userId: event.userId,
      );
    } catch (e) {
      // Revert on failure
      emit(state.copyWith(medicines: previousMedicines));
      emitPresentation(MedicineErrorPresentationEvent(e.toString()));
    }
  }
}
