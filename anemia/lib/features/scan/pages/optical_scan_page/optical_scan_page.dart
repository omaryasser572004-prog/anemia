import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import 'widgets/widgets.dart';

final class OpticalScanPage extends StatelessWidget {
  final OpticalScreeningTarget currentTarget;
  final String? imagePath;
  final bool isAnalyzing;
  final ValueChanged<OpticalScreeningTarget> onTargetChanged;
  final VoidCallback onPickCamera;
  final VoidCallback onPickGallery;
  final VoidCallback onRetake;
  final VoidCallback onAnalyze;

  const OpticalScanPage({
    super.key,
    required this.currentTarget,
    required this.imagePath,
    required this.isAnalyzing,
    required this.onTargetChanged,
    required this.onPickCamera,
    required this.onPickGallery,
    required this.onRetake,
    required this.onAnalyze,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;
    final pageTitle = switch (currentTarget) {
      OpticalScreeningTarget.eyeConjunctiva => tr.scan.eyeScanTitle,
      OpticalScreeningTarget.fingernail => tr.scan.fingerScanTitle,
      OpticalScreeningTarget.face => tr.scan.faceScanTitle,
    };

    return Scaffold(
      backgroundColor: colors.backgroundPrimary,
      appBar: AnemiaAppBar(title: pageTitle),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Target Selector Segment
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: colors.backgroundSecondary,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: colors.borderDefault),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _TargetSegmentButton(
                        label: tr.scan.eyeConjunctiva,
                        icon: Icons.visibility_rounded,
                        isSelected:
                            currentTarget ==
                            OpticalScreeningTarget.eyeConjunctiva,
                        onTap: () => onTargetChanged(
                          OpticalScreeningTarget.eyeConjunctiva,
                        ),
                      ),
                    ),
                    Expanded(
                      child: _TargetSegmentButton(
                        label: tr.scan.fingernailBed,
                        icon: Icons.front_hand_rounded,
                        isSelected:
                            currentTarget == OpticalScreeningTarget.fingernail,
                        onTap: () =>
                            onTargetChanged(OpticalScreeningTarget.fingernail),
                      ),
                    ),
                    Expanded(
                      child: _TargetSegmentButton(
                        label: tr.scan.facePallor,
                        icon: Icons.face_rounded,
                        isSelected:
                            currentTarget == OpticalScreeningTarget.face,
                        onTap: () =>
                            onTargetChanged(OpticalScreeningTarget.face),
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(16),

              // 2. Viewfinder / Preview
              OpticalViewfinder(
                target: currentTarget,
                imagePath: imagePath,
                isAnalyzing: isAnalyzing,
                onPickCamera: onPickCamera,
                onPickGallery: onPickGallery,
              ),
              const Gap(16),

              // 3. Ergonomic Action Buttons Bar (Below Viewfinder)
              if (imagePath == null) ...[
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colors.primary,
                          foregroundColor: Colors.white,
                          elevation: 2,
                          shadowColor: colors.primary.withValues(alpha: 0.35),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: onPickCamera,
                        icon: const Icon(Icons.camera_alt_rounded, size: 20),
                        label: Text(
                          tr.blood.takePhotoCamera,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const Gap(12),
                    Expanded(
                      flex: 2,
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          backgroundColor: colors.backgroundSurface,
                          foregroundColor: colors.textPrimary,
                          side: BorderSide(color: colors.borderDefault),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: onPickGallery,
                        icon: Icon(
                          Icons.photo_library_outlined,
                          size: 19,
                          color: colors.textSecondary,
                        ),
                        label: Text(
                          tr.blood.chooseFromGallery,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: colors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const Gap(18),
              ] else if (!isAnalyzing) ...[
                AnemiaPrimaryButton(
                  label: tr.scan.analyze,
                  icon: const Icon(
                    Icons.auto_awesome_rounded,
                    size: 20,
                    color: Colors.white,
                  ),
                  onPressed: onAnalyze,
                ),
                const Gap(10),
                AnemiaPrimaryButton(
                  label: tr.scan.retake,
                  backgroundColor: colors.backgroundSecondary,
                  textColor: colors.textPrimary,
                  icon: Icon(
                    Icons.replay_rounded,
                    size: 18,
                    color: colors.textPrimary,
                  ),
                  onPressed: onRetake,
                ),
                const Gap(18),
              ],

              // 4. Clinical Accuracy & Medical Guidance Card
              AnemiaCard(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: colors.primary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            Icons.tips_and_updates_rounded,
                            color: colors.primary,
                            size: 20,
                          ),
                        ),
                        const Gap(12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                tr.scan.scanAccuracyTips,
                                style: context.headlineSmallTextStyle.copyWith(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: colors.textPrimary,
                                ),
                              ),
                              const Gap(2),
                              Text(
                                tr.scan.scanAccuracySubtitle,
                                style: context.bodyMediumTextStyle.copyWith(
                                  fontSize: 12,
                                  color: colors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Gap(14),
                    Divider(height: 1, color: colors.borderDefault),
                    const Gap(14),
                    _InstructionStepItem(
                      icon: Icons.center_focus_strong_rounded,
                      title: tr.scan.alignmentTipTitle,
                      description: switch (currentTarget) {
                        OpticalScreeningTarget.eyeConjunctiva =>
                          tr.scan.eyeGuideDesc,
                        OpticalScreeningTarget.fingernail =>
                          tr.scan.fingerGuideDesc,
                        OpticalScreeningTarget.face => tr.scan.faceGuideDesc,
                      },
                    ),
                    const Gap(12),
                    _InstructionStepItem(
                      icon: Icons.wb_sunny_outlined,
                      title: tr.scan.lightingTipTitle,
                      description: tr.scan.lightingTip,
                    ),
                    const Gap(12),
                    _InstructionStepItem(
                      icon: Icons.camera_rounded,
                      title: tr.scan.steadyTipTitle,
                      description: tr.scan.steadyTip,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final class _TargetSegmentButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _TargetSegmentButton({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected ? colors.backgroundSurface : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? Border.all(
                  color: colors.primary.withValues(alpha: 0.3),
                  width: 1.2,
                )
              : null,
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? colors.primary : colors.textSecondary,
            ),
            const Gap(6),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.bodyMediumTextStyle.copyWith(
                  fontSize: 13.5,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected ? colors.primary : colors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final class _InstructionStepItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _InstructionStepItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 32,
          height: 32,
          margin: const EdgeInsets.only(top: 2),
          decoration: BoxDecoration(
            color: colors.primary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 17, color: colors.primary),
        ),
        const Gap(12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: context.bodyMediumTextStyle.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: colors.textPrimary,
                ),
              ),
              const Gap(3),
              Text(
                description,
                style: context.bodyMediumTextStyle.copyWith(
                  fontSize: 12.5,
                  color: colors.textSecondary,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
