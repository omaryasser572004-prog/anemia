import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_routes.dart';
import '../../widgets/widgets.dart';
import 'bloc/bloc.dart';
import 'scan_page.dart';

final class ScanPageWrapper extends StatelessWidget {
  const ScanPageWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return ScanPage(
      onStartEyeScan: () {
        context.push(const OpticalScanPageRoute(target: 'eye').location);
      },
      onStartFingerScan: () {
        context.push(const OpticalScanPageRoute(target: 'finger').location);
      },
      onStartFaceScan: () {
        context.push(const OpticalScanPageRoute(target: 'face').location);
      },
      onStartAnemiaScan: () {
        showAnemiaSymptomsModal(
          context: context,
          onScanCompleted: (count, risk, symptoms) {
            context.read<ScanBloc>().add(
              ScanAiScanSaved(
                symptomsCount: count,
                riskLevel: risk,
                selectedSymptoms: symptoms,
              ),
            );
          },

          onViewHistory: () {
            context.push(const ScanHistoryPageRoute().location);
          },
        );
      },
      onStartBloodScan: () {
        context.push(const AddBloodRecordPageRoute().location);
      },
      onViewHistory: () {
        context.push(const ScanHistoryPageRoute().location);
      },
    );
  }
}
