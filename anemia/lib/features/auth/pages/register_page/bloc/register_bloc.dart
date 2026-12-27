import 'package:anemia_core/anemia_core.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'register_event.dart';
part 'register_state.dart';

final class RegisterBloc extends Bloc<RegisterEvent, RegisterState>
    with BlocPresentationMixin<RegisterState, RegisterPresentationEvent> {
  final AuthenticationRepository _authRepository;

  RegisterBloc({required AuthenticationRepository authenticationRepository})
    : _authRepository = authenticationRepository,
      super(const RegisterState()) {
    on<RegisterSubmitted>(_onRegisterSubmitted);
  }

  Future<void> _onRegisterSubmitted(
    RegisterSubmitted event,
    Emitter<RegisterState> emit,
  ) async {
    emit(state.copyWith(status: RegisterStatus.loading));
    try {
      final user = await _authRepository.signUp(
        name: event.name,
        email: event.email,
        password: event.password,
        age: event.age,
        gender: event.gender,
        weight: event.weight,
        height: event.height,
        foodAllergies: event.foodAllergies,
      );
      emit(state.copyWith(status: RegisterStatus.success));
      emitPresentation(RegisterSuccessPresentationEvent(user));
    } on AuthenticationRepositoryException catch (e) {
      emit(
        state.copyWith(status: RegisterStatus.failure, errorMessage: e.message),
      );
      emitPresentation(RegisterErrorPresentationEvent(e.message ?? ''));
    } catch (e) {
      emit(
        state.copyWith(
          status: RegisterStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      emitPresentation(RegisterErrorPresentationEvent(e.toString()));
    }
  }
}
