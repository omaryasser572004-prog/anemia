import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

Future<void> showOpticalResultModal({
  required BuildContext context,
  required OpticalScreeningResult result,
  required VoidCallback onConfirmWithBloodTest,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (modalContext) => OpticalResultModal(
      result: result,
      onConfirmWithBloodTest: () {
        Navigator.of(modalContext).pop();
        onConfirmWithBloodTest();
      },
    ),
  );
}

final class OpticalResultModal extends StatelessWidget {
  final OpticalScreeningResult result;
  final VoidCallback onConfirmWithBloodTest;

  const OpticalResultModal({
    super.key,
    required this.result,
    required this.onConfirmWithBloodTest,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;
    final isNormal = result.pallorGrade == OpticalPallorGrade.normal;

    final Color statusColor = isNormal
        ? const Color(0xFF10B981) // Emerald Green
        : (result.pallorGrade == OpticalPallorGrade.mildPallor
              ? const Color(0xFFF59E0B) // Amber
              : const Color(0xFFEF4444)); // Crimson

    final statusTitle = result.pallorGrade.localizedName(tr);

    final clinicalSummary = context.isAr
        ? result.clinicalInterpretationAr
        : result.clinicalInterpretationEn;

    return Container(
      decoration: BoxDecoration(
        color: colors.backgroundSurface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: EdgeInsets.only(
        top: 20,
        left: 20,
        right: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Drag Handle
              Center(
                child: Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colors.borderLight,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const Gap(16),

              // Title
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      isNormal
                          ? Icons.check_circle_rounded
                          : Icons.warning_amber_rounded,
                      color: statusColor,
                      size: 24,
                    ),
                  ),
                  const Gap(12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tr.scan.opticalResultTitle,
                          style: context.headlineSmallTextStyle.copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: colors.textPrimary,
                          ),
                        ),
                        const Gap(2),
                        Text(
                          result.target.localizedName(tr),
                          style: context.bodyMediumTextStyle.copyWith(
                            fontSize: 13,
                            color: colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Gap(20),

              // Status Banner Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: statusColor.withValues(alpha: 0.35),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          isNormal
                              ? Icons.verified_user_rounded
                              : Icons.health_and_safety_rounded,
                          color: statusColor,
                          size: 20,
                        ),
                        const Gap(8),
                        Expanded(
                          child: Text(
                            statusTitle,
                            style: context.headlineSmallTextStyle.copyWith(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: statusColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Gap(8),
                    Text(
                      clinicalSummary,
                      style: context.bodyMediumTextStyle.copyWith(
                        fontSize: 13,
                        color: colors.textPrimary,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(16),

              // Quantitative Metrics Grid
              Row(
                children: [
                  Expanded(
                    child: _MetricTile(
                      label: tr.scan.erythemaScore,
                      value: result.erythemaIndex.toStringAsFixed(3),
                      icon: Icons.colorize_rounded,
                      color: colors.primary,
                    ),
                  ),
                  const Gap(12),
                  Expanded(
                    child: _MetricTile(
                      label: tr.scan.rednessRatio,
                      value:
                          '${(result.rednessRatio * 100).toStringAsFixed(1)}%',
                      icon: Icons.pie_chart_outline_rounded,
                      color: colors.info,
                    ),
                  ),
                ],
              ),
              const Gap(12),
              Row(
                children: [
                  Expanded(
                    child: _MetricTile(
                      label: tr.scan.estimatedHb,
                      value: result.estimatedHbRange,
                      icon: Icons.water_drop_rounded,
                      color: const Color(0xFFEF4444),
                    ),
                  ),
                  const Gap(12),
                  Expanded(
                    child: _MetricTile(
                      label: tr.scan.aiConfidence,
                      value: '${(result.confidence * 100).toInt()}%',
                      icon: Icons.auto_awesome_rounded,
                      color: const Color(0xFF8B5CF6),
                    ),
                  ),
                ],
              ),
              const Gap(16),

              // Multimodal AI Observation (if present)
              if (result.geminiAnalysis != null &&
                  result.geminiAnalysis!.isNotEmpty) ...[
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6366F1).withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFF6366F1).withValues(alpha: 0.25),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.auto_awesome_rounded,
                            color: Color(0xFF6366F1),
                            size: 18,
                          ),
                          const Gap(8),
                          Text(
                            tr.scan.visionInsight,
                            style: context.headlineSmallTextStyle.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF6366F1),
                            ),
                          ),
                        ],
                      ),
                      const Gap(6),
                      Text(
                        result.geminiAnalysis!,
                        textDirection: context.isAr
                            ? TextDirection.rtl
                            : TextDirection.ltr,
                        style: context.bodyMediumTextStyle.copyWith(
                          fontSize: 12.5,
                          color: colors.textPrimary,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap(16),
              ],

              // Medical Disclaimer Card
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colors.backgroundSecondary,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: colors.borderDefault),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      color: colors.textSecondary,
                      size: 18,
                    ),
                    const Gap(10),
                    Expanded(
                      child: Text(
                        tr.scan.opticalDisclaimer,
                        style: context.bodyMediumTextStyle.copyWith(
                          fontSize: 11.5,
                          color: colors.textSecondary,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Medical Recommendation Note
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: colors.primary.withValues(alpha: 0.2),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.medical_services_outlined,
                      color: colors.primary,
                      size: 18,
                    ),
                    const Gap(10),
                    Expanded(
                      child: Text(
                        tr.scan.consultDoctorRecommendation,
                        style: context.bodyMediumTextStyle.copyWith(
                          fontSize: 12,
                          color: colors.textPrimary,
                          fontWeight: FontWeight.w500,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(16),

              // Action Buttons
              AnemiaPrimaryButton(
                label: tr.scan.confirmWithCbc,
                icon: const Icon(
                  Icons.biotech_rounded,
                  size: 20,
                  color: Colors.white,
                ),
                onPressed: onConfirmWithBloodTest,
              ),
              const Gap(10),
              AnemiaPrimaryButton(
                label: tr.shared.close,
                backgroundColor: colors.backgroundSecondary,
                textColor: colors.textPrimary,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final class _MetricTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _MetricTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: colors.backgroundSecondary,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colors.borderDefault),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: color),
              const Gap(6),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.bodyMediumTextStyle.copyWith(
                    fontSize: 11.5,
                    color: colors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          const Gap(4),
          Text(
            value,
            style: context.headlineSmallTextStyle.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: colors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
