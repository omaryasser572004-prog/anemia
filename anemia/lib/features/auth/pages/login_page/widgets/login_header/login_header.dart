import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return Column(
      children: [
        Center(
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.bloodtype_rounded,
              size: 44,
              color: colors.primary,
            ),
          ),
        ),
        const Gap(24),
        Text(
          tr.auth.loginTitle,
          textAlign: TextAlign.center,
          style: context.headlineMediumTextStyle.copyWith(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            color: colors.textPrimary,
          ),
        ),
        const Gap(8),
        Text(
          tr.auth.loginSubtitle,
          textAlign: TextAlign.center,
          style: context.bodyMediumTextStyle.copyWith(
            color: colors.textSecondary,
          ),
        ),
      ],
    );
  }
}
