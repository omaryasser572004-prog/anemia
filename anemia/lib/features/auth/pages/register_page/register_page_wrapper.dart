import 'package:anemia_ui/anemia_ui.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/blocs/blocs.dart';
import '../../../../core/routing/app_routes.dart';
import 'bloc/register_bloc.dart';
import 'register_page.dart';

final class RegisterPageWrapper extends StatefulWidget {
  const RegisterPageWrapper({super.key});

  @override
  State<RegisterPageWrapper> createState() => _RegisterPageWrapperState();
}

final class _RegisterPageWrapperState extends State<RegisterPageWrapper> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _ageController = TextEditingController();
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();

  final _nameFocusNode = FocusNode();
  final _emailFocusNode = FocusNode();
  final _ageFocusNode = FocusNode();
  final _weightFocusNode = FocusNode();
  final _heightFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  final _confirmPasswordFocusNode = FocusNode();

  String _selectedGender = 'male';
  final _formKey = GlobalKey<FormState>();
  var _autovalidateMode = AutovalidateMode.disabled;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _ageController.dispose();
    _weightController.dispose();
    _heightController.dispose();

    _nameFocusNode.dispose();
    _emailFocusNode.dispose();
    _ageFocusNode.dispose();
    _weightFocusNode.dispose();
    _heightFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();

    super.dispose();
  }

  void _onPresentationEvent(
    BuildContext context,
    RegisterPresentationEvent event,
  ) {
    switch (event) {
      case RegisterSuccessPresentationEvent(:final user):
        final authCubit = context.read<AppAuthenticationCubit>();
        authCubit.onUserUpdated(user);
        AnemiaToast.showSuccess(context.tr.shared.success);
        context.go(const MainShellPageRoute().location);
      case RegisterErrorPresentationEvent(:final message):
        AnemiaToast.showError(
          message.isEmpty ? context.tr.auth.registerFailed : message,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.select<RegisterBloc, bool>(
      (bloc) => bloc.state.status == RegisterStatus.loading,
    );

    return BlocPresentationListener<RegisterBloc, RegisterPresentationEvent>(
      listener: _onPresentationEvent,
      child: RegisterPage(
        nameController: _nameController,
        emailController: _emailController,
        passwordController: _passwordController,
        confirmPasswordController: _confirmPasswordController,
        ageController: _ageController,
        weightController: _weightController,
        heightController: _heightController,
        nameFocusNode: _nameFocusNode,
        emailFocusNode: _emailFocusNode,
        ageFocusNode: _ageFocusNode,
        weightFocusNode: _weightFocusNode,
        heightFocusNode: _heightFocusNode,
        passwordFocusNode: _passwordFocusNode,
        confirmPasswordFocusNode: _confirmPasswordFocusNode,
        selectedGender: _selectedGender,
        onGenderChanged: (gender) {
          setState(() => _selectedGender = gender);
        },
        formKey: _formKey,
        autovalidateMode: _autovalidateMode,
        isLoading: isLoading,
        obscurePassword: _obscurePassword,
        obscureConfirmPassword: _obscureConfirmPassword,
        onToggleObscurePassword: () {
          setState(() {
            _obscurePassword = !_obscurePassword;
          });
        },
        onToggleObscureConfirmPassword: () {
          setState(() {
            _obscureConfirmPassword = !_obscureConfirmPassword;
          });
        },
        onRegisterPressed: () {
          setState(() {
            _autovalidateMode = AutovalidateMode.onUserInteraction;
          });
          if (_formKey.currentState?.validate() ?? false) {
            final age =
                context.parseNormalizedInt(_ageController.text.trim()) ?? 0;
            final weight = context.parseNormalizedDouble(
              _weightController.text.trim(),
            );
            final height = context.parseNormalizedDouble(
              _heightController.text.trim(),
            );
            final bloc = context.read<RegisterBloc>();
            bloc.add(
              RegisterSubmitted(
                name: _nameController.text.trim(),
                email: _emailController.text.trim(),
                password: _passwordController.text,
                age: age,
                gender: _selectedGender,
                weight: weight,
                height: height,
              ),
            );
          }
        },
        onSignInPressed: () => context.pop(),
      ),
    );
  }
}
