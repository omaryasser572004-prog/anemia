import 'package:anemia_core/anemia_core.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

/// Resilient runner for Google Gemini AI with automatic multi-model fallback
/// upon rate limits (429 / ResourceExhausted) and simulated fake value generation.
final class GeminiFallbackRunner {
  static const AnemiaLogger _logger = AnemiaLogger('GeminiFallbackRunner');

  /// Candidate text models ordered by speed, capability, and rate-limit headroom.
  static const List<String> defaultTextModels = [
    'gemini-2.5-flash',
    'gemini-2.5-flash-lite',
    'gemini-2.0-flash',
    'gemini-2.0-flash-lite',
    'gemini-1.5-flash',
    'gemini-1.5-flash-8b',
    'gemini-2.5-pro',
    'gemini-1.5-pro',
  ];

  /// Candidate multimodal vision models.
  static const List<String> defaultVisionModels = [
    'gemini-2.5-flash',
    'gemini-2.5-flash-lite',
    'gemini-2.0-flash',
    'gemini-1.5-flash',
    'gemini-1.5-flash-8b',
    'gemini-2.5-pro',
    'gemini-1.5-pro',
  ];

  /// Returns whether an exception signifies quota exhaustion or rate limiting.
  static bool isQuotaOrRateLimit(Object error) {
    final msg = error.toString().toLowerCase();
    return msg.contains('429') ||
        msg.contains('resource_exhausted') ||
        msg.contains('resourceexhausted') ||
        msg.contains('quota') ||
        msg.contains('rate limit') ||
        msg.contains('too many requests');
  }

  /// Executes content generation attempting models in order until one succeeds.
  /// If all models hit rate limits or quotas, invokes [onAllExhaustedFakeValue].
  static Future<String?> generateWithFallback({
    required String apiKey,
    required List<Content> contents,
    String? systemInstruction,
    List<String> models = defaultTextModels,
    String? Function()? onAllExhaustedFakeValue,
  }) async {
    if (apiKey.trim().isEmpty) {
      _logger.info('No Gemini API key provided.');
      return null;
    }

    final systemContent = (systemInstruction != null && systemInstruction.isNotEmpty)
        ? Content.system(systemInstruction)
        : null;

    bool hadRateLimitOrQuota = false;

    for (final candidate in models) {
      try {
        final model = GenerativeModel(
          model: candidate,
          apiKey: apiKey,
          systemInstruction: systemContent,
        );

        final response = await model.generateContent(contents);
        final text = response.text;
        if (text != null && text.trim().isNotEmpty) {
          _logger.info('Successfully generated content using Gemini model: $candidate');
          return text;
        }
      } catch (e, st) {
        if (isQuotaOrRateLimit(e)) {
          hadRateLimitOrQuota = true;
        }
        _logger.warning(
          'Gemini model "$candidate" failed or reached rate limit ($e). Attempting next backup model...',
          e,
          st,
        );
      }
    }

    if (hadRateLimitOrQuota) {
      _logger.warning(
        'All ${models.length} Gemini candidate models were exhausted or rate-limited. Falling back to simulated clinical value.',
      );
      return onAllExhaustedFakeValue?.call();
    }

    return null;
  }
}
