import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class HomeHbCard extends StatelessWidget {
  final BloodRecordEntity? record;
  final VoidCallback onAddBloodRecord;

  const HomeHbCard({
    super.key,
    required this.record,
    required this.onAddBloodRecord,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;
    final r = record;

    if (r == null) {
      return AnemiaCard(
        color: colors.primary.withValues(alpha: 0.05),
        borderColor: colors.primary.withValues(alpha: 0.2),
        onTap: onAddBloodRecord,
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colors.primary.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.bloodtype_rounded,
                color: colors.primary,
                size: 28,
              ),
            ),
            const Gap(16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr.blood.noRecords,
                    style: context.labelLargeTextStyle.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: colors.textPrimary,
                    ),
                  ),
                  const Gap(4),
                  Text(
                    tr.blood.addRecord,
                    style: context.labelMediumTextStyle.copyWith(
                      fontSize: 13,
                      color: colors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: colors.primary,
            ),
          ],
        ),
      );
    }

    final hb = r.hemoglobin;
    final isCritical = hb > 0 && hb < 7.0;
    final (statusText, statusColor) = switch (hb) {
      < 7.0 && > 0 => (tr.home.statusCritical, colors.error),
      >= 12.0 => (tr.home.statusNormal, colors.success),
      >= 10.0 => (tr.home.statusMild, colors.warning),
      >= 8.0 => (tr.home.statusModerate, colors.warning),
      _ => (tr.home.statusSevere, colors.error),
    };

    return AnemiaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                tr.home.latestHb,
                style: context.labelLargeTextStyle.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colors.textSecondary,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  statusText,
                  style: context.labelMediumTextStyle.copyWith(
                    fontWeight: FontWeight.w700,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
          const Gap(12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                context.localizeNumbers(r.hemoglobin),
                style: context.displayLargeTextStyle.copyWith(
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  color: colors.textPrimary,
                ),
              ),
              const Gap(6),
              Text(
                tr.blood.hemoglobinUnit,
                style: context.labelLargeTextStyle.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colors.textMuted,
                ),
              ),
            ],
          ),
          if (isCritical) ...[
            const Gap(12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: colors.error.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: colors.error.withValues(alpha: 0.3)),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.warning_amber_rounded,
                    color: colors.error,
                    size: 18,
                  ),
                  const Gap(8),
                  Expanded(
                    child: Text(
                      tr.blood.criticalHbWarning,
                      style: context.bodySmallTextStyle.copyWith(
                        color: colors.error,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const Gap(16),
          Divider(color: colors.borderLight),
          const Gap(12),
          Row(
            children: [
              Expanded(
                child: _buildMetricItem(
                  context,
                  label: tr.blood.ferritin,
                  value: r.ferritin > 0
                      ? '${context.localizeNumbers(r.ferritin)} ${tr.blood.ferritinUnit}'
                      : '--',
                ),
              ),
              Container(width: 1, height: 28, color: colors.borderLight),
              Expanded(
                child: _buildMetricItem(
                  context,
                  label: tr.blood.mcv,
                  value: r.mcv > 0
                      ? '${context.localizeNumbers(r.mcv)} ${tr.blood.mcvUnit}'
                      : '--',
                ),
              ),
              if (r.mcv > 0 && r.rbc > 0) ...[
                Container(width: 1, height: 28, color: colors.borderLight),
                Expanded(
                  child: _buildMetricItem(
                    context,
                    label: tr.blood.mentzerIndex,
                    value: context.localizeNumbers(
                      (r.mcv / r.rbc).toStringAsFixed(1),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricItem(
    BuildContext context, {
    required String label,
    required String value,
  }) {
    final colors = context.colors;
    return Column(
      children: [
        Text(
          label,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.bodySmallTextStyle.copyWith(color: colors.textMuted),
        ),
        const Gap(4),
        Text(
          value,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.labelLargeTextStyle.copyWith(
            fontWeight: FontWeight.w700,
            color: colors.textPrimary,
          ),
        ),
      ],
    );
  }
}
