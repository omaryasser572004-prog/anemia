import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class ScanHistoryHeaderCard extends StatelessWidget {
  final int completedStagesCount;
  final int totalTestsLogged;

  const ScanHistoryHeaderCard({
    super.key,
    this.completedStagesCount = 0,
    this.totalTestsLogged = 0,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;
    final isAllCompleted = completedStagesCount == 3;
    final percent = ((completedStagesCount / 3.0) * 100).toInt();

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colors.primary.withValues(alpha: 0.12),
            colors.backgroundSecondary,
          ],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isAllCompleted
              ? colors.success.withValues(alpha: 0.3)
              : colors.primary.withValues(alpha: 0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: (isAllCompleted ? colors.success : colors.primary)
                      .withValues(alpha: 0.14),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isAllCompleted
                      ? Icons.verified_rounded
                      : Icons.health_and_safety_rounded,
                  color: isAllCompleted ? colors.success : colors.primary,
                  size: 24,
                ),
              ),
              const Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr.scan.scanHistory,
                      style: context.labelLargeTextStyle.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: colors.textPrimary,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const Gap(2),
                    Text(
                      tr.scan.scanHistorySubtitle,
                      style: context.bodySmallTextStyle.copyWith(
                        color: colors.textSecondary,
                        fontSize: 12,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Gap(14),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: colors.backgroundPrimary.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: colors.borderLight),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.track_changes_rounded,
                        size: 16,
                        color: isAllCompleted ? colors.success : colors.primary,
                      ),
                      const Gap(8),
                      Expanded(
                        child: Text(
                          isAllCompleted
                              ? tr.scan.allStagesCompleted
                              : tr.scan.protocolProgress(percent: percent),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.labelSmallTextStyle.copyWith(
                            fontWeight: FontWeight.w700,
                            color: isAllCompleted
                                ? colors.success
                                : colors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Gap(10),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: colors.backgroundPrimary.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: colors.borderLight),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.receipt_long_rounded,
                        size: 16,
                        color: colors.info,
                      ),
                      const Gap(8),
                      Expanded(
                        child: Text(
                          tr.scan.totalTestsLogged(count: totalTestsLogged),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.labelSmallTextStyle.copyWith(
                            fontWeight: FontWeight.w700,
                            color: colors.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
