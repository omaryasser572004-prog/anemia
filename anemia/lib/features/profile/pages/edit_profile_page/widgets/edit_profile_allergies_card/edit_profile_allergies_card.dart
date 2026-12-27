import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class EditProfileAllergiesCard extends StatelessWidget {
  final List<String> selectedAllergies;
  final ValueChanged<String> onToggleAllergy;

  const EditProfileAllergiesCard({
    super.key,
    required this.selectedAllergies,
    required this.onToggleAllergy,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return AnemiaCard(
      padding: const EdgeInsets.all(16),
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
                  Icons.shield_outlined,
                  color: colors.primary,
                  size: 20,
                ),
              ),
              const Gap(10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr.profile.foodAllergies,
                      style: context.headlineSmallTextStyle.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: colors.textPrimary,
                      ),
                    ),
                    const Gap(2),
                    Text(
                      tr.profile.foodAllergiesSubtitle,
                      style: context.bodyMediumTextStyle.copyWith(
                        fontSize: 12,
                        color: colors.textSecondary,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Gap(16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: FoodAllergy.values.map((allergy) {
              final isSelected = selectedAllergies.contains(allergy.key);
              final name = allergy.localizedName(tr);

              return FilterChip(
                showCheckmark: false,
                avatar: Text(
                  allergy.iconEmoji,
                  style: const TextStyle(fontSize: 16),
                ),
                label: Text(
                  name,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected ? Colors.white : colors.textPrimary,
                  ),
                ),
                selected: isSelected,
                selectedColor: colors.primary,
                backgroundColor: colors.backgroundSecondary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: isSelected ? colors.primary : colors.borderDefault,
                    width: isSelected ? 1.5 : 1.0,
                  ),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                onSelected: (_) => onToggleAllergy(allergy.key),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
