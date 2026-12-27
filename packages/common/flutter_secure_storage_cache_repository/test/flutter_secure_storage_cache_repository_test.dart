import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_secure_storage_cache_repository/flutter_secure_storage_cache_repository.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeFlutterSecureStorage extends Fake implements FlutterSecureStorage {
  final Map<String, String> _data = {};

  @override
  Future<void> write({
    required String key,
    required String? value,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    if (value != null) {
      _data[key] = value;
    } else {
      _data.remove(key);
    }
  }

  @override
  Future<String?> read({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    return _data[key];
  }

  @override
  Future<bool> containsKey({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    return _data.containsKey(key);
  }

  @override
  Future<void> delete({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    _data.remove(key);
  }

  @override
  Future<void> deleteAll({
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    _data.clear();
  }

  @override
  Future<Map<String, String>> readAll({
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    return Map<String, String>.from(_data);
  }
}

void main() {
  late FakeFlutterSecureStorage fakeStorage;
  late FlutterSecureStorageCacheRepository repository;

  setUp(() {
    fakeStorage = FakeFlutterSecureStorage();
    repository = FlutterSecureStorageCacheRepository(storage: fakeStorage);
  });

  group('FlutterSecureStorageCacheRepository', () {
    test('put and get store and retrieve values correctly', () async {
      await repository.put('test_key', 'test_val');
      final val = await repository.get('test_key');
      expect(val, 'test_val');
    });

    test(
      'containsKey returns true when key exists and false otherwise',
      () async {
        expect(await repository.containsKey('unknown'), isFalse);
        await repository.put('exists', '123');
        expect(await repository.containsKey('exists'), isTrue);
      },
    );

    test('remove deletes the specified key', () async {
      await repository.put('k1', 'v1');
      await repository.remove('k1');
      expect(await repository.get('k1'), isNull);
    });

    test('putAll and getAll handle multiple values', () async {
      await repository.putAll({'a': '1', 'b': '2'});
      final all = await repository.getAll();
      expect(all, {'a': '1', 'b': '2'});
    });

    test('removeAll removes list of keys', () async {
      await repository.putAll({'a': '1', 'b': '2', 'c': '3'});
      await repository.removeAll(['a', 'b']);
      final all = await repository.getAll();
      expect(all, {'c': '3'});
    });

    test('clear removes all entries', () async {
      await repository.putAll({'a': '1', 'b': '2'});
      await repository.clear();
      expect(await repository.getAll(), isEmpty);
    });
  });
}
