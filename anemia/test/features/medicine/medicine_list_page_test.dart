import 'package:anemia/features/medicine/pages/medicine_list_page/medicine_list_page.dart';
import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUpAll(() {
    LocaleSettings.setLocale(AppLocale.ar);
  });

  Widget buildAppWithPage(Widget page, {bool pushPage = false}) {
    return AnemiaThemeProvider(
      brightness: Brightness.light,
      child: MaterialApp(
        locale: const Locale('ar'),
        supportedLocales: const [Locale('ar'), Locale('en')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        home: pushPage
            ? Builder(
                builder: (context) => Scaffold(
                  body: Center(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(
                          context,
                        ).push(MaterialPageRoute<void>(builder: (_) => page));
                      },
                      child: const Text('Push Medicine Page'),
                    ),
                  ),
                ),
              )
            : page,
      ),
    );
  }

  group('MedicineListPage Navigation & Back Button Tests', () {
    testWidgets(
      'does not show back button when at root of navigator (canPop is false)',
      (tester) async {
        final page = MedicineListPage(
          medicines: const [],
          isLoading: false,
          onRefresh: () {},
          onAddMedicine: () {},
          onToggleTaken: (_, _) {},
          onDeleteMedicine: (_) {},
        );

        await tester.pumpWidget(buildAppWithPage(page, pushPage: false));
        await tester.pumpAndSettle();

        expect(find.byIcon(Icons.arrow_back_ios_new_rounded), findsNothing);
      },
    );

    testWidgets(
      'shows back button when pushed onto navigation stack and pops back on tap',
      (tester) async {
        final page = MedicineListPage(
          medicines: const [],
          isLoading: false,
          onRefresh: () {},
          onAddMedicine: () {},
          onToggleTaken: (_, _) {},
          onDeleteMedicine: (_) {},
        );

        await tester.pumpWidget(buildAppWithPage(page, pushPage: true));
        await tester.pumpAndSettle();

        expect(find.text('Push Medicine Page'), findsOneWidget);

        // Tap push button
        await tester.tap(find.text('Push Medicine Page'));
        await tester.pumpAndSettle();

        // Now MedicineListPage is active and canPop is true
        expect(find.byIcon(Icons.arrow_back_ios_new_rounded), findsOneWidget);

        // Tap back button
        await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
        await tester.pumpAndSettle();

        // Should return back to previous page
        expect(find.text('Push Medicine Page'), findsOneWidget);
        expect(find.byIcon(Icons.arrow_back_ios_new_rounded), findsNothing);
      },
    );
  });
}
