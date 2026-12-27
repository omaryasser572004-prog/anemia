part of '../../../../core/routing/app_routes.dart';

@TypedGoRoute<ProfilePageRoute>(path: '/profile', name: 'Profile')
final class ProfilePageRoute extends GoRouteData with $ProfilePageRoute {
  const ProfilePageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const ProfilePageWrapper();
  }
}
