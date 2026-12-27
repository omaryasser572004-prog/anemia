import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AnemiaThemes', () {
    test('defines defaultFontFamily as Cairo', () {
      expect(AnemiaThemes.defaultFontFamily, 'Cairo');
    });

    test(
      'builds light Material theme with correct brightness and fontFamily',
      () {
        final theme = AnemiaThemes.buildMaterialTheme(Brightness.light);
        expect(theme.brightness, Brightness.light);
        expect(theme.textTheme.bodyMedium?.fontFamily, 'Cairo');
        expect(theme.textTheme.headlineLarge?.fontFamily, 'Cairo');
        expect(theme.appBarTheme.titleTextStyle?.fontFamily, 'Cairo');
        expect(theme.primaryColor, AnemiaThemeColorPalette.light.primary);
        expect(
          theme.scaffoldBackgroundColor,
          AnemiaThemeColorPalette.light.backgroundPrimary,
        );
      },
    );

    test(
      'builds dark Material theme with correct brightness and fontFamily',
      () {
        final theme = AnemiaThemes.buildMaterialTheme(Brightness.dark);
        expect(theme.brightness, Brightness.dark);
        expect(theme.textTheme.bodyMedium?.fontFamily, 'Cairo');
        expect(theme.textTheme.headlineLarge?.fontFamily, 'Cairo');
        expect(theme.appBarTheme.titleTextStyle?.fontFamily, 'Cairo');
        expect(theme.primaryColor, AnemiaThemeColorPalette.dark.primary);
        expect(
          theme.scaffoldBackgroundColor,
          AnemiaThemeColorPalette.dark.backgroundPrimary,
        );
      },
    );

    test(
      'fromBrightness returns corresponding light and dark MixThemeData',
      () {
        final lightMix = AnemiaThemes.fromBrightness(Brightness.light);
        final darkMix = AnemiaThemes.fromBrightness(Brightness.dark);

        expect(lightMix, AnemiaThemes.light);
        expect(darkMix, AnemiaThemes.dark);
        expect(lightMix, isNot(equals(darkMix)));
      },
    );
  });

  group('AnemiaContextExtensions Theme Integration', () {
    testWidgets(
      'resolves theme typography and dynamic properties correctly in light mode',
      (tester) async {
        late bool isDarkVal;
        late AnemiaThemeColorPalette colorsVal;
        late TextStyle headlineSmallStyle;
        late TextStyle bodyMediumStyle;
        late BorderRadius radiusVal;

        await tester.pumpWidget(
          AnemiaThemeProvider(
            brightness: Brightness.light,
            child: MaterialApp(
              theme: AnemiaThemes.buildMaterialTheme(Brightness.light),
              home: Builder(
                builder: (context) {
                  isDarkVal = context.isDark;
                  colorsVal = context.colors;
                  headlineSmallStyle = context.headlineSmallTextStyle;
                  bodyMediumStyle = context.bodyMediumTextStyle;
                  radiusVal = context.mediumBorderRadius;
                  return const Scaffold(body: SizedBox.shrink());
                },
              ),
            ),
          ),
        );

        expect(isDarkVal, isFalse);
        expect(colorsVal, AnemiaThemeColorPalette.light);
        expect(headlineSmallStyle.fontFamily, 'Cairo');
        expect(bodyMediumStyle.fontFamily, 'Cairo');
        expect(radiusVal, isNotNull);
      },
    );

    testWidgets(
      'resolves theme typography and dynamic properties correctly in dark mode',
      (tester) async {
        late bool isDarkVal;
        late AnemiaThemeColorPalette colorsVal;
        late TextStyle headlineSmallStyle;

        await tester.pumpWidget(
          AnemiaThemeProvider(
            brightness: Brightness.dark,
            child: MaterialApp(
              theme: AnemiaThemes.buildMaterialTheme(Brightness.dark),
              home: Builder(
                builder: (context) {
                  isDarkVal = context.isDark;
                  colorsVal = context.colors;
                  headlineSmallStyle = context.headlineSmallTextStyle;
                  return const Scaffold(body: SizedBox.shrink());
                },
              ),
            ),
          ),
        );

        expect(isDarkVal, isTrue);
        expect(colorsVal, AnemiaThemeColorPalette.dark);
        expect(headlineSmallStyle.fontFamily, 'Cairo');
      },
    );

    testWidgets('normalizes Arabic numerals and commas correctly', (
      tester,
    ) async {
      late String normalizedArabicDigits;
      late String normalizedArabicComma;
      late double? parsedArabicNumber;
      late double? parsedCommaNumber;
      late int? parsedArabicInt;

      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              normalizedArabicDigits = context.normalizeNumber('١٢.٥');
              normalizedArabicComma = context.normalizeNumber('12،5');
              parsedArabicNumber = context.parseNormalizedDouble('١٢.٥');
              parsedCommaNumber = context.parseNormalizedDouble('12,4');
              parsedArabicInt = context.parseNormalizedInt('٢٥');
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(normalizedArabicDigits, '12.5');
      expect(normalizedArabicComma, '12.5');
      expect(parsedArabicNumber, 12.5);
      expect(parsedCommaNumber, 12.4);
      expect(parsedArabicInt, 25);
    });

    testWidgets(
      'formats streak days and doses progress with proper Arabic grammar',
      (tester) async {
        late String streak1;
        late String streak2;
        late String streak5;
        late String streak14;
        late String doses1;
        late String doses2;
        late String doses5;

        await tester.pumpWidget(
          MaterialApp(
            locale: const Locale('ar'),
            supportedLocales: const [Locale('ar'), Locale('en')],
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
            home: Builder(
              builder: (context) {
                streak1 = context.formatStreakDays(1);
                streak2 = context.formatStreakDays(2);
                streak5 = context.formatStreakDays(5);
                streak14 = context.formatStreakDays(14);
                doses1 = context.formatDosesProgress(1, 1);
                doses2 = context.formatDosesProgress(2, 2);
                doses5 = context.formatDosesProgress(3, 5);
                return const SizedBox.shrink();
              },
            ),
          ),
        );

        expect(streak1, 'يوم واحد');
        expect(streak2, 'يومان');
        expect(streak5, '٥ أيام');
        expect(streak14, '١٤ يوماً');
        expect(doses1, '١ من ١ جرعة مكتملة');
        expect(doses2, '٢ من ٢ جرعتين مكتملتين');
        expect(doses5, '٣ من ٥ جرعات مكتملة');
      },
    );

    testWidgets(
      'formatTime12Hour and formatLastTaken format correctly in Arabic',
      (tester) async {
        String? timeAm;
        String? timePm;
        String? timeNoon;
        String? timeMidnight;
        String? lastTakenToday;

        await tester.pumpWidget(
          MaterialApp(
            locale: const Locale('ar'),
            supportedLocales: const [Locale('ar'), Locale('en')],
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
            home: Builder(
              builder: (context) {
                timeAm = context.formatTime12Hour('08:00');
                timePm = context.formatTime12Hour('14:30');
                timeNoon = context.formatTime12Hour('12:00');
                timeMidnight = context.formatTime12Hour('00:00');
                lastTakenToday = context.formatLastTaken(
                  DateTime(2026, 9, 13, 8, 0),
                );
                return const SizedBox.shrink();
              },
            ),
          ),
        );

        expect(timeAm, contains('٠٨:٠٠'));
        expect(timeAm, contains('صباحاً'));
        expect(timePm, contains('٠٢:٣٠'));
        expect(timePm, contains('مساءً'));
        expect(timeNoon, contains('١٢:٠٠'));
        expect(timeNoon, contains('مساءً'));
        expect(timeMidnight, contains('١٢:٠٠'));
        expect(timeMidnight, contains('صباحاً'));
        expect(lastTakenToday, isNotNull);
      },
    );
  });
}
