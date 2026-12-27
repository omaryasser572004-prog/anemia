part of '../../../../core/routing/app_routes.dart';

@TypedGoRoute<MedicineListPageRoute>(path: '/medicine', name: 'Medicine')
final class MedicineListPageRoute extends GoRouteData
    with $MedicineListPageRoute {
  const MedicineListPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final authState = context.read<AppAuthenticationCubit>().state;
    final userId = authState is AppAuthenticated ? authState.user.id : '';
    if (userId.isNotEmpty) {
      context.read<AppMedicinesCubit>().loadMedicines(
        userId: userId,
        silent: true,
      );
    }
    return const MedicineListPageWrapper();
  }
}
