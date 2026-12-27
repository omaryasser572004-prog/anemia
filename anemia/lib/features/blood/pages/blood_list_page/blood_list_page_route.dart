part of '../../../../core/routing/app_routes.dart';

@TypedGoRoute<BloodListPageRoute>(path: '/blood', name: 'Blood')
final class BloodListPageRoute extends GoRouteData with $BloodListPageRoute {
  const BloodListPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final authState = context.read<AppAuthenticationCubit>().state;
    final userId = authState is AppAuthenticated ? authState.user.id : '';
    return BlocProvider(
      create: (context) => BloodBloc(
        bloodRepository: context.read<BloodRepository>(),
        reportService: context.read<ReportService>(),
      )..add(BloodRecordsRequested(userId: userId)),
      child: const BloodListPageWrapper(),
    );
  }
}
