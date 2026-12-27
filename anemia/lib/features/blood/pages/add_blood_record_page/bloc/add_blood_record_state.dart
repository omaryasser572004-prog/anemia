import 'package:equatable/equatable.dart';

enum AddBloodRecordStatus { initial, saving, scanning, success, failure }

final class AddBloodRecordState extends Equatable {
  final AddBloodRecordStatus status;
  final Map<String, double>? scannedMetrics;
  final String? errorMessage;

  const AddBloodRecordState({
    this.status = AddBloodRecordStatus.initial,
    this.scannedMetrics,
    this.errorMessage,
  });

  AddBloodRecordState copyWith({
    AddBloodRecordStatus? status,
    Map<String, double>? scannedMetrics,
    String? errorMessage,
  }) {
    return AddBloodRecordState(
      status: status ?? this.status,
      scannedMetrics: scannedMetrics ?? this.scannedMetrics,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, scannedMetrics, errorMessage];
}

sealed class AddBloodRecordPresentationEvent extends Equatable {
  const AddBloodRecordPresentationEvent();

  @override
  List<Object?> get props => [];
}

final class AddBloodRecordSavedPresentationEvent
    extends AddBloodRecordPresentationEvent {
  const AddBloodRecordSavedPresentationEvent();
}

final class AddBloodRecordScanCompletedPresentationEvent
    extends AddBloodRecordPresentationEvent {
  final Map<String, double> metrics;
  final DateTime? reportDate;

  const AddBloodRecordScanCompletedPresentationEvent(
    this.metrics, {
    this.reportDate,
  });

  @override
  List<Object?> get props => [metrics, reportDate];
}

final class AddBloodRecordScanFailedPresentationEvent
    extends AddBloodRecordPresentationEvent {
  const AddBloodRecordScanFailedPresentationEvent();
}

final class AddBloodRecordErrorPresentationEvent
    extends AddBloodRecordPresentationEvent {
  final String message;

  const AddBloodRecordErrorPresentationEvent(this.message);

  @override
  List<Object?> get props => [message];
}
