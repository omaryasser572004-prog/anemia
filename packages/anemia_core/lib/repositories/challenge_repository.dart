part of '../anemia_core.dart';

enum ChallengeRepositoryExceptionCode {
  unknown,
  failedToGetChallenges,
  failedToUpdateProgress,
  challengeNotFound,
}

final class ChallengeRepositoryException
    extends AnemiaException<ChallengeRepositoryExceptionCode> {
  ChallengeRepositoryException({required super.code, super.message});
}

abstract interface class ChallengeRepository {
  Future<void> initialize();

  Future<List<ChallengeEntity>> getChallenges({required String userId});

  Future<void> updateProgress({
    required String userId,
    required ChallengeType type,
    required double increment,
  });

  Future<void> setProgress({
    required String userId,
    required ChallengeType type,
    required double value,
  });
}
