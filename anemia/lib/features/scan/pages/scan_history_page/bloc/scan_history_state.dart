part of 'scan_history_bloc.dart';

enum ScanHistoryStatus { initial, loading, loaded, error }

final class ScanHistoryState extends Equatable {
  final ScanHistoryStatus status;
  final AiScanData? aiScan;
  final OpticalScanData? opticalScan;
  final BloodRecordEntity? latestBloodRecord;
  final List<BloodRecordEntity> allBloodRecords;
  final List<MedicineEntity> activeMedicines;
  final int activeMedicinesCount;
  final bool isReportShared;
  final DateTime? lastReportSharedDate;
  final String? errorMessage;

  const ScanHistoryState({
    this.status = ScanHistoryStatus.initial,
    this.aiScan,
    this.opticalScan,
    this.latestBloodRecord,
    this.allBloodRecords = const [],
    this.activeMedicines = const [],
    this.activeMedicinesCount = 0,
    this.isReportShared = false,
    this.lastReportSharedDate,
    this.errorMessage,
  });

  bool get hasAiScan => aiScan != null || opticalScan != null;
  bool get hasBloodRecord => latestBloodRecord != null;
  bool get hasActiveMedicines =>
      activeMedicinesCount > 0 || activeMedicines.isNotEmpty;

  bool get isStage1Completed => hasAiScan;
  bool get isStage2Completed => hasBloodRecord || isReportShared;
  bool get isStage3Completed => hasActiveMedicines;

  int get currentStage {
    if (!hasAiScan) return 1;
    if (!isStage2Completed) return 2;
    return 3;
  }

  int get completedStagesCount {
    var count = 0;
    if (isStage1Completed) count++;
    if (isStage2Completed) count++;
    if (isStage3Completed) count++;
    return count;
  }

  int get totalTestsLogged =>
      allBloodRecords.length +
      (aiScan != null ? 1 : 0) +
      (opticalScan != null ? 1 : 0);

  ScanHistoryState copyWith({
    ScanHistoryStatus? status,
    AiScanData? Function()? aiScan,
    OpticalScanData? Function()? opticalScan,
    BloodRecordEntity? Function()? latestBloodRecord,
    List<BloodRecordEntity>? allBloodRecords,
    List<MedicineEntity>? activeMedicines,
    int? activeMedicinesCount,
    bool? isReportShared,
    DateTime? Function()? lastReportSharedDate,
    String? errorMessage,
  }) {
    final updatedMedicines = activeMedicines ?? this.activeMedicines;
    return ScanHistoryState(
      status: status ?? this.status,
      aiScan: aiScan != null ? aiScan() : this.aiScan,
      opticalScan: opticalScan != null ? opticalScan() : this.opticalScan,
      latestBloodRecord: latestBloodRecord != null
          ? latestBloodRecord()
          : this.latestBloodRecord,
      allBloodRecords: allBloodRecords ?? this.allBloodRecords,
      activeMedicines: updatedMedicines,
      activeMedicinesCount:
          activeMedicinesCount ??
          (activeMedicines != null
              ? updatedMedicines.length
              : this.activeMedicinesCount),
      isReportShared: isReportShared ?? this.isReportShared,
      lastReportSharedDate: lastReportSharedDate != null
          ? lastReportSharedDate()
          : this.lastReportSharedDate,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    aiScan,
    opticalScan,
    latestBloodRecord,
    allBloodRecords,
    activeMedicines,
    activeMedicinesCount,
    isReportShared,
    lastReportSharedDate,
    errorMessage,
  ];
}
