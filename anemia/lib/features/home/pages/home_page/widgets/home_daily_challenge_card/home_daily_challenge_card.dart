import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class HomeDailyChallengeCard extends StatelessWidget {
  final ChallengeEntity? challenge;
  final void Function(String challengeId, bool isCompleted) onToggle;
  final VoidCallback onOpenChallenges;

  const HomeDailyChallengeCard({
    super.key,
    required this.challenge,
    required this.onToggle,
    required this.onOpenChallenges,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;
    final c = challenge;

    if (c == null) {
      return const SizedBox.shrink();
    }

    final isCompleted = c.isCompleted;

    return AnemiaCard(
      onTap: onOpenChallenges,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF59E0B).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.emoji_events_rounded,
                  color: Color(0xFFF59E0B),
                  size: 20,
                ),
              ),
              const Gap(10),
              Expanded(
                child: Text(
                  tr.home.todayChallenge,
                  style: context.labelMediumTextStyle.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colors.textPrimary,
                    fontSize: 14,
                  ),
                ),
              ),
              if (isCompleted)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: colors.success.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.check_circle_rounded, size: 14, color: colors.success),
                      const Gap(4),
                      Text(
                        tr.home.completed,
                        style: context.labelSmallTextStyle.copyWith(
                          color: colors.success,
                          fontWeight: FontWeight.w700,
                          fontSize: 10.5,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const Gap(12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                c.badgeIcon,
                style: const TextStyle(fontSize: 26),
              ),
              const Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      c.title,
                      style: context.labelLargeTextStyle.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: colors.textPrimary,
                        decoration: isCompleted
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    const Gap(3),
                    Text(
                      c.description,
                      style: context.bodySmallTextStyle.copyWith(
                        color: colors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                    const Gap(8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: c.progress,
                        minHeight: 6,
                        backgroundColor: colors.backgroundSecondary,
                        valueColor: AlwaysStoppedAnimation(
                          isCompleted ? colors.success : const Color(0xFFF59E0B),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(8),
              Checkbox(
                value: isCompleted,
                activeColor: colors.success,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                onChanged: (val) {
                  HapticFeedback.selectionClick();
                  onToggle(c.id, val ?? false);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
