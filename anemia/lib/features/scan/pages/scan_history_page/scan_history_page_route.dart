part of '../../../../core/routing/app_routes.dart';

@TypedGoRoute<ScanHistoryPageRoute>(path: '/scan/history', name: 'ScanHistory')
final class ScanHistoryPageRoute extends GoRouteData
    with $ScanHistoryPageRoute {
  const ScanHistoryPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final authState = context.read<AppAuthenticationCubit>().state;
    final userId = authState is AppAuthenticated ? authState.user.id : '';

    return BlocProvider(
      create: (context) => ScanHistoryBloc(
        cacheRepository: context.read<CacheRepository>(),
        bloodRepository: context.read<BloodRepository>(),
        medicineRepository: context.read<MedicineRepository>(),
      )..add(ScanHistoryStarted(userId: userId)),
      child: const ScanHistoryPageWrapper(),
    );
  }
}
