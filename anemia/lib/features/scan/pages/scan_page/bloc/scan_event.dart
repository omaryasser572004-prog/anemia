part of 'scan_bloc.dart';

sealed class ScanEvent extends Equatable {
  const ScanEvent();

  @override
  List<Object?> get props => [];
}

final class ScanAiScanSaved extends ScanEvent {
  final int symptomsCount;
  final String riskLevel;
  final List<int> selectedSymptoms;

  const ScanAiScanSaved({
    required this.symptomsCount,
    required this.riskLevel,
    required this.selectedSymptoms,
  });

  @override
  List<Object?> get props => [symptomsCount, riskLevel, selectedSymptoms];
}
