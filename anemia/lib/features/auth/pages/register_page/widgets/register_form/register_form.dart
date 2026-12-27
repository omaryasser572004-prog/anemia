import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import '../../../../utils/auth_validators.dart';
import '../register_age_gender_row/register_age_gender_row.dart';
import '../register_body_metrics_row/register_body_metrics_row.dart';

final class RegisterForm extends StatelessWidget {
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
  final bool obscurePassword;
  final bool obscureConfirmPassword;
  final VoidCallback onToggleObscurePassword;
  final VoidCallback onToggleObscureConfirmPassword;
  final VoidCallback onSubmitted;

  const RegisterForm({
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
    required this.obscurePassword,
    required this.obscureConfirmPassword,
    required this.onToggleObscurePassword,
    required this.onToggleObscureConfirmPassword,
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
          label: tr.auth.name,
          hintText: tr.auth.nameHint,
          controller: nameController,
          focusNode: nameFocusNode,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.name],
          prefixIcon: const Icon(Icons.person_outline_rounded),
          validator: (val) => AuthValidators.name(context, val),
          onFieldSubmitted: (_) {
            emailFocusNode?.requestFocus();
          },
        ),
        const Gap(16),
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
            ageFocusNode?.requestFocus();
          },
        ),
        const Gap(16),
        RegisterAgeGenderRow(
          ageController: ageController,
          ageFocusNode: ageFocusNode,
          nextFocusNode: weightFocusNode,
          selectedGender: selectedGender,
          onGenderChanged: onGenderChanged,
        ),
        const Gap(16),
        RegisterBodyMetricsRow(
          weightController: weightController,
          heightController: heightController,
          weightFocusNode: weightFocusNode,
          heightFocusNode: heightFocusNode,
          nextFocusNode: passwordFocusNode,
        ),
        const Gap(16),
        AnemiaTextField(
          label: tr.auth.password,
          hintText: tr.auth.passwordHint,
          controller: passwordController,
          focusNode: passwordFocusNode,
          obscureText: obscurePassword,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.newPassword],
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
          onFieldSubmitted: (_) {
            confirmPasswordFocusNode?.requestFocus();
          },
        ),
        const Gap(16),
        AnemiaTextField(
          label: tr.auth.confirmPassword,
          hintText: tr.auth.passwordHint,
          controller: confirmPasswordController,
          focusNode: confirmPasswordFocusNode,
          obscureText: obscureConfirmPassword,
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.newPassword],
          prefixIcon: const Icon(Icons.lock_outline_rounded),
          suffixIcon: IconButton(
            icon: Icon(
              obscureConfirmPassword
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              size: 20,
              color: colors.textMuted,
            ),
            onPressed: onToggleObscureConfirmPassword,
          ),
          validator: (val) => AuthValidators.confirmPassword(
            context,
            val,
            passwordController.text,
          ),
          onFieldSubmitted: (_) => onSubmitted(),
        ),
      ],
    );
  }
}
