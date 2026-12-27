part of 'medicine_bloc.dart';

sealed class MedicinePresentationEvent extends Equatable {
  const MedicinePresentationEvent();

  @override
  List<Object?> get props => [];
}

final class MedicineDeletedPresentationEvent extends MedicinePresentationEvent {
  const MedicineDeletedPresentationEvent();
}

final class MedicineErrorPresentationEvent extends MedicinePresentationEvent {
  final String message;

  const MedicineErrorPresentationEvent(this.message);

  @override
  List<Object?> get props => [message];
}

enum MedicineStatus { initial, loading, success, failure }

final class MedicineState extends Equatable {
  final MedicineStatus status;
  final List<MedicineEntity> medicines;
  final String? errorMessage;

  const MedicineState({
    this.status = MedicineStatus.initial,
    this.medicines = const [],
    this.errorMessage,
  });

  MedicineState copyWith({
    MedicineStatus? status,
    List<MedicineEntity>? medicines,
    String? errorMessage,
  }) {
    return MedicineState(
      status: status ?? this.status,
      medicines: medicines ?? this.medicines,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, medicines, errorMessage];
}
