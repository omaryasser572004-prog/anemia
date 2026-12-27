import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import 'widgets/widgets.dart';

final class RegisterPage extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final TextEditingController ageController;
  final TextEditingController weightController;
  final TextEditingController heightController;
  final FocusNode? nameFocusNode;
  final FocusNode? emailFocusNode;
  final FocusNode? ageFocusNode;
  final FocusNode? weightFocusNode;
  final FocusNode? heightFocusNode;
  final FocusNode? passwordFocusNode;
  final FocusNode? confirmPasswordFocusNode;
  final String selectedGender;
  final ValueChanged<String> onGenderChanged;
  final GlobalKey<FormState> formKey;
  final AutovalidateMode autovalidateMode;
  final bool isLoading;
  final bool obscurePassword;
  final bool obscureConfirmPassword;
  final VoidCallback onToggleObscurePassword;
  final VoidCallback onToggleObscureConfirmPassword;
  final VoidCallback onRegisterPressed;
  final VoidCallback onSignInPressed;

  const RegisterPage({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.ageController,
    required this.weightController,
    required this.heightController,
    this.nameFocusNode,
    this.emailFocusNode,
    this.ageFocusNode,
    this.weightFocusNode,
    this.heightFocusNode,
    this.passwordFocusNode,
    this.confirmPasswordFocusNode,
    required this.selectedGender,
    required this.onGenderChanged,
    required this.formKey,
    this.autovalidateMode = AutovalidateMode.disabled,
    required this.isLoading,
    required this.obscurePassword,
    required this.obscureConfirmPassword,
    required this.onToggleObscurePassword,
    required this.onToggleObscureConfirmPassword,
    required this.onRegisterPressed,
    required this.onSignInPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return Scaffold(
      backgroundColor: colors.backgroundPrimary,
      appBar: AnemiaAppBar(title: tr.auth.signUpTitle),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Form(
            key: formKey,
            autovalidateMode: autovalidateMode,
            child: AutofillGroup(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    tr.auth.signUpSubtitle,
                    textAlign: TextAlign.center,
                    style: context.bodyMediumTextStyle.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                  const Gap(24),
                  RegisterForm(
                    nameController: nameController,
                    emailController: emailController,
                    passwordController: passwordController,
                    confirmPasswordController: confirmPasswordController,
                    ageController: ageController,
                    weightController: weightController,
                    heightController: heightController,
                    nameFocusNode: nameFocusNode,
                    emailFocusNode: emailFocusNode,
                    ageFocusNode: ageFocusNode,
                    weightFocusNode: weightFocusNode,
                    heightFocusNode: heightFocusNode,
                    passwordFocusNode: passwordFocusNode,
                    confirmPasswordFocusNode: confirmPasswordFocusNode,
                    selectedGender: selectedGender,
                    onGenderChanged: onGenderChanged,
                    obscurePassword: obscurePassword,
                    obscureConfirmPassword: obscureConfirmPassword,
                    onToggleObscurePassword: onToggleObscurePassword,
                    onToggleObscureConfirmPassword:
                        onToggleObscureConfirmPassword,
                    onSubmitted: onRegisterPressed,
                  ),
                  const Gap(28),
                  RegisterFooter(
                    isLoading: isLoading,
                    onRegisterPressed: onRegisterPressed,
                    onSignInPressed: onSignInPressed,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
