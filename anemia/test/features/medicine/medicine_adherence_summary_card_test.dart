import 'package:anemia/features/medicine/pages/medicine_list_page/widgets/medicine_adherence_summary_card/medicine_adherence_summary_card.dart';
import 'package:anemia/features/medicine/pages/medicine_list_page/widgets/medicine_card/medicine_card.dart';
import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUpAll(() {
    LocaleSettings.setLocale(AppLocale.ar);
  });

  Widget createTestWidget(Widget child) {
    return AnemiaThemeProvider(
      brightness: Brightness.light,
      child: MaterialApp(
        locale: const Locale('ar'),
        supportedLocales: const [Locale('ar'), Locale('en')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        home: Scaffold(body: child),
      ),
    );
  }

  group('MedicineAdherenceSummaryCard Day-based Progress', () {
    testWidgets(
      'calculates 100% progress when today doses are completed even with unscheduled medicine',
      (tester) async {
        final todayWeekday = DateTime.now().weekday;
        final offDay = todayWeekday == 7 ? 1 : todayWeekday + 1;

        final medicines = [
          MedicineEntity(
            id: '1',
            userId: 'u1',
            name: 'دوا 1',
            dose: 'قرص',
            time: '08:00',
            daysList: [todayWeekday],
            isTakenToday: true,
          ),
          MedicineEntity(
            id: '2',
            userId: 'u1',
            name: 'دوا 2',
            dose: 'قرص',
            time: '12:00',
            daysList: [todayWeekday],
            isTakenToday: true,
          ),
          // Medicine on another day that is NOT taken
          MedicineEntity(
            id: '3',
            userId: 'u1',
            name: 'دوا جمعة',
            dose: 'قرص',
            time: '08:00',
            daysList: [offDay],
            isTakenToday: false,
          ),
        ];

        await tester.pumpWidget(
          createTestWidget(MedicineAdherenceSummaryCard(medicines: medicines)),
        );
        await tester.pumpAndSettle();

        // Should show 100% since 2 of 2 today's doses are completed
        expect(find.text('100%'), findsOneWidget);
        expect(find.text('رائع! اكتملت جرعات اليوم 🎉'), findsOneWidget);
      },
    );

    testWidgets(
      'handles no doses scheduled for today gracefully with completion state',
      (tester) async {
        final todayWeekday = DateTime.now().weekday;
        final offDay = todayWeekday == 7 ? 1 : todayWeekday + 1;

        final medicines = [
          MedicineEntity(
            id: '1',
            userId: 'u1',
            name: 'دوا off-day',
            dose: 'قرص',
            time: '08:00',
            daysList: [offDay],
            isTakenToday: false,
          ),
        ];

        await tester.pumpWidget(
          createTestWidget(MedicineAdherenceSummaryCard(medicines: medicines)),
        );
        await tester.pumpAndSettle();

        expect(find.text('100%'), findsOneWidget);
        expect(find.text('لا توجد جرعات مجدولة لليوم'), findsOneWidget);
      },
    );
  });

  group('MedicineCard 12-hour and Day-based Status', () {
    testWidgets(
      'displays 12-hour formatted time and notScheduledToday for off-day medicine',
      (tester) async {
        final todayWeekday = DateTime.now().weekday;
        final offDay = todayWeekday == 7 ? 1 : todayWeekday + 1;

        final offDayMed = MedicineEntity(
          id: '1',
          userId: 'u1',
          name: 'فيتامين د',
          dose: 'نقط',
          time: '14:30',
          daysList: [offDay],
          isTakenToday: false,
        );

        await tester.pumpWidget(
          createTestWidget(
            MedicineCard(
              medicine: offDayMed,
              onToggleTaken: (_) {},
              onDelete: () {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        // 14:30 formatted to 12h: 02:30 مساءً
        expect(find.textContaining('مساءً'), findsOneWidget);
        // Off day status
        expect(find.text('غير مجدول اليوم'), findsOneWidget);
      },
    );

    testWidgets('displays last taken time when lastTakenAt is provided', (
      tester,
    ) async {
      final now = DateTime.now();
      final medWithLastTaken = MedicineEntity(
        id: '1',
        userId: 'u1',
        name: 'حديد',
        dose: 'قرص',
        time: '08:00',
        daysList: const [1, 2, 3, 4, 5, 6, 7],
        isTakenToday: true,
        lastTakenAt: now,
      );

      await tester.pumpWidget(
        createTestWidget(
          MedicineCard(
            medicine: medWithLastTaken,
            onToggleTaken: (_) {},
            onDelete: () {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.textContaining('آخر جرعة'), findsOneWidget);
    });
  });
}
