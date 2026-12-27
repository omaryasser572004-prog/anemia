import 'package:anemia/features/scan/pages/scan_page/bloc/bloc.dart';
import 'package:anemia_core/anemia_core.dart';
import 'package:flutter_test/flutter_test.dart';

final class InMemoryCacheRepository implements CacheRepository {
  final Map<String, String> _data = {};

  @override
  Future<void> clear() async => _data.clear();

  @override
  Future<void> clearUserData() async => _data.clear();

  @override
  Future<bool> containsKey(String key) async => _data.containsKey(key);

  @override
  Future<String?> get(String key) async => _data[key];

  @override
  Future<Map<String, String>> getAll() async => Map.from(_data);

  @override
  Future<List<String>> getAllKeys() async => _data.keys.toList();

  @override
  Future<void> initialize() async {}

  @override
  Future<void> put(String key, String value) async => _data[key] = value;

  @override
  Future<void> putAll(Map<String, String> data) async => _data.addAll(data);

  @override
  Future<void> remove(String key) async => _data.remove(key);

  @override
  Future<void> removeAll(List<String> keys) async {
    for (final k in keys) {
      _data.remove(k);
    }
  }
}

void main() {
  late InMemoryCacheRepository cacheRepo;
  late ScanBloc bloc;

  setUp(() {
    cacheRepo = InMemoryCacheRepository();
    bloc = ScanBloc(cacheRepository: cacheRepo);
  });

  tearDown(() {
    bloc.close();
  });

  test('initial state has initial status', () {
    expect(bloc.state.status, equals(ScanStatus.initial));
  });

  test('ScanAiScanSaved writes to cache and emits success', () async {
    bloc.add(
      const ScanAiScanSaved(
        symptomsCount: 3,
        riskLevel: 'moderate',
        selectedSymptoms: [0, 2, 4],
      ),
    );

    await expectLater(
      bloc.stream,
      emitsInOrder([
        const ScanState(status: ScanStatus.saving),
        const ScanState(status: ScanStatus.success),
      ]),
    );

    expect(await cacheRepo.get('last_ai_scan_symptoms_count'), equals('3'));
    expect(await cacheRepo.get('last_ai_scan_risk_level'), equals('moderate'));
    expect(
      await cacheRepo.get('last_ai_scan_selected_symptoms'),
      equals('0,2,4'),
    );
    expect(await cacheRepo.get('last_ai_scan_date'), isNotNull);
  });
}
