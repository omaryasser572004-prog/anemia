part of '../../../../core/routing/app_routes.dart';

@TypedGoRoute<ForgotPasswordPageRoute>(
  path: '/forgot-password',
  name: 'ForgotPassword',
)
final class ForgotPasswordPageRoute extends GoRouteData
    with $ForgotPasswordPageRoute {
  const ForgotPasswordPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => ForgotPasswordBloc(
        authenticationRepository: context.read<AuthenticationRepository>(),
      ),
      child: const ForgotPasswordPageWrapper(),
    );
  }
}
