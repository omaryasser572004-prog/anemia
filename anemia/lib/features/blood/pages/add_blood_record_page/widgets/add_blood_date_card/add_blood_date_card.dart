import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

final class AddBloodDateCard extends StatelessWidget {
  final DateTime selectedDate;
  final VoidCallback onPickDate;

  const AddBloodDateCard({
    super.key,
    required this.selectedDate,
    required this.onPickDate,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    final formattedDate = DateFormat.yMMMMd(
      context.languageCode,
    ).format(selectedDate);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          tr.blood.date,
          style: context.labelLargeTextStyle.copyWith(
            color: colors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const Gap(6),
        InkWell(
          onTap: onPickDate,
          borderRadius: context.mediumBorderRadius,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: colors.backgroundSecondary,
              borderRadius: context.mediumBorderRadius,
              border: Border.all(color: colors.borderDefault),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: colors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.calendar_month_rounded,
                    size: 18,
                    color: colors.primary,
                  ),
                ),
                const Gap(12),
                Expanded(
                  child: Text(
                    formattedDate,
                    style: context.bodyLargeTextStyle.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: colors.textPrimary,
                    ),
                  ),
                ),
                Icon(
                  Icons.edit_calendar_outlined,
                  size: 18,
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
