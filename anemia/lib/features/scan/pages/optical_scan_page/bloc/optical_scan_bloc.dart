import 'package:anemia_core/anemia_core.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/services/optical_screening_service.dart';

part 'optical_scan_event.dart';
part 'optical_scan_state.dart';

final class OpticalScanBloc extends Bloc<OpticalScanEvent, OpticalScanState> {
  static const _keyAiScanDate = 'last_ai_scan_date';
  static const _keyAiScanRiskLevel = 'last_ai_scan_risk_level';
  static const _keyOpticalScanTarget = 'last_optical_scan_target';
  static const _keyOpticalScanPallorGrade = 'last_optical_scan_pallor_grade';
  static const _keyOpticalScanErythemaIndex =
      'last_optical_scan_erythema_index';
  static const _keyOpticalScanRednessRatio = 'last_optical_scan_redness_ratio';
  static const _keyOpticalScanConfidence = 'last_optical_scan_confidence';
  static const _keyOpticalScanHbRange = 'last_optical_scan_hb_range';
  static const _keyOpticalScanGeminiAnalysis =
      'last_optical_scan_gemini_analysis';

  final OpticalScreeningService _opticalScreeningService;
  final CacheRepository _cacheRepository;

  OpticalScanBloc({
    required OpticalScreeningService opticalScreeningService,
    required CacheRepository cacheRepository,
    OpticalScreeningTarget initialTarget =
        OpticalScreeningTarget.eyeConjunctiva,
  }) : _opticalScreeningService = opticalScreeningService,
       _cacheRepository = cacheRepository,
       super(OpticalScanState(currentTarget: initialTarget)) {
    on<OpticalScanTargetChanged>(_onTargetChanged);
    on<OpticalScanImagePicked>(_onImagePicked);
    on<OpticalScanImageCleared>(_onImageCleared);
    on<OpticalScanAnalyzeRequested>(_onAnalyzeRequested);
  }

  void _onTargetChanged(
    OpticalScanTargetChanged event,
    Emitter<OpticalScanState> emit,
  ) {
    emit(state.copyWith(currentTarget: event.target));
  }

  void _onImagePicked(
    OpticalScanImagePicked event,
    Emitter<OpticalScanState> emit,
  ) {
    emit(
      state.copyWith(
        imagePath: event.imagePath,
        clearResult: true,
        clearError: true,
      ),
    );
  }

  void _onImageCleared(
    OpticalScanImageCleared event,
    Emitter<OpticalScanState> emit,
  ) {
    emit(
      state.copyWith(
        clearImagePath: true,
        clearResult: true,
        clearError: true,
        status: OpticalScanStatus.initial,
      ),
    );
  }

  Future<void> _onAnalyzeRequested(
    OpticalScanAnalyzeRequested event,
    Emitter<OpticalScanState> emit,
  ) async {
    final imagePath = state.imagePath;
    if (imagePath == null || state.isAnalyzing) return;

    emit(state.copyWith(status: OpticalScanStatus.analyzing, clearError: true));

    try {
      final result = await _opticalScreeningService.analyzeImageFile(
        filePath: imagePath,
        target: state.currentTarget,
        languageCode: event.languageCode,
      );

      final nowStr = DateTime.now().toIso8601String();
      await Future.wait([
        _cacheRepository.put(_keyAiScanDate, nowStr),
        _cacheRepository.put(_keyAiScanRiskLevel, result.pallorGrade.name),
        _cacheRepository.put(_keyOpticalScanTarget, result.target.name),
        _cacheRepository.put(
          _keyOpticalScanPallorGrade,
          result.pallorGrade.name,
        ),
        _cacheRepository.put(
          _keyOpticalScanErythemaIndex,
          result.erythemaIndex.toString(),
        ),
        _cacheRepository.put(
          _keyOpticalScanRednessRatio,
          result.rednessRatio.toString(),
        ),
        _cacheRepository.put(
          _keyOpticalScanConfidence,
          result.confidence.toString(),
        ),
        _cacheRepository.put(_keyOpticalScanHbRange, result.estimatedHbRange),
        if (result.geminiAnalysis != null && result.geminiAnalysis!.isNotEmpty)
          _cacheRepository.put(
            _keyOpticalScanGeminiAnalysis,
            result.geminiAnalysis!,
          ),
      ]);

      emit(state.copyWith(status: OpticalScanStatus.success, result: result));
    } catch (e) {
      emit(
        state.copyWith(
          status: OpticalScanStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
