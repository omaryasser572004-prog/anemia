import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import '../../bloc/bloc.dart';
import '../scan_history_stage_card/scan_history_stage_card.dart';

final class ScanHistoryStage1Card extends StatelessWidget {
  final bool hasAiScan;
  final AiScanData? aiScan;
  final OpticalScanData? opticalScan;
  final VoidCallback onStartSymptomsScan;
  final VoidCallback? onStartOpticalScan;

  const ScanHistoryStage1Card({
    super.key,
    required this.hasAiScan,
    required this.aiScan,
    this.opticalScan,
    required this.onStartSymptomsScan,
    this.onStartOpticalScan,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    final allSymptoms = [
      tr.scan.fatigue,
      tr.scan.dizziness,
      tr.scan.weakness,
      tr.scan.shortBreath,
      tr.scan.coldHands,
      tr.scan.headache,
    ];

    if (hasAiScan) {
      final scan = aiScan;
      final optical = opticalScan;

      final (riskLabel, riskColor, riskIcon) = switch (scan?.riskLevel) {
        'high' => (tr.scan.riskHigh, colors.error, Icons.warning_amber_rounded),
        'moderate' => (
          tr.scan.riskModerate,
          colors.warning,
          Icons.info_outline_rounded,
        ),
        _ => (
          tr.scan.riskLow,
          colors.success,
          Icons.check_circle_outline_rounded,
        ),
      };

      final detectedSymptomLabels = scan != null
          ? scan.selectedSymptoms
                .where((idx) => idx >= 0 && idx < allSymptoms.length)
                .map((idx) => allSymptoms[idx])
                .toList()
          : <String>[];

      final customContent = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (scan != null) ...[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: riskColor.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: riskColor.withValues(alpha: 0.25)),
              ),
              child: Row(
                children: [
                  Icon(riskIcon, color: riskColor, size: 20),
                  const Gap(8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          riskLabel,
                          style: context.labelMediumTextStyle.copyWith(
                            fontWeight: FontWeight.w800,
                            color: riskColor,
                          ),
                        ),
                        const Gap(2),
                        Text(
                          tr.scan.symptomsDetected(count: scan.symptomsCount),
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
            if (detectedSymptomLabels.isNotEmpty) ...[
              const Gap(10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: detectedSymptomLabels.map((symptom) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: colors.backgroundSecondary,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: colors.borderLight),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: colors.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const Gap(6),
                        Text(
                          symptom,
                          style: context.labelSmallTextStyle.copyWith(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: colors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ],
          ],
          if (optical != null) ...[
            const Gap(10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colors.info.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: colors.info.withValues(alpha: 0.25)),
              ),
              child: Row(
                children: [
                  Icon(
                    optical.target.contains('finger')
                        ? Icons.front_hand_rounded
                        : Icons.remove_red_eye_rounded,
                    color: colors.info,
                    size: 20,
                  ),
                  const Gap(8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          optical.target.contains('finger')
                              ? tr.scan.fingerScanTitle
                              : tr.scan.eyeScanTitle,
                          style: context.labelMediumTextStyle.copyWith(
                            fontWeight: FontWeight.w800,
                            color: colors.textPrimary,
                          ),
                        ),
                        const Gap(2),
                        Text(
                          optical.pallorGrade == 'normal'
                              ? tr.scan.pallorNormal
                              : optical.pallorGrade == 'mildPallor'
                              ? tr.scan.pallorMild
                              : optical.pallorGrade == 'moderatePallor'
                              ? tr.scan.pallorModerate
                              : tr.scan.pallorSevere,
                          style: context.bodySmallTextStyle.copyWith(
                            color: colors.info,
                            fontWeight: FontWeight.w600,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      );

      final dateToShow = scan?.date ?? optical?.date;
      final dateStr = dateToShow != null
          ? '${dateToShow.year}/${dateToShow.month.toString().padLeft(2, '0')}/${dateToShow.day.toString().padLeft(2, '0')}'
          : '';

      return ScanHistoryStageCard(
        stageNumber: '1',
        title: tr.scan.stage1Title,
        description: tr.scan.stage1Desc,
        statusText: tr.scan.stageCompleted,
        statusColor: colors.success,
        statusIcon: Icons.check_circle_rounded,
        isCompleted: true,
        isCurrent: false,
        customContent: customContent,
        details: dateStr.isNotEmpty
            ? [tr.scan.lastScanDate(date: dateStr)]
            : const [],
        actionLabel: tr.scan.retakeScan,
        actionIcon: Icons.refresh_rounded,
        onActionTap: onStartSymptomsScan,
        secondaryActionLabel: onStartOpticalScan != null
            ? tr.scan.startOpticalScan
            : null,
        secondaryActionIcon: Icons.camera_alt_rounded,
        onSecondaryActionTap: onStartOpticalScan,
      );
    }

    return ScanHistoryStageCard(
      stageNumber: '1',
      title: tr.scan.stage1Title,
      description: tr.scan.stage1Desc,
      statusText: tr.scan.stageNotStarted,
      statusColor: colors.warning,
      statusIcon: Icons.pending_actions_rounded,
      isCompleted: false,
      isCurrent: true,
      details: [tr.scan.noSymptomScanYet, tr.scan.noSymptomScanDesc],
      actionLabel: tr.scan.startSymptomsScan,
      actionIcon: Icons.play_arrow_rounded,
      onActionTap: onStartSymptomsScan,
      secondaryActionLabel: onStartOpticalScan != null
          ? tr.scan.startOpticalScan
          : null,
      secondaryActionIcon: Icons.camera_alt_rounded,
      onSecondaryActionTap: onStartOpticalScan,
    );
  }
}
