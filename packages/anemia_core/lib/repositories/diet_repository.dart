part of '../anemia_core.dart';

enum DietRepositoryExceptionCode {
  unknown,
  failedToGetIronRichFoods,
  failedToGenerateAiDietPlan,
}

final class DietRepositoryException
    extends AnemiaException<DietRepositoryExceptionCode> {
  DietRepositoryException({required super.code, super.message});
}

abstract interface class DietRepository {
  Future<void> initialize();

  Future<List<DietItemEntity>> getIronRichFoods();

  Future<String> generateAiDietPlan({
    required List<BloodRecordEntity> records,
    UserEntity? user,
  });
}
