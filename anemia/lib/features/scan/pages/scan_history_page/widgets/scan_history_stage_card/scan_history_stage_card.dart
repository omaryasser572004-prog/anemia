import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class ScanHistoryStageCard extends StatelessWidget {
  final String stageNumber;
  final String title;
  final String description;
  final String statusText;
  final Color statusColor;
  final IconData statusIcon;
  final bool isCompleted;
  final bool isCurrent;
  final List<String> details;
  final Widget? customContent;
  final String? actionLabel;
  final VoidCallback? onActionTap;
  final IconData? actionIcon;
  final String? secondaryActionLabel;
  final VoidCallback? onSecondaryActionTap;
  final IconData? secondaryActionIcon;

  const ScanHistoryStageCard({
    super.key,
    required this.stageNumber,
    required this.title,
    required this.description,
    required this.statusText,
    required this.statusColor,
    required this.statusIcon,
    required this.isCompleted,
    required this.isCurrent,
    this.details = const [],
    this.customContent,
    this.actionLabel,
    this.onActionTap,
    this.actionIcon,
    this.secondaryActionLabel,
    this.onSecondaryActionTap,
    this.secondaryActionIcon,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.backgroundPrimary,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isCurrent
              ? colors.primary.withValues(alpha: 0.8)
              : isCompleted
              ? colors.success.withValues(alpha: 0.4)
              : colors.borderLight,
          width: isCurrent ? 1.8 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: isCurrent
                ? colors.primary.withValues(alpha: 0.08)
                : Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: isCompleted
                      ? colors.success
                      : isCurrent
                      ? colors.primary
                      : colors.backgroundSecondary,
                  shape: BoxShape.circle,
                  boxShadow: isCurrent
                      ? [
                          BoxShadow(
                            color: colors.primary.withValues(alpha: 0.35),
                            blurRadius: 6,
                          ),
                        ]
                      : null,
                ),
                child: Center(
                  child: Text(
                    stageNumber,
                    style: context.labelMediumTextStyle.copyWith(
                      fontWeight: FontWeight.w800,
                      color: isCompleted || isCurrent
                          ? Colors.white
                          : colors.textMuted,
                    ),
                  ),
                ),
              ),
              const Gap(12),
              Expanded(
                child: Text(
                  title,
                  style: context.labelLargeTextStyle.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                    color: colors.textPrimary,
                  ),
                ),
              ),
              const Gap(8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(statusIcon, size: 14, color: statusColor),
                    const Gap(4),
                    Text(
                      statusText,
                      style: context.labelSmallTextStyle.copyWith(
                        fontWeight: FontWeight.w800,
                        fontSize: 11,
                        color: statusColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Gap(10),
          Text(
            description,
            style: context.bodySmallTextStyle.copyWith(
              color: colors.textSecondary,
              fontSize: 12,
              height: 1.4,
            ),
          ),
          if (customContent != null) ...[const Gap(12), customContent!],
          if (details.isNotEmpty) ...[
            const Gap(12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colors.backgroundSecondary,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: colors.borderLight),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: details
                    .map(
                      (d) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Container(
                                width: 5,
                                height: 5,
                                decoration: BoxDecoration(
                                  color: isCompleted
                                      ? colors.success
                                      : colors.primary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                            const Gap(8),
                            Expanded(
                              child: Text(
                                d,
                                style: context.labelSmallTextStyle.copyWith(
                                  color: colors.textPrimary,
                                  fontSize: 12,
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
          if (actionLabel != null && onActionTap != null) ...[
            const Gap(14),
            if (secondaryActionLabel != null && onSecondaryActionTap != null)
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: colors.primary,
                        backgroundColor: colors.primary.withValues(alpha: 0.05),
                        side: BorderSide(
                          color: colors.primary.withValues(alpha: 0.4),
                          width: 1.2,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 10,
                        ),
                      ),
                      icon: Icon(
                        actionIcon ?? Icons.arrow_forward_rounded,
                        size: 16,
                        color: colors.primary,
                      ),
                      label: Text(
                        actionLabel!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.labelMediumTextStyle.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colors.primary,
                          fontSize: 12,
                        ),
                      ),
                      onPressed: onActionTap,
                    ),
                  ),
                  const Gap(10),
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: colors.textPrimary,
                        backgroundColor: colors.backgroundSecondary,
                        side: BorderSide(color: colors.borderDefault),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 10,
                        ),
                      ),
                      icon: Icon(
                        secondaryActionIcon ?? Icons.add_rounded,
                        size: 16,
                        color: colors.textSecondary,
                      ),
                      label: Text(
                        secondaryActionLabel!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.labelMediumTextStyle.copyWith(
                          fontWeight: FontWeight.w600,
                          color: colors.textPrimary,
                          fontSize: 12,
                        ),
                      ),
                      onPressed: onSecondaryActionTap,
                    ),
                  ),
                ],
              )
            else
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: colors.primary,
                    backgroundColor: colors.primary.withValues(alpha: 0.05),
                    side: BorderSide(
                      color: colors.primary.withValues(alpha: 0.4),
                      width: 1.2,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 14,
                    ),
                  ),
                  icon: Icon(
                    actionIcon ?? Icons.arrow_forward_rounded,
                    size: 18,
                    color: colors.primary,
                  ),
                  label: Text(
                    actionLabel!,
                    style: context.labelMediumTextStyle.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colors.primary,
                      fontSize: 13,
                    ),
                  ),
                  onPressed: onActionTap,
                ),
              ),
          ],
        ],
      ),
    );
  }
}
