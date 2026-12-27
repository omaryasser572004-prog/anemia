import 'package:equatable/equatable.dart';

final class AiScanData extends Equatable {
  final DateTime date;
  final int symptomsCount;
  final String riskLevel;
  final List<int> selectedSymptoms;

  const AiScanData({
    required this.date,
    required this.symptomsCount,
    required this.riskLevel,
    this.selectedSymptoms = const [],
  });

  @override
  List<Object?> get props => [date, symptomsCount, riskLevel, selectedSymptoms];
}

final class OpticalScanData extends Equatable {
  final DateTime date;
  final String target;
  final String pallorGrade;
  final double? erythemaIndex;
  final double? rednessRatio;
  final double? confidence;
  final String? estimatedHbRange;
  final String? geminiAnalysis;

  const OpticalScanData({
    required this.date,
    required this.target,
    required this.pallorGrade,
    this.erythemaIndex,
    this.rednessRatio,
    this.confidence,
    this.estimatedHbRange,
    this.geminiAnalysis,
  });

  @override
  List<Object?> get props => [
    date,
    target,
    pallorGrade,
    erythemaIndex,
    rednessRatio,
    confidence,
    estimatedHbRange,
    geminiAnalysis,
  ];
}
