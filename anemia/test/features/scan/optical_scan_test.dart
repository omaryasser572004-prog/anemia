import 'dart:ui' as ui;

import 'package:anemia/core/services/optical_screening_service.dart';
import 'package:anemia/features/scan/pages/optical_scan_page/optical_scan_page.dart';
import 'package:anemia/features/scan/pages/optical_scan_page/widgets/widgets.dart';
import 'package:anemia/features/scan/pages/scan_page/scan_page.dart';
import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _buildTestApp(Widget child) {
  return AnemiaThemeProvider(
    brightness: Brightness.light,
    child: TranslationProvider(
      child: MaterialApp(
        theme: AnemiaThemes.buildMaterialTheme(Brightness.light),
        home: child,
      ),
    ),
  );
}

void main() {
  setUpAll(() {
    LocaleSettings.setLocale(AppLocale.en);
  });

  group('OpticalScreeningService Unit Tests', () {
    test(
      'analyzes synthetic image bytes and returns valid OpticalScreeningResult',
      () async {
        final service = OpticalScreeningService();

        // Generate a 50x50 synthetic RGBA image with healthy red tissue
        final recorder = ui.PictureRecorder();
        final canvas = Canvas(recorder, const Rect.fromLTWH(0, 0, 50, 50));
        final paint = Paint()..color = const Color(0xFFE53935); // Healthy red
        canvas.drawRect(const Rect.fromLTWH(0, 0, 50, 50), paint);
        final picture = recorder.endRecording();
        final image = await picture.toImage(50, 50);
        final pngByteData = await image.toByteData(
          format: ui.ImageByteFormat.png,
        );
        final bytes = pngByteData!.buffer.asUint8List();

        final result = await service.analyzeImageBytes(
          imageBytes: bytes,
          target: OpticalScreeningTarget.eyeConjunctiva,
        );

        expect(result.target, OpticalScreeningTarget.eyeConjunctiva);
        expect(result.erythemaIndex, greaterThan(0));
        expect(result.rednessRatio, greaterThan(0.3));
        expect(result.confidence, greaterThanOrEqualTo(0.8));
        expect(result.estimatedHbRange.isNotEmpty, isTrue);
      },
    );

    test('classifies fingernail pallor target correctly', () async {
      final service = OpticalScreeningService();

      // Pale/whitish synthetic tissue
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder, const Rect.fromLTWH(0, 0, 50, 50));
      final paint = Paint()..color = const Color(0xFFE0E0E0); // Pale grey/white
      canvas.drawRect(const Rect.fromLTWH(0, 0, 50, 50), paint);
      final picture = recorder.endRecording();
      final image = await picture.toImage(50, 50);
      final pngByteData = await image.toByteData(
        format: ui.ImageByteFormat.png,
      );
      final bytes = pngByteData!.buffer.asUint8List();

      final result = await service.analyzeImageBytes(
        imageBytes: bytes,
        target: OpticalScreeningTarget.fingernail,
      );

      expect(result.target, OpticalScreeningTarget.fingernail);
      expect(result.isPallorDetected, isTrue);
    });
  });

  group('OpticalScanPage Widget Tests', () {
    testWidgets(
      'renders target selector, guidance instructions, and viewfinder',
      (tester) async {
        tester.view.physicalSize = const Size(800, 1400);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        OpticalScreeningTarget selectedTarget =
            OpticalScreeningTarget.eyeConjunctiva;
        bool cameraTapped = false;
        bool galleryTapped = false;

        await tester.pumpWidget(
          _buildTestApp(
            StatefulBuilder(
              builder: (context, setState) {
                return OpticalScanPage(
                  currentTarget: selectedTarget,
                  imagePath: null,
                  isAnalyzing: false,
                  onTargetChanged: (target) {
                    setState(() {
                      selectedTarget = target;
                    });
                  },
                  onPickCamera: () => cameraTapped = true,
                  onPickGallery: () => galleryTapped = true,
                  onRetake: () {},
                  onAnalyze: () {},
                );
              },
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 200));

        // Verify Eye Conjunctiva is selected by default
        expect(find.text(t.scan.eyeConjunctiva), findsWidgets);
        expect(find.text(t.scan.fingernailBed), findsOneWidget);
        expect(find.text(t.scan.facePallor), findsOneWidget);
        expect(find.text(t.scan.eyeGuideTitle), findsOneWidget);

        // Tap Fingernail Bed segment
        await tester.tap(find.text(t.scan.fingernailBed));
        await tester.pump(const Duration(milliseconds: 200));

        expect(selectedTarget, OpticalScreeningTarget.fingernail);
        expect(find.text(t.scan.fingerGuideTitle), findsOneWidget);

        // Tap Face Pallor segment
        await tester.tap(find.text(t.scan.facePallor));
        await tester.pump(const Duration(milliseconds: 200));

        expect(selectedTarget, OpticalScreeningTarget.face);
        expect(find.text(t.scan.faceGuideTitle), findsOneWidget);

        // Tap Camera button
        await tester.tap(find.text(t.blood.takePhotoCamera));
        expect(cameraTapped, isTrue);

        // Tap Gallery button
        await tester.tap(find.text(t.blood.chooseFromGallery));
        expect(galleryTapped, isTrue);
      },
    );

    testWidgets(
      'displays OpticalResultModal with clinical data and disclaimer',
      (tester) async {
        tester.view.physicalSize = const Size(800, 1400);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        bool bloodConfirmed = false;

        final result = OpticalScreeningResult(
          target: OpticalScreeningTarget.eyeConjunctiva,
          pallorGrade: OpticalPallorGrade.moderatePallor,
          erythemaIndex: 0.175,
          rednessRatio: 0.342,
          confidence: 0.86,
          estimatedHbRange: '8.5 - 10.5 g/dL',
          clinicalInterpretationAr: 'شحوب ملحوظ في باطن جفن العين',
          clinicalInterpretationEn: 'Notable conjunctival pallor detected',
          geminiAnalysis: 'Microvascular capillaries exhibit reduced erythema.',
          timestamp: DateTime.now(),
        );

        await tester.pumpWidget(
          _buildTestApp(
            Scaffold(
              body: Builder(
                builder: (context) {
                  return ElevatedButton(
                    onPressed: () {
                      showOpticalResultModal(
                        context: context,
                        result: result,
                        onConfirmWithBloodTest: () => bloodConfirmed = true,
                      );
                    },
                    child: const Text('Open Modal'),
                  );
                },
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Open modal
        await tester.tap(find.text('Open Modal'));
        await tester.pumpAndSettle();

        expect(find.text(t.scan.opticalResultTitle), findsOneWidget);
        expect(
          find.text('Notable conjunctival pallor detected'),
          findsOneWidget,
        );
        expect(find.text('0.175'), findsOneWidget);
        expect(find.text('8.5 - 10.5 g/dL'), findsOneWidget);
        expect(find.text('86%'), findsOneWidget);
        expect(find.text(t.scan.opticalDisclaimer), findsOneWidget);
        expect(find.text(t.scan.consultDoctorRecommendation), findsOneWidget);

        // Tap Confirm with Blood Test
        await tester.tap(find.text('Confirm with CBC Blood Test'));
        await tester.pumpAndSettle();

        expect(bloodConfirmed, isTrue);
      },
    );
  });

  group('ScanPage 4-Card Hub Integration Tests', () {
    testWidgets(
      'renders all optical and lab scan action cards with callbacks',
      (tester) async {
        tester.view.physicalSize = const Size(800, 1600);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        bool eyeTapped = false;
        bool fingerTapped = false;
        bool faceTapped = false;
        bool bloodTapped = false;
        bool symptomsTapped = false;

        await tester.pumpWidget(
          _buildTestApp(
            ScanPage(
              onStartEyeScan: () => eyeTapped = true,
              onStartFingerScan: () => fingerTapped = true,
              onStartFaceScan: () => faceTapped = true,
              onStartAnemiaScan: () => symptomsTapped = true,
              onStartBloodScan: () => bloodTapped = true,
              onViewHistory: () {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text(t.scan.eyeScanTitle), findsWidgets);
        expect(find.text(t.scan.fingerScanTitle), findsWidgets);
        expect(find.text(t.scan.faceScanTitle), findsWidgets);
        expect(find.text(t.scan.bloodScanTitle), findsWidgets);
        expect(find.text(t.scan.anemiaScanTitle), findsWidgets);

        await tester.tap(
          find.widgetWithText(AnemiaPrimaryButton, t.scan.eyeScanTitle),
        );
        expect(eyeTapped, isTrue);

        await tester.tap(
          find.widgetWithText(AnemiaPrimaryButton, t.scan.fingerScanTitle),
        );
        expect(fingerTapped, isTrue);

        await tester.tap(
          find.widgetWithText(AnemiaPrimaryButton, t.scan.faceScanTitle),
        );
        expect(faceTapped, isTrue);

        await tester.tap(
          find.widgetWithText(AnemiaPrimaryButton, t.scan.bloodScanTitle),
        );
        expect(bloodTapped, isTrue);

        await tester.tap(
          find.widgetWithText(AnemiaPrimaryButton, t.scan.anemiaScanTitle),
        );
        expect(symptomsTapped, isTrue);
      },
    );
  });
}
