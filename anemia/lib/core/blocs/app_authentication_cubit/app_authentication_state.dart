part of 'app_authentication_cubit.dart';

sealed class AppAuthenticationState extends Equatable {
  const AppAuthenticationState();

  @override
  List<Object?> get props => [];
}

final class AppAuthenticationInitial extends AppAuthenticationState {
  const AppAuthenticationInitial();
}

final class AppAuthenticationLoading extends AppAuthenticationState {
  const AppAuthenticationLoading();
}

final class AppAuthenticated extends AppAuthenticationState {
  final UserEntity user;

  const AppAuthenticated({required this.user});

  @override
  List<Object?> get props => [user];
}

final class AppUnauthenticated extends AppAuthenticationState {
  const AppUnauthenticated();
}
