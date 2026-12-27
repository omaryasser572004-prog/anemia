import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import '../../../../utils/auth_validators.dart';

final class LoginForm extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final FocusNode? emailFocusNode;
  final FocusNode? passwordFocusNode;
  final bool obscurePassword;
  final VoidCallback onToggleObscurePassword;
  final VoidCallback onForgotPasswordPressed;
  final VoidCallback onSubmitted;

  const LoginForm({
    super.key,
    required this.emailController,
    required this.passwordController,
    this.emailFocusNode,
    this.passwordFocusNode,
    required this.obscurePassword,
    required this.onToggleObscurePassword,
    required this.onForgotPasswordPressed,
    required this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AnemiaTextField(
          label: tr.auth.email,
          hintText: tr.auth.emailHint,
          controller: emailController,
          focusNode: emailFocusNode,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.email],
          prefixIcon: const Icon(Icons.email_outlined),
          validator: (val) => AuthValidators.email(context, val),
          onFieldSubmitted: (_) {
            passwordFocusNode?.requestFocus();
          },
        ),
        const Gap(16),
        AnemiaTextField(
          label: tr.auth.password,
          hintText: tr.auth.passwordHint,
          controller: passwordController,
          focusNode: passwordFocusNode,
          obscureText: obscurePassword,
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.password],
          prefixIcon: const Icon(Icons.lock_outline_rounded),
          suffixIcon: IconButton(
            icon: Icon(
              obscurePassword
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              size: 20,
              color: colors.textMuted,
            ),
            onPressed: onToggleObscurePassword,
          ),
          validator: (val) => AuthValidators.password(context, val),
          onFieldSubmitted: (_) => onSubmitted(),
        ),
        const Gap(8),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton(
            onPressed: onForgotPasswordPressed,
            child: Text(
              tr.auth.forgotPassword,
              style: context.labelMediumTextStyle.copyWith(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: colors.primary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
