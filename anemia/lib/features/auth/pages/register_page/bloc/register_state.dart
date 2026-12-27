part of 'register_bloc.dart';

sealed class RegisterPresentationEvent extends Equatable {
  const RegisterPresentationEvent();

  @override
  List<Object?> get props => [];
}

final class RegisterSuccessPresentationEvent extends RegisterPresentationEvent {
  final UserEntity user;

  const RegisterSuccessPresentationEvent(this.user);

  @override
  List<Object?> get props => [user];
}

final class RegisterErrorPresentationEvent extends RegisterPresentationEvent {
  final String message;

  const RegisterErrorPresentationEvent(this.message);

  @override
  List<Object?> get props => [message];
}

enum RegisterStatus { initial, loading, success, failure }

final class RegisterState extends Equatable {
  final RegisterStatus status;
  final String? errorMessage;

  const RegisterState({
    this.status = RegisterStatus.initial,
    this.errorMessage,
  });

  RegisterState copyWith({RegisterStatus? status, String? errorMessage}) {
    return RegisterState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage];
}
