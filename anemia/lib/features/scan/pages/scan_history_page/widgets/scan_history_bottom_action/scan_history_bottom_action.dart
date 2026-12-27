import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class ScanHistoryBottomAction extends StatelessWidget {
  final int selectedTab;
  final int currentStage;
  final bool hasAiScan;
  final bool hasActiveMedicines;
  final VoidCallback onStartSymptomsScan;
  final VoidCallback onShareReportWithDoctor;
  final VoidCallback onAddBloodRecord;
  final VoidCallback onViewMedicines;
  final VoidCallback onAddMedicine;

  const ScanHistoryBottomAction({
    super.key,
    this.selectedTab = 0,
    required this.currentStage,
    required this.hasAiScan,
    required this.hasActiveMedicines,
    required this.onStartSymptomsScan,
    required this.onShareReportWithDoctor,
    required this.onAddBloodRecord,
    required this.onViewMedicines,
    required this.onAddMedicine,
  });

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    final colors = context.colors;

    if (selectedTab == 1) {
      return AnemiaPrimaryButton(
        label: tr.scan.addBloodTest,
        icon: Icon(Icons.add_chart_rounded, color: colors.textInverse),
        onPressed: onAddBloodRecord,
      );
    }

    final (primaryLabel, primaryIcon, primaryCallback) = switch (currentStage) {
      1 => (
        hasAiScan ? tr.scan.retakeScan : tr.scan.startSymptomsScan,
        hasAiScan ? Icons.refresh_rounded : Icons.auto_awesome_rounded,
        onStartSymptomsScan,
      ),
      2 => (
        tr.scan.shareWithDoctor,
        Icons.share_rounded,
        onShareReportWithDoctor,
      ),
      _ =>
        hasActiveMedicines
            ? (tr.scan.viewMedicines, Icons.medication_rounded, onViewMedicines)
            : (tr.scan.addMedicine, Icons.add_rounded, onAddMedicine),
    };

    return AnemiaPrimaryButton(
      label: primaryLabel,
      icon: Icon(primaryIcon, color: colors.textInverse),
      onPressed: primaryCallback,
    );
  }
}
