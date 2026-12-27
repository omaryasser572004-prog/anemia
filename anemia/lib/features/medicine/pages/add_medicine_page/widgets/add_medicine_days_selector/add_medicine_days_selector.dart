import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class AddMedicineDaysSelector extends StatelessWidget {
  final List<int> selectedDays;
  final void Function(int day) onToggleDay;
  final VoidCallback? onSelectAll;

  const AddMedicineDaysSelector({
    super.key,
    required this.selectedDays,
    required this.onToggleDay,
    this.onSelectAll,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;
    final isAllDays = selectedDays.length == 7;

    final weekDays = [
      (day: 6, shortLabel: tr.medicine.sat, fullLabel: tr.shared.saturday),
      (day: 7, shortLabel: tr.medicine.sun, fullLabel: tr.shared.sunday),
      (day: 1, shortLabel: tr.medicine.mon, fullLabel: tr.shared.monday),
      (day: 2, shortLabel: tr.medicine.tue, fullLabel: tr.shared.tuesday),
      (day: 3, shortLabel: tr.medicine.wed, fullLabel: tr.shared.wednesday),
      (day: 4, shortLabel: tr.medicine.thu, fullLabel: tr.shared.thursday),
      (day: 5, shortLabel: tr.medicine.fri, fullLabel: tr.shared.friday),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              tr.medicine.days,
              style: context.labelLargeTextStyle.copyWith(
                fontWeight: FontWeight.w600,
                color: colors.textPrimary,
              ),
            ),
            // Quick preset pills
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: colors.backgroundSecondary,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: colors.borderLight),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _PresetPill(
                    label: tr.medicine.daily,
                    isSelected: isAllDays,
                    onTap: () {
                      if (!isAllDays) {
                        onSelectAll?.call();
                      }
                    },
                  ),
                  const Gap(4),
                  _PresetPill(
                    label: tr.medicine.customDays,
                    isSelected: !isAllDays,
                    onTap: () {
                      // If daily, deselect one day or let user pick
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
        const Gap(12),
        // 7-day single horizontal responsive row
        Row(
          children: weekDays.map((w) {
            final isSelected = selectedDays.contains(w.day);
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2.5),
                child: Tooltip(
                  message: w.fullLabel,
                  child: InkWell(
                    onTap: () => onToggleDay(w.day),
                    borderRadius: BorderRadius.circular(12),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? colors.primary
                            : colors.backgroundSecondary,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected
                              ? colors.primary
                              : colors.borderDefault,
                          width: isSelected ? 1.5 : 1.0,
                        ),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: colors.primary.withValues(alpha: 0.25),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ]
                            : null,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            w.shortLabel,
                            style: context.labelSmallTextStyle.copyWith(
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w600,
                              color: isSelected
                                  ? colors.textInverse
                                  : colors.textPrimary,
                              fontSize: 12,
                            ),
                          ),
                          const Gap(4),
                          Icon(
                            isSelected
                                ? Icons.check_circle_rounded
                                : Icons.circle_outlined,
                            size: 13,
                            color: isSelected
                                ? colors.textInverse
                                : colors.textMuted,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const Gap(10),
        // Helper note
        Row(
          children: [
            Icon(
              isAllDays
                  ? Icons.check_circle_outline_rounded
                  : Icons.info_outline_rounded,
              size: 14,
              color: isAllDays ? colors.success : colors.textMuted,
            ),
            const Gap(6),
            Expanded(
              child: Text(
                isAllDays
                    ? tr.medicine.dailyReminderNote
                    : tr.medicine.specificDaysReminderNote,
                style: context.bodySmallTextStyle.copyWith(
                  fontSize: 11.5,
                  color: isAllDays ? colors.success : colors.textMuted,
                  height: 1.3,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

final class _PresetPill extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _PresetPill({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected ? colors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: context.labelSmallTextStyle.copyWith(
            fontSize: 11,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected ? colors.textInverse : colors.textSecondary,
          ),
        ),
      ),
    );
  }
}
