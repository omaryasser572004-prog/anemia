part of 'medicine_bloc.dart';

sealed class MedicineEvent extends Equatable {
  const MedicineEvent();

  @override
  List<Object?> get props => [];
}

final class MedicinesRequested extends MedicineEvent {
  final String userId;

  const MedicinesRequested({required this.userId});

  @override
  List<Object?> get props => [userId];
}

final class MedicineToggled extends MedicineEvent {
  final String id;
  final bool isTaken;
  final String userId;

  const MedicineToggled({
    required this.id,
    required this.isTaken,
    required this.userId,
  });

  @override
  List<Object?> get props => [id, isTaken, userId];
}

final class MedicineDeleted extends MedicineEvent {
  final String id;
  final String userId;

  const MedicineDeleted({required this.id, required this.userId});

  @override
  List<Object?> get props => [id, userId];
}
