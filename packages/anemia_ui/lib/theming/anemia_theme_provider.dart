part of '../anemia_ui.dart';

class AnemiaThemeProvider extends StatelessWidget {
  final Brightness brightness;
  final Widget child;

  const AnemiaThemeProvider({
    super.key,
    this.brightness = Brightness.light,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return MixTheme(
      data: AnemiaThemes.fromBrightness(brightness),
      child: child,
    );
  }
}
