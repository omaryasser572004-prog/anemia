part of '../anemia_ui.dart';

final class AnemiaThemeColorPalette {
  final Color primary;
  final Color primaryDark;
  final Color primaryLight;

  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color textInverse;

  final Color backgroundPrimary;
  final Color backgroundSecondary;
  final Color backgroundSurface;

  final Color borderDefault;
  final Color borderLight;

  final Color success;
  final Color warning;
  final Color error;
  final Color info;

  const AnemiaThemeColorPalette({
    required this.primary,
    required this.primaryDark,
    required this.primaryLight,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.textInverse,
    required this.backgroundPrimary,
    required this.backgroundSecondary,
    required this.backgroundSurface,
    required this.borderDefault,
    required this.borderLight,
    required this.success,
    required this.warning,
    required this.error,
    required this.info,
  });

  static const light = AnemiaThemeColorPalette(
    primary: Color(0xFFD32F2F),
    primaryDark: Color(0xFF991B1B),
    primaryLight: Color(0xFFFEE2E2),
    textPrimary: Color(0xFF0F172A),
    textSecondary: Color(0xFF334155),
    textMuted: Color(0xFF64748B),
    textInverse: Color(0xFFFFFFFF),
    backgroundPrimary: Color(0xFFFFFFFF),
    backgroundSecondary: Color(0xFFF8FAFC),
    backgroundSurface: Color(0xFFFFFFFF),
    borderDefault: Color(0xFFE2E8F0),
    borderLight: Color(0xFFF1F5F9),
    success: Color(0xFF16A34A),
    warning: Color(0xFFD97706),
    error: Color(0xFFDC2626),
    info: Color(0xFF0284C7),
  );

  static const dark = AnemiaThemeColorPalette(
    primary: Color(0xFFEF4444),
    primaryDark: Color(0xFFDC2626),
    primaryLight: Color(0xFF7F1D1D),
    textPrimary: Color(0xFFF8FAFC),
    textSecondary: Color(0xFFCBD5E1),
    textMuted: Color(0xFF94A3B8),
    textInverse: Color(0xFF0F172A),
    backgroundPrimary: Color(0xFF0F172A),
    backgroundSecondary: Color(0xFF1E293B),
    backgroundSurface: Color(0xFF1E293B),
    borderDefault: Color(0xFF334155),
    borderLight: Color(0xFF1E293B),
    success: Color(0xFF22C55E),
    warning: Color(0xFFF59E0B),
    error: Color(0xFFEF4444),
    info: Color(0xFF38BDF8),
  );
}
