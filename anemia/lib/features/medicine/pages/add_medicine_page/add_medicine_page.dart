import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import 'widgets/widgets.dart';

final class AddMedicinePage extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController doseController;
  final TimeOfDay selectedTime;
  final VoidCallback onPickTime;
  final List<int> selectedDays;
  final void Function(int day) onToggleDay;
  final VoidCallback? onSelectAllDays;
  final VoidCallback onSave;
  final bool isLoading;
  final GlobalKey<FormState> formKey;

  const AddMedicinePage({
    super.key,
    required this.nameController,
    required this.doseController,
    required this.selectedTime,
    required this.onPickTime,
    required this.selectedDays,
    required this.onToggleDay,
    this.onSelectAllDays,
    required this.onSave,
    required this.isLoading,
    required this.formKey,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return Scaffold(
      backgroundColor: colors.backgroundPrimary,
      appBar: AnemiaAppBar(title: tr.medicine.addMedicine),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AddMedicineDetailsCard(
                  nameController: nameController,
                  doseController: doseController,
                ),
                const Gap(16),
                AddMedicineScheduleCard(
                  selectedTime: selectedTime,
                  onPickTime: onPickTime,
                  selectedDays: selectedDays,
                  onToggleDay: onToggleDay,
                  onSelectAllDays: onSelectAllDays,
                ),
                const Gap(16),
                // Absorption Guidance Tip Card
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: Colors.amber.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('💡', style: TextStyle(fontSize: 18)),
                      const Gap(10),
                      Expanded(
                        child: Text(
                          tr.medicine.ironAbsorptionTip,
                          style: context.bodySmallTextStyle.copyWith(
                            fontSize: 12,
                            color: colors.textSecondary,
                            height: 1.45,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap(24),
                AnemiaPrimaryButton(
                  label: tr.shared.save,
                  icon: const Icon(
                    Icons.check_rounded,
                    size: 20,
                    color: Colors.white,
                  ),
                  isLoading: isLoading,
                  onPressed: onSave,
                ),
                const Gap(16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
