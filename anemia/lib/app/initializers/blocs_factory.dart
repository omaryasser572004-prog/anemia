import 'package:anemia_ui/anemia_ui.dart';

import '../../core/blocs/blocs.dart';
import '../models/app_blocs.dart';
import '../models/app_repositories.dart';

final class BlocsFactory {
  BlocsFactory._();

  static Future<AppBlocs> create({
    required AppRepositories repositories,
    UserEntity? user,
    String? languageCode,
    Brightness? brightness,
  }) => initBlocs(
    repositories: repositories,
    user: user,
    languageCode: languageCode,
    brightness: brightness,
  );

  static Future<AppBlocs> initBlocs({
    required AppRepositories repositories,
    UserEntity? user,
    String? languageCode,
    Brightness? brightness,
  }) async {
    final cacheRepository = repositories.cacheRepository;
    final authenticationRepository = repositories.authenticationRepository;

    final savedBrightness =
        brightness ??
        await AppBrightnessCubit.getSavedBrightness(cacheRepository);

    final resolvedLocale = languageCode != null
        ? (languageCode == 'en' ? AppLocale.en : AppLocale.ar)
        : await AppLocaleCubit.getSavedLocale(cacheRepository);

    // Apply saved locale to Slang
    LocaleSettings.setLocale(resolvedLocale);

    final appAuthenticationCubit = AppAuthenticationCubit(
      authenticationRepository: authenticationRepository,
      initialUser: user,
    );

    if (user == null) {
      await appAuthenticationCubit.checkAuthStatus();
    }

    final appBrightnessCubit = AppBrightnessCubit(
      cacheRepository: cacheRepository,
      initialBrightness: savedBrightness,
    );

    final appLocaleCubit = AppLocaleCubit(
      cacheRepository: cacheRepository,
      initialLocale: resolvedLocale,
    );

    final appMedicinesCubit = AppMedicinesCubit(
      medicineRepository: repositories.medicineRepository,
      notificationService: repositories.localNotificationService,
    );

    return AppBlocs(
      appAuthenticationCubit: appAuthenticationCubit,
      appBrightnessCubit: appBrightnessCubit,
      appLocaleCubit: appLocaleCubit,
      appMedicinesCubit: appMedicinesCubit,
    );
  }
}
