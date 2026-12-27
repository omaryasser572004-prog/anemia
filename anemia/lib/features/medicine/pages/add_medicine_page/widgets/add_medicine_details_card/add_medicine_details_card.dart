import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class AddMedicineDetailsCard extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController doseController;

  const AddMedicineDetailsCard({
    super.key,
    required this.nameController,
    required this.doseController,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;
    final isAr = context.isAr;

    final commonMeds = isAr
        ? ['أقراص فيروجلوبين', 'أقراص فيروترون', 'فيتامين C', 'حمض الفوليك']
        : ['Feroglobin', 'Ferrotron', 'Vitamin C', 'Folic Acid'];

    final commonDoses = isAr
        ? ['قرص واحد يومياً', 'قرصين يومياً', '٥ مل بعد الأكل']
        : ['1 capsule daily', '2 capsules daily', '5ml after meal'];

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
                  Icons.medication_rounded,
                  size: 18,
                  color: colors.primary,
                ),
              ),
              const Gap(10),
              Text(
                tr.medicine.medicineDetails,
                style: context.labelLargeTextStyle.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: colors.textPrimary,
                ),
              ),
            ],
          ),
          const Gap(16),
          AnemiaTextField(
            label: tr.medicine.name,
            hintText: tr.medicine.nameHint,
            controller: nameController,
            prefixIcon: const Icon(Icons.medication_outlined),
            textInputAction: TextInputAction.next,
            validator: (val) {
              if (val == null || val.trim().isEmpty) {
                return tr.medicine.nameRequired;
              }
              return null;
            },
          ),
          const Gap(8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: commonMeds.map((med) {
              return InkWell(
                onTap: () {
                  nameController.text = med;
                },
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: colors.backgroundSecondary,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: colors.borderLight),
                  ),
                  child: Text(
                    '+ $med',
                    style: context.bodySmallTextStyle.copyWith(
                      fontSize: 11,
                      color: colors.textSecondary,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const Gap(16),
          AnemiaTextField(
            label: tr.medicine.dose,
            hintText: tr.medicine.doseHint,
            controller: doseController,
            prefixIcon: const Icon(Icons.scale_outlined),
            textInputAction: TextInputAction.done,
            validator: (val) {
              if (val == null || val.trim().isEmpty) {
                return tr.medicine.doseRequired;
              }
              return null;
            },
          ),
          const Gap(8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: commonDoses.map((dose) {
              return InkWell(
                onTap: () {
                  doseController.text = dose;
                },
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: colors.backgroundSecondary,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: colors.borderLight),
                  ),
                  child: Text(
                    '+ $dose',
                    style: context.bodySmallTextStyle.copyWith(
                      fontSize: 11,
                      color: colors.textSecondary,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
