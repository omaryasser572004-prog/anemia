import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class RegisterFooter extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onRegisterPressed;
  final VoidCallback onSignInPressed;

  const RegisterFooter({
    super.key,
    required this.isLoading,
    required this.onRegisterPressed,
    required this.onSignInPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return Column(
      children: [
        AnemiaPrimaryButton(
          label: tr.auth.signUp,
          isLoading: isLoading,
          onPressed: onRegisterPressed,
        ),
        const Gap(24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              tr.auth.alreadyHaveAccount,
              style: context.bodyMediumTextStyle.copyWith(
                color: colors.textSecondary,
              ),
            ),
            TextButton(
              onPressed: onSignInPressed,
              child: Text(
                tr.auth.login,
                style: context.labelLargeTextStyle.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.primary,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
