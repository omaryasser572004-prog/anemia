part of '../../../../core/routing/app_routes.dart';

@TypedGoRoute<DietPageRoute>(path: '/diet', name: 'Diet')
final class DietPageRoute extends GoRouteData with $DietPageRoute {
  const DietPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final authState = context.read<AppAuthenticationCubit>().state;
    final userId = authState is AppAuthenticated ? authState.user.id : '';

    return BlocProvider(
      create: (context) => DietBloc(
        dietRepository: context.read<DietRepository>(),
        bloodRepository: context.read<BloodRepository>(),
        cacheRepository: context.read<CacheRepository>(),
      )..add(DietFoodsRequested(userId: userId)),
      child: const DietPageWrapper(),
    );
  }
}
