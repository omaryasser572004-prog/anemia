part of '../../../../core/routing/app_routes.dart';

@TypedGoRoute<MainShellPageRoute>(path: '/', name: 'Main')
final class MainShellPageRoute extends GoRouteData with $MainShellPageRoute {
  const MainShellPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const MainShellPageWrapper();
  }
}
