import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import '../scan_history_stage_card/scan_history_stage_card.dart';

final class ScanHistoryStage3Card extends StatelessWidget {
  final bool hasActiveMedicines;
  final int activeMedicinesCount;
  final List<MedicineEntity> activeMedicines;
  final bool isStage2Completed;
  final VoidCallback onViewMedicines;
  final VoidCallback onAddMedicine;

  const ScanHistoryStage3Card({
    super.key,
    required this.hasActiveMedicines,
    required this.activeMedicinesCount,
    this.activeMedicines = const [],
    required this.isStage2Completed,
    required this.onViewMedicines,
    required this.onAddMedicine,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    if (hasActiveMedicines) {
      final customContent = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (activeMedicines.isNotEmpty) ...[
            ...activeMedicines.take(3).map((med) {
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: colors.backgroundSecondary,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: colors.borderLight),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: colors.primary.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.medication_liquid_rounded,
                        color: colors.primary,
                        size: 18,
                      ),
                    ),
                    const Gap(10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            med.name,
                            style: context.labelMediumTextStyle.copyWith(
                              fontWeight: FontWeight.w700,
                              color: colors.textPrimary,
                            ),
                          ),
                          if (med.dose.isNotEmpty)
                            Text(
                              med.dose,
                              style: context.bodySmallTextStyle.copyWith(
                                color: colors.textSecondary,
                                fontSize: 11,
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (med.time.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: colors.backgroundPrimary,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: colors.borderLight),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.alarm_rounded,
                              size: 12,
                              color: colors.textSecondary,
                            ),
                            const Gap(4),
                            Text(
                              med.time,
                              style: context.labelSmallTextStyle.copyWith(
                                fontSize: 11,
                                color: colors.textSecondary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              );
            }),
          ],
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: colors.warning.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: colors.warning.withValues(alpha: 0.25)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.tips_and_updates_rounded,
                  color: colors.warning,
                  size: 18,
                ),
                const Gap(8),
                Expanded(
                  child: Text(
                    tr.scan.stage3DietTip,
                    style: context.bodySmallTextStyle.copyWith(
                      color: colors.textPrimary,
                      fontSize: 11,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      );

      return ScanHistoryStageCard(
        stageNumber: '3',
        title: tr.scan.stage3Title,
        description: tr.scan.stage3Desc,
        statusText: tr.scan.stageActive,
        statusColor: colors.success,
        statusIcon: Icons.verified_rounded,
        isCompleted: true,
        isCurrent: false,
        customContent: customContent,
        details: activeMedicines.isEmpty
            ? [
                tr.scan.stage3ActiveMeds(count: activeMedicinesCount),
                tr.scan.stage3RemindersActive,
              ]
            : const [],
        actionLabel: tr.scan.viewMedicines,
        actionIcon: Icons.medication_rounded,
        onActionTap: onViewMedicines,
        secondaryActionLabel: tr.scan.addMedicine,
        secondaryActionIcon: Icons.add_rounded,
        onSecondaryActionTap: onAddMedicine,
      );
    }

    if (isStage2Completed) {
      return ScanHistoryStageCard(
        stageNumber: '3',
        title: tr.scan.stage3Title,
        description: tr.scan.stage3Desc,
        statusText: tr.scan.stageRecsReady,
        statusColor: colors.info,
        statusIcon: Icons.lightbulb_rounded,
        isCompleted: false,
        isCurrent: true,
        details: [tr.scan.stage3RecsDesc, tr.scan.stage3AddMedTip],
        actionLabel: tr.scan.addMedicine,
        actionIcon: Icons.add_rounded,
        onActionTap: onAddMedicine,
      );
    }

    return ScanHistoryStageCard(
      stageNumber: '3',
      title: tr.scan.stage3Title,
      description: tr.scan.stage3Desc,
      statusText: tr.scan.stagePending,
      statusColor: colors.textMuted,
      statusIcon: Icons.lock_clock_rounded,
      isCompleted: false,
      isCurrent: false,
      details: [tr.scan.stage3Pending],
    );
  }
}
