part of '../anemia_ui.dart';

const $anemiaToken = AnemiaToken();

final class AnemiaToken {
  const AnemiaToken();

  final color = const AnemiaColorToken();
  final textStyle = const AnemiaTextStyleToken();
  final radius = const AnemiaRadiusToken();
  final space = const AnemiaSpaceToken();
}

final class AnemiaColorToken {
  const AnemiaColorToken();

  ColorToken get primary => const ColorToken('color/primary');
  ColorToken get primaryDark => const ColorToken('color/primary-dark');
  ColorToken get primaryLight => const ColorToken('color/primary-light');

  ColorToken get textPrimary => const ColorToken('text/primary');
  ColorToken get textSecondary => const ColorToken('text/secondary');
  ColorToken get textMuted => const ColorToken('text/muted');
  ColorToken get textInverse => const ColorToken('text/inverse');

  ColorToken get backgroundPrimary => const ColorToken('background/primary');
  ColorToken get backgroundSecondary =>
      const ColorToken('background/secondary');
  ColorToken get backgroundSurface => const ColorToken('background/surface');

  ColorToken get borderDefault => const ColorToken('border/default');
  ColorToken get borderLight => const ColorToken('border/light');

  ColorToken get success => const ColorToken('color/success');
  ColorToken get warning => const ColorToken('color/warning');
  ColorToken get error => const ColorToken('color/error');
  ColorToken get info => const ColorToken('color/info');
}

final class AnemiaTextStyleToken {
  const AnemiaTextStyleToken();

  TextStyleToken get displayLarge => const TextStyleToken('text/display-large');
  TextStyleToken get displayMedium =>
      const TextStyleToken('text/display-medium');
  TextStyleToken get headlineLarge =>
      const TextStyleToken('text/headline-large');
  TextStyleToken get headlineMedium =>
      const TextStyleToken('text/headline-medium');
  TextStyleToken get headlineSmall =>
      const TextStyleToken('text/headline-small');
  TextStyleToken get bodyLarge => const TextStyleToken('text/body-large');
  TextStyleToken get bodyMedium => const TextStyleToken('text/body-medium');
  TextStyleToken get bodySmall => const TextStyleToken('text/body-small');
  TextStyleToken get labelLarge => const TextStyleToken('text/label-large');
  TextStyleToken get labelMedium => const TextStyleToken('text/label-medium');
  TextStyleToken get labelSmall => const TextStyleToken('text/label-small');
  TextStyleToken get buttonLabel => const TextStyleToken('text/button-label');
}

final class AnemiaRadiusToken {
  const AnemiaRadiusToken();

  RadiusToken get small => const RadiusToken('radius/sm');
  RadiusToken get medium => const RadiusToken('radius/md');
  RadiusToken get large => const RadiusToken('radius/lg');
  RadiusToken get extraLarge => const RadiusToken('radius/xl');
  RadiusToken get pill => const RadiusToken('radius/pill');
}

final class AnemiaSpaceToken {
  const AnemiaSpaceToken();

  SpaceToken get xxs => const SpaceToken('space/xxs');
  SpaceToken get xs => const SpaceToken('space/xs');
  SpaceToken get sm => const SpaceToken('space/sm');
  SpaceToken get md => const SpaceToken('space/md');
  SpaceToken get lg => const SpaceToken('space/lg');
  SpaceToken get xl => const SpaceToken('space/xl');
  SpaceToken get xxl => const SpaceToken('space/xxl');
}
