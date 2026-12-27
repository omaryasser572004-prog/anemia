part of '../../../../core/routing/app_routes.dart';

@TypedGoRoute<LoginPageRoute>(path: '/login', name: 'Login')
final class LoginPageRoute extends GoRouteData with $LoginPageRoute {
  const LoginPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => LoginBloc(
        authenticationRepository: context.read<AuthenticationRepository>(),
      ),
      child: const LoginPageWrapper(),
    );
  }
}
