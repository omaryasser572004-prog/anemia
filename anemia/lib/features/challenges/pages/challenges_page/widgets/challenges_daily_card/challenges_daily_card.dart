import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class ChallengesDailyCard extends StatelessWidget {
  final ChallengeEntity challenge;
  final void Function(String challengeId, bool isCompleted)? onToggle;

  const ChallengesDailyCard({
    super.key,
    required this.challenge,
    this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;
    final isDone = challenge.isCompleted;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFFF59E0B).withValues(alpha: 0.14),
            colors.backgroundSecondary,
          ],
        ),
        border: Border.all(
          color: isDone
              ? colors.success.withValues(alpha: 0.4)
              : const Color(0xFFF59E0B).withValues(alpha: 0.35),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFF59E0B).withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF59E0B).withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.star_rounded,
                    color: Color(0xFFF59E0B),
                    size: 20,
                  ),
                ),
                const Gap(10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tr.home.todayChallenge,
                        style: context.labelSmallTextStyle.copyWith(
                          color: const Color(0xFFF59E0B),
                          fontWeight: FontWeight.w700,
                          fontSize: 11,
                        ),
                      ),
                      Text(
                        challenge.title,
                        style: context.labelLargeTextStyle.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                          color: colors.textPrimary,
                          decoration: isDone
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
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
                      color: colors.success.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.check_circle_rounded,
                          size: 14,
                          color: colors.success,
                        ),
                        const Gap(4),
                        Text(
                          tr.home.completed,
                          style: context.labelSmallTextStyle.copyWith(
                            color: colors.success,
                            fontWeight: FontWeight.w700,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                if (onToggle != null) ...[
                  const Gap(6),
                  Checkbox(
                    value: isDone,
                    activeColor: colors.success,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                    onChanged: (val) {
                      HapticFeedback.selectionClick();
                      onToggle?.call(challenge.id, val ?? false);
                    },
                  ),
                ],
              ],
            ),
            const Gap(10),
            Text(
              challenge.description,
              style: context.bodySmallTextStyle.copyWith(
                color: colors.textSecondary,
                fontSize: 12.5,
              ),
            ),
            const Gap(12),
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: challenge.progress,
                      minHeight: 7,
                      backgroundColor: colors.backgroundSecondary,
                      valueColor: AlwaysStoppedAnimation(
                        isDone ? colors.success : const Color(0xFFF59E0B),
                      ),
                    ),
                  ),
                ),
                const Gap(12),
                Text(
                  '${(challenge.progress * 100).toInt()}%',
                  style: context.labelSmallTextStyle.copyWith(
                    fontWeight: FontWeight.w700,
                    color: isDone ? colors.success : const Color(0xFFF59E0B),
                  ),
                ),
              ],
            ),
          ],
        ),
    );
  }
}

