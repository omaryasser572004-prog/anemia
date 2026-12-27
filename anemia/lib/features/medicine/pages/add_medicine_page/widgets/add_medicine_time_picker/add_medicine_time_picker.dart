import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class AddMedicineTimePicker extends StatelessWidget {
  final TimeOfDay selectedTime;
  final VoidCallback onPickTime;

  const AddMedicineTimePicker({
    super.key,
    required this.selectedTime,
    required this.onPickTime,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    final hourOfPeriod = selectedTime.hourOfPeriod == 0
        ? 12
        : selectedTime.hourOfPeriod;
    final hourStr = context.localizeNumbers(hourOfPeriod);
    final minuteStr = context.localizeNumbers(
      selectedTime.minute.toString().padLeft(2, '0'),
    );
    final isAm = selectedTime.period == DayPeriod.am;
    final periodStr = isAm ? tr.medicine.am : tr.medicine.pm;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          tr.medicine.time,
          style: context.labelLargeTextStyle.copyWith(
            fontWeight: FontWeight.w600,
            color: colors.textPrimary,
          ),
        ),
        const Gap(8),
        InkWell(
          onTap: onPickTime,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: colors.backgroundSecondary,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: colors.borderDefault),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: colors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.alarm_rounded,
                    size: 22,
                    color: colors.primary,
                  ),
                ),
                const Gap(14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            '$hourStr:$minuteStr',
                            style: context.headlineSmallTextStyle.copyWith(
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                              color: colors.textPrimary,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const Gap(8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: isAm
                                  ? const Color(
                                      0xFFF59E0B,
                                    ).withValues(alpha: 0.15)
                                  : colors.primary.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              periodStr,
                              style: context.labelSmallTextStyle.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 11.5,
                                color: isAm
                                    ? const Color(0xFFD97706)
                                    : colors.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Gap(2),
                      Text(
                        tr.medicine.tapToSetTime,
                        style: context.bodySmallTextStyle.copyWith(
                          color: colors.textMuted,
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.edit_calendar_rounded,
                  size: 20,
                  color: colors.textMuted,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
