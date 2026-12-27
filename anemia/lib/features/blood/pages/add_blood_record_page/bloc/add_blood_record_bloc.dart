import 'dart:async';
import 'package:anemia_core/anemia_core.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ml_kit_service/ml_kit_service.dart';

import 'add_blood_record_event.dart';
import 'add_blood_record_state.dart';

final class AddBloodRecordBloc
    extends Bloc<AddBloodRecordEvent, AddBloodRecordState>
    with
        BlocPresentationMixin<
          AddBloodRecordState,
          AddBloodRecordPresentationEvent
        > {
  final BloodRepository _bloodRepository;
  final ChallengeRepository _challengeRepository;
  final MLKitService _mlKitService;

  AddBloodRecordBloc({
    required BloodRepository bloodRepository,
    required ChallengeRepository challengeRepository,
    required MLKitService mlKitService,
  }) : _bloodRepository = bloodRepository,
       _challengeRepository = challengeRepository,
       _mlKitService = mlKitService,
       super(const AddBloodRecordState()) {
    on<AddBloodRecordSubmitted>(_onAddBloodRecordSubmitted);
    on<AddBloodRecordScanRequested>(_onAddBloodRecordScanRequested);
  }

  Future<void> _onAddBloodRecordSubmitted(
    AddBloodRecordSubmitted event,
    Emitter<AddBloodRecordState> emit,
  ) async {
    emit(state.copyWith(status: AddBloodRecordStatus.saving));
    try {
      await _bloodRepository.addBloodRecord(record: event.record);
      unawaited(_syncChallengeProgress(event.record).catchError((_) {}));
      emit(state.copyWith(status: AddBloodRecordStatus.success));
      emitPresentation(const AddBloodRecordSavedPresentationEvent());
    } catch (e) {
      emit(
        state.copyWith(
          status: AddBloodRecordStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      emitPresentation(AddBloodRecordErrorPresentationEvent(e.toString()));
    }
  }

  Future<void> _onAddBloodRecordScanRequested(
    AddBloodRecordScanRequested event,
    Emitter<AddBloodRecordState> emit,
  ) async {
    emit(state.copyWith(status: AddBloodRecordStatus.scanning));
    try {
      final report = await _mlKitService.extractFullReportFromImage(
        event.imagePath,
      );
      emit(
        state.copyWith(
          status: AddBloodRecordStatus.initial,
          scannedMetrics: report.metrics,
        ),
      );
      emitPresentation(
        AddBloodRecordScanCompletedPresentationEvent(
          report.metrics,
          reportDate: report.reportDate,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: AddBloodRecordStatus.initial,
          errorMessage: e.toString(),
        ),
      );
      emitPresentation(const AddBloodRecordScanFailedPresentationEvent());
    }
  }

  Future<void> _syncChallengeProgress(BloodRecordEntity record) async {
    final records = await _bloodRepository.getBloodRecords(
      userId: record.userId,
    );
    await _challengeRepository.setProgress(
      userId: record.userId,
      type: ChallengeType.bloodTest,
      value: records.length.toDouble(),
    );
    if (records.length >= 2) {
      final sorted = List.of(records)..sort((a, b) => a.date.compareTo(b.date));
      final firstHb = sorted.first.hemoglobin;
      final latestHb = sorted.last.hemoglobin;
      final improvement = latestHb - firstHb;
      await _challengeRepository.setProgress(
        userId: record.userId,
        type: ChallengeType.hbImprovement,
        value: improvement > 0 ? improvement : 0.0,
      );
    }
  }
}
