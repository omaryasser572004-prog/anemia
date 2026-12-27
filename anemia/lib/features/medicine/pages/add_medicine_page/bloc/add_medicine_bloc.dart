import 'package:anemia_core/anemia_core.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_notification_service/local_notification_service.dart';

part 'add_medicine_event.dart';
part 'add_medicine_state.dart';

final class AddMedicineBloc extends Bloc<AddMedicineEvent, AddMedicineState>
    with BlocPresentationMixin<AddMedicineState, AddMedicinePresentationEvent> {
  final MedicineRepository _medicineRepository;
  final LocalNotificationService _notificationService;

  AddMedicineBloc({
    required MedicineRepository medicineRepository,
    required LocalNotificationService notificationService,
  }) : _medicineRepository = medicineRepository,
       _notificationService = notificationService,
       super(const AddMedicineState()) {
    on<AddMedicineSubmitted>(_onAddMedicineSubmitted);
  }

  Future<void> _onAddMedicineSubmitted(
    AddMedicineSubmitted event,
    Emitter<AddMedicineState> emit,
  ) async {
    emit(state.copyWith(status: AddMedicineStatus.saving));

    try {
      await _notificationService.requestPermissions();
      await _medicineRepository.addMedicine(medicine: event.medicine);

      final parts = event.medicine.time.split(':');
      final hour = int.tryParse(parts[0]) ?? 8;
      final minute = int.tryParse(parts.length > 1 ? parts[1] : '0') ?? 0;

      final notifId = event.medicine.id.hashCode.abs() % 100000;
      await _notificationService.scheduleMedicineReminder(
        id: notifId,
        title: event.notificationTitle,
        body: event.notificationBody,
        hour: hour,
        minute: minute,
        days: event.medicine.daysList,
      );

      emit(state.copyWith(status: AddMedicineStatus.success));
      emitPresentation(const AddMedicineSavedPresentationEvent());
    } catch (e) {
      final message = e.toString();
      emit(
        state.copyWith(
          status: AddMedicineStatus.failure,
          errorMessage: message,
        ),
      );
      emitPresentation(AddMedicineErrorPresentationEvent(message));
    }
  }
}
