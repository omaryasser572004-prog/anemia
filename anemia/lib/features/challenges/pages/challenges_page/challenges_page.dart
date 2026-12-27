import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import 'widgets/widgets.dart';

final class ChallengesPage extends StatelessWidget {
  final List<ChallengeEntity> challenges;
  final ChallengeEntity? dailyChallenge;
  final void Function(String challengeId, bool isCompleted)? onToggleDailyChallenge;
  final bool isLoading;
  final bool hasError;
  final String? errorMessage;
  final VoidCallback onRefresh;

  const ChallengesPage({
    super.key,
    this.challenges = const [],
    this.dailyChallenge,
    this.onToggleDailyChallenge,
    this.isLoading = false,
    this.hasError = false,
    this.errorMessage,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return Scaffold(
      backgroundColor: colors.backgroundPrimary,
      appBar: AnemiaAppBar(title: tr.challenges.title),
      body: RefreshIndicator(
        onRefresh: () async => onRefresh(),
        color: colors.primary,
        child: isLoading && challenges.isEmpty
            ? const AnemiaLoadingIndicator()
            : hasError && challenges.isEmpty
            ? AnemiaErrorIndicator(
                message: errorMessage ?? tr.challenges.title,
                onRetry: onRefresh,
              )
            : challenges.isEmpty
            ? AnemiaEmptyState(
                icon: Icons.emoji_events_outlined,
                title: tr.challenges.title,
                subtitle: tr.challenges.emptySubtitle,
              )
            : ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                children: [
                  if (dailyChallenge != null) ...[
                    ChallengesDailyCard(
                      challenge: dailyChallenge!,
                      onToggle: onToggleDailyChallenge,
                    ),
                    const Gap(22),
                    Row(
                      children: [
                        Icon(
                          Icons.military_tech_rounded,
                          size: 18,
                          color: colors.primary,
                        ),
                        const Gap(8),
                        Text(
                          tr.challenges.title,
                          style: context.headlineSmallTextStyle.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: colors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                    const Gap(12),
                  ],
                  for (final challenge in challenges)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: ChallengeCard(challenge: challenge),
                    ),
                ],
              ),
      ),
    );
  }
}
