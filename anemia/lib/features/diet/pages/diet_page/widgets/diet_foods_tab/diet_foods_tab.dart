import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import '../diet_category_chips/diet_category_chips.dart';
import '../diet_food_card/diet_food_card.dart';

final class DietFoodsTab extends StatelessWidget {
  final List<DietItemEntity> foods;
  final bool isLoading;
  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;
  final VoidCallback onRefresh;

  const DietFoodsTab({
    super.key,
    this.foods = const [],
    this.isLoading = false,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    if (isLoading && foods.isEmpty) {
      return const AnemiaLoadingIndicator();
    }

    final filteredFoods = foods.where((food) {
      if (selectedCategory == 'all') return true;
      final cat = food.category.toLowerCase();
      if (selectedCategory == 'protein') {
        return cat.contains('protein') ||
            cat.contains('meat') ||
            cat.contains('بروتين') ||
            cat.contains('لحوم') ||
            cat.contains('حيوان');
      } else if (selectedCategory == 'vegetables') {
        return cat.contains('vegetable') ||
            cat.contains('leaf') ||
            cat.contains('خضروات') ||
            cat.contains('ورقية') ||
            cat.contains('خضار');
      } else if (selectedCategory == 'legumes') {
        return cat.contains('legume') ||
            cat.contains('bean') ||
            cat.contains('بقول');
      } else if (selectedCategory == 'nuts') {
        return cat.contains('nut') ||
            cat.contains('seed') ||
            cat.contains('مكسرات') ||
            cat.contains('بذور');
      } else if (selectedCategory == 'fruits') {
        return cat.contains('fruit') ||
            cat.contains('date') ||
            cat.contains('fig') ||
            cat.contains('فواكه') ||
            cat.contains('تمر') ||
            cat.contains('تين') ||
            cat.contains('مجفف');
      } else if (selectedCategory == 'grains') {
        return cat.contains('grain') ||
            cat.contains('cereal') ||
            cat.contains('oat') ||
            cat.contains('حبوب') ||
            cat.contains('شوفان') ||
            cat.contains('كاملة');
      } else if (selectedCategory == 'other') {
        return cat.contains('other') ||
            cat.contains('أخرى') ||
            cat.contains('اخرى');
      }
      return true;
    }).toList();

    return Column(
      children: [
        const Gap(12),
        DietCategoryChips(
          selectedCategory: selectedCategory,
          onCategorySelected: onCategorySelected,
        ),
        const Gap(8),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () async => onRefresh(),
            color: colors.primary,
            child: filteredFoods.isEmpty
                ? LayoutBuilder(
                    builder: (context, constraints) => SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight,
                        ),
                        child: Center(
                          child: AnemiaEmptyState(
                            icon: Icons.restaurant_outlined,
                            title: tr.shared.noData,
                            subtitle: tr.diet.emptyCategoryDesc,
                            actionLabel: tr.diet.viewAllFoods,
                            onAction: () => onCategorySelected('all'),
                          ),
                        ),
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    itemCount: filteredFoods.length,
                    separatorBuilder: (_, _) => const Gap(12),
                    itemBuilder: (context, index) {
                      final food = filteredFoods[index];
                      return DietFoodCard(food: food);
                    },
                  ),
          ),
        ),
      ],
    );
  }
}
