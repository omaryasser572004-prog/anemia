part of '../../../../core/routing/app_routes.dart';

@TypedGoRoute<EditProfilePageRoute>(path: '/profile/edit', name: 'EditProfile')
final class EditProfilePageRoute extends GoRouteData
    with $EditProfilePageRoute {
  const EditProfilePageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const EditProfilePageWrapper();
  }
}
