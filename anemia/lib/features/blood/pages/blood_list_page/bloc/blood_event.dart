part of 'blood_bloc.dart';

sealed class BloodEvent extends Equatable {
  const BloodEvent();

  @override
  List<Object?> get props => [];
}

final class BloodRecordsRequested extends BloodEvent {
  final String userId;

  const BloodRecordsRequested({required this.userId});

  @override
  List<Object?> get props => [userId];
}

final class BloodRecordDeleted extends BloodEvent {
  final String recordId;
  final String userId;

  const BloodRecordDeleted({required this.recordId, required this.userId});

  @override
  List<Object?> get props => [recordId, userId];
}

final class BloodReportExported extends BloodEvent {
  final UserEntity user;
  final List<BloodRecordEntity> records;

  const BloodReportExported({required this.user, required this.records});

  @override
  List<Object?> get props => [user, records];
}
