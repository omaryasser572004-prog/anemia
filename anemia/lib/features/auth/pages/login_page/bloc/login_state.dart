part of 'login_bloc.dart';

sealed class LoginPresentationEvent extends Equatable {
  const LoginPresentationEvent();

  @override
  List<Object?> get props => [];
}

final class LoginSuccessPresentationEvent extends LoginPresentationEvent {
  final UserEntity user;

  const LoginSuccessPresentationEvent(this.user);

  @override
  List<Object?> get props => [user];
}

final class LoginErrorPresentationEvent extends LoginPresentationEvent {
  final String message;

  const LoginErrorPresentationEvent(this.message);

  @override
  List<Object?> get props => [message];
}

enum LoginStatus { initial, loading, success, failure }

final class LoginState extends Equatable {
  final LoginStatus status;
  final String? errorMessage;

  const LoginState({this.status = LoginStatus.initial, this.errorMessage});

  LoginState copyWith({LoginStatus? status, String? errorMessage}) {
    return LoginState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage];
}
