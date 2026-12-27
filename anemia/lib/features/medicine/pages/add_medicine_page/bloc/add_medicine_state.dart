part of 'add_medicine_bloc.dart';

sealed class AddMedicinePresentationEvent extends Equatable {
  const AddMedicinePresentationEvent();

  @override
  List<Object?> get props => [];
}

final class AddMedicineSavedPresentationEvent
    extends AddMedicinePresentationEvent {
  const AddMedicineSavedPresentationEvent();
}

final class AddMedicineErrorPresentationEvent
    extends AddMedicinePresentationEvent {
  final String message;

  const AddMedicineErrorPresentationEvent(this.message);

  @override
  List<Object?> get props => [message];
}

enum AddMedicineStatus { initial, saving, success, failure }

final class AddMedicineState extends Equatable {
  final AddMedicineStatus status;
  final String? errorMessage;

  const AddMedicineState({
    this.status = AddMedicineStatus.initial,
    this.errorMessage,
  });

  AddMedicineState copyWith({
    AddMedicineStatus? status,
    String? errorMessage,
  }) {
    return AddMedicineState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage];
}
