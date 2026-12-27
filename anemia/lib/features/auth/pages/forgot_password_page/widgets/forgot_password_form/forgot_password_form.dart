import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import '../../../../utils/auth_validators.dart';

final class ForgotPasswordForm extends StatelessWidget {
  final TextEditingController emailController;
  final GlobalKey<FormState> formKey;
  final VoidCallback onResetPassword;
  final bool isLoading;

  const ForgotPasswordForm({
    super.key,
    required this.emailController,
    required this.formKey,
    required this.onResetPassword,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AnemiaTextField(
            label: tr.auth.email,
            hintText: tr.auth.emailHint,
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.email],
            prefixIcon: const Icon(Icons.email_outlined),
            validator: (val) => AuthValidators.email(context, val),
            onFieldSubmitted: (_) => onResetPassword(),
          ),
          const Gap(28),
          AnemiaPrimaryButton(
            label: tr.auth.sendResetLink,
            isLoading: isLoading,
            onPressed: onResetPassword,
          ),
        ],
      ),
    );
  }
}
