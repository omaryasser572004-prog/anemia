import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import '../scan_history_stage_card/scan_history_stage_card.dart';

final class ScanHistoryStage2Card extends StatelessWidget {
  final bool hasBloodRecord;
  final BloodRecordEntity? latestBloodRecord;
  final bool hasAiScan;
  final bool isReportShared;
  final DateTime? lastReportSharedDate;
  final VoidCallback onShareReportWithDoctor;
  final VoidCallback onAddBloodRecord;
  final VoidCallback? onPreviewReport;

  const ScanHistoryStage2Card({
    super.key,
    required this.hasBloodRecord,
    required this.latestBloodRecord,
    required this.hasAiScan,
    required this.isReportShared,
    this.lastReportSharedDate,
    required this.onShareReportWithDoctor,
    required this.onAddBloodRecord,
    this.onPreviewReport,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    final isReady = hasAiScan || hasBloodRecord;
    final isCompleted = isReportShared || hasBloodRecord;

    if (isReady) {
      final record = latestBloodRecord;

      Widget? customContent;
      if (hasBloodRecord && record != null) {
        final hb = record.hemoglobin;
        final (statusText, statusColor) = switch (hb) {
          >= 12.0 => (tr.home.statusNormal, colors.success),
          >= 10.0 => (tr.home.statusMild, colors.warning),
          >= 8.0 => (tr.home.statusModerate, colors.warning),
          _ => (tr.home.statusSevere, colors.error),
        };
        final labDateStr =
            '${record.date.year}/${record.date.month.toString().padLeft(2, '0')}/${record.date.day.toString().padLeft(2, '0')}';

        customContent = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: statusColor.withValues(alpha: 0.25)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.bloodtype_rounded,
                            color: statusColor,
                            size: 20,
                          ),
                          const Gap(8),
                          Text(
                            'Hemoglobin (Hb)',
                            style: context.labelMediumTextStyle.copyWith(
                              fontWeight: FontWeight.w700,
                              color: colors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: statusColor.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          statusText,
                          style: context.labelSmallTextStyle.copyWith(
                            color: statusColor,
                            fontWeight: FontWeight.w800,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Gap(8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        record.hemoglobin.toStringAsFixed(1),
                        style: context.headlineMediumTextStyle.copyWith(
                          fontSize: 26,
                          fontWeight: FontWeight.w900,
                          color: colors.textPrimary,
                        ),
                      ),
                      const Gap(4),
                      Text(
                        'g/dL',
                        style: context.labelMediumTextStyle.copyWith(
                          color: colors.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        tr.scan.stage2LabDate(date: labDateStr),
                        style: context.bodySmallTextStyle.copyWith(
                          color: colors.textMuted,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                  const Gap(10),
                  // Secondary CBC metrics strip
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: colors.backgroundPrimary.withValues(
                              alpha: 0.7,
                            ),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: colors.borderLight),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'RBC',
                                style: context.labelSmallTextStyle.copyWith(
                                  color: colors.textSecondary,
                                  fontSize: 10,
                                ),
                              ),
                              Text(
                                '${record.rbc.toStringAsFixed(1)} M/µL',
                                style: context.labelSmallTextStyle.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: colors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Gap(8),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: colors.backgroundPrimary.withValues(
                              alpha: 0.7,
                            ),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: colors.borderLight),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'MCV',
                                style: context.labelSmallTextStyle.copyWith(
                                  color: colors.textSecondary,
                                  fontSize: 10,
                                ),
                              ),
                              Text(
                                '${record.mcv.toStringAsFixed(0)} fL',
                                style: context.labelSmallTextStyle.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: colors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (record.ferritin > 0) ...[
                        const Gap(8),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: colors.backgroundPrimary.withValues(
                                alpha: 0.7,
                              ),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: colors.borderLight),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Ferritin',
                                  style: context.labelSmallTextStyle.copyWith(
                                    color: colors.textSecondary,
                                    fontSize: 10,
                                  ),
                                ),
                                Text(
                                  '${record.ferritin.toStringAsFixed(0)} ng/mL',
                                  style: context.labelSmallTextStyle.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: colors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            const Gap(10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: (isReportShared ? colors.success : colors.primary)
                    .withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: (isReportShared ? colors.success : colors.primary)
                      .withValues(alpha: 0.25),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    isReportShared
                        ? Icons.verified_rounded
                        : Icons.forward_to_inbox_rounded,
                    color: isReportShared ? colors.success : colors.primary,
                    size: 20,
                  ),
                  const Gap(8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isReportShared
                              ? tr.scan.stage2Shared
                              : tr.scan.stage2ReadyToShare,
                          style: context.labelMediumTextStyle.copyWith(
                            fontWeight: FontWeight.w800,
                            color: colors.textPrimary,
                          ),
                        ),
                        if (isReportShared && lastReportSharedDate != null)
                          Text(
                            tr.scan.stage2SharedOn(
                              date:
                                  '${lastReportSharedDate!.year}/${lastReportSharedDate!.month.toString().padLeft(2, '0')}/${lastReportSharedDate!.day.toString().padLeft(2, '0')}',
                            ),
                            style: context.bodySmallTextStyle.copyWith(
                              color: colors.success,
                              fontSize: 11,
                            ),
                          )
                        else
                          Text(
                            tr.scan.stage2Desc,
                            style: context.bodySmallTextStyle.copyWith(
                              color: colors.textSecondary,
                              fontSize: 11,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (onPreviewReport != null) ...[
              const Gap(10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: colors.primary,
                    backgroundColor: colors.primary.withValues(alpha: 0.05),
                    side: BorderSide(
                      color: colors.primary.withValues(alpha: 0.35),
                      width: 1.2,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 14,
                    ),
                  ),
                  icon: const Icon(Icons.visibility_rounded, size: 18),
                  label: Text(
                    tr.scan.viewDoctorReport,
                    style: context.labelMediumTextStyle.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colors.primary,
                      fontSize: 12.5,
                    ),
                  ),
                  onPressed: onPreviewReport,
                ),
              ),
            ],
          ],
        );
      } else if (onPreviewReport != null) {
        customContent = Padding(
          padding: const EdgeInsets.only(top: 8),
          child: SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: colors.primary,
                backgroundColor: colors.primary.withValues(alpha: 0.05),
                side: BorderSide(
                  color: colors.primary.withValues(alpha: 0.35),
                  width: 1.2,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 14,
                ),
              ),
              icon: const Icon(Icons.visibility_rounded, size: 18),
              label: Text(
                tr.scan.viewDoctorReport,
                style: context.labelMediumTextStyle.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.primary,
                  fontSize: 12.5,
                ),
              ),
              onPressed: onPreviewReport,
            ),
          ),
        );
      }

      final details = <String>[];
      if (!hasBloodRecord) {
        details.add(tr.scan.stage2NeedsBloodRecord);
        details.add(tr.scan.attachBloodRecordTip);
      }

      return ScanHistoryStageCard(
        stageNumber: '2',
        title: tr.scan.stage2Title,
        description: tr.scan.stage2Desc,
        statusText: isReportShared
            ? tr.scan.stage2Shared
            : tr.scan.stage2ReadyToShare,
        statusColor: isReportShared ? colors.success : colors.primary,
        statusIcon: isReportShared
            ? Icons.verified_rounded
            : Icons.send_rounded,
        isCompleted: isCompleted,
        isCurrent: isReady && !isCompleted,
        customContent: customContent,
        details: details,
        actionLabel: tr.scan.shareWithDoctor,
        actionIcon: Icons.share_rounded,
        onActionTap: onShareReportWithDoctor,
        secondaryActionLabel: hasBloodRecord
            ? tr.scan.updateBloodTest
            : tr.scan.addBloodTest,
        secondaryActionIcon: hasBloodRecord
            ? Icons.edit_note_rounded
            : Icons.add_rounded,
        onSecondaryActionTap: onAddBloodRecord,
      );
    }

    return ScanHistoryStageCard(
      stageNumber: '2',
      title: tr.scan.stage2Title,
      description: tr.scan.stage2Desc,
      statusText: tr.scan.stagePending,
      statusColor: colors.textMuted,
      statusIcon: Icons.lock_clock_rounded,
      isCompleted: false,
      isCurrent: false,
      details: [tr.scan.stage2PendingOn1],
    );
  }
}
