part of '../anemia_ui.dart';

final class AnemiaThemes {
  AnemiaThemes._();

  static const String defaultFontFamily = 'Cairo';

  static final MixThemeData light = _buildThemeData(
    AnemiaThemeColorPalette.light,
  );

  static final MixThemeData dark = _buildThemeData(
    AnemiaThemeColorPalette.dark,
  );

  static MixThemeData fromBrightness([Brightness? brightness]) =>
      brightness == Brightness.dark ? dark : light;

  static MixThemeData _buildThemeData(
    AnemiaThemeColorPalette palette, {
    String fontFamily = defaultFontFamily,
  }) {
    final colorTokens = $anemiaToken.color;
    final textStyleTokens = $anemiaToken.textStyle;
    final radiusTokens = $anemiaToken.radius;
    final spaceTokens = $anemiaToken.space;

    return MixThemeData(
      colors: {
        colorTokens.primary: palette.primary,
        colorTokens.primaryDark: palette.primaryDark,
        colorTokens.primaryLight: palette.primaryLight,
        colorTokens.textPrimary: palette.textPrimary,
        colorTokens.textSecondary: palette.textSecondary,
        colorTokens.textMuted: palette.textMuted,
        colorTokens.textInverse: palette.textInverse,
        colorTokens.backgroundPrimary: palette.backgroundPrimary,
        colorTokens.backgroundSecondary: palette.backgroundSecondary,
        colorTokens.backgroundSurface: palette.backgroundSurface,
        colorTokens.borderDefault: palette.borderDefault,
        colorTokens.borderLight: palette.borderLight,
        colorTokens.success: palette.success,
        colorTokens.warning: palette.warning,
        colorTokens.error: palette.error,
        colorTokens.info: palette.info,
      },
      textStyles: {
        textStyleTokens.displayLarge: TextStyle(
          fontSize: 34,
          fontWeight: FontWeight.w700,
          color: palette.textPrimary,
          fontFamily: fontFamily,
        ),
        textStyleTokens.displayMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: palette.textPrimary,
          fontFamily: fontFamily,
        ),
        textStyleTokens.headlineLarge: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: palette.textPrimary,
          fontFamily: fontFamily,
        ),
        textStyleTokens.headlineMedium: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: palette.textPrimary,
          fontFamily: fontFamily,
        ),
        textStyleTokens.headlineSmall: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: palette.textPrimary,
          fontFamily: fontFamily,
        ),
        textStyleTokens.bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: palette.textPrimary,
          fontFamily: fontFamily,
        ),
        textStyleTokens.bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: palette.textSecondary,
          fontFamily: fontFamily,
        ),
        textStyleTokens.bodySmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: palette.textMuted,
          fontFamily: fontFamily,
        ),
        textStyleTokens.labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: palette.textPrimary,
          fontFamily: fontFamily,
        ),
        textStyleTokens.labelMedium: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: palette.textSecondary,
          fontFamily: fontFamily,
        ),
        textStyleTokens.labelSmall: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: palette.textMuted,
          fontFamily: fontFamily,
        ),
        textStyleTokens.buttonLabel: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: palette.textInverse,
          fontFamily: fontFamily,
        ),
      },
      radii: {
        radiusTokens.small: const Radius.circular(8),
        radiusTokens.medium: const Radius.circular(14),
        radiusTokens.large: const Radius.circular(20),
        radiusTokens.extraLarge: const Radius.circular(28),
        radiusTokens.pill: const Radius.circular(999),
      },
      spaces: {
        spaceTokens.xxs: 4.0,
        spaceTokens.xs: 8.0,
        spaceTokens.sm: 12.0,
        spaceTokens.md: 16.0,
        spaceTokens.lg: 24.0,
        spaceTokens.xl: 32.0,
        spaceTokens.xxl: 48.0,
      },
    );
  }

  static ThemeData buildMaterialTheme([
    Brightness brightness = Brightness.light,
    String fontFamily = defaultFontFamily,
  ]) {
    final isDark = brightness == Brightness.dark;
    final palette = isDark
        ? AnemiaThemeColorPalette.dark
        : AnemiaThemeColorPalette.light;

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: palette.primary,
      onPrimary: Colors.white,
      secondary: palette.primaryDark,
      onSecondary: Colors.white,
      error: palette.error,
      onError: Colors.white,
      surface: palette.backgroundSurface,
      onSurface: palette.textPrimary,
      surfaceContainerHighest: palette.backgroundSecondary,
      outline: palette.borderDefault,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      primaryColor: palette.primary,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: palette.backgroundPrimary,
      fontFamily: fontFamily,
      textTheme: TextTheme(
        displayLarge: TextStyle(
          fontSize: 34,
          fontWeight: FontWeight.w700,
          color: palette.textPrimary,
          fontFamily: fontFamily,
        ),
        displayMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: palette.textPrimary,
          fontFamily: fontFamily,
        ),
        headlineLarge: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: palette.textPrimary,
          fontFamily: fontFamily,
        ),
        headlineMedium: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: palette.textPrimary,
          fontFamily: fontFamily,
        ),
        headlineSmall: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: palette.textPrimary,
          fontFamily: fontFamily,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: palette.textPrimary,
          fontFamily: fontFamily,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: palette.textSecondary,
          fontFamily: fontFamily,
        ),
        bodySmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: palette.textMuted,
          fontFamily: fontFamily,
        ),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: palette.textPrimary,
          fontFamily: fontFamily,
        ),
        labelMedium: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: palette.textSecondary,
          fontFamily: fontFamily,
        ),
        labelSmall: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: palette.textMuted,
          fontFamily: fontFamily,
        ),
      ),
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: palette.backgroundPrimary,
        foregroundColor: palette.textPrimary,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: palette.textPrimary,
          fontFamily: fontFamily,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: palette.backgroundSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: palette.borderDefault, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: palette.backgroundSecondary,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: palette.borderDefault),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: palette.borderDefault),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: palette.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: palette.error, width: 1.5),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: palette.backgroundSurface,
        selectedItemColor: palette.primary,
        unselectedItemColor: palette.textMuted,
        elevation: 8,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
