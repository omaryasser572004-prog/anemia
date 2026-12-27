import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import '../add_medicine_days_selector/add_medicine_days_selector.dart';
import '../add_medicine_time_picker/add_medicine_time_picker.dart';

final class AddMedicineScheduleCard extends StatelessWidget {
  final TimeOfDay selectedTime;
  final VoidCallback onPickTime;
  final List<int> selectedDays;
  final void Function(int day) onToggleDay;
  final VoidCallback? onSelectAllDays;

  const AddMedicineScheduleCard({
    super.key,
    required this.selectedTime,
    required this.onPickTime,
    required this.selectedDays,
    required this.onToggleDay,
    this.onSelectAllDays,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return AnemiaCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.access_time_filled_rounded,
                  size: 18,
                  color: colors.primary,
                ),
              ),
              const Gap(10),
              Text(
                tr.medicine.scheduleAndReminder,
                style: context.labelLargeTextStyle.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: colors.textPrimary,
                ),
              ),
            ],
          ),
          const Gap(16),
          AddMedicineTimePicker(
            selectedTime: selectedTime,
            onPickTime: onPickTime,
          ),
          const Gap(18),
          const Divider(height: 1),
          const Gap(18),
          AddMedicineDaysSelector(
            selectedDays: selectedDays,
            onToggleDay: onToggleDay,
            onSelectAll: onSelectAllDays,
          ),
        ],
      ),
    );
  }
}
