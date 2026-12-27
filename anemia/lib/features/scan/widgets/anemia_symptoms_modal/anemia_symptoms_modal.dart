import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';
import '../../../../core/services/services.dart';

Future<void> showAnemiaSymptomsModal({
  required BuildContext context,
  required void Function(
    int symptomsCount,
    String riskLevel,
    List<int> selectedSymptoms,
  )
  onScanCompleted,
  VoidCallback? onViewHistory,
}) async {
  final tr = context.tr;
  final colors = context.colors;

  final symptoms = [
    tr.scan.fatigue,
    tr.scan.dizziness,
    tr.scan.weakness,
    tr.scan.shortBreath,
    tr.scan.coldHands,
    tr.scan.headache,
  ];

  final selected = <int>{};

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) {
      return StatefulBuilder(
        builder: (modalCtx, setModalState) {
          return Container(
            decoration: BoxDecoration(
              color: colors.backgroundPrimary,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: colors.borderLight,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const Gap(16),
                  Row(
                    children: [
                      Icon(
                        Icons.checklist_rtl_rounded,
                        color: colors.primary,
                        size: 24,
                      ),
                      const Gap(10),
                      Text(
                        tr.scan.anemiaQuestionnaireTitle,
                        style: context.headlineSmallTextStyle.copyWith(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: colors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  const Gap(4),
                  Text(
                    tr.scan.anemiaQuestionnaireSubtitle,
                    style: context.bodySmallTextStyle.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                  const Gap(16),
                  ...List.generate(symptoms.length, (i) {
                    final isChecked = selected.contains(i);
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      decoration: BoxDecoration(
                        color: isChecked
                            ? colors.primary.withValues(alpha: 0.08)
                            : colors.backgroundSecondary,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isChecked
                              ? colors.primary.withValues(alpha: 0.4)
                              : colors.borderLight,
                        ),
                      ),
                      child: CheckboxListTile(
                        value: isChecked,
                        title: Text(
                          symptoms[i],
                          style: context.bodyMediumTextStyle.copyWith(
                            fontWeight: isChecked
                                ? FontWeight.w600
                                : FontWeight.w400,
                            color: colors.textPrimary,
                          ),
                        ),
                        activeColor: colors.primary,
                        dense: true,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        onChanged: (val) {
                          setModalState(() {
                            if (val == true) {
                              selected.add(i);
                            } else {
                              selected.remove(i);
                            }
                          });
                        },
                      ),
                    );
                  }),
                  const Gap(16),
                  AnemiaPrimaryButton(
                    label: tr.scan.startScan,
                    onPressed: () async {
                      final selectedList = selected.toList();
                      final tfliteService = TfliteDiagnosticService.instance;
                      final aiResult = await tfliteService.predictFromSymptoms(
                        selectedSymptomIndices: selectedList,
                      );

                      if (ctx.mounted) {
                        Navigator.of(ctx).pop();
                        onScanCompleted(
                          selectedList.length,
                          aiResult.riskLevel.key,
                          selectedList,
                        );
                        showAiResultDialog(
                          context: context,
                          diagnosticResult: aiResult,
                          symptomsCount: selectedList.length,
                          selectedSymptomNames: selectedList
                              .map((i) => symptoms[i])
                              .toList(),
                          onViewHistory: onViewHistory,
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

void showAiResultDialog({
  required BuildContext context,
  required AnemiaDiagnosticResult diagnosticResult,
  required int symptomsCount,
  List<String> selectedSymptomNames = const [],
  VoidCallback? onViewHistory,
}) {
  final tr = context.tr;
  final colors = context.colors;

  final isHigh = diagnosticResult.riskLevel == AnemiaRiskLevel.high;
  final isModerate = diagnosticResult.riskLevel == AnemiaRiskLevel.moderate;
  final badgeColor = isHigh
      ? colors.error
      : isModerate
      ? colors.warning
      : colors.success;
  final badgeText = switch (diagnosticResult.riskLevel) {
    AnemiaRiskLevel.high => tr.scan.riskHigh,
    AnemiaRiskLevel.moderate => tr.scan.riskModerate,
    _ => tr.scan.riskLow,
  };
  final recommendationText = switch (diagnosticResult.riskLevel) {
    AnemiaRiskLevel.high => tr.scan.checkHigh,
    AnemiaRiskLevel.moderate => tr.scan.checkModerate,
    _ => tr.scan.checkLow,
  };

  String? geminiInsight;
  bool isLoadingGemini = false;

  showDialog<void>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (dialogCtx, setDialogState) {
        return AlertDialog(
          backgroundColor: colors.backgroundPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: [
              Icon(Icons.auto_awesome_rounded, color: colors.primary),
              const Gap(10),
              Expanded(
                child: Text(
                  tr.scan.checkResultTitle,
                  style: context.headlineSmallTextStyle.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: colors.textPrimary,
                  ),
                ),
              ),
              const Gap(8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: badgeColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: badgeColor.withValues(alpha: 0.3)),
                ),
                child: Text(
                  badgeText,
                  style: context.labelSmallTextStyle.copyWith(
                    color: badgeColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (diagnosticResult.isTfliteInferred) ...[
                  Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: const Color(0xFF10B981).withValues(alpha: 0.25),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.memory_rounded,
                          size: 14,
                          color: Color(0xFF10B981),
                        ),
                        const Gap(6),
                        Expanded(
                          child: Text(
                            tr.scan.onDeviceTflite,
                            style: context.labelSmallTextStyle.copyWith(
                              color: const Color(0xFF10B981),
                              fontWeight: FontWeight.w600,
                              fontSize: 10.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: badgeColor.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: badgeColor.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        isHigh
                            ? Icons.warning_amber_rounded
                            : isModerate
                            ? Icons.info_outline_rounded
                            : Icons.check_circle_outline_rounded,
                        color: badgeColor,
                        size: 18,
                      ),
                      const Gap(8),
                      Expanded(
                        child: Text(
                          recommendationText,
                          style: context.bodySmallTextStyle.copyWith(
                            color: colors.textPrimary,
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap(10),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: colors.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: colors.primary.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            tr.scan.aiDiagnosticHeader,
                            style: context.labelMediumTextStyle.copyWith(
                              color: colors.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            tr.scan.accuracyPercent(
                              percent: (diagnosticResult.confidence * 100)
                                  .toInt(),
                            ),
                            style: context.labelSmallTextStyle.copyWith(
                              color: colors.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const Gap(8),
                      Text(
                        context.isAr
                            ? diagnosticResult.clinicalSummaryAr
                            : diagnosticResult.clinicalSummaryEn,
                        style: context.bodyMediumTextStyle.copyWith(
                          fontWeight: FontWeight.w600,
                          color: colors.textPrimary,
                          height: 1.5,
                        ),
                      ),
                      if (diagnosticResult.classProbabilities.isNotEmpty) ...[
                        const Gap(10),
                        Divider(height: 1, color: colors.borderLight),
                        const Gap(8),
                        Text(
                          tr.scan.neuralDistribution,
                          style: context.labelSmallTextStyle.copyWith(
                            color: colors.textSecondary,
                            fontWeight: FontWeight.w600,
                            fontSize: 10.5,
                          ),
                        ),
                        const Gap(6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: diagnosticResult.classProbabilities.entries
                              .map((entry) {
                                final label = switch (entry.key) {
                                  'high' => tr.scan.riskHigh,
                                  'moderate' => tr.scan.riskModerate,
                                  _ => tr.scan.riskLow,
                                };
                                return Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: colors.backgroundSecondary,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    '$label: ${(entry.value * 100).toStringAsFixed(1)}%',
                                    style: context.labelSmallTextStyle.copyWith(
                                      fontSize: 10,
                                    ),
                                  ),
                                );
                              })
                              .toList(),
                        ),
                      ],
                    ],
                  ),
                ),
                if (diagnosticResult.contributingFactors.isNotEmpty) ...[
                  const Gap(10),
                  Text(
                    tr.scan.observedFactors(
                      factors: diagnosticResult.contributingFactors.join(
                        tr.shared.commaSeparator,
                      ),
                    ),
                    style: context.bodySmallTextStyle.copyWith(
                      color: colors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
                const Gap(12),
                if (geminiInsight != null) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6366F1).withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(12),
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
                              size: 16,
                            ),
                            const Gap(6),
                            Text(
                              tr.scan.askGemini,
                              style: context.labelMediumTextStyle.copyWith(
                                color: const Color(0xFF6366F1),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const Gap(6),
                        Text(
                          geminiInsight!,
                          textDirection: context.isAr
                              ? TextDirection.rtl
                              : TextDirection.ltr,
                          style: context.bodySmallTextStyle.copyWith(
                            fontSize: 11.5,
                            height: 1.45,
                            color: colors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Gap(10),
                ] else if (isLoadingGemini) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        const Gap(10),
                        Text(
                          tr.scan.consultingGemini,
                          style: context.bodySmallTextStyle.copyWith(
                            color: colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Gap(10),
                ] else ...[
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF6366F1),
                      side: BorderSide(
                        color: const Color(0xFF6366F1).withValues(alpha: 0.4),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 12,
                      ),
                    ),
                    icon: const Icon(Icons.auto_awesome_rounded, size: 16),
                    label: Text(
                      tr.scan.requestGemini,
                      style: context.labelSmallTextStyle.copyWith(
                        color: const Color(0xFF6366F1),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    onPressed: () async {
                      setDialogState(() => isLoadingGemini = true);
                      final geminiService = GeminiDiagnosticService();
                      final insight = await geminiService
                          .generateSymptomsInsight(
                            selectedSymptoms: selectedSymptomNames,
                            riskLevel: diagnosticResult.riskLevel,
                            confidence: diagnosticResult.confidence,
                            classProbabilities:
                                diagnosticResult.classProbabilities,
                            languageCode: context.isAr ? 'ar' : 'en',
                          );
                      setDialogState(() {
                        isLoadingGemini = false;
                        geminiInsight = insight ?? tr.scan.geminiKeyNotice;
                      });
                    },
                  ),
                  const Gap(10),
                ],
                Text(
                  '${tr.scan.stage1Title} - ${tr.scan.stageCompleted}',
                  style: context.bodySmallTextStyle.copyWith(
                    color: colors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(tr.shared.close, style: context.labelLargeTextStyle),
            ),
            if (onViewHistory != null)
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: colors.primary,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.of(ctx).pop();
                  onViewHistory();
                },
                child: Text(
                  tr.scan.scanHistory,
                  style: context.labelLargeTextStyle.copyWith(
                    color: Colors.white,
                  ),
                ),
              ),
          ],
        );
      },
    ),
  );
}
