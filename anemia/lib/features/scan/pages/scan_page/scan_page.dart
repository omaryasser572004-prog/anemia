import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import 'widgets/widgets.dart';

final class ScanPage extends StatelessWidget {
  final VoidCallback onStartEyeScan;
  final VoidCallback onStartFingerScan;
  final VoidCallback onStartFaceScan;
  final VoidCallback onStartAnemiaScan;
  final VoidCallback onStartBloodScan;
  final VoidCallback onViewHistory;

  const ScanPage({
    super.key,
    required this.onStartEyeScan,
    required this.onStartFingerScan,
    required this.onStartFaceScan,
    required this.onStartAnemiaScan,
    required this.onStartBloodScan,
    required this.onViewHistory,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return Scaffold(
      backgroundColor: colors.backgroundPrimary,
      appBar: AnemiaAppBar(title: tr.scan.title),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const ScanHeroCard(),
              const Gap(24),

              // Optical AI Screening Section
              ScanActionCard(
                icon: Icons.remove_red_eye_rounded,
                iconColor: colors.primary,
                title: tr.scan.eyeScanTitle,
                description: tr.scan.eyeScanDesc,
                buttonLabel: tr.scan.eyeScanTitle,
                onTap: onStartEyeScan,
              ),
              const Gap(16),
              ScanActionCard(
                icon: Icons.front_hand_rounded,
                iconColor: const Color(0xFFF59E0B),
                title: tr.scan.fingerScanTitle,
                description: tr.scan.fingerScanDesc,
                buttonLabel: tr.scan.fingerScanTitle,
                onTap: onStartFingerScan,
              ),
              const Gap(16),
              ScanActionCard(
                icon: Icons.face_retouching_natural_rounded,
                iconColor: const Color(0xFF8B5CF6),
                title: tr.scan.faceScanTitle,
                description: tr.scan.faceScanDesc,
                buttonLabel: tr.scan.faceScanTitle,
                onTap: onStartFaceScan,
              ),
              const Gap(16),

              // Lab OCR & Clinical Symptoms
              ScanActionCard(
                icon: Icons.document_scanner_rounded,
                iconColor: colors.info,
                title: tr.scan.bloodScanTitle,
                description: tr.scan.bloodScanDesc,
                buttonLabel: tr.scan.bloodScanTitle,
                onTap: onStartBloodScan,
              ),
              const Gap(16),
              ScanActionCard(
                icon: Icons.health_and_safety_rounded,
                iconColor: const Color(0xFF10B981),
                title: tr.scan.anemiaScanTitle,
                description: tr.scan.anemiaScanDesc,
                buttonLabel: tr.scan.anemiaScanTitle,
                onTap: onStartAnemiaScan,
              ),
              const Gap(20),
              ScanHistoryCard(onTap: onViewHistory),
            ],
          ),
        ),
      ),
    );
  }
}
