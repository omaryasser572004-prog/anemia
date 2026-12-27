import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AnemiaThemes & Mix Theme System', () {
    test('defaultFontFamily is Cairo', () {
      expect(AnemiaThemes.defaultFontFamily, 'Cairo');
    });

    test('buildMaterialTheme generates correct themes for light and dark', () {
      final lightTheme = AnemiaThemes.buildMaterialTheme(Brightness.light);
      final darkTheme = AnemiaThemes.buildMaterialTheme(Brightness.dark);

      expect(lightTheme.brightness, Brightness.light);
      expect(darkTheme.brightness, Brightness.dark);
      expect(lightTheme.textTheme.bodyMedium?.fontFamily, 'Cairo');
      expect(darkTheme.textTheme.bodyMedium?.fontFamily, 'Cairo');
    });

    test('fromBrightness returns correct palette', () {
      final light = AnemiaThemes.fromBrightness(Brightness.light);
      final dark = AnemiaThemes.fromBrightness(Brightness.dark);

      expect(light, equals(AnemiaThemes.light));
      expect(dark, equals(AnemiaThemes.dark));
    });

    testWidgets('AnemiaThemeProvider and extensions resolve correctly', (
      tester,
    ) async {
      late BuildContext capturedContext;

      await tester.pumpWidget(
        AnemiaThemeProvider(
          brightness: Brightness.light,
          child: MaterialApp(
            home: Builder(
              builder: (context) {
                capturedContext = context;
                return const SizedBox();
              },
            ),
          ),
        ),
      );

      expect(capturedContext.isDark, isFalse);
      expect(capturedContext.colors, equals(AnemiaThemeColorPalette.light));
      expect(capturedContext.headlineSmallTextStyle.fontFamily, 'Cairo');
    });
  });

  group('AnemiaBottomNavigationBar', () {
    testWidgets('renders all tabs and handles tap', (tester) async {
      int selectedIndex = 0;

      final items = [
        const AnemiaBottomNavigationBarItem(
          icon: Icons.home_outlined,
          activeIcon: Icons.home_rounded,
          label: 'Home',
        ),
        const AnemiaBottomNavigationBarItem(
          icon: Icons.bloodtype_outlined,
          activeIcon: Icons.bloodtype_rounded,
          label: 'Blood',
        ),
        const AnemiaBottomNavigationBarItem(
          icon: Icons.medication_outlined,
          activeIcon: Icons.medication_rounded,
          label: 'Medicine',
          badgeCount: 3,
        ),
      ];

      await tester.pumpWidget(
        AnemiaThemeProvider(
          brightness: Brightness.light,
          child: MaterialApp(
            home: Scaffold(
              bottomNavigationBar: StatefulBuilder(
                builder: (context, setState) {
                  return AnemiaBottomNavigationBar(
                    currentIndex: selectedIndex,
                    onTap: (index) {
                      setState(() => selectedIndex = index);
                    },
                    items: items,
                  );
                },
              ),
            ),
          ),
        ),
      );

      // Verify labels are displayed
      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Blood'), findsOneWidget);
      expect(find.text('Medicine'), findsOneWidget);

      // Verify badge count is rendered
      expect(find.text('3'), findsOneWidget);

      // Tap the second tab (Blood)
      await tester.tap(find.text('Blood'));
      await tester.pumpAndSettle();

      expect(selectedIndex, 1);
    });
  });
}
