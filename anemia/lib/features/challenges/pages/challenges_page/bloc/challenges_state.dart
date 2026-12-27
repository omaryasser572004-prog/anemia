part of 'challenges_bloc.dart';

sealed class ChallengesPresentationEvent extends Equatable {
  const ChallengesPresentationEvent();

  @override
  List<Object?> get props => [];
}

final class ChallengesErrorPresentationEvent
    extends ChallengesPresentationEvent {
  final String message;

  const ChallengesErrorPresentationEvent(this.message);

  @override
  List<Object?> get props => [message];
}

enum ChallengesStatus { initial, loading, success, failure }

final class ChallengesState extends Equatable {
  final ChallengesStatus status;
  final List<ChallengeEntity> challenges;
  final ChallengeEntity? dailyChallenge;
  final String? errorMessage;

  const ChallengesState({
    this.status = ChallengesStatus.initial,
    this.challenges = const [],
    this.dailyChallenge,
    this.errorMessage,
  });

  ChallengesState copyWith({
    ChallengesStatus? status,
    List<ChallengeEntity>? challenges,
    ChallengeEntity? dailyChallenge,
    String? errorMessage,
  }) {
    return ChallengesState(
      status: status ?? this.status,
      challenges: challenges ?? this.challenges,
      dailyChallenge: dailyChallenge ?? this.dailyChallenge,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, challenges, dailyChallenge, errorMessage];
}
