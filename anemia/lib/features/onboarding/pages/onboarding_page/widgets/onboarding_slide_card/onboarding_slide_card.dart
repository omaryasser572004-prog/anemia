import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class OnboardingSlideCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const OnboardingSlideCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 140,
          height: 140,
          decoration: BoxDecoration(
            color: colors.primary.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 72, color: colors.primary),
        ),
        const Gap(40),
        Text(
          title,
          textAlign: TextAlign.center,
          style: context.headlineMediumTextStyle.copyWith(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: colors.textPrimary,
          ),
        ),
        const Gap(16),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: context.bodyMediumTextStyle.copyWith(
            fontSize: 15,
            color: colors.textSecondary,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
