import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class HomeAllergyAlertBanner extends StatelessWidget {
  final UserEntity? user;
  final VoidCallback? onTap;

  const HomeAllergyAlertBanner({
    super.key,
    required this.user,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;
    final allergies = user?.foodAllergies ?? const [];

    if (allergies.isEmpty) {
      return const SizedBox.shrink();
    }

    final hasFavism = allergies.contains(FoodAllergy.favism.key);
    final hasGluten = allergies.contains(FoodAllergy.gluten.key);

    final bannerColor = hasFavism
        ? colors.error
        : (hasGluten ? colors.warning : colors.primary);

    String message;
    if (hasFavism) {
      message = tr.home.favismAlertNotice;
    } else if (hasGluten) {
      message = tr.home.celiacAlertNotice;
    } else {
      final allergyNames = allergies
          .map((k) => FoodAllergy.fromKey(k)?.displayNameAr ?? k)
          .join(tr.shared.commaSeparator);
      message = allergyNames;
    }

    return AnemiaCard(
      onTap: onTap,
      color: bannerColor.withValues(alpha: 0.07),
      borderColor: bannerColor.withValues(alpha: 0.3),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: bannerColor.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(
              hasFavism
                  ? Icons.warning_rounded
                  : Icons.health_and_safety_outlined,
              color: bannerColor,
              size: 20,
            ),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      tr.home.allergyAlertTitle,
                      style: context.labelMediumTextStyle.copyWith(
                        fontWeight: FontWeight.w700,
                        color: bannerColor,
                        fontSize: 13,
                      ),
                    ),
                    const Gap(6),
                    if (hasFavism)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 1.5,
                        ),
                        decoration: BoxDecoration(
                          color: colors.error,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          tr.home.statusCritical,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                  ],
                ),
                const Gap(4),
                Text(
                  message,
                  style: context.bodySmallTextStyle.copyWith(
                    color: colors.textSecondary,
                    fontSize: 11.5,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          if (onTap != null) ...[
            const Gap(6),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 13,
              color: bannerColor.withValues(alpha: 0.7),
            ),
          ],
        ],
      ),
    );
  }
}
