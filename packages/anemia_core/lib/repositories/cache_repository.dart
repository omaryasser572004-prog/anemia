part of '../anemia_core.dart';

enum CacheRepositoryExceptionCode {
  unknown,
  failedToGet,
  failedToPut,
  failedToRemove,
  failedToClear,
}

final class CacheRepositoryException
    extends AnemiaException<CacheRepositoryExceptionCode> {
  CacheRepositoryException({required super.code, super.message});
}

abstract interface class CacheRepository {
  Future<void> initialize();

  Future<void> put(String key, String value);

  Future<String?> get(String key);

  Future<bool> containsKey(String key);

  Future<void> remove(String key);

  Future<void> clear();

  Future<List<String>> getAllKeys();

  Future<Map<String, String>> getAll();

  Future<void> putAll(Map<String, String> data);

  Future<void> removeAll(List<String> keys);

  Future<void> clearUserData();
}
