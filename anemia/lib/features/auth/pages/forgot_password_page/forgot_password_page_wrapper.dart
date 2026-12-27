import 'package:anemia_ui/anemia_ui.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'bloc/forgot_password_bloc.dart';
import 'bloc/forgot_password_event.dart';
import 'bloc/forgot_password_state.dart';
import 'forgot_password_page.dart';

final class ForgotPasswordPageWrapper extends StatefulWidget {
  const ForgotPasswordPageWrapper({super.key});

  @override
  State<ForgotPasswordPageWrapper> createState() =>
      _ForgotPasswordPageWrapperState();
}

final class _ForgotPasswordPageWrapperState
    extends State<ForgotPasswordPageWrapper> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _onResetPassword() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final bloc = context.read<ForgotPasswordBloc>();
    bloc.add(ForgotPasswordSubmitted(email: _emailController.text.trim()));
  }

  void _onPresentationEvent(
    BuildContext context,
    ForgotPasswordPresentationEvent event,
  ) {
    switch (event) {
      case ForgotPasswordSuccessPresentationEvent():
        AnemiaToast.showSuccess(context.tr.auth.resetLinkSent);
        context.pop();
      case ForgotPasswordErrorPresentationEvent(:final message):
        AnemiaToast.showError(message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.select<ForgotPasswordBloc, bool>(
      (bloc) => bloc.state.status == ForgotPasswordStatus.loading,
    );

    return BlocPresentationListener<
      ForgotPasswordBloc,
      ForgotPasswordPresentationEvent
    >(
      listener: _onPresentationEvent,
      child: ForgotPasswordPage(
        emailController: _emailController,
        formKey: _formKey,
        onResetPassword: _onResetPassword,
        isLoading: isLoading,
      ),
    );
  }
}
