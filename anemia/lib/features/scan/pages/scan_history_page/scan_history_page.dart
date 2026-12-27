import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import 'models/scan_history_models.dart';
import 'widgets/widgets.dart';

final class ScanHistoryPage extends StatelessWidget {
  final int selectedTab;
  final ValueChanged<int> onTabSelected;
  final int completedStagesCount;
  final int totalTestsLogged;
  final int currentStage;
  final bool hasAiScan;
  final AiScanData? aiScan;
  final OpticalScanData? opticalScan;
  final bool isStage1Completed;
  final bool hasBloodRecord;
  final BloodRecordEntity? latestBloodRecord;
  final bool isReportShared;
  final DateTime? lastReportSharedDate;
  final bool isStage2Completed;
  final bool hasActiveMedicines;
  final int activeMedicinesCount;
  final List<MedicineEntity> activeMedicines;
  final List<BloodRecordEntity> allBloodRecords;
  final VoidCallback onStartSymptomsScan;
  final VoidCallback? onStartOpticalScan;
  final VoidCallback onShareReportWithDoctor;
  final VoidCallback? onPreviewReport;
  final VoidCallback onAddBloodRecord;
  final VoidCallback onAddMedicine;
  final VoidCallback onViewMedicines;
  final Future<void> Function() onRefresh;

  const ScanHistoryPage({
    super.key,
    required this.selectedTab,
    required this.onTabSelected,
    required this.completedStagesCount,
    required this.totalTestsLogged,
    required this.currentStage,
    required this.hasAiScan,
    this.aiScan,
    this.opticalScan,
    required this.isStage1Completed,
    required this.hasBloodRecord,
    this.latestBloodRecord,
    required this.isReportShared,
    this.lastReportSharedDate,
    required this.isStage2Completed,
    required this.hasActiveMedicines,
    required this.activeMedicinesCount,
    required this.activeMedicines,
    required this.allBloodRecords,
    required this.onStartSymptomsScan,
    this.onStartOpticalScan,
    required this.onShareReportWithDoctor,
    this.onPreviewReport,
    required this.onAddBloodRecord,
    required this.onAddMedicine,
    required this.onViewMedicines,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return Scaffold(
      backgroundColor: colors.backgroundPrimary,
      appBar: AnemiaAppBar(title: tr.scan.scanHistory),
      body: SafeArea(
        child: RefreshIndicator(
          color: colors.primary,
          onRefresh: onRefresh,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ScanHistoryHeaderCard(
                  completedStagesCount: completedStagesCount,
                  totalTestsLogged: totalTestsLogged,
                ),
                const Gap(16),

                // Dual-mode tab switcher
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: colors.backgroundSecondary,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: colors.borderLight),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => onTabSelected(0),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: selectedTab == 0
                                  ? colors.primary
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: selectedTab == 0
                                  ? [
                                      BoxShadow(
                                        color: colors.primary.withValues(
                                          alpha: 0.25,
                                        ),
                                        blurRadius: 6,
                                        offset: const Offset(0, 2),
                                      ),
                                    ]
                                  : null,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.account_tree_rounded,
                                  size: 16,
                                  color: selectedTab == 0
                                      ? colors.textInverse
                                      : colors.textSecondary,
                                ),
                                const Gap(6),
                                Text(
                                  tr.scan.tabProtocolJourney,
                                  style: context.labelSmallTextStyle.copyWith(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12,
                                    color: selectedTab == 0
                                        ? colors.textInverse
                                        : colors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => onTabSelected(1),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: selectedTab == 1
                                  ? colors.primary
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: selectedTab == 1
                                  ? [
                                      BoxShadow(
                                        color: colors.primary.withValues(
                                          alpha: 0.25,
                                        ),
                                        blurRadius: 6,
                                        offset: const Offset(0, 2),
                                      ),
                                    ]
                                  : null,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.history_rounded,
                                  size: 16,
                                  color: selectedTab == 1
                                      ? colors.textInverse
                                      : colors.textSecondary,
                                ),
                                const Gap(6),
                                Text(
                                  tr.scan.tabActivityHistory,
                                  style: context.labelSmallTextStyle.copyWith(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12,
                                    color: selectedTab == 1
                                        ? colors.textInverse
                                        : colors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap(18),

                if (selectedTab == 0) ...[
                  ScanHistoryProgressCard(
                    completedCount: completedStagesCount,
                    currentStage: currentStage,
                  ),
                  const Gap(20),
                  ScanHistoryStage1Card(
                    hasAiScan: hasAiScan,
                    aiScan: aiScan,
                    opticalScan: opticalScan,
                    onStartSymptomsScan: onStartSymptomsScan,
                    onStartOpticalScan: onStartOpticalScan,
                  ),
                  ScanHistoryStageConnector(isCompleted: isStage1Completed),
                  ScanHistoryStage2Card(
                    hasBloodRecord: hasBloodRecord,
                    latestBloodRecord: latestBloodRecord,
                    hasAiScan: hasAiScan,
                    isReportShared: isReportShared,
                    lastReportSharedDate: lastReportSharedDate,
                    onShareReportWithDoctor: onShareReportWithDoctor,
                    onPreviewReport: onPreviewReport,
                    onAddBloodRecord: onAddBloodRecord,
                  ),
                  ScanHistoryStageConnector(isCompleted: isStage2Completed),
                  ScanHistoryStage3Card(
                    hasActiveMedicines: hasActiveMedicines,
                    activeMedicinesCount: activeMedicinesCount,
                    activeMedicines: activeMedicines,
                    isStage2Completed: isStage2Completed,
                    onViewMedicines: onViewMedicines,
                    onAddMedicine: onAddMedicine,
                  ),
                ] else ...[
                  ScanHistoryActivityLog(
                    bloodRecords: allBloodRecords,
                    aiScan: aiScan,
                    opticalScan: opticalScan,
                    onAddBloodRecord: onAddBloodRecord,
                    onStartSymptomsScan: onStartSymptomsScan,
                    onStartOpticalScan: onStartOpticalScan,
                  ),
                ],

                const Gap(28),
                ScanHistoryBottomAction(
                  selectedTab: selectedTab,
                  currentStage: currentStage,
                  hasAiScan: hasAiScan,
                  hasActiveMedicines: hasActiveMedicines,
                  onStartSymptomsScan: onStartSymptomsScan,
                  onShareReportWithDoctor: onShareReportWithDoctor,
                  onAddBloodRecord: onAddBloodRecord,
                  onViewMedicines: onViewMedicines,
                  onAddMedicine: onAddMedicine,
                ),
                const Gap(24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
