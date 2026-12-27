import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class LoginFooter extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onLoginPressed;
  final VoidCallback onSignUpPressed;

  const LoginFooter({
    super.key,
    required this.isLoading,
    required this.onLoginPressed,
    required this.onSignUpPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return Column(
      children: [
        AnemiaPrimaryButton(
          label: tr.auth.login,
          isLoading: isLoading,
          onPressed: onLoginPressed,
        ),
        const Gap(28),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              tr.auth.dontHaveAccount,
              style: context.bodyMediumTextStyle.copyWith(
                color: colors.textSecondary,
              ),
            ),
            TextButton(
              onPressed: onSignUpPressed,
              child: Text(
                tr.auth.signUp,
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
