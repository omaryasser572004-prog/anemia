import 'package:anemia_core/anemia_core.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class FlutterSecureStorageCacheRepository implements CacheRepository {
  final FlutterSecureStorage _storage;
  final AnemiaLogger _logger = const AnemiaLogger(
    'FlutterSecureStorageCacheRepository',
  );

  FlutterSecureStorageCacheRepository({FlutterSecureStorage? storage})
    : _storage =
          storage ??
          const FlutterSecureStorage(
            aOptions: AndroidOptions(),
            iOptions: IOSOptions(
              accessibility: KeychainAccessibility.first_unlock_this_device,
            ),
          );

  @override
  Future<void> initialize() async {}

  @override
  Future<void> put(String key, String value) async {
    try {
      await _storage.write(key: key, value: value);
    } on PlatformException catch (error) {
      if (_isDuplicateItemException(error)) {
        _logger.info(
          'Duplicate item in keychain for key "$key". Deleting and retrying.',
        );
        await _storage.delete(key: key);
        await _storage.write(key: key, value: value);
        return;
      }
      rethrow;
    }
  }

  bool _isDuplicateItemException(PlatformException error) {
    final message = error.message ?? '';
    final code = error.code;

    return code == 'Unexpected security result code' ||
        message.contains('-25299') ||
        message.contains('already exists');
  }

  @override
  Future<String?> get(String key) async {
    try {
      return await _storage.read(key: key);
    } on PlatformException catch (error) {
      if (_isBadDecryptException(error)) {
        _logger.info(
          'BadPaddingException for key "$key". Deleting corrupted entry.',
        );
        await _storage.delete(key: key);
        return null;
      }
      rethrow;
    }
  }

  bool _isBadDecryptException(PlatformException error) {
    final message = error.message ?? '';
    final details = error.details?.toString() ?? '';

    return message.contains('BadPaddingException') ||
        message.contains('BAD_DECRYPT') ||
        details.contains('BadPaddingException') ||
        details.contains('BAD_DECRYPT');
  }

  @override
  Future<bool> containsKey(String key) async {
    return _storage.containsKey(key: key);
  }

  @override
  Future<void> remove(String key) async {
    await _storage.delete(key: key);
  }

  @override
  Future<void> clear() async {
    await _storage.deleteAll();
  }

  @override
  Future<List<String>> getAllKeys() async {
    final allValues = await _storage.readAll();
    return allValues.keys.toList();
  }

  @override
  Future<Map<String, String>> getAll() {
    return _storage.readAll();
  }

  @override
  Future<void> putAll(Map<String, String> data) async {
    for (final entry in data.entries) {
      await _storage.write(key: entry.key, value: entry.value);
    }
  }

  @override
  Future<void> removeAll(List<String> keys) async {
    for (final key in keys) {
      await _storage.delete(key: key);
    }
  }

  @override
  Future<void> clearUserData() async {
    _logger.info('Clearing all user data from secure storage...');

    try {
      for (final key in CacheKeys.userDataKeys) {
        await _storage.delete(key: key);
      }
      _logger.info('User data cleared successfully');
    } catch (error, stackTrace) {
      _logger.error('Failed to clear user data', error, stackTrace);
      rethrow;
    }
  }
}
