part of '../../../../core/routing/app_routes.dart';

@TypedGoRoute<ScanPageRoute>(path: '/scan', name: 'Scan')
final class ScanPageRoute extends GoRouteData with $ScanPageRoute {
  const ScanPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) =>
          ScanBloc(cacheRepository: context.read<CacheRepository>()),
      child: const ScanPageWrapper(),
    );
  }
}
