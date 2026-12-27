import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:report_service/report_service.dart';

import '../../../../core/blocs/blocs.dart';
import '../../../../core/routing/app_routes.dart';
import '../../widgets/widgets.dart';
import 'bloc/bloc.dart';
import 'scan_history_page.dart';

final class ScanHistoryPageWrapper extends StatefulWidget {
  const ScanHistoryPageWrapper({super.key});

  @override
  State<ScanHistoryPageWrapper> createState() => _ScanHistoryPageWrapperState();
}

class _ScanHistoryPageWrapperState extends State<ScanHistoryPageWrapper> {
  int _selectedTab = 0;

  Future<void> _shareReportWithDoctor(
    BuildContext context,
    ScanHistoryState state,
    String userId,
  ) async {
    final tr = context.tr;
    final authState = context.read<AppAuthenticationCubit>().state;
    final currentUser = authState is AppAuthenticated
        ? authState.user
        : const UserEntity(id: '', email: '');

    final allSymptoms = [
      tr.scan.fatigue,
      tr.scan.dizziness,
      tr.scan.weakness,
      tr.scan.shortBreath,
      tr.scan.coldHands,
      tr.scan.headache,
    ];

    final detectedNames = state.aiScan?.selectedSymptoms
        .where((idx) => idx >= 0 && idx < allSymptoms.length)
        .map((idx) => allSymptoms[idx])
        .toList();

    final activeMedicines = state.activeMedicines.isNotEmpty
        ? state.activeMedicines
        : context.read<AppMedicinesCubit>().state.medicines;

    try {
      final reportService = context.read<ReportService>();
      await reportService.shareComprehensiveDoctorReport(
        user: currentUser,
        aiScanDate: state.aiScan?.date,
        symptomsCount: state.aiScan?.symptomsCount,
        riskLevel: state.aiScan?.riskLevel,
        detectedSymptoms: detectedNames,
        opticalScanDate: state.opticalScan?.date,
        opticalScanTarget: state.opticalScan?.target,
        opticalScanPallorGrade: state.opticalScan?.pallorGrade,
        opticalScanErythemaIndex: state.opticalScan?.erythemaIndex,
        opticalScanRednessRatio: state.opticalScan?.rednessRatio,
        opticalScanConfidence: state.opticalScan?.confidence,
        opticalScanHbRange: state.opticalScan?.estimatedHbRange,
        opticalScanGeminiAnalysis: state.opticalScan?.geminiAnalysis,
        latestBloodRecord: state.latestBloodRecord,
        allBloodRecords: state.allBloodRecords,
        activeMedicines: activeMedicines,
      );

      if (context.mounted) {
        context.read<ScanHistoryBloc>().add(
          ScanHistoryReportShared(userId: userId),
        );
        AnemiaToast.showSuccess(tr.scan.reportSharedSuccess);
      }
    } catch (e) {
      if (context.mounted) {
        AnemiaToast.showError(e.toString());
      }
    }
  }

  Future<void> _previewReportWithDoctor(
    BuildContext context,
    ScanHistoryState state,
  ) async {
    final tr = context.tr;
    final authState = context.read<AppAuthenticationCubit>().state;
    final currentUser = authState is AppAuthenticated
        ? authState.user
        : const UserEntity(id: '', email: '');

    final allSymptoms = [
      tr.scan.fatigue,
      tr.scan.dizziness,
      tr.scan.weakness,
      tr.scan.shortBreath,
      tr.scan.coldHands,
      tr.scan.headache,
    ];

    final detectedNames = state.aiScan?.selectedSymptoms
        .where((idx) => idx >= 0 && idx < allSymptoms.length)
        .map((idx) => allSymptoms[idx])
        .toList();

    final activeMedicines = state.activeMedicines.isNotEmpty
        ? state.activeMedicines
        : context.read<AppMedicinesCubit>().state.medicines;

    try {
      final reportService = context.read<ReportService>();
      await reportService.previewComprehensiveDoctorReport(
        user: currentUser,
        aiScanDate: state.aiScan?.date,
        symptomsCount: state.aiScan?.symptomsCount,
        riskLevel: state.aiScan?.riskLevel,
        detectedSymptoms: detectedNames,
        opticalScanDate: state.opticalScan?.date,
        opticalScanTarget: state.opticalScan?.target,
        opticalScanPallorGrade: state.opticalScan?.pallorGrade,
        opticalScanErythemaIndex: state.opticalScan?.erythemaIndex,
        opticalScanRednessRatio: state.opticalScan?.rednessRatio,
        opticalScanConfidence: state.opticalScan?.confidence,
        opticalScanHbRange: state.opticalScan?.estimatedHbRange,
        opticalScanGeminiAnalysis: state.opticalScan?.geminiAnalysis,
        latestBloodRecord: state.latestBloodRecord,
        allBloodRecords: state.allBloodRecords,
        activeMedicines: activeMedicines,
      );
    } catch (e) {
      if (context.mounted) {
        AnemiaToast.showError(e.toString());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final userId = context.select<AppAuthenticationCubit, String>((cubit) {
      final authState = cubit.state;
      return authState is AppAuthenticated ? authState.user.id : '';
    });

    final completedStagesCount = context.select<ScanHistoryBloc, int>(
      (bloc) => bloc.state.completedStagesCount,
    );
    final totalTestsLogged = context.select<ScanHistoryBloc, int>(
      (bloc) => bloc.state.totalTestsLogged,
    );
    final currentStage = context.select<ScanHistoryBloc, int>(
      (bloc) => bloc.state.currentStage,
    );
    final hasAiScan = context.select<ScanHistoryBloc, bool>(
      (bloc) => bloc.state.hasAiScan,
    );
    final aiScan = context.select<ScanHistoryBloc, AiScanData?>(
      (bloc) => bloc.state.aiScan,
    );
    final opticalScan = context.select<ScanHistoryBloc, OpticalScanData?>(
      (bloc) => bloc.state.opticalScan,
    );
    final isStage1Completed = context.select<ScanHistoryBloc, bool>(
      (bloc) => bloc.state.isStage1Completed,
    );
    final hasBloodRecord = context.select<ScanHistoryBloc, bool>(
      (bloc) => bloc.state.hasBloodRecord,
    );
    final latestBloodRecord = context
        .select<ScanHistoryBloc, BloodRecordEntity?>(
          (bloc) => bloc.state.latestBloodRecord,
        );
    final isReportShared = context.select<ScanHistoryBloc, bool>(
      (bloc) => bloc.state.isReportShared,
    );
    final lastReportSharedDate = context.select<ScanHistoryBloc, DateTime?>(
      (bloc) => bloc.state.lastReportSharedDate,
    );
    final isStage2Completed = context.select<ScanHistoryBloc, bool>(
      (bloc) => bloc.state.isStage2Completed,
    );
    final hasActiveMedicines = context.select<ScanHistoryBloc, bool>(
      (bloc) => bloc.state.hasActiveMedicines,
    );
    final activeMedicinesCount = context.select<ScanHistoryBloc, int>(
      (bloc) => bloc.state.activeMedicinesCount,
    );
    final activeMedicines = context
        .select<ScanHistoryBloc, List<MedicineEntity>>(
          (bloc) => bloc.state.activeMedicines,
        );
    final allBloodRecords = context
        .select<ScanHistoryBloc, List<BloodRecordEntity>>(
          (bloc) => bloc.state.allBloodRecords,
        );

    return ScanHistoryPage(
      selectedTab: _selectedTab,
      onTabSelected: (tab) => setState(() => _selectedTab = tab),
      completedStagesCount: completedStagesCount,
      totalTestsLogged: totalTestsLogged,
      currentStage: currentStage,
      hasAiScan: hasAiScan,
      aiScan: aiScan,
      opticalScan: opticalScan,
      isStage1Completed: isStage1Completed,
      hasBloodRecord: hasBloodRecord,
      latestBloodRecord: latestBloodRecord,
      isReportShared: isReportShared,
      lastReportSharedDate: lastReportSharedDate,
      isStage2Completed: isStage2Completed,
      hasActiveMedicines: hasActiveMedicines,
      activeMedicinesCount: activeMedicinesCount,
      activeMedicines: activeMedicines,
      allBloodRecords: allBloodRecords,
      onRefresh: () async {
        context.read<ScanHistoryBloc>().add(
          ScanHistoryRefreshed(userId: userId),
        );
      },
      onStartSymptomsScan: () {
        showAnemiaSymptomsModal(
          context: context,
          onScanCompleted: (count, risk, symptoms) {
            context.read<ScanHistoryBloc>().add(
              ScanHistoryAiScanSaved(
                symptomsCount: count,
                riskLevel: risk,
                selectedSymptoms: symptoms,
                userId: userId,
              ),
            );
          },
        );
      },
      onStartOpticalScan: () async {
        await context.push(const OpticalScanPageRoute().location);
        if (context.mounted) {
          context.read<ScanHistoryBloc>().add(
            ScanHistoryRefreshed(userId: userId),
          );
        }
      },
      onShareReportWithDoctor: () {
        final state = context.read<ScanHistoryBloc>().state;
        _shareReportWithDoctor(context, state, userId);
      },
      onPreviewReport: () {
        final state = context.read<ScanHistoryBloc>().state;
        _previewReportWithDoctor(context, state);
      },
      onAddBloodRecord: () async {
        await context.push(const AddBloodRecordPageRoute().location);
        if (context.mounted) {
          context.read<ScanHistoryBloc>().add(
            ScanHistoryRefreshed(userId: userId),
          );
        }
      },
      onAddMedicine: () async {
        await context.push(const AddMedicinePageRoute().location);
        if (context.mounted) {
          context.read<ScanHistoryBloc>().add(
            ScanHistoryRefreshed(userId: userId),
          );
        }
      },
      onViewMedicines: () async {
        await context.push(const MedicineListPageRoute().location);
        if (context.mounted) {
          context.read<ScanHistoryBloc>().add(
            ScanHistoryRefreshed(userId: userId),
          );
        }
      },
    );
  }
}
