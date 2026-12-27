import 'dart:ui';

import 'package:anemia_core/anemia_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class AppBrightnessCubit extends Cubit<Brightness> {
  final CacheRepository _cacheRepository;
  static const _brightnessKey = CacheKeys.brightness;

  AppBrightnessCubit({
    required CacheRepository cacheRepository,
    Brightness initialBrightness = Brightness.light,
  }) : _cacheRepository = cacheRepository,
       super(initialBrightness);

  static Future<Brightness> getSavedBrightness(
    CacheRepository cacheRepository,
  ) async {
    final saved = await cacheRepository.get(_brightnessKey);
    if (saved == 'dark') return Brightness.dark;
    return Brightness.light;
  }

  Future<void> toggleBrightness() async {
    final next = state == Brightness.dark ? Brightness.light : Brightness.dark;
    await _cacheRepository.put(
      _brightnessKey,
      next == Brightness.dark ? 'dark' : 'light',
    );
    emit(next);
  }

  Future<void> setBrightness(Brightness brightness) async {
    await _cacheRepository.put(
      _brightnessKey,
      brightness == Brightness.dark ? 'dark' : 'light',
    );
    emit(brightness);
  }
}
