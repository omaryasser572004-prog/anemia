import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class EditProfilePersonalInfoCard extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController ageController;
  final String selectedGender;
  final ValueChanged<String> onGenderChanged;

  const EditProfilePersonalInfoCard({
    super.key,
    required this.nameController,
    required this.ageController,
    required this.selectedGender,
    required this.onGenderChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    final isMale =
        selectedGender.toLowerCase() == 'male' ||
        selectedGender == tr.profile.male ||
        selectedGender == 'ذكر';
    final isFemale =
        selectedGender.toLowerCase() == 'female' ||
        selectedGender == tr.profile.female ||
        selectedGender == 'أنثى';

    return AnemiaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            tr.profile.personalInfo,
            style: context.headlineSmallTextStyle.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: colors.textPrimary,
            ),
          ),
          const Gap(16),
          AnemiaTextField(
            label: tr.profile.name,
            controller: nameController,
            textInputAction: TextInputAction.next,
          ),
          const Gap(12),
          AnemiaTextField(
            label: tr.profile.age,
            hintText: tr.profile.ageHint,
            controller: ageController,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
          ),
          const Gap(12),
          Text(
            tr.profile.gender,
            style: context.labelLargeTextStyle.copyWith(
              fontWeight: FontWeight.w600,
              color: colors.textSecondary,
            ),
          ),
          const Gap(8),
          Row(
            children: [
              Expanded(
                child: _buildGenderChoice(
                  context,
                  label: tr.profile.male,
                  icon: Icons.male_rounded,
                  isSelected: isMale,
                  onTap: () => onGenderChanged('male'),
                ),
              ),
              const Gap(12),
              Expanded(
                child: _buildGenderChoice(
                  context,
                  label: tr.profile.female,
                  icon: Icons.female_rounded,
                  isSelected: isFemale,
                  onTap: () => onGenderChanged('female'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGenderChoice(
    BuildContext context, {
    required String label,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final colors = context.colors;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? colors.primary.withValues(alpha: 0.1)
              : colors.backgroundSecondary,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? colors.primary : colors.borderLight,
            width: isSelected ? 1.5 : 1.0,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 20,
              color: isSelected ? colors.primary : colors.textMuted,
            ),
            const Gap(6),
            Text(
              label,
              style: context.labelMediumTextStyle.copyWith(
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? colors.primary : colors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
