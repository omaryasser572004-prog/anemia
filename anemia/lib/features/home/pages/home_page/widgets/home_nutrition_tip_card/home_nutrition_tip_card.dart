import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class HomeNutritionTipCard extends StatelessWidget {
  final VoidCallback onExploreDiet;

  const HomeNutritionTipCard({
    super.key,
    required this.onExploreDiet,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    final tips = [
      (
        title: tr.home.nutritionTips.vitaminCTitle,
        body: tr.home.nutritionTips.vitaminCBody,
        icon: '🍊',
      ),
      (
        title: tr.home.nutritionTips.teaCoffeeTitle,
        body: tr.home.nutritionTips.teaCoffeeBody,
        icon: '☕',
      ),
      (
        title: tr.home.nutritionTips.calciumTitle,
        body: tr.home.nutritionTips.calciumBody,
        icon: '🥛',
      ),
      (
        title: tr.home.nutritionTips.hemeIronTitle,
        body: tr.home.nutritionTips.hemeIronBody,
        icon: '🥩',
      ),
      (
        title: tr.home.nutritionTips.castIronTitle,
        body: tr.home.nutritionTips.castIronBody,
        icon: '🍳',
      ),
    ];
    final todayIndex = DateTime.now().day % tips.length;
    final tip = tips[todayIndex];

    return AnemiaCard(
      onTap: onExploreDiet,
      color: colors.backgroundSecondary,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.restaurant_menu_rounded,
                  color: Color(0xFF10B981),
                  size: 20,
                ),
              ),
              const Gap(10),
              Expanded(
                child: Text(
                  tr.home.nutritionTipTitle,
                  style: context.labelMediumTextStyle.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colors.textPrimary,
                    fontSize: 14,
                  ),
                ),
              ),
              Text(
                tip.icon,
                style: const TextStyle(fontSize: 22),
              ),
            ],
          ),
          const Gap(12),
          Text(
            tip.title,
            style: context.labelMediumTextStyle.copyWith(
              fontWeight: FontWeight.w700,
              color: const Color(0xFF10B981),
              fontSize: 13,
            ),
          ),
          const Gap(4),
          Text(
            tip.body,
            style: context.bodySmallTextStyle.copyWith(
              color: colors.textSecondary,
              fontSize: 12,
              height: 1.4,
            ),
          ),
          const Gap(12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                tr.home.exploreDiet,
                style: context.labelSmallTextStyle.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.primary,
                  fontSize: 11.5,
                ),
              ),
              const Gap(4),
              Icon(
                Icons.arrow_forward_rounded,
                size: 14,
                color: colors.primary,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
