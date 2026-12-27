part of '../anemia_ui.dart';

extension AnemiaContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  bool get isDark => theme.brightness == Brightness.dark;

  AnemiaThemeColorPalette get colors =>
      isDark ? AnemiaThemeColorPalette.dark : AnemiaThemeColorPalette.light;

  MixThemeData get mixTheme => MixTheme.of(this);
  StyledTokens<ColorToken, Color> get mixColors => mixTheme.colors;
  StyledTokens<TextStyleToken, TextStyle> get mixTextStyles =>
      mixTheme.textStyles;
  StyledTokens<SpaceToken, double> get spaces => mixTheme.spaces;
  StyledTokens<RadiusToken, Radius> get radii => mixTheme.radii;

  TextStyle get displayLargeTextStyle =>
      mixTextStyles[$anemiaToken.textStyle.displayLarge]!;
  TextStyle get displayMediumTextStyle =>
      mixTextStyles[$anemiaToken.textStyle.displayMedium]!;
  TextStyle get headlineLargeTextStyle =>
      mixTextStyles[$anemiaToken.textStyle.headlineLarge]!;
  TextStyle get headlineMediumTextStyle =>
      mixTextStyles[$anemiaToken.textStyle.headlineMedium]!;
  TextStyle get headlineSmallTextStyle =>
      mixTextStyles[$anemiaToken.textStyle.headlineSmall]!;
  TextStyle get bodyLargeTextStyle =>
      mixTextStyles[$anemiaToken.textStyle.bodyLarge]!;
  TextStyle get bodyMediumTextStyle =>
      mixTextStyles[$anemiaToken.textStyle.bodyMedium]!;
  TextStyle get bodySmallTextStyle =>
      mixTextStyles[$anemiaToken.textStyle.bodySmall]!;
  TextStyle get labelLargeTextStyle =>
      mixTextStyles[$anemiaToken.textStyle.labelLarge]!;
  TextStyle get labelMediumTextStyle =>
      mixTextStyles[$anemiaToken.textStyle.labelMedium]!;
  TextStyle get labelSmallTextStyle =>
      mixTextStyles[$anemiaToken.textStyle.labelSmall]!;
  TextStyle get buttonLabelTextStyle =>
      mixTextStyles[$anemiaToken.textStyle.buttonLabel]!;

  BorderRadius get smallBorderRadius =>
      BorderRadius.all(radii[$anemiaToken.radius.small]!);
  BorderRadius get mediumBorderRadius =>
      BorderRadius.all(radii[$anemiaToken.radius.medium]!);
  BorderRadius get largeBorderRadius =>
      BorderRadius.all(radii[$anemiaToken.radius.large]!);
  BorderRadius get extraLargeBorderRadius =>
      BorderRadius.all(radii[$anemiaToken.radius.extraLarge]!);
  BorderRadius get pillBorderRadius =>
      BorderRadius.all(radii[$anemiaToken.radius.pill]!);

  Color get primaryColor => colors.primary;
  Color get surfaceColor => colors.backgroundSurface;
  Color get backgroundColor => colors.backgroundPrimary;
  Color get textPrimaryColor => colors.textPrimary;
  Color get textSecondaryColor => colors.textSecondary;
  Color get textMutedColor => colors.textMuted;
  Color get errorColor => colors.error;
  Color get successColor => colors.success;
  Color get warningColor => colors.warning;

  MediaQueryData get mediaQuery => MediaQuery.of(this);
  double get screenWidth => mediaQuery.size.width;
  double get screenHeight => mediaQuery.size.height;
  EdgeInsets get viewInsets => mediaQuery.viewInsets;
  EdgeInsets get padding => mediaQuery.padding;

  Translations get tr => t;

  String get languageCode =>
      Localizations.maybeLocaleOf(this)?.languageCode ?? 'ar';
  bool get isAr => languageCode == 'ar';

  String localizeNumbers(Object number) {
    var str = number.toString();
    if (!isAr) return str;
    const latin = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    for (var i = 0; i < latin.length; i++) {
      str = str.replaceAll(latin[i], arabic[i]);
    }
    return str;
  }

  String normalizeNumber(String input) {
    const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    const latin = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    var str = input.trim().replaceAll('،', '.').replaceAll(',', '.');
    for (var i = 0; i < arabic.length; i++) {
      str = str.replaceAll(arabic[i], latin[i]);
    }
    return str;
  }

  double? parseNormalizedDouble(String? input) {
    if (input == null || input.trim().isEmpty) return null;
    return double.tryParse(normalizeNumber(input));
  }

  int? parseNormalizedInt(String? input) {
    if (input == null || input.trim().isEmpty) return null;
    return int.tryParse(normalizeNumber(input));
  }

  String formatStreakDays(int days) {
    if (!isAr) {
      return '$days ${days == 1 ? "day" : "days"}';
    }
    final localized = localizeNumbers(days);
    if (days == 1) return 'يوم واحد';
    if (days == 2) return 'يومان';
    if (days >= 3 && days <= 10) return '$localized أيام';
    return '$localized يوماً';
  }

  String formatDosesProgress(int taken, int total) {
    final takenStr = localizeNumbers(taken);
    final totalStr = localizeNumbers(total);
    if (!isAr) {
      return '$taken of $total ${total == 1 ? "dose" : "doses"} completed';
    }
    if (total == 1) {
      return '$takenStr من $totalStr جرعة مكتملة';
    } else if (total == 2) {
      return '$takenStr من $totalStr جرعتين مكتملتين';
    } else if (total >= 3 && total <= 10) {
      return '$takenStr من $totalStr جرعات مكتملة';
    }
    return '$takenStr من $totalStr جرعة مكتملة';
  }

  String formatTime12Hour(String time) {
    final parts = time.split(':');
    if (parts.length != 2) return time;
    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour == null || minute == null) return time;

    final isAm = hour < 12;
    final hour12 = (hour % 12 == 0) ? 12 : (hour % 12);
    final hourStr = localizeNumbers(hour12.toString().padLeft(2, '0'));
    final minuteStr = localizeNumbers(minute.toString().padLeft(2, '0'));
    final period = isAr
        ? (isAm ? tr.medicine.am : tr.medicine.pm)
        : (isAm ? 'AM' : 'PM');
    return '$hourStr:$minuteStr $period';
  }

  String formatLastTaken(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final targetDate = DateTime(dateTime.year, dateTime.month, dateTime.day);
    final differenceDays = today.difference(targetDate).inDays;

    final timeStr = formatTime12Hour(
      '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}',
    );

    if (differenceDays == 0) {
      return tr.medicine.lastTakenToday(time: timeStr);
    } else if (differenceDays == 1) {
      return tr.medicine.lastTakenYesterday(time: timeStr);
    } else {
      final dateStr =
          '${localizeNumbers(dateTime.day)}/${localizeNumbers(dateTime.month)}';
      return tr.medicine.lastTakenDate(date: dateStr, time: timeStr);
    }
  }
}

extension OpticalScreeningTargetLocalizationExtension
    on OpticalScreeningTarget {
  String localizedName(Translations tr) => switch (this) {
    OpticalScreeningTarget.eyeConjunctiva => tr.scan.eyeConjunctiva,
    OpticalScreeningTarget.fingernail => tr.scan.fingernailBed,
    OpticalScreeningTarget.face => tr.scan.facePallor,
  };

  IconData get icon => switch (this) {
    OpticalScreeningTarget.eyeConjunctiva => Icons.remove_red_eye_rounded,
    OpticalScreeningTarget.fingernail => Icons.back_hand_rounded,
    OpticalScreeningTarget.face => Icons.face_rounded,
  };
}

extension OpticalPallorGradeLocalizationExtension on OpticalPallorGrade {
  String localizedName(Translations tr) => switch (this) {
    OpticalPallorGrade.normal => tr.scan.pallorNormal,
    OpticalPallorGrade.mildPallor => tr.scan.pallorMild,
    OpticalPallorGrade.moderatePallor => tr.scan.pallorModerate,
    OpticalPallorGrade.severePallor => tr.scan.pallorSevere,
  };

  Color statusColor(AnemiaThemeColorPalette colors) => switch (this) {
    OpticalPallorGrade.normal => colors.success,
    OpticalPallorGrade.mildPallor => colors.warning,
    OpticalPallorGrade.moderatePallor => colors.primary,
    OpticalPallorGrade.severePallor => colors.error,
  };

  IconData get statusIcon => switch (this) {
    OpticalPallorGrade.normal => Icons.check_circle_rounded,
    OpticalPallorGrade.mildPallor => Icons.info_rounded,
    OpticalPallorGrade.moderatePallor => Icons.warning_amber_rounded,
    OpticalPallorGrade.severePallor => Icons.error_outline_rounded,
  };
}

extension FoodAllergyLocalizationExtension on FoodAllergy {
  String localizedName(Translations tr) => switch (this) {
    FoodAllergy.favism => tr.profile.allergyFavism,
    FoodAllergy.gluten => tr.profile.allergyGluten,
    FoodAllergy.dairy => tr.profile.allergyDairy,
    FoodAllergy.eggs => tr.profile.allergyEggs,
    FoodAllergy.nuts => tr.profile.allergyNuts,
    FoodAllergy.seafood => tr.profile.allergySeafood,
    FoodAllergy.soy => tr.profile.allergySoy,
  };
}
