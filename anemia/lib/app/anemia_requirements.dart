import 'package:anemia_ui/anemia_ui.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import '../core/blocs/blocs.dart';
import '../core/routing/app_router.dart';
import '../firebase_options.dart';
import 'initializers/initializers.dart';
import 'models/models.dart';

final class AnemiaRequirements {
  final AppRepositories repositories;
  final AppBlocs blocs;
  final RouterConfig<Object> routerConfig;
  static const AnemiaLogger _logger = AnemiaLogger('AnemiaRequirements');

  const AnemiaRequirements({
    required this.repositories,
    required this.blocs,
    required this.routerConfig,
  });

  static Future<void> _initSystemUiStyle() async {
    WidgetsFlutterBinding.ensureInitialized();
    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    } catch (e, s) {
      _logger.error('Firebase initialize error or already initialized', e, s);
    }

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );

    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  static Future<AnemiaRequirements> initialize() async {
    await _initSystemUiStyle();

    final repositories = await RepositoriesFactory.initRepositories();
    final languageCode = RepositoriesFactory.initialLanguageCode;

    UserEntity? user;
    try {
      user = await repositories.authenticationRepository.getCurrentUser();
    } catch (e, s) {
      _logger.error('Failed to restore current user', e, s);
    }

    final blocs = await BlocsFactory.initBlocs(
      repositories: repositories,
      user: user,
      languageCode: languageCode,
    );

    final seenOnboarding = await repositories.cacheRepository.get(
      'hasSeenOnboarding',
    );
    final hasSeenOnboarding = seenOnboarding == 'true';
    final isAuthenticated =
        blocs.appAuthenticationCubit.state is AppAuthenticated;

    final routerConfig = AppRouter.createRouter(
      hasSeenOnboarding: hasSeenOnboarding,
      isAuthenticated: isAuthenticated,
    );

    return AnemiaRequirements(
      repositories: repositories,
      blocs: blocs,
      routerConfig: routerConfig,
    );
  }
}
