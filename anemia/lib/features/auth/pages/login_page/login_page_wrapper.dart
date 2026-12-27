import 'package:anemia_ui/anemia_ui.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/blocs/blocs.dart';
import '../../../../core/routing/app_routes.dart';
import 'bloc/login_bloc.dart';
import 'login_page.dart';

final class LoginPageWrapper extends StatefulWidget {
  const LoginPageWrapper({super.key});

  @override
  State<LoginPageWrapper> createState() => _LoginPageWrapperState();
}

final class _LoginPageWrapperState extends State<LoginPageWrapper> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  final _formKey = GlobalKey<FormState>();
  var _autovalidateMode = AutovalidateMode.disabled;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  void _onPresentationEvent(
    BuildContext context,
    LoginPresentationEvent event,
  ) {
    switch (event) {
      case LoginSuccessPresentationEvent(:final user):
        final authCubit = context.read<AppAuthenticationCubit>();
        authCubit.onUserUpdated(user);
        context.go(const MainShellPageRoute().location);
      case LoginErrorPresentationEvent(:final message):
        AnemiaToast.showError(
          message.isNotEmpty ? message : context.tr.auth.loginFailed,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.select<LoginBloc, bool>(
      (bloc) => bloc.state.status == LoginStatus.loading,
    );

    return BlocPresentationListener<LoginBloc, LoginPresentationEvent>(
      listener: _onPresentationEvent,
      child: LoginPage(
        emailController: _emailController,
        passwordController: _passwordController,
        emailFocusNode: _emailFocusNode,
        passwordFocusNode: _passwordFocusNode,
        formKey: _formKey,
        autovalidateMode: _autovalidateMode,
        isLoading: isLoading,
        obscurePassword: _obscurePassword,
        onToggleObscurePassword: () {
          setState(() {
            _obscurePassword = !_obscurePassword;
          });
        },

        onLoginPressed: () {
          setState(() {
            _autovalidateMode = AutovalidateMode.onUserInteraction;
          });
          if (_formKey.currentState?.validate() ?? false) {
            final bloc = context.read<LoginBloc>();
            bloc.add(
              LoginSubmitted(
                email: _emailController.text.trim(),
                password: _passwordController.text,
              ),
            );
          }
        },
        onForgotPasswordPressed: () {
          const ForgotPasswordPageRoute().push<void>(context);
        },
        onSignUpPressed: () {
          const RegisterPageRoute().push<void>(context);
        },
      ),
    );
  }
}
