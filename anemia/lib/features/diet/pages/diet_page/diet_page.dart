import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import 'widgets/widgets.dart';

final class DietPage extends StatelessWidget {
  final List<DietItemEntity> foods;
  final bool isLoadingFoods;
  final String? aiPlan;
  final bool isGeneratingAiPlan;
  final TabController tabController;
  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;
  final List<String> userAllergies;
  final VoidCallback onRefresh;
  final VoidCallback onGenerateAiPlan;
  final VoidCallback onCopyAiPlan;
  final VoidCallback onShareAiPlan;

  const DietPage({
    super.key,
    this.foods = const [],
    this.isLoadingFoods = false,
    this.aiPlan,
    this.isGeneratingAiPlan = false,
    required this.tabController,
    required this.selectedCategory,
    required this.onCategorySelected,
    this.userAllergies = const [],
    required this.onRefresh,
    required this.onGenerateAiPlan,
    required this.onCopyAiPlan,
    required this.onShareAiPlan,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return Scaffold(
      backgroundColor: colors.backgroundPrimary,
      appBar: AppBar(
        title: Text(
          tr.diet.title,
          style: context.headlineSmallTextStyle.copyWith(
            fontWeight: FontWeight.w700,
            color: colors.textPrimary,
          ),
        ),
        centerTitle: true,
        backgroundColor: colors.backgroundPrimary,
        elevation: 0,
        bottom: TabBar(
          dividerHeight: .5,
          controller: tabController,
          labelColor: colors.primary,
          unselectedLabelColor: colors.textMuted,
          indicatorColor: colors.primary,
          labelStyle: context.labelLargeTextStyle.copyWith(
            fontWeight: FontWeight.w700,
          ),
          unselectedLabelStyle: context.labelLargeTextStyle.copyWith(
            fontWeight: FontWeight.w500,
          ),
          tabs: [
            Tab(text: tr.diet.tabFoods),
            Tab(text: tr.diet.tabAiPlan),
          ],
        ),
      ),
      body: TabBarView(
        controller: tabController,
        children: [
          DietFoodsTab(
            foods: foods,
            isLoading: isLoadingFoods,
            selectedCategory: selectedCategory,
            onCategorySelected: onCategorySelected,
            onRefresh: onRefresh,
          ),
          DietAiPlanTab(
            aiPlan: aiPlan,
            isGeneratingAi: isGeneratingAiPlan,
            userAllergies: userAllergies,
            onGenerateAiPlan: onGenerateAiPlan,
            onCopyAiPlan: onCopyAiPlan,
            onShareAiPlan: onShareAiPlan,
          ),
        ],
      ),
    );
  }
}
