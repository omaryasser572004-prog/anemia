import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class ScanHistoryProgressCard extends StatelessWidget {
  final int completedCount;
  final int currentStage;
  final ValueChanged<int>? onStageTap;

  const ScanHistoryProgressCard({
    super.key,
    required this.completedCount,
    this.currentStage = 1,
    this.onStageTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    final isAllCompleted = completedCount == 3;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: colors.backgroundSecondary,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.borderLight),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.route_rounded, size: 18, color: colors.primary),
                  const Gap(8),
                  Text(
                    tr.scan.verificationProgress,
                    style: context.labelMediumTextStyle.copyWith(
                      fontWeight: FontWeight.w800,
                      color: colors.textPrimary,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: (isAllCompleted ? colors.success : colors.primary)
                      .withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  isAllCompleted
                      ? tr.scan.allStagesCompleted
                      : tr.scan.stageProgress(
                          current: completedCount,
                          total: 3,
                        ),
                  style: context.labelSmallTextStyle.copyWith(
                    color: isAllCompleted ? colors.success : colors.primary,
                    fontWeight: FontWeight.w800,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
          const Gap(14),
          // 3-node connected visual stepper
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildStepNode(
                context: context,
                stepNumber: 1,
                icon: Icons.psychology_rounded,
                title: tr.scan.stage1Title
                    .replaceAll('Stage 1: ', '')
                    .replaceAll('المرحلة الأولى: ', ''),
                isCompleted: completedCount >= 1,
                isCurrent: currentStage == 1 && completedCount < 1,
                onTap: () => onStageTap?.call(1),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 14),
                  child: Container(
                    height: 3,
                    decoration: BoxDecoration(
                      color: completedCount >= 1
                          ? colors.success
                          : colors.borderLight,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
              _buildStepNode(
                context: context,
                stepNumber: 2,
                icon: Icons.biotech_rounded,
                title: tr.scan.stage2Title
                    .replaceAll('Stage 2: ', '')
                    .replaceAll('المرحلة الثانية: ', ''),
                isCompleted: completedCount >= 2,
                isCurrent: currentStage == 2 && completedCount < 2,
                onTap: () => onStageTap?.call(2),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 14),
                  child: Container(
                    height: 3,
                    decoration: BoxDecoration(
                      color: completedCount >= 2
                          ? colors.success
                          : colors.borderLight,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
              _buildStepNode(
                context: context,
                stepNumber: 3,
                icon: Icons.medication_rounded,
                title: tr.scan.stage3Title
                    .replaceAll('Stage 3: ', '')
                    .replaceAll('المرحلة الثالثة: ', ''),
                isCompleted: completedCount >= 3,
                isCurrent: currentStage == 3 && completedCount < 3,
                onTap: () => onStageTap?.call(3),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStepNode({
    required BuildContext context,
    required int stepNumber,
    required IconData icon,
    required String title,
    required bool isCompleted,
    required bool isCurrent,
    VoidCallback? onTap,
  }) {
    final colors = context.colors;

    final circleColor = isCompleted
        ? colors.success
        : isCurrent
        ? colors.primary
        : colors.backgroundPrimary;

    final iconColor = isCompleted || isCurrent
        ? Colors.white
        : colors.textMuted;

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 72,
        child: Column(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: circleColor,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isCurrent
                      ? colors.primary.withValues(alpha: 0.3)
                      : isCompleted
                      ? colors.success
                      : colors.borderLight,
                  width: isCurrent ? 2.5 : 1.5,
                ),
                boxShadow: isCurrent
                    ? [
                        BoxShadow(
                          color: colors.primary.withValues(alpha: 0.3),
                          blurRadius: 6,
                          spreadRadius: 1,
                        ),
                      ]
                    : null,
              ),
              child: Center(
                child: Icon(
                  isCompleted ? Icons.check_rounded : icon,
                  size: 15,
                  color: iconColor,
                ),
              ),
            ),
            const Gap(6),
            Text(
              title,
              maxLines: 2,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: context.labelSmallTextStyle.copyWith(
                fontSize: 10,
                fontWeight: isCurrent || isCompleted
                    ? FontWeight.w700
                    : FontWeight.w500,
                color: isCurrent
                    ? colors.primary
                    : isCompleted
                    ? colors.textPrimary
                    : colors.textMuted,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
