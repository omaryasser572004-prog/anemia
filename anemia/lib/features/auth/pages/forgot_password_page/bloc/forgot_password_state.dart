import 'package:equatable/equatable.dart';

enum ForgotPasswordStatus { initial, loading, success, failure }

final class ForgotPasswordState extends Equatable {
  final ForgotPasswordStatus status;
  final String? errorMessage;

  const ForgotPasswordState({
    this.status = ForgotPasswordStatus.initial,
    this.errorMessage,
  });

  ForgotPasswordState copyWith({
    ForgotPasswordStatus? status,
    String? errorMessage,
  }) {
    return ForgotPasswordState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage];
}

sealed class ForgotPasswordPresentationEvent extends Equatable {
  const ForgotPasswordPresentationEvent();

  @override
  List<Object?> get props => [];
}

final class ForgotPasswordSuccessPresentationEvent
    extends ForgotPasswordPresentationEvent {
  const ForgotPasswordSuccessPresentationEvent();
}

final class ForgotPasswordErrorPresentationEvent
    extends ForgotPasswordPresentationEvent {
  final String message;

  const ForgotPasswordErrorPresentationEvent(this.message);

  @override
  List<Object?> get props => [message];
}
