import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class ProfileAllergiesCard extends StatelessWidget {
  final List<String> allergies;
  final VoidCallback onEdit;

  const ProfileAllergiesCard({
    super.key,
    required this.allergies,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return AnemiaCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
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
                child: Text(
                  tr.profile.foodAllergies,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.headlineSmallTextStyle.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: colors.textPrimary,
                  ),
                ),
              ),
              const Gap(8),
              TextButton.icon(
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: onEdit,
                icon: Icon(
                  Icons.edit_outlined,
                  size: 15,
                  color: colors.primary,
                ),
                label: Text(
                  tr.shared.edit,
                  style: context.labelMediumTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: colors.primary,
                  ),
                ),
              ),
            ],
          ),
          const Gap(14),
          if (allergies.isEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: colors.backgroundSecondary,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: colors.borderDefault),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    color: colors.textSecondary,
                    size: 18,
                  ),
                  const Gap(10),
                  Expanded(
                    child: Text(
                      tr.profile.addAllergiesPrompt,
                      style: context.bodyMediumTextStyle.copyWith(
                        fontSize: 12.5,
                        color: colors.textSecondary,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            )
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: allergies.map((key) {
                final allergy = FoodAllergy.fromKey(key);
                final displayName = allergy != null
                    ? allergy.localizedName(tr)
                    : key;
                final emoji = allergy?.iconEmoji ?? '⚠️';

                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEF4444).withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: const Color(0xFFEF4444).withValues(alpha: 0.25),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(emoji, style: const TextStyle(fontSize: 14)),
                      const Gap(6),
                      Text(
                        displayName,
                        style: context.bodyMediumTextStyle.copyWith(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: colors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }
}
