import 'package:anemia_core/anemia_core.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'forgot_password_event.dart';
import 'forgot_password_state.dart';

final class ForgotPasswordBloc
    extends Bloc<ForgotPasswordEvent, ForgotPasswordState>
    with
        BlocPresentationMixin<
          ForgotPasswordState,
          ForgotPasswordPresentationEvent
        > {
  final AuthenticationRepository _authRepository;

  ForgotPasswordBloc({
    required AuthenticationRepository authenticationRepository,
  }) : _authRepository = authenticationRepository,
       super(const ForgotPasswordState()) {
    on<ForgotPasswordSubmitted>(_onForgotPasswordSubmitted);
  }

  Future<void> _onForgotPasswordSubmitted(
    ForgotPasswordSubmitted event,
    Emitter<ForgotPasswordState> emit,
  ) async {
    emit(state.copyWith(status: ForgotPasswordStatus.loading));
    try {
      await _authRepository.forgotPassword(email: event.email);
      emit(state.copyWith(status: ForgotPasswordStatus.success));
      emitPresentation(const ForgotPasswordSuccessPresentationEvent());
    } catch (e) {
      emit(
        state.copyWith(
          status: ForgotPasswordStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      emitPresentation(ForgotPasswordErrorPresentationEvent(e.toString()));
    }
  }
}
