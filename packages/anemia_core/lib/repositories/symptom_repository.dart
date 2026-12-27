part of '../anemia_core.dart';

enum SymptomRepositoryExceptionCode {
  unknown,
  failedToGetTodaySymptoms,
  failedToLogSymptom,
}

final class SymptomRepositoryException
    extends AnemiaException<SymptomRepositoryExceptionCode> {
  SymptomRepositoryException({required super.code, super.message});
}

abstract interface class SymptomRepository {
  Future<void> initialize();

  Future<SymptomRecordEntity?> getTodaySymptom({required String userId});

  Future<void> logSymptom({
    required String userId,
    required String emoji,
    required String label,
  });
}
