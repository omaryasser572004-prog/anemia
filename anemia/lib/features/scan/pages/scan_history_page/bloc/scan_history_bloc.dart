import 'package:anemia_core/anemia_core.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/scan_history_models.dart';

export '../models/scan_history_models.dart';

part 'scan_history_event.dart';
part 'scan_history_state.dart';

final class ScanHistoryBloc extends Bloc<ScanHistoryEvent, ScanHistoryState> {
  static const _keyAiScanDate = 'last_ai_scan_date';
  static const _keyAiScanSymptomsCount = 'last_ai_scan_symptoms_count';
  static const _keyAiScanRiskLevel = 'last_ai_scan_risk_level';
  static const _keyAiScanSelectedSymptoms = 'last_ai_scan_selected_symptoms';
  static const _keyDoctorReportSharedDate = 'last_doctor_report_shared_date';
  static const _keyOpticalScanTarget = 'last_optical_scan_target';
  static const _keyOpticalScanPallorGrade = 'last_optical_scan_pallor_grade';
  static const _keyOpticalScanErythemaIndex =
      'last_optical_scan_erythema_index';
  static const _keyOpticalScanRednessRatio = 'last_optical_scan_redness_ratio';
  static const _keyOpticalScanConfidence = 'last_optical_scan_confidence';
  static const _keyOpticalScanHbRange = 'last_optical_scan_hb_range';
  static const _keyOpticalScanGeminiAnalysis =
      'last_optical_scan_gemini_analysis';

  final CacheRepository _cacheRepository;
  final BloodRepository _bloodRepository;
  final MedicineRepository _medicineRepository;

  ScanHistoryBloc({
    required CacheRepository cacheRepository,
    required BloodRepository bloodRepository,
    required MedicineRepository medicineRepository,
  }) : _cacheRepository = cacheRepository,
       _bloodRepository = bloodRepository,
       _medicineRepository = medicineRepository,
       super(const ScanHistoryState()) {
    on<ScanHistoryStarted>(_onStarted);
    on<ScanHistoryRefreshed>(_onRefreshed);
    on<ScanHistoryAiScanSaved>(_onAiScanSaved);
    on<ScanHistoryReportShared>(_onReportShared);
  }

  Future<void> _onStarted(
    ScanHistoryStarted event,
    Emitter<ScanHistoryState> emit,
  ) async {
    await _loadData(event.userId, emit);
  }

  Future<void> _onRefreshed(
    ScanHistoryRefreshed event,
    Emitter<ScanHistoryState> emit,
  ) async {
    await _loadData(event.userId, emit);
  }

  Future<void> _loadData(String userId, Emitter<ScanHistoryState> emit) async {
    emit(state.copyWith(status: ScanHistoryStatus.loading));
    try {
      AiScanData? aiScan;
      final scanDateStr = await _cacheRepository.get(_keyAiScanDate);
      DateTime? parsedScanDate;
      if (scanDateStr != null && scanDateStr.isNotEmpty) {
        parsedScanDate = DateTime.tryParse(scanDateStr) ?? DateTime.now();
        final countStr = await _cacheRepository.get(_keyAiScanSymptomsCount);
        final symptomsCount = int.tryParse(countStr ?? '0') ?? 0;
        final riskLevel =
            await _cacheRepository.get(_keyAiScanRiskLevel) ?? 'low';
        final selectedStr = await _cacheRepository.get(
          _keyAiScanSelectedSymptoms,
        );
        final selectedList = selectedStr != null && selectedStr.isNotEmpty
            ? selectedStr
                  .split(',')
                  .map((e) => int.tryParse(e.trim()) ?? 0)
                  .toList()
            : <int>[];

        aiScan = AiScanData(
          date: parsedScanDate,
          symptomsCount: symptomsCount,
          riskLevel: riskLevel,
          selectedSymptoms: selectedList,
        );
      }

      OpticalScanData? opticalScan;
      final opticalTarget = await _cacheRepository.get(_keyOpticalScanTarget);
      final opticalGrade = await _cacheRepository.get(
        _keyOpticalScanPallorGrade,
      );
      if (opticalTarget != null &&
          opticalTarget.isNotEmpty &&
          opticalGrade != null &&
          opticalGrade.isNotEmpty) {
        final eiStr = await _cacheRepository.get(_keyOpticalScanErythemaIndex);
        final rrStr = await _cacheRepository.get(_keyOpticalScanRednessRatio);
        final confStr = await _cacheRepository.get(_keyOpticalScanConfidence);
        final hbRange = await _cacheRepository.get(_keyOpticalScanHbRange);
        final gemini = await _cacheRepository.get(
          _keyOpticalScanGeminiAnalysis,
        );

        opticalScan = OpticalScanData(
          date: parsedScanDate ?? DateTime.now(),
          target: opticalTarget,
          pallorGrade: opticalGrade,
          erythemaIndex: eiStr != null ? double.tryParse(eiStr) : null,
          rednessRatio: rrStr != null ? double.tryParse(rrStr) : null,
          confidence: confStr != null ? double.tryParse(confStr) : null,
          estimatedHbRange: hbRange,
          geminiAnalysis: gemini,
        );
      }

      BloodRecordEntity? latestBloodRecord;
      List<BloodRecordEntity> allBloodRecords = const [];
      List<MedicineEntity> activeMeds = const [];

      if (userId.isNotEmpty) {
        final bloodFuture = _bloodRepository
            .getBloodRecords(userId: userId)
            .then<List<BloodRecordEntity>?>((v) => v)
            .catchError((_) => null);

        final medsFuture = _medicineRepository
            .getMedicines(userId: userId)
            .then<List<MedicineEntity>?>((v) => v)
            .catchError((_) => null);

        final results = await Future.wait([bloodFuture, medsFuture]);
        final fetchedRecords = results[0] as List<BloodRecordEntity>? ?? [];
        if (fetchedRecords.isNotEmpty) {
          final sorted = List<BloodRecordEntity>.from(fetchedRecords)
            ..sort((a, b) => b.date.compareTo(a.date));
          allBloodRecords = sorted;
          latestBloodRecord = sorted.first;
        }
        activeMeds = results[1] as List<MedicineEntity>? ?? [];
      }

      DateTime? reportSharedDate;
      final reportSharedDateStr = await _cacheRepository.get(
        _keyDoctorReportSharedDate,
      );
      if (reportSharedDateStr != null && reportSharedDateStr.isNotEmpty) {
        reportSharedDate = DateTime.tryParse(reportSharedDateStr);
      }

      emit(
        state.copyWith(
          status: ScanHistoryStatus.loaded,
          aiScan: () => aiScan,
          opticalScan: () => opticalScan,
          latestBloodRecord: () => latestBloodRecord,
          allBloodRecords: allBloodRecords,
          activeMedicines: activeMeds,
          activeMedicinesCount: activeMeds.length,
          isReportShared: reportSharedDate != null,
          lastReportSharedDate: () => reportSharedDate,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ScanHistoryStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onAiScanSaved(
    ScanHistoryAiScanSaved event,
    Emitter<ScanHistoryState> emit,
  ) async {
    final now = DateTime.now();
    final aiScan = AiScanData(
      date: now,
      symptomsCount: event.symptomsCount,
      riskLevel: event.riskLevel,
      selectedSymptoms: event.selectedSymptoms,
    );

    // 1. Immediate optimistic UI update: UI advances with zero lag
    emit(
      state.copyWith(aiScan: () => aiScan, status: ScanHistoryStatus.loaded),
    );

    // 2. Asynchronous cache persistence
    try {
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
    } catch (_) {}
  }

  Future<void> _onReportShared(
    ScanHistoryReportShared event,
    Emitter<ScanHistoryState> emit,
  ) async {
    final now = DateTime.now();
    emit(
      state.copyWith(
        isReportShared: true,
        lastReportSharedDate: () => now,
        status: ScanHistoryStatus.loaded,
      ),
    );

    try {
      await _cacheRepository.put(
        _keyDoctorReportSharedDate,
        now.toIso8601String(),
      );
    } catch (_) {}
  }
}
