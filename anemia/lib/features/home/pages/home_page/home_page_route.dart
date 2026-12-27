part of '../../../../core/routing/app_routes.dart';

@TypedGoRoute<HomePageRoute>(path: '/home', name: 'Home')
final class HomePageRoute extends GoRouteData with $HomePageRoute {
  const HomePageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final authState = context.read<AppAuthenticationCubit>().state;
    final userId = authState is AppAuthenticated ? authState.user.id : '';
    return BlocProvider(
      create: (context) => HomeBloc(
        bloodRepository: context.read<BloodRepository>(),
        medicineRepository: context.read<MedicineRepository>(),
        symptomRepository: context.read<SymptomRepository>(),
        cacheRepository: context.read<CacheRepository>(),
      )..add(HomeDataRequested(userId: userId)),
      child: const HomePageWrapper(),
    );
  }
}
