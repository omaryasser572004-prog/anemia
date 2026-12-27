import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class ChallengeCard extends StatelessWidget {
  final ChallengeEntity challenge;

  const ChallengeCard({super.key, required this.challenge});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;
    final isDone = challenge.isCompleted;

    return AnemiaCard(
      borderColor: isDone
          ? colors.success.withValues(alpha: 0.4)
          : colors.borderDefault,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: isDone
                      ? colors.success.withValues(alpha: 0.12)
                      : colors.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    challenge.badgeIcon,
                    style: const TextStyle(fontSize: 24),
                  ),
                ),
              ),
              const Gap(14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      challenge.title,
                      style: context.labelLargeTextStyle.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: colors.textPrimary,
                      ),
                    ),
                    const Gap(2),
                    Text(
                      challenge.description,
                      style: context.bodySmallTextStyle.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (isDone)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: colors.success.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    tr.challenges.completed,
                    style: context.labelSmallTextStyle.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colors.success,
                    ),
                  ),
                ),
            ],
          ),
          const Gap(14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isDone ? tr.challenges.badgeEarned : tr.challenges.inProgress,
                style: context.labelMediumTextStyle.copyWith(
                  fontWeight: FontWeight.w600,
                  color: isDone ? colors.success : colors.textMuted,
                ),
              ),
              Directionality(
                textDirection: TextDirection.ltr,
                child: Text(
                  '${_formatValue(context, challenge.currentValue)} / ${_formatValue(context, challenge.targetValue)}',
                  style: context.labelMediumTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: colors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          const Gap(8),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: challenge.progress,
              minHeight: 8,
              backgroundColor: colors.backgroundSecondary,
              valueColor: AlwaysStoppedAnimation<Color>(
                isDone ? colors.success : colors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatValue(BuildContext context, double value) {
    final formatted = value == value.roundToDouble()
        ? value.toInt().toString()
        : value.toStringAsFixed(1);
    return context.localizeNumbers(formatted);
  }
}
