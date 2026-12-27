import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class AddBloodTestValuesCard extends StatefulWidget {
  final TextEditingController hemoglobinController;
  final TextEditingController rbcController;
  final TextEditingController mcvController;
  final TextEditingController hctController;
  final TextEditingController mchController;
  final TextEditingController mchcController;
  final TextEditingController rdwController;
  final TextEditingController ferritinController;
  final TextEditingController b12Controller;
  final TextEditingController plateletsController;
  final TextEditingController wbcController;
  final TextEditingController neutrophilsController;
  final TextEditingController lymphocytesController;
  final TextEditingController monocytesController;
  final TextEditingController eosinophilsController;
  final TextEditingController basophilsController;

  const AddBloodTestValuesCard({
    super.key,
    required this.hemoglobinController,
    required this.rbcController,
    required this.mcvController,
    required this.hctController,
    required this.mchController,
    required this.mchcController,
    required this.rdwController,
    required this.ferritinController,
    required this.b12Controller,
    required this.plateletsController,
    required this.wbcController,
    required this.neutrophilsController,
    required this.lymphocytesController,
    required this.monocytesController,
    required this.eosinophilsController,
    required this.basophilsController,
  });

  @override
  State<AddBloodTestValuesCard> createState() => _AddBloodTestValuesCardState();
}

class _AddBloodTestValuesCardState extends State<AddBloodTestValuesCard> {
  @override
  void initState() {
    super.initState();
    widget.hemoglobinController.addListener(_onFieldChanged);
    widget.rbcController.addListener(_onFieldChanged);
    widget.mcvController.addListener(_onFieldChanged);
  }

  @override
  void dispose() {
    widget.hemoglobinController.removeListener(_onFieldChanged);
    widget.rbcController.removeListener(_onFieldChanged);
    widget.mcvController.removeListener(_onFieldChanged);
    super.dispose();
  }

  void _onFieldChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    final numberFormatters = [
      FilteringTextInputFormatter.allow(RegExp(r'[\d\.\,٠-٩،]')),
    ];

    final hb = context.parseNormalizedDouble(widget.hemoglobinController.text);
    final rbc = context.parseNormalizedDouble(widget.rbcController.text);
    final mcv = context.parseNormalizedDouble(widget.mcvController.text);

    final isCriticalHb = hb != null && hb > 0 && hb < 7.0;

    double? mentzerIndex;
    if (mcv != null && rbc != null && mcv > 0 && rbc > 0) {
      mentzerIndex = mcv / rbc;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: colors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(
                Icons.biotech_rounded,
                size: 18,
                color: colors.primary,
              ),
            ),
            const Gap(8),
            Text(
              tr.blood.labTestValues,
              style: context.headlineSmallTextStyle.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: colors.textPrimary,
              ),
            ),
          ],
        ),
        const Gap(4),
        Text(
          tr.blood.labValuesSubtitle,
          style: context.bodySmallTextStyle.copyWith(color: colors.textMuted),
        ),
        const Gap(16),

        // Hemoglobin (Primary / Required)
        AnemiaTextField(
          label: tr.blood.hemoglobin,
          unit: tr.blood.hemoglobinUnit,
          isRequired: true,
          hintText: tr.blood.hemoglobinHint,
          controller: widget.hemoglobinController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          inputFormatters: numberFormatters,
          prefixIcon: Icon(
            Icons.water_drop_rounded,
            color: isCriticalHb ? colors.error : colors.primary,
            size: 20,
          ),
          validator: (val) {
            if (val == null || val.trim().isEmpty) {
              return tr.blood.hemoglobinRequired;
            }
            if (context.parseNormalizedDouble(val) == null) {
              return tr.blood.invalidNumber;
            }
            return null;
          },
        ),

        // Critical Alert Banner (when Hb < 7.0)
        if (isCriticalHb) ...[
          const Gap(8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: colors.error.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: colors.error.withValues(alpha: 0.35)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  color: colors.error,
                  size: 20,
                ),
                const Gap(8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tr.blood.criticalAlert,
                        style: context.labelMediumTextStyle.copyWith(
                          color: colors.error,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Gap(2),
                      Text(
                        tr.blood.criticalHbWarning,
                        style: context.bodySmallTextStyle.copyWith(
                          color: colors.error,
                          fontSize: 12,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],

        const Gap(20),

        // Red Blood Cell Panel Header
        Row(
          children: [
            Icon(Icons.bubble_chart_rounded, size: 16, color: colors.primary),
            const Gap(6),
            Text(
              tr.blood.rbcPanelSection,
              style: context.labelMediumTextStyle.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.textPrimary,
              ),
            ),
          ],
        ),
        const Gap(12),

        // Red Blood Cells (RBC)
        AnemiaTextField(
          label: tr.blood.rbc,
          unit: tr.blood.rbcUnit,
          hintText: tr.blood.rbcHint,
          controller: widget.rbcController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          inputFormatters: numberFormatters,
          validator: (val) {
            if (val != null && val.trim().isNotEmpty) {
              if (context.parseNormalizedDouble(val) == null) {
                return tr.blood.invalidNumber;
              }
            }
            return null;
          },
        ),
        const Gap(16),

        // Mean Corpuscular Volume (MCV)
        AnemiaTextField(
          label: tr.blood.mcv,
          unit: tr.blood.mcvUnit,
          hintText: tr.blood.mcvHint,
          controller: widget.mcvController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          inputFormatters: numberFormatters,
          validator: (val) {
            if (val != null && val.trim().isNotEmpty) {
              if (context.parseNormalizedDouble(val) == null) {
                return tr.blood.invalidNumber;
              }
            }
            return null;
          },
        ),

        // Dynamic Clinical Indices Card (Mentzer Index & RBC pattern)
        if (mentzerIndex != null) ...[
          const Gap(10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: colors.backgroundSecondary,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: colors.borderLight),
            ),
            child: Row(
              children: [
                Text(
                  mcv! < 80
                      ? (mentzerIndex < 13 ? '🧬' : '💊')
                      : (mcv > 100 ? '🔬' : '✅'),
                  style: const TextStyle(fontSize: 16),
                ),
                const Gap(8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${tr.blood.mentzerIndex}: ${context.localizeNumbers(mentzerIndex.toStringAsFixed(1))}',
                            style: context.labelMediumTextStyle.copyWith(
                              fontWeight: FontWeight.w700,
                              color: colors.textPrimary,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  (mcv < 80
                                          ? (mentzerIndex < 13
                                                ? colors.warning
                                                : colors.primary)
                                          : colors.success)
                                      .withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              mcv < 80
                                  ? (mentzerIndex < 13
                                        ? tr.blood.mentzerThalHint
                                        : tr.blood.mentzerIronHint)
                                  : (mcv > 100
                                        ? tr.blood.mentzerMacrocytic
                                        : tr.blood.mentzerNormal),
                              style: context.labelSmallTextStyle.copyWith(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: mcv < 80
                                    ? (mentzerIndex < 13
                                          ? colors.warning
                                          : colors.primary)
                                    : colors.success,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],

        const Gap(16),

        // Hematocrit (HCT)
        AnemiaTextField(
          label: tr.blood.hct,
          unit: tr.blood.hctUnit,
          hintText: tr.blood.hctHint,
          controller: widget.hctController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          inputFormatters: numberFormatters,
          validator: (val) {
            if (val != null && val.trim().isNotEmpty) {
              if (context.parseNormalizedDouble(val) == null) {
                return tr.blood.invalidNumber;
              }
            }
            return null;
          },
        ),
        const Gap(16),

        // Mean Corpuscular Hemoglobin (MCH)
        AnemiaTextField(
          label: tr.blood.mch,
          unit: tr.blood.mchUnit,
          hintText: tr.blood.mchHint,
          controller: widget.mchController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          inputFormatters: numberFormatters,
          validator: (val) {
            if (val != null && val.trim().isNotEmpty) {
              if (context.parseNormalizedDouble(val) == null) {
                return tr.blood.invalidNumber;
              }
            }
            return null;
          },
        ),
        const Gap(16),

        // Mean Corpuscular Hemoglobin Concentration (MCHC)
        AnemiaTextField(
          label: tr.blood.mchc,
          unit: tr.blood.mchcUnit,
          hintText: tr.blood.mchcHint,
          controller: widget.mchcController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          inputFormatters: numberFormatters,
          validator: (val) {
            if (val != null && val.trim().isNotEmpty) {
              if (context.parseNormalizedDouble(val) == null) {
                return tr.blood.invalidNumber;
              }
            }
            return null;
          },
        ),
        const Gap(16),

        // Red Cell Distribution Width (RDW)
        AnemiaTextField(
          label: tr.blood.rdw,
          unit: tr.blood.rdwUnit,
          hintText: tr.blood.rdwHint,
          controller: widget.rdwController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          inputFormatters: numberFormatters,
          validator: (val) {
            if (val != null && val.trim().isNotEmpty) {
              if (context.parseNormalizedDouble(val) == null) {
                return tr.blood.invalidNumber;
              }
            }
            return null;
          },
        ),
        const Gap(20),

        // Iron Stores & Vitamins Header
        Row(
          children: [
            Icon(
              Icons.medication_liquid_rounded,
              size: 16,
              color: colors.primary,
            ),
            const Gap(6),
            Text(
              tr.blood.ironAndB12Section,
              style: context.labelMediumTextStyle.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.textPrimary,
              ),
            ),
          ],
        ),
        const Gap(12),

        // Ferritin (Iron stores)
        AnemiaTextField(
          label: tr.blood.ferritin,
          unit: tr.blood.ferritinUnit,
          hintText: tr.blood.ferritinHint,
          controller: widget.ferritinController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          inputFormatters: numberFormatters,
          validator: (val) {
            if (val != null && val.trim().isNotEmpty) {
              if (context.parseNormalizedDouble(val) == null) {
                return tr.blood.invalidNumber;
              }
            }
            return null;
          },
        ),
        const Gap(16),

        // Vitamin B12
        AnemiaTextField(
          label: tr.blood.b12,
          unit: tr.blood.b12Unit,
          hintText: tr.blood.b12Hint,
          controller: widget.b12Controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          inputFormatters: numberFormatters,
          validator: (val) {
            if (val != null && val.trim().isNotEmpty) {
              if (context.parseNormalizedDouble(val) == null) {
                return tr.blood.invalidNumber;
              }
            }
            return null;
          },
        ),
        const Gap(20),

        // Platelets & White Blood Cells Header
        Row(
          children: [
            Icon(
              Icons.bloodtype_rounded,
              size: 16,
              color: colors.primary,
            ),
            const Gap(6),
            Text(
              tr.blood.plateletsAndWbcSection,
              style: context.labelMediumTextStyle.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.textPrimary,
              ),
            ),
          ],
        ),
        const Gap(12),

        // Platelets
        AnemiaTextField(
          label: tr.blood.platelets,
          unit: tr.blood.plateletsUnit,
          hintText: tr.blood.plateletsHint,
          controller: widget.plateletsController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          inputFormatters: numberFormatters,
          validator: (val) {
            if (val != null && val.trim().isNotEmpty) {
              if (context.parseNormalizedDouble(val) == null) {
                return tr.blood.invalidNumber;
              }
            }
            return null;
          },
        ),
        const Gap(16),

        // White Blood Cells (WBC)
        AnemiaTextField(
          label: tr.blood.wbc,
          unit: tr.blood.wbcUnit,
          hintText: tr.blood.wbcHint,
          controller: widget.wbcController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          inputFormatters: numberFormatters,
          validator: (val) {
            if (val != null && val.trim().isNotEmpty) {
              if (context.parseNormalizedDouble(val) == null) {
                return tr.blood.invalidNumber;
              }
            }
            return null;
          },
        ),
        const Gap(20),

        // Differential Count Section Header
        Row(
          children: [
            Icon(
              Icons.pie_chart_outline_rounded,
              size: 16,
              color: colors.primary,
            ),
            const Gap(6),
            Text(
              tr.blood.differentialSection,
              style: context.labelMediumTextStyle.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.textPrimary,
              ),
            ),
          ],
        ),
        const Gap(12),

        // Neutrophils %
        AnemiaTextField(
          label: tr.blood.neutrophils,
          unit: tr.blood.neutrophilsUnit,
          hintText: tr.blood.neutrophilsHint,
          controller: widget.neutrophilsController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          inputFormatters: numberFormatters,
          validator: (val) {
            if (val != null && val.trim().isNotEmpty) {
              if (context.parseNormalizedDouble(val) == null) {
                return tr.blood.invalidNumber;
              }
            }
            return null;
          },
        ),
        const Gap(16),

        // Lymphocytes %
        AnemiaTextField(
          label: tr.blood.lymphocytes,
          unit: tr.blood.lymphocytesUnit,
          hintText: tr.blood.lymphocytesHint,
          controller: widget.lymphocytesController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          inputFormatters: numberFormatters,
          validator: (val) {
            if (val != null && val.trim().isNotEmpty) {
              if (context.parseNormalizedDouble(val) == null) {
                return tr.blood.invalidNumber;
              }
            }
            return null;
          },
        ),
        const Gap(16),

        // Monocytes %
        AnemiaTextField(
          label: tr.blood.monocytes,
          unit: tr.blood.monocytesUnit,
          hintText: tr.blood.monocytesHint,
          controller: widget.monocytesController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          inputFormatters: numberFormatters,
          validator: (val) {
            if (val != null && val.trim().isNotEmpty) {
              if (context.parseNormalizedDouble(val) == null) {
                return tr.blood.invalidNumber;
              }
            }
            return null;
          },
        ),
        const Gap(16),

        // Eosinophils %
        AnemiaTextField(
          label: tr.blood.eosinophils,
          unit: tr.blood.eosinophilsUnit,
          hintText: tr.blood.eosinophilsHint,
          controller: widget.eosinophilsController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          inputFormatters: numberFormatters,
          validator: (val) {
            if (val != null && val.trim().isNotEmpty) {
              if (context.parseNormalizedDouble(val) == null) {
                return tr.blood.invalidNumber;
              }
            }
            return null;
          },
        ),
        const Gap(16),

        // Basophils %
        AnemiaTextField(
          label: tr.blood.basophils,
          unit: tr.blood.basophilsUnit,
          hintText: tr.blood.basophilsHint,
          controller: widget.basophilsController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.done,
          inputFormatters: numberFormatters,
          validator: (val) {
            if (val != null && val.trim().isNotEmpty) {
              if (context.parseNormalizedDouble(val) == null) {
                return tr.blood.invalidNumber;
              }
            }
            return null;
          },
        ),
      ],
    );
  }
}
