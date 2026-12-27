import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import 'widgets/widgets.dart';

final class ForgotPasswordPage extends StatelessWidget {
  final TextEditingController emailController;
  final GlobalKey<FormState> formKey;
  final VoidCallback onResetPassword;
  final bool isLoading;

  const ForgotPasswordPage({
    super.key,
    required this.emailController,
    required this.formKey,
    required this.onResetPassword,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return Scaffold(
      backgroundColor: colors.backgroundPrimary,
      appBar: AnemiaAppBar(title: tr.auth.forgotPasswordTitle),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const ForgotPasswordHeader(),
              const Gap(32),
              ForgotPasswordForm(
                emailController: emailController,
                formKey: formKey,
                onResetPassword: onResetPassword,
                isLoading: isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
