part of 'scan_history_bloc.dart';

sealed class ScanHistoryEvent extends Equatable {
  const ScanHistoryEvent();

  @override
  List<Object?> get props => [];
}

final class ScanHistoryStarted extends ScanHistoryEvent {
  final String userId;

  const ScanHistoryStarted({required this.userId});

  @override
  List<Object?> get props => [userId];
}

final class ScanHistoryRefreshed extends ScanHistoryEvent {
  final String userId;

  const ScanHistoryRefreshed({required this.userId});

  @override
  List<Object?> get props => [userId];
}

final class ScanHistoryAiScanSaved extends ScanHistoryEvent {
  final int symptomsCount;
  final String riskLevel;
  final List<int> selectedSymptoms;
  final String userId;

  const ScanHistoryAiScanSaved({
    required this.symptomsCount,
    required this.riskLevel,
    required this.selectedSymptoms,
    required this.userId,
  });

  @override
  List<Object?> get props => [
    symptomsCount,
    riskLevel,
    selectedSymptoms,
    userId,
  ];
}

final class ScanHistoryReportShared extends ScanHistoryEvent {
  final String userId;

  const ScanHistoryReportShared({required this.userId});

  @override
  List<Object?> get props => [userId];
}
