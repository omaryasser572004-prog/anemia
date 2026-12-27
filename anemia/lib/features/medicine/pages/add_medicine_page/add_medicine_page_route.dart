part of '../../../../core/routing/app_routes.dart';

@TypedGoRoute<AddMedicinePageRoute>(path: '/medicine/add', name: 'AddMedicine')
final class AddMedicinePageRoute extends GoRouteData
    with $AddMedicinePageRoute {
  const AddMedicinePageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider<AddMedicineBloc>(
      create: (context) => AddMedicineBloc(
        medicineRepository: context.read<MedicineRepository>(),
        notificationService: context.read<LocalNotificationService>(),
      ),
      child: const AddMedicinePageWrapper(),
    );
  }
}
