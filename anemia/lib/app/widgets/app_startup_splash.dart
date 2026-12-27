import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class AppStartupSplashShell extends StatelessWidget {
  final bool isVisible;
  final Duration fadeDuration;
  final Color backgroundColor;

  const AppStartupSplashShell({
    super.key,
    required this.isVisible,
    required this.fadeDuration,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AnemiaThemes.buildMaterialTheme(Brightness.light),
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          backgroundColor: backgroundColor,
          body: AppStartupSplashOverlay(
            isVisible: isVisible,
            fadeDuration: fadeDuration,
            backgroundColor: backgroundColor,
          ),
        ),
      ),
    );
  }
}

final class AppStartupSplashOverlay extends StatelessWidget {
  final bool isVisible;
  final Duration fadeDuration;
  final Color backgroundColor;

  const AppStartupSplashOverlay({
    super.key,
    required this.isVisible,
    required this.fadeDuration,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !isVisible,
      child: AnimatedOpacity(
        opacity: isVisible ? 1 : 0,
        duration: fadeDuration,
        curve: Curves.easeOut,
        child: ColoredBox(
          color: backgroundColor,
          child: const SizedBox.expand(
            child: Center(
              child: SingleChildScrollView(
                physics: NeverScrollableScrollPhysics(),
                child: _AppStartupSplashLogo(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

final class _AppStartupSplashLogo extends StatefulWidget {
  const _AppStartupSplashLogo();

  @override
  State<_AppStartupSplashLogo> createState() => _AppStartupSplashLogoState();
}

final class _AppStartupSplashLogoState extends State<_AppStartupSplashLogo>
    with SingleTickerProviderStateMixin {
  static double _persistedProgress = 0;
  static bool _hasCompleted = false;

  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
      value: _hasCompleted ? 1.0 : _persistedProgress,
    );
    _opacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0, 0.75, curve: Curves.easeOut),
    );
    _scale = Tween<double>(
      begin: 0.85,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

    _controller.addListener(() {
      _persistedProgress = _controller.value;
      if (_controller.isCompleted) {
        _hasCompleted = true;
      }
    });

    if (!_hasCompleted && _controller.value < 1.0) {
      _controller.forward(from: _persistedProgress);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFFD32F2F);

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _opacity.value,
          child: Transform.scale(scale: _scale.value, child: child),
        );
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: primaryColor.withValues(alpha: 0.1),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: primaryColor.withValues(alpha: 0.15),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const Center(
              child: Icon(
                Icons.bloodtype_rounded,
                size: 52,
                color: primaryColor,
              ),
            ),
          ),
          const Gap(20),
          Text(
            t.shared.appName,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
            ),
          ),
          const Gap(16),
          SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation<Color>(
                primaryColor.withValues(alpha: 0.7),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
