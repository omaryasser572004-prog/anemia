part of '../../../../core/routing/app_routes.dart';

@TypedGoRoute<RegisterPageRoute>(path: '/register', name: 'Register')
final class RegisterPageRoute extends GoRouteData with $RegisterPageRoute {
  const RegisterPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => RegisterBloc(
        authenticationRepository: context.read<AuthenticationRepository>(),
      ),
      child: const RegisterPageWrapper(),
    );
  }
}
