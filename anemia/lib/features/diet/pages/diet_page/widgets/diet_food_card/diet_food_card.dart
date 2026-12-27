import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class DietFoodCard extends StatelessWidget {
  final DietItemEntity food;

  const DietFoodCard({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return AnemiaCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(food.icon, style: const TextStyle(fontSize: 24)),
            ),
          ),
          const Gap(14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      food.name,
                      style: context.labelLargeTextStyle.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: colors.textPrimary,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: colors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Directionality(
                        textDirection: TextDirection.ltr,
                        child: Text(
                          food.ironContent,
                          style: context.labelSmallTextStyle.copyWith(
                            fontWeight: FontWeight.w700,
                            color: colors.primary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const Gap(4),
                Text(
                  food.category,
                  style: context.labelMediumTextStyle.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.textMuted,
                  ),
                ),
                if (food.benefits case final benefits?
                    when benefits.isNotEmpty) ...[
                  const Gap(6),
                  Text(
                    benefits,
                    style: context.bodySmallTextStyle.copyWith(
                      color: colors.textSecondary,
                      height: 1.4,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
