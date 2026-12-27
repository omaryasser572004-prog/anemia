import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class AppLocaleCubit extends Cubit<AppLocale> {
  final CacheRepository _cacheRepository;
  static const _localeKey = CacheKeys.locale;

  AppLocaleCubit({
    required CacheRepository cacheRepository,
    AppLocale initialLocale = AppLocale.ar,
  }) : _cacheRepository = cacheRepository,
       super(initialLocale);

  static Future<AppLocale> getSavedLocale(
    CacheRepository cacheRepository,
  ) async {
    final saved = await cacheRepository.get(_localeKey);
    if (saved == 'en') return AppLocale.en;
    return AppLocale.ar;
  }

  Future<void> setLocale(AppLocale locale) async {
    await _cacheRepository.put(_localeKey, locale.languageCode);
    LocaleSettings.setLocale(locale);
    emit(locale);
  }

  Future<void> toggleLocale() async {
    final next = state == AppLocale.ar ? AppLocale.en : AppLocale.ar;
    await setLocale(next);
  }
}
