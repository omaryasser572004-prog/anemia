import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import 'widgets/widgets.dart';

final class LoginPage extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final FocusNode? emailFocusNode;
  final FocusNode? passwordFocusNode;
  final GlobalKey<FormState> formKey;
  final AutovalidateMode autovalidateMode;
  final bool isLoading;
  final bool obscurePassword;
  final VoidCallback onToggleObscurePassword;
  final VoidCallback onLoginPressed;
  final VoidCallback onForgotPasswordPressed;
  final VoidCallback onSignUpPressed;

  const LoginPage({
    super.key,
    required this.emailController,
    required this.passwordController,
    this.emailFocusNode,
    this.passwordFocusNode,
    required this.formKey,
    this.autovalidateMode = AutovalidateMode.disabled,
    required this.isLoading,
    required this.obscurePassword,
    required this.onToggleObscurePassword,
    required this.onLoginPressed,
    required this.onForgotPasswordPressed,
    required this.onSignUpPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.backgroundPrimary,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Form(
              key: formKey,
              autovalidateMode: autovalidateMode,
              child: AutofillGroup(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const LoginHeader(),
                    const Gap(32),
                    LoginForm(
                      emailController: emailController,
                      passwordController: passwordController,
                      emailFocusNode: emailFocusNode,
                      passwordFocusNode: passwordFocusNode,
                      obscurePassword: obscurePassword,
                      onToggleObscurePassword: onToggleObscurePassword,
                      onForgotPasswordPressed: onForgotPasswordPressed,
                      onSubmitted: onLoginPressed,
                    ),
                    const Gap(20),
                    LoginFooter(
                      isLoading: isLoading,
                      onLoginPressed: onLoginPressed,
                      onSignUpPressed: onSignUpPressed,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
