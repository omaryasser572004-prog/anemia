part of 'blood_bloc.dart';

sealed class BloodPresentationEvent extends Equatable {
  const BloodPresentationEvent();

  @override
  List<Object?> get props => [];
}

final class BloodDeletedPresentationEvent extends BloodPresentationEvent {
  const BloodDeletedPresentationEvent();
}

final class BloodPdfExportedPresentationEvent extends BloodPresentationEvent {
  const BloodPdfExportedPresentationEvent();
}

final class BloodErrorPresentationEvent extends BloodPresentationEvent {
  final String message;

  const BloodErrorPresentationEvent(this.message);

  @override
  List<Object?> get props => [message];
}

enum BloodStatus { initial, loading, success, failure }

final class BloodState extends Equatable {
  final BloodStatus status;
  final List<BloodRecordEntity> records;
  final String? errorMessage;

  const BloodState({
    this.status = BloodStatus.initial,
    this.records = const [],
    this.errorMessage,
  });

  BloodState copyWith({
    BloodStatus? status,
    List<BloodRecordEntity>? records,
    String? errorMessage,
  }) {
    return BloodState(
      status: status ?? this.status,
      records: records ?? this.records,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, records, errorMessage];
}
