import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import '../../bloc/bloc.dart';

final class ScanHistoryActivityLog extends StatelessWidget {
  final List<BloodRecordEntity> bloodRecords;
  final AiScanData? aiScan;
  final OpticalScanData? opticalScan;
  final VoidCallback onAddBloodRecord;
  final VoidCallback onStartSymptomsScan;
  final VoidCallback? onStartOpticalScan;

  const ScanHistoryActivityLog({
    super.key,
    required this.bloodRecords,
    this.aiScan,
    this.opticalScan,
    required this.onAddBloodRecord,
    required this.onStartSymptomsScan,
    this.onStartOpticalScan,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    final hasNoRecords =
        bloodRecords.isEmpty && aiScan == null && opticalScan == null;

    if (hasNoRecords) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        decoration: BoxDecoration(
          color: colors.backgroundSecondary,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: colors.borderLight),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: colors.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.history_toggle_off_rounded,
                size: 32,
                color: colors.primary,
              ),
            ),
            const Gap(16),
            Text(
              tr.scan.historyLogEmpty,
              textAlign: TextAlign.center,
              style: context.labelLargeTextStyle.copyWith(
                fontWeight: FontWeight.w800,
                fontSize: 16,
                color: colors.textPrimary,
              ),
            ),
            const Gap(6),
            Text(
              tr.scan.historyLogEmptyDesc,
              textAlign: TextAlign.center,
              style: context.bodySmallTextStyle.copyWith(
                color: colors.textSecondary,
                height: 1.4,
              ),
            ),
            const Gap(20),
            Row(
              children: [
                Expanded(
                  child: AnemiaPrimaryButton(
                    label: tr.scan.startSymptomsScan,
                    icon: Icon(
                      Icons.auto_awesome_rounded,
                      size: 18,
                      color: colors.textInverse,
                    ),
                    onPressed: onStartSymptomsScan,
                  ),
                ),
                const Gap(10),
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: colors.primary,
                      side: BorderSide(
                        color: colors.primary.withValues(alpha: 0.5),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    icon: Icon(
                      Icons.add_rounded,
                      size: 18,
                      color: colors.primary,
                    ),
                    label: Text(
                      tr.scan.addBloodTest,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.labelMediumTextStyle.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colors.primary,
                        fontSize: 12,
                      ),
                    ),
                    onPressed: onAddBloodRecord,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              tr.scan.tabActivityHistory,
              style: context.labelLargeTextStyle.copyWith(
                fontWeight: FontWeight.w800,
                fontSize: 15,
                color: colors.textPrimary,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                color: colors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                tr.scan.totalTestsLogged(
                  count:
                      bloodRecords.length +
                      (aiScan != null ? 1 : 0) +
                      (opticalScan != null ? 1 : 0),
                ),
                style: context.labelSmallTextStyle.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.primary,
                  fontSize: 11,
                ),
              ),
            ),
          ],
        ),
        const Gap(12),

        // Recent Blood Records
        ...bloodRecords.map((record) => _buildBloodRecordCard(context, record)),

        // Recent AI Symptom Scan
        if (aiScan != null) _buildAiScanCard(context, aiScan!),

        // Recent Optical Scan
        if (opticalScan != null) _buildOpticalScanCard(context, opticalScan!),
      ],
    );
  }

  Widget _buildBloodRecordCard(BuildContext context, BloodRecordEntity record) {
    final colors = context.colors;
    final tr = context.tr;

    final hb = record.hemoglobin;
    final (statusText, statusColor) = switch (hb) {
      >= 12.0 => (tr.home.statusNormal, colors.success),
      >= 10.0 => (tr.home.statusMild, colors.warning),
      >= 8.0 => (tr.home.statusModerate, colors.warning),
      _ => (tr.home.statusSevere, colors.error),
    };

    final dateStr =
        '${record.date.year}/${record.date.month.toString().padLeft(2, '0')}/${record.date.day.toString().padLeft(2, '0')}';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.backgroundPrimary,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.borderLight),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.bloodtype_rounded,
                  color: statusColor,
                  size: 20,
                ),
              ),
              const Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr.scan.recordTypeBlood,
                      style: context.labelMediumTextStyle.copyWith(
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                        color: colors.textPrimary,
                      ),
                    ),
                    const Gap(2),
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today_rounded,
                          size: 11,
                          color: colors.textMuted,
                        ),
                        const Gap(4),
                        Text(
                          dateStr,
                          style: context.bodySmallTextStyle.copyWith(
                            color: colors.textMuted,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  statusText,
                  style: context.labelSmallTextStyle.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 11,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
          const Gap(12),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: colors.backgroundSecondary,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildMetricItem(
                  context,
                  'Hb',
                  '${record.hemoglobin.toStringAsFixed(1)} g/dL',
                  statusColor,
                ),
                Container(width: 1, height: 24, color: colors.borderLight),
                _buildMetricItem(
                  context,
                  'RBC',
                  '${record.rbc.toStringAsFixed(1)} M/µL',
                  colors.textPrimary,
                ),
                Container(width: 1, height: 24, color: colors.borderLight),
                _buildMetricItem(
                  context,
                  'MCV',
                  '${record.mcv.toStringAsFixed(0)} fL',
                  colors.textPrimary,
                ),
                if (record.ferritin > 0) ...[
                  Container(width: 1, height: 24, color: colors.borderLight),
                  _buildMetricItem(
                    context,
                    'Ferritin',
                    '${record.ferritin.toStringAsFixed(0)} ng/mL',
                    colors.textPrimary,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAiScanCard(BuildContext context, AiScanData scan) {
    final colors = context.colors;
    final tr = context.tr;

    final (riskLabel, riskColor, riskIcon) = switch (scan.riskLevel) {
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

    final dateStr =
        '${scan.date.year}/${scan.date.month.toString().padLeft(2, '0')}/${scan.date.day.toString().padLeft(2, '0')}';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.backgroundPrimary,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.borderLight),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: riskColor.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(riskIcon, color: riskColor, size: 20),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tr.scan.recordTypeSymptom,
                  style: context.labelMediumTextStyle.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                    color: colors.textPrimary,
                  ),
                ),
                const Gap(2),
                Text(
                  '${tr.scan.symptomsDetected(count: scan.symptomsCount)} • $dateStr',
                  style: context.bodySmallTextStyle.copyWith(
                    color: colors.textSecondary,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: riskColor.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              riskLabel,
              style: context.labelSmallTextStyle.copyWith(
                fontWeight: FontWeight.w800,
                fontSize: 11,
                color: riskColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOpticalScanCard(BuildContext context, OpticalScanData optical) {
    final colors = context.colors;
    final tr = context.tr;

    final dateStr =
        '${optical.date.year}/${optical.date.month.toString().padLeft(2, '0')}/${optical.date.day.toString().padLeft(2, '0')}';

    final isNormal = optical.pallorGrade == 'normal';
    final statusColor = isNormal ? colors.success : colors.warning;

    final pallorLabel = optical.pallorGrade == 'normal'
        ? tr.scan.pallorNormal
        : optical.pallorGrade == 'mildPallor'
        ? tr.scan.pallorMild
        : optical.pallorGrade == 'moderatePallor'
        ? tr.scan.pallorModerate
        : tr.scan.pallorSevere;

    final targetName = optical.target.contains('finger')
        ? tr.scan.fingerScanTitle
        : tr.scan.eyeScanTitle;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.backgroundPrimary,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.borderLight),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: colors.info.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              optical.target.contains('finger')
                  ? Icons.front_hand_rounded
                  : Icons.remove_red_eye_rounded,
              color: colors.info,
              size: 20,
            ),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tr.scan.recordTypeOptical,
                  style: context.labelMediumTextStyle.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                    color: colors.textPrimary,
                  ),
                ),
                const Gap(2),
                Text(
                  '$targetName • $dateStr',
                  style: context.bodySmallTextStyle.copyWith(
                    color: colors.textSecondary,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              pallorLabel,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.labelSmallTextStyle.copyWith(
                fontWeight: FontWeight.w800,
                fontSize: 11,
                color: statusColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricItem(
    BuildContext context,
    String label,
    String value,
    Color valueColor,
  ) {
    final colors = context.colors;

    return Column(
      children: [
        Text(
          label,
          style: context.labelSmallTextStyle.copyWith(
            color: colors.textMuted,
            fontSize: 10,
          ),
        ),
        const Gap(2),
        Text(
          value,
          style: context.labelSmallTextStyle.copyWith(
            fontWeight: FontWeight.w800,
            color: valueColor,
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}
