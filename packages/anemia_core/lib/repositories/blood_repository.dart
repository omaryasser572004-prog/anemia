part of '../anemia_core.dart';

enum BloodRepositoryExceptionCode {
  unknown,
  failedToGetBloodRecords,
  failedToGetLatestRecords,
  failedToAddBloodRecord,
  failedToUpdateBloodRecord,
  failedToDeleteBloodRecord,
  recordNotFound,
}

final class BloodRepositoryException
    extends AnemiaException<BloodRepositoryExceptionCode> {
  BloodRepositoryException({required super.code, super.message});
}

abstract interface class BloodRepository {
  Future<void> initialize();

  Stream<void> get changes;

  Future<List<BloodRecordEntity>> getBloodRecords({required String userId});

  Future<List<BloodRecordEntity>> getLatestRecords({
    required String userId,
    int limit = 5,
  });

  Future<void> addBloodRecord({required BloodRecordEntity record});

  Future<void> updateBloodRecord({required BloodRecordEntity record});

  Future<void> deleteBloodRecord({required String id});
}
