part of '../../../../core/routing/app_routes.dart';

@TypedGoRoute<OpticalScanPageRoute>(path: '/scan/optical', name: 'OpticalScan')
final class OpticalScanPageRoute extends GoRouteData
    with $OpticalScanPageRoute {
  final String target;
  const OpticalScanPageRoute({this.target = 'eye'});

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final initialTarget = target == 'finger'
        ? OpticalScreeningTarget.fingernail
        : target == 'face'
        ? OpticalScreeningTarget.face
        : OpticalScreeningTarget.eyeConjunctiva;

    return BlocProvider(
      create: (context) => OpticalScanBloc(
        opticalScreeningService: context.read<OpticalScreeningService>(),
        cacheRepository: context.read<CacheRepository>(),
        initialTarget: initialTarget,
      ),
      child: const OpticalScanPageWrapper(),
    );
  }
}
