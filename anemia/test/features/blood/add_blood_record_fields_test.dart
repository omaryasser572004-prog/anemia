import 'package:anemia/features/blood/pages/add_blood_record_page/add_blood_record_page.dart';
import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('en', null);
    LocaleSettings.setLocale(AppLocale.en);
  });

  testWidgets('AddBloodRecordPage renders all RBC panel and vitamin fields', (
    tester,
  ) async {
    final hbCtrl = TextEditingController();
    final rbcCtrl = TextEditingController();
    final mcvCtrl = TextEditingController();
    final hctCtrl = TextEditingController();
    final mchCtrl = TextEditingController();
    final mchcCtrl = TextEditingController();
    final rdwCtrl = TextEditingController();
    final plateletsCtrl = TextEditingController();
    final wbcCtrl = TextEditingController();
    final neutrophilsCtrl = TextEditingController();
    final lymphocytesCtrl = TextEditingController();
    final monocytesCtrl = TextEditingController();
    final eosinophilsCtrl = TextEditingController();
    final basophilsCtrl = TextEditingController();
    final ferritinCtrl = TextEditingController();
    final b12Ctrl = TextEditingController();
    final notesCtrl = TextEditingController();
    final formKey = GlobalKey<FormState>();

    await tester.pumpWidget(
      AnemiaThemeProvider(
        brightness: Brightness.light,
        child: TranslationProvider(
          child: MaterialApp(
            theme: AnemiaThemes.buildMaterialTheme(Brightness.light),
            home: Scaffold(
              body: AddBloodRecordPage(
                hemoglobinController: hbCtrl,
                rbcController: rbcCtrl,
                mcvController: mcvCtrl,
                hctController: hctCtrl,
                mchController: mchCtrl,
                mchcController: mchcCtrl,
                rdwController: rdwCtrl,
                plateletsController: plateletsCtrl,
                wbcController: wbcCtrl,
                neutrophilsController: neutrophilsCtrl,
                lymphocytesController: lymphocytesCtrl,
                monocytesController: monocytesCtrl,
                eosinophilsController: eosinophilsCtrl,
                basophilsController: basophilsCtrl,
                ferritinController: ferritinCtrl,
                b12Controller: b12Ctrl,
                notesController: notesCtrl,
                selectedDate: DateTime(2026, 9, 3),
                onPickDate: () {},
                onScanOcr: () {},
                onSave: () {},
                isLoading: false,
                isScanning: false,
                formKey: formKey,
              ),
            ),
          ),
        ),
      ),
    );

    // Verify all field labels are rendered
    expect(find.text('Hemoglobin (Hb)'), findsOneWidget);
    expect(find.text('Red Blood Cells (RBC)'), findsOneWidget);
    expect(find.text('Mean Corpuscular Volume (MCV)'), findsOneWidget);
    expect(find.text('Hematocrit (HCT)'), findsOneWidget);
    expect(find.text('Mean Corpuscular Hb (MCH)'), findsOneWidget);
    expect(find.text('Mean Corpuscular Hb Conc (MCHC)'), findsOneWidget);
    expect(find.text('Red Cell Distribution Width (RDW)'), findsOneWidget);
    expect(find.text('Ferritin'), findsOneWidget);
    expect(find.text('Vitamin B12'), findsOneWidget);

    // Enter values into RBC panel fields
    await tester.enterText(
      find.widgetWithText(AnemiaTextField, 'Hemoglobin (Hb)'),
      '14.2',
    );
    await tester.enterText(
      find.widgetWithText(AnemiaTextField, 'Hematocrit (HCT)'),
      '42.5',
    );
    await tester.enterText(
      find.widgetWithText(AnemiaTextField, 'Mean Corpuscular Hb (MCH)'),
      '30.1',
    );
    await tester.enterText(
      find.widgetWithText(AnemiaTextField, 'Mean Corpuscular Hb Conc (MCHC)'),
      '34.8',
    );
    await tester.enterText(
      find.widgetWithText(AnemiaTextField, 'Red Cell Distribution Width (RDW)'),
      '12.3',
    );

    expect(hbCtrl.text, '14.2');
    expect(hctCtrl.text, '42.5');
    expect(mchCtrl.text, '30.1');
    expect(mchcCtrl.text, '34.8');
    expect(rdwCtrl.text, '12.3');

    // Create BloodRecordEntity with new fields and verify data mapping
    final record = BloodRecordEntity(
      id: 'test_rec',
      userId: 'user_1',
      date: DateTime(2026, 9, 3),
      hemoglobin: double.parse(hbCtrl.text),
      rbc: 4.8,
      mcv: 88,
      ferritin: 45,
      b12: 320,
      hct: double.parse(hctCtrl.text),
      mch: double.parse(mchCtrl.text),
      mchc: double.parse(mchcCtrl.text),
      rdw: double.parse(rdwCtrl.text),
    );

    expect(record.hemoglobin, 14.2);
    expect(record.hct, 42.5);
    expect(record.mch, 30.1);
    expect(record.mchc, 34.8);
    expect(record.rdw, 12.3);
  });
}
