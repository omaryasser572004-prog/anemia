import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class DietCategoryChips extends StatelessWidget {
  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;

  const DietCategoryChips({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    final colors = context.colors;

    final categories = [
      (
        id: 'all',
        label: tr.diet.categoryAll,
        icon: Icons.all_inclusive_rounded,
      ),
      (
        id: 'protein',
        label: tr.diet.categoryProtein,
        icon: Icons.fitness_center_rounded,
      ),
      (
        id: 'vegetables',
        label: tr.diet.categoryVegetables,
        icon: Icons.eco_outlined,
      ),
      (
        id: 'legumes',
        label: tr.diet.categoryLegumes,
        icon: Icons.grain_rounded,
      ),
      (id: 'nuts', label: tr.diet.categoryNuts, icon: Icons.spa_outlined),
      (id: 'fruits', label: tr.diet.categoryFruits, icon: Icons.apple_rounded),
      (
        id: 'grains',
        label: tr.diet.categoryGrains,
        icon: Icons.breakfast_dining_rounded,
      ),
      (
        id: 'other',
        label: tr.diet.categoryOther,
        icon: Icons.more_horiz_rounded,
      ),
    ];

    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: categories.length,
        separatorBuilder: (_, _) => const Gap(8),
        itemBuilder: (context, index) {
          final cat = categories[index];
          final isSelected = selectedCategory == cat.id;

          return InkWell(
            onTap: () => onCategorySelected(cat.id),
            borderRadius: BorderRadius.circular(20),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: isSelected ? colors.primary : colors.backgroundSecondary,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? colors.primary : colors.borderLight,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    cat.icon,
                    size: 15,
                    color: isSelected ? Colors.white : colors.textMuted,
                  ),
                  const Gap(6),
                  Text(
                    cat.label,
                    style: context.labelMediumTextStyle.copyWith(
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.w500,
                      color: isSelected ? Colors.white : colors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
