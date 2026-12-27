import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class ForgotPasswordHeader extends StatelessWidget {
  const ForgotPasswordHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return Column(
      children: [
        Center(
          child: Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.lock_reset_rounded,
              size: 40,
              color: colors.primary,
            ),
          ),
        ),
        const Gap(24),
        Text(
          tr.auth.forgotPasswordSubtitle,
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
