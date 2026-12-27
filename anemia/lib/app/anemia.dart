import 'dart:async';

import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../core/blocs/blocs.dart';
import 'anemia_requirements.dart';
import 'widgets/widgets.dart';

export 'models/models.dart';

typedef Anemia = AnemiaApp;

final class AnemiaApp extends StatefulWidget {
  const AnemiaApp({super.key});

  @override
  State<AnemiaApp> createState() => _AnemiaAppState();
}

final class _AnemiaAppState extends State<AnemiaApp>
    with WidgetsBindingObserver {
  static const _splashVisibleDuration = Duration(milliseconds: 1800);
  static const _splashFadeDuration = Duration(milliseconds: 350);
  static const _splashBackgroundColor = Color(0xFFFFFFFF);

  AnemiaRequirements? _requirements;
  Timer? _hideSplashTimer;
  Timer? _removeSplashTimer;
  bool _isInitializationComplete = false;
  bool _isMinimumSplashDurationComplete = false;
  bool _isSplashVisible = true;
  bool _showSplashOverlay = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      unawaited(_initializeRequirements());
      _hideSplashTimer = Timer(_splashVisibleDuration, _startHidingSplash);
    });
  }

  @override
  void dispose() {
    _hideSplashTimer?.cancel();
    _removeSplashTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _initializeRequirements() async {
    final requirements = await AnemiaRequirements.initialize();
    if (!mounted) return;

    setState(() {
      _requirements = requirements;
      _isInitializationComplete = true;
    });

    _tryCompleteStartup();
  }

  void _startHidingSplash() {
    if (!mounted) return;
    _isMinimumSplashDurationComplete = true;
    _tryCompleteStartup();
  }

  void _tryCompleteStartup() {
    if (!_showSplashOverlay ||
        !_isInitializationComplete ||
        !_isMinimumSplashDurationComplete) {
      return;
    }

    setState(() {
      _isSplashVisible = false;
    });

    _removeSplashTimer = Timer(_splashFadeDuration, () {
      if (!mounted) return;
      setState(() {
        _showSplashOverlay = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final requirements = _requirements;

    if (requirements == null) {
      return const AppStartupSplashShell(
        isVisible: true,
        fadeDuration: _splashFadeDuration,
        backgroundColor: _splashBackgroundColor,
      );
    }

    return Stack(
      alignment: Alignment.topLeft,
      children: [
        _InitializedAnemiaApp(requirements: requirements),
        if (_showSplashOverlay)
          Positioned.fill(
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Material(
                type: MaterialType.transparency,
                child: AppStartupSplashOverlay(
                  isVisible: _isSplashVisible,
                  fadeDuration: _splashFadeDuration,
                  backgroundColor: _splashBackgroundColor,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

final class _InitializedAnemiaApp extends StatelessWidget {
  final AnemiaRequirements requirements;

  const _InitializedAnemiaApp({required this.requirements});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: requirements.repositories.toProviders(),
      child: MultiBlocProvider(
        providers: requirements.blocs.toProviders(),
        child: TranslationProvider(
          child: BlocBuilder<AppBrightnessCubit, Brightness>(
            builder: (context, brightness) {
              return AnemiaThemeProvider(
                brightness: brightness,
                child: Builder(
                  builder: (context) {
                    final currentLocale = TranslationProvider.of(
                      context,
                    ).flutterLocale;

                    return MaterialApp.router(
                      key: ValueKey(
                        '${currentLocale.languageCode}_${brightness.name}',
                      ),
                      title: t.shared.appName,
                      theme: AnemiaThemes.buildMaterialTheme(Brightness.light),
                      darkTheme: AnemiaThemes.buildMaterialTheme(
                        Brightness.dark,
                      ),
                      themeMode: brightness == Brightness.dark
                          ? ThemeMode.dark
                          : ThemeMode.light,
                      debugShowCheckedModeBanner: false,
                      routerConfig: requirements.routerConfig,
                      locale: currentLocale,
                      supportedLocales: AppLocaleUtils.supportedLocales,
                      localizationsDelegates:
                          GlobalMaterialLocalizations.delegates,
                    );
                  },
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
