part of '../../../../core/routing/app_routes.dart';

@TypedGoRoute<ChallengesPageRoute>(path: '/challenges', name: 'Challenges')
final class ChallengesPageRoute extends GoRouteData with $ChallengesPageRoute {
  const ChallengesPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final authState = context.read<AppAuthenticationCubit>().state;
    final userId = authState is AppAuthenticated ? authState.user.id : '';
    return BlocProvider(
      create: (context) => ChallengesBloc(
        challengeRepository: context.read<ChallengeRepository>(),
      )..add(ChallengesRequested(userId: userId)),
      child: const ChallengesPageWrapper(),
    );
  }
}
