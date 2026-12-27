import 'package:anemia_core/anemia_core.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'scan_event.dart';
part 'scan_state.dart';

final class ScanBloc extends Bloc<ScanEvent, ScanState> {
  static const _keyAiScanDate = 'last_ai_scan_date';
  static const _keyAiScanSymptomsCount = 'last_ai_scan_symptoms_count';
  static const _keyAiScanRiskLevel = 'last_ai_scan_risk_level';
  static const _keyAiScanSelectedSymptoms = 'last_ai_scan_selected_symptoms';

  final CacheRepository _cacheRepository;

  ScanBloc({required CacheRepository cacheRepository})
    : _cacheRepository = cacheRepository,
      super(const ScanState()) {
    on<ScanAiScanSaved>(_onAiScanSaved);
  }

  Future<void> _onAiScanSaved(
    ScanAiScanSaved event,
    Emitter<ScanState> emit,
  ) async {
    emit(state.copyWith(status: ScanStatus.saving));
    try {
      final now = DateTime.now();
      await Future.wait([
        _cacheRepository.put(_keyAiScanDate, now.toIso8601String()),
        _cacheRepository.put(
          _keyAiScanSymptomsCount,
          event.symptomsCount.toString(),
        ),
        _cacheRepository.put(_keyAiScanRiskLevel, event.riskLevel),
        _cacheRepository.put(
          _keyAiScanSelectedSymptoms,
          event.selectedSymptoms.join(','),
        ),
      ]);
      emit(state.copyWith(status: ScanStatus.success));
    } catch (e) {
      emit(
        state.copyWith(
          status: ScanStatus.failure,
          errorMessage: () => e.toString(),
        ),
      );
    }
  }
}
