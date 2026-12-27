part of '../../../../core/routing/app_routes.dart';

@TypedGoRoute<OnboardingPageRoute>(path: '/onboarding', name: 'Onboarding')
final class OnboardingPageRoute extends GoRouteData with $OnboardingPageRoute {
  const OnboardingPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) =>
          OnboardingBloc(cacheRepository: context.read<CacheRepository>()),
      child: const OnboardingPageWrapper(),
    );
  }
}
