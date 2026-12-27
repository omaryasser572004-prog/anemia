import 'package:anemia_core/anemia_core.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:report_service/report_service.dart';

part 'blood_event.dart';
part 'blood_state.dart';

final class BloodBloc extends Bloc<BloodEvent, BloodState>
    with BlocPresentationMixin<BloodState, BloodPresentationEvent> {
  final BloodRepository _bloodRepository;
  final ReportService _reportService;

  BloodBloc({
    required BloodRepository bloodRepository,
    required ReportService reportService,
  }) : _bloodRepository = bloodRepository,
       _reportService = reportService,
       super(const BloodState()) {
    on<BloodRecordsRequested>(_onBloodRecordsRequested);
    on<BloodRecordDeleted>(_onBloodRecordDeleted);
    on<BloodReportExported>(_onBloodReportExported);
  }

  Future<void> _onBloodRecordsRequested(
    BloodRecordsRequested event,
    Emitter<BloodState> emit,
  ) async {
    emit(state.copyWith(status: BloodStatus.loading));
    try {
      final records = await _bloodRepository.getBloodRecords(
        userId: event.userId,
      );
      emit(state.copyWith(status: BloodStatus.success, records: records));
    } catch (e) {
      emit(
        state.copyWith(status: BloodStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onBloodRecordDeleted(
    BloodRecordDeleted event,
    Emitter<BloodState> emit,
  ) async {
    final previousRecords = state.records;
    // Optimistic immediate UI update: record removed immediately
    final updatedRecords = state.records
        .where((r) => r.id != event.recordId)
        .toList();
    emit(state.copyWith(records: updatedRecords));
    emitPresentation(const BloodDeletedPresentationEvent());

    // Background asynchronous deletion
    try {
      await _bloodRepository.deleteBloodRecord(id: event.recordId);
    } catch (e) {
      // Revert on failure
      emit(state.copyWith(records: previousRecords));
      emitPresentation(BloodErrorPresentationEvent(e.toString()));
    }
  }

  Future<void> _onBloodReportExported(
    BloodReportExported event,
    Emitter<BloodState> emit,
  ) async {
    try {
      await _reportService.shareBloodReport(
        user: event.user,
        records: event.records,
      );
      emitPresentation(const BloodPdfExportedPresentationEvent());
    } catch (e) {
      emitPresentation(BloodErrorPresentationEvent(e.toString()));
    }
  }
}
