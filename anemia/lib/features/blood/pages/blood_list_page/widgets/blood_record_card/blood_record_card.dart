import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class BloodRecordCard extends StatelessWidget {
  final BloodRecordEntity record;
  final VoidCallback onDelete;

  const BloodRecordCard({
    super.key,
    required this.record,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    final hb = record.hemoglobin;
    final isCritical = hb > 0 && hb < 7.0;
    final (statusText, statusColor) = switch (hb) {
      < 7.0 && > 0 => (tr.home.statusCritical, colors.error),
      >= 12.0 => (tr.home.statusNormal, colors.success),
      >= 10.0 => (tr.home.statusMild, colors.warning),
      >= 8.0 => (tr.home.statusModerate, colors.warning),
      _ => (tr.home.statusSevere, colors.error),
    };

    final dateStr =
        '${record.date.year}-${record.date.month.toString().padLeft(2, '0')}-${record.date.day.toString().padLeft(2, '0')}';

    final metrics = <Widget>[
      if (record.ferritin > 0)
        Text(
          '${tr.blood.ferritin}: ${context.localizeNumbers(record.ferritin)} ${tr.blood.ferritinUnit}',
          style: context.bodySmallTextStyle.copyWith(color: colors.textMuted),
        ),
      if (record.mcv > 0)
        Text(
          '${tr.blood.mcv}: ${context.localizeNumbers(record.mcv)} ${tr.blood.mcvUnit}',
          style: context.bodySmallTextStyle.copyWith(color: colors.textMuted),
        ),
      if (record.rbc > 0)
        Text(
          '${tr.blood.rbc}: ${context.localizeNumbers(record.rbc)} ${tr.blood.rbcUnit}',
          style: context.bodySmallTextStyle.copyWith(color: colors.textMuted),
        ),
      if (record.hct > 0)
        Text(
          '${tr.blood.hct}: ${context.localizeNumbers(record.hct)} ${tr.blood.hctUnit}',
          style: context.bodySmallTextStyle.copyWith(color: colors.textMuted),
        ),
      if (record.mch > 0)
        Text(
          '${tr.blood.mch}: ${context.localizeNumbers(record.mch)} ${tr.blood.mchUnit}',
          style: context.bodySmallTextStyle.copyWith(color: colors.textMuted),
        ),
      if (record.mchc > 0)
        Text(
          '${tr.blood.mchc}: ${context.localizeNumbers(record.mchc)} ${tr.blood.mchcUnit}',
          style: context.bodySmallTextStyle.copyWith(color: colors.textMuted),
        ),
      if (record.rdw > 0)
        Text(
          '${tr.blood.rdw}: ${context.localizeNumbers(record.rdw)} ${tr.blood.rdwUnit}',
          style: context.bodySmallTextStyle.copyWith(color: colors.textMuted),
        ),
      if (record.mcv > 0 && record.rbc > 0)
        Text(
          '${tr.blood.mentzerIndex}: ${context.localizeNumbers((record.mcv / record.rbc).toStringAsFixed(1))}',
          style: context.bodySmallTextStyle.copyWith(color: colors.textMuted),
        ),
      if (record.b12 > 0)
        Text(
          '${tr.blood.b12}: ${context.localizeNumbers(record.b12)} ${tr.blood.b12Unit}',
          style: context.bodySmallTextStyle.copyWith(color: colors.textMuted),
        ),
      if (record.platelets > 0)
        Text(
          '${tr.blood.platelets}: ${context.localizeNumbers(record.platelets)} ${tr.blood.plateletsUnit}',
          style: context.bodySmallTextStyle.copyWith(color: colors.textMuted),
        ),
      if (record.wbc > 0)
        Text(
          '${tr.blood.wbc}: ${context.localizeNumbers(record.wbc)} ${tr.blood.wbcUnit}',
          style: context.bodySmallTextStyle.copyWith(color: colors.textMuted),
        ),
      if (record.neutrophils > 0)
        Text(
          '${tr.blood.neutrophils}: ${context.localizeNumbers(record.neutrophils)}%',
          style: context.bodySmallTextStyle.copyWith(color: colors.textMuted),
        ),
      if (record.lymphocytes > 0)
        Text(
          '${tr.blood.lymphocytes}: ${context.localizeNumbers(record.lymphocytes)}%',
          style: context.bodySmallTextStyle.copyWith(color: colors.textMuted),
        ),
    ];

    final notes = record.notes?.trim();

    return AnemiaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_rounded,
                    size: 16,
                    color: colors.textMuted,
                  ),
                  const Gap(6),
                  Text(
                    dateStr,
                    style: context.labelMediumTextStyle.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: colors.textSecondary,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      statusText,
                      style: context.labelSmallTextStyle.copyWith(
                        fontWeight: FontWeight.w700,
                        color: statusColor,
                      ),
                    ),
                  ),
                  const Gap(6),
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: Icon(
                      Icons.delete_outline_rounded,
                      size: 18,
                      color: colors.textMuted,
                    ),
                    onPressed: onDelete,
                  ),
                ],
              ),
            ],
          ),
          const Gap(12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                tr.blood.hemoglobin,
                style: context.labelLargeTextStyle.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colors.textSecondary,
                ),
              ),
              const Spacer(),
              Text(
                context.localizeNumbers(record.hemoglobin),
                style: context.headlineMediumTextStyle.copyWith(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: colors.textPrimary,
                ),
              ),
              const Gap(4),
              Text(
                tr.blood.hemoglobinUnit,
                style: context.bodySmallTextStyle.copyWith(
                  color: colors.textMuted,
                ),
              ),
            ],
          ),
          if (isCritical) ...[
            const Gap(8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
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
                    size: 16,
                  ),
                  const Gap(6),
                  Expanded(
                    child: Text(
                      tr.blood.criticalHbWarning,
                      style: context.bodySmallTextStyle.copyWith(
                        color: colors.error,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (metrics.isNotEmpty) ...[
            const Gap(10),
            Divider(color: colors.borderLight),
            const Gap(8),
            SizedBox(
              width: double.infinity,
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                spacing: 8,
                runSpacing: 4,
                children: metrics,
              ),
            ),
          ],
          if (notes != null && notes.isNotEmpty) ...[
            const Gap(8),
            Text(
              '${tr.blood.notes}: $notes',
              style: context.bodySmallTextStyle.copyWith(
                fontStyle: FontStyle.italic,
                color: colors.textSecondary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
