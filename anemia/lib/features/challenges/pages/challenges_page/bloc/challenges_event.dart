part of 'challenges_bloc.dart';

sealed class ChallengesEvent extends Equatable {
  const ChallengesEvent();

  @override
  List<Object?> get props => [];
}

final class ChallengesRequested extends ChallengesEvent {
  final String userId;

  const ChallengesRequested({required this.userId});

  @override
  List<Object?> get props => [userId];
}

final class ChallengesDailyChallengeToggled extends ChallengesEvent {
  final String challengeId;
  final bool isCompleted;

  const ChallengesDailyChallengeToggled({
    required this.challengeId,
    required this.isCompleted,
  });

  @override
  List<Object?> get props => [challengeId, isCompleted];
}
