import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class HomeScanHistoryCard extends StatelessWidget {
  final VoidCallback onTap;
  final int? completedStages;

  const HomeScanHistoryCard({
    super.key,
    required this.onTap,
    this.completedStages,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    final (badgeText, badgeColor) = switch (completedStages) {
      3 => (tr.scan.allStagesCompleted, colors.success),
      1 || 2 => (
        tr.scan.stageProgress(current: completedStages ?? 1, total: 3),
        colors.warning,
      ),
      0 => (tr.scan.stageNotStarted, colors.textMuted),
      _ => (tr.scan.stageInProgress, colors.warning),
    };

    return AnemiaCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.timeline_rounded,
              color: colors.primary,
              size: 24,
            ),
          ),
          const Gap(14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      tr.scan.scanHistory,
                      style: context.labelLargeTextStyle.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colors.textPrimary,
                      ),
                    ),
                    const Gap(8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: badgeColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        badgeText,
                        style: context.labelSmallTextStyle.copyWith(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: badgeColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const Gap(4),
                Text(
                  tr.scan.scanHistorySubtitle,
                  style: context.labelSmallTextStyle.copyWith(
                    color: colors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_ios_rounded,
            size: 16,
            color: colors.textMuted,
          ),
        ],
      ),
    );
  }
}
