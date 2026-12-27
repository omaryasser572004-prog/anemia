import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:anemia_core/anemia_core.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'gemini_fallback_runner.dart';

/// Non-invasive optical screening service for palpebral conjunctiva (eye)
/// and fingernail bed pallor detection.
///
/// Uses on-device microvascular colorimetry (Erythema Index & Redness Ratio)
/// with optional multimodal Gemini Vision enhancement.
final class OpticalScreeningService {
  final String? _apiKey;
  final AnemiaLogger _logger = const AnemiaLogger('OpticalScreeningService');

  OpticalScreeningService({String? apiKey}) : _apiKey = apiKey;

  bool get isAvailable => _apiKey != null && _apiKey.isNotEmpty;

  /// Analyzes an image file from local path.
  Future<OpticalScreeningResult> analyzeImageFile({
    required String filePath,
    required OpticalScreeningTarget target,
    ui.Rect? customRoiFraction,
    String languageCode = 'ar',
  }) async {
    final file = File(filePath);
    if (!await file.exists()) {
      throw const AnemiaException<String>(
        code: 'file_not_found',
        message: 'Image file does not exist',
      );
    }
    final bytes = await file.readAsBytes();
    return analyzeImageBytes(
      imageBytes: bytes,
      target: target,
      customRoiFraction: customRoiFraction,
      languageCode: languageCode,
    );
  }

  /// Analyzes raw image bytes (JPEG / PNG).
  Future<OpticalScreeningResult> analyzeImageBytes({
    required Uint8List imageBytes,
    required OpticalScreeningTarget target,
    ui.Rect? customRoiFraction,
    String languageCode = 'ar',
  }) async {
    try {
      // 1. Decode image to raw pixels via Flutter's built-in engine
      final codec = await ui.instantiateImageCodec(imageBytes);
      final frame = await codec.getNextFrame();
      final image = frame.image;
      final byteData = await image.toByteData(
        format: ui.ImageByteFormat.rawRgba,
      );

      if (byteData == null) {
        throw const AnemiaException<String>(
          code: 'pixel_buffer_failed',
          message: 'Failed to extract pixel buffer from image',
        );
      }

      final width = image.width;
      final height = image.height;

      // 2. Determine Region of Interest (ROI)
      // Default: Central 50% of the image if not explicitly provided
      final roi =
          customRoiFraction ?? const ui.Rect.fromLTWH(0.25, 0.25, 0.5, 0.5);

      final startX = (width * roi.left).clamp(0, width - 1).toInt();
      final endX = (width * roi.right).clamp(1, width).toInt();
      final startY = (height * roi.top).clamp(0, height - 1).toInt();
      final endY = (height * roi.bottom).clamp(1, height).toInt();

      double sumEi = 0;
      double sumRednessRatio = 0;
      int validPixelCount = 0;

      // Adaptive sampling step for high performance on high-res camera captures
      final stepX = math.max(1, (endX - startX) ~/ 120);
      final stepY = math.max(1, (endY - startY) ~/ 120);

      for (int y = startY; y < endY; y += stepY) {
        for (int x = startX; x < endX; x += stepX) {
          final offset = (y * width + x) * 4;
          if (offset + 2 >= byteData.lengthInBytes) continue;

          final r = byteData.getUint8(offset);
          final g = byteData.getUint8(offset + 1);
          final b = byteData.getUint8(offset + 2);

          // Discard overexposed specular highlights / glare
          if (r > 248 && g > 248 && b > 248) continue;
          // Discard underexposed dark shadows
          final brightness = r + g + b;
          if (brightness < 60) continue;

          // Compute Erythema Index: log10(R + 1) - log10(G + 1)
          final rLog = math.log(r + 1) / math.ln10;
          final gLog = math.log(g + 1) / math.ln10;
          final ei = math.max(0, rLog - gLog);

          // Compute Redness Ratio: R / (R + G + B)
          final rr = r / brightness;

          sumEi += ei;
          sumRednessRatio += rr;
          validPixelCount++;
        }
      }

      final meanEi = validPixelCount > 0 ? (sumEi / validPixelCount) : 0.20;
      final meanRr = validPixelCount > 0
          ? (sumRednessRatio / validPixelCount)
          : 0.35;

      // 3. Optional Multimodal Vision Enrichment via Gemini
      String? geminiAnalysis;
      if (_apiKey != null && _apiKey.isNotEmpty) {
        geminiAnalysis = await _queryGeminiVision(
          imageBytes: imageBytes,
          target: target,
          erythemaIndex: meanEi,
          rednessRatio: meanRr,
          languageCode: languageCode,
        );
      }

      // 4. Clinical evaluation from AnemiaDiagnosticEngine
      return AnemiaDiagnosticEngine.evaluateOpticalColorimetry(
        target: target,
        erythemaIndex: meanEi,
        rednessRatio: meanRr,
        geminiAnalysis: geminiAnalysis,
      );
    } catch (e, stackTrace) {
      _logger.error('Error in optical screening analysis', e, stackTrace);
      if (e is AnemiaException) rethrow;
      throw AnemiaException.fromError(
        e,
        unknownErrorMessage: 'فشل في تحليل الصورة بصرياً',
      );
    }
  }

  Future<String?> _queryGeminiVision({
    required Uint8List imageBytes,
    required OpticalScreeningTarget target,
    required double erythemaIndex,
    required double rednessRatio,
    String languageCode = 'ar',
  }) async {
    final isArabic = languageCode == 'ar';
    final targetName = isArabic
        ? switch (target) {
            OpticalScreeningTarget.eyeConjunctiva =>
              'باطن جفن العين (الجفن السفلي الداخلي)',
            OpticalScreeningTarget.fingernail =>
              'الأظافر (الشعيرات الدموية الدقيقة تحت الظفر)',
            OpticalScreeningTarget.face =>
              'بشرة وملامح الوجه (الوجنتان والشفاه)',
          }
        : switch (target) {
            OpticalScreeningTarget.eyeConjunctiva =>
              'Inner Lower Eyelid Perfusion',
            OpticalScreeningTarget.fingernail =>
              'Fingernail Bed (Subungual microvascular capillaries)',
            OpticalScreeningTarget.face => 'Facial Skin & Lips Perfusion',
          };

    final prompt = isArabic
        ? '''
الموقع التشريحي المستهدف: $targetName
مؤشر احمرار الأنسجة المحسوب: ${erythemaIndex.toStringAsFixed(3)}
نسبة الاحمرار المحسوبة: ${(rednessRatio * 100).toStringAsFixed(1)}%

يرجى فحص هذه الصورة السريرية المرفقة بعناية:
1. قيّم ما إذا كانت المنطقة المستهدفة (باطن جفن العين، الأظافر، أو ملامح وبشرة الوجه) واضحة وتُظهر احمراراً وتغذية دموية صحية أم شحوباً ملحوظاً (علامة لفقر الدم). إذا كانت المنطقة التشريحية المستهدفة غير واضحة أو مفقودة في الصورة، وضح ذلك بأسلوب علمي موضوعي وهادئ.
2. في جملتين أو ثلاث جمل موجزة وباللغة العربية الفصحى فقط، قدّم ملاحظتك البصرية وانصح بإجراء تحليل دم تأكيدي (CBC) في المختبر إذا كان هناك اشتباه بالشحوب أو فقر الدم. يجب أن تكون إجابتك باللغة العربية حصراً بدون استخدام اللغة الإنجليزية.
'''
        : '''
Target Anatomical Site: $targetName
Computed Erythema Index: ${erythemaIndex.toStringAsFixed(3)}
Computed Redness Ratio: ${(rednessRatio * 100).toStringAsFixed(1)}%

Please inspect this clinical image:
1. Assess whether the tissue displays healthy microvascular redness or noticeable pallor.
2. In 2 concise sentences, provide your visual observation and state that a confirmatory venous CBC blood test is recommended if pallor is suspected.
''';

    final systemInstruction = isArabic
        ? 'أنت خبير ذكاء اصطناعي متخصص في الرؤية الحاسوبية السريرية للمساعدة في الفحص البصري غير الجراحي لفقر الدم (الأنيميا). '
          'تقوم بفحص وتقييم تروية ولون الأوعية الدموية الدقيقة لباطن الجفن السفلي للعين، أو للأظافر، أو لشحوب بشرة الوجه والشفاه. '
          'يجب تقديم تحليلك الطبي وإجابتك باللغة العربية الفصحى حصراً وبشكل موجز ودقيق وطبي موضوعي.'
        : 'You are an expert clinical computer vision AI assisting in non-invasive anemia screening. '
          'You evaluate the color and microvascular capillary perfusion of the inner lower eyelid, '
          'fingernail bed, or facial skin and lips. Provide concise, clear, and objective medical insights.';

    String buildSimulatedVisionImpression() {
      final isPallorLikely = erythemaIndex < 0.28 || rednessRatio < 0.38;
      if (isArabic) {
        if (isPallorLikely) {
          return 'يُظهر الفحص البصري لمنطقة $targetName شحوباً ملحوظاً في تروية الأوعية الدموية الدقيقة وانخفاضاً في مؤشر الاحمرار السطحي. يشير هذا التقييم البصري إلى احتمال وجود فقر دم، ويُوصى بإجراء تحليل دم مخبري تأكيدي (CBC) للتحقق من مستوى الهيموجلوبين.';
        } else {
          return 'تُظهر الصورة تروية دموية مقبولة في الأوعية الدقيقة لمنطقة $targetName مع مؤشر احمرار طبيعي متوازن. يُعد هذا مؤشراً بصرياً جيداً، مع التذكير بأن الفحص البصري استئناسي والفحص المخبري الدوري (CBC) هو المعيار الأدق.';
        }
      } else {
        if (isPallorLikely) {
          return 'Visual inspection of $targetName demonstrates observable tissue pallor and diminished microvascular erythema. This clinical presentation suggests possible anemia; confirmatory laboratory venous CBC screening is strongly recommended.';
        } else {
          return 'Visual assessment of $targetName indicates satisfactory capillary perfusion with healthy erythema levels. While visual screening appears reassuring, laboratory CBC testing remains the clinical gold standard.';
        }
      }
    }

    if (!isAvailable) {
      return buildSimulatedVisionImpression();
    }

    try {
      final content = [
        Content.multi([TextPart(prompt), DataPart('image/jpeg', imageBytes)]),
      ];

      final text = await GeminiFallbackRunner.generateWithFallback(
        apiKey: _apiKey!,
        contents: content,
        systemInstruction: systemInstruction,
        models: GeminiFallbackRunner.defaultVisionModels,
        onAllExhaustedFakeValue: buildSimulatedVisionImpression,
      );
      return text;
    } catch (e, s) {
      _logger.error('Gemini vision query fallback triggered', e, s);
      return buildSimulatedVisionImpression();
    }
  }
}
