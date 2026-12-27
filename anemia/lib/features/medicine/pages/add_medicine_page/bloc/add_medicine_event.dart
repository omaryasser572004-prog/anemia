part of 'add_medicine_bloc.dart';

sealed class AddMedicineEvent extends Equatable {
  const AddMedicineEvent();

  @override
  List<Object?> get props => [];
}

final class AddMedicineSubmitted extends AddMedicineEvent {
  final MedicineEntity medicine;
  final String notificationTitle;
  final String notificationBody;

  const AddMedicineSubmitted({
    required this.medicine,
    required this.notificationTitle,
    required this.notificationBody,
  });

  @override
  List<Object?> get props => [medicine, notificationTitle, notificationBody];
}
