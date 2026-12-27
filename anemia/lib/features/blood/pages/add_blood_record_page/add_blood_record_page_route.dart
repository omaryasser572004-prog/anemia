part of '../../../../core/routing/app_routes.dart';

@TypedGoRoute<AddBloodRecordPageRoute>(
  path: '/blood/add',
  name: 'AddBloodRecord',
)
final class AddBloodRecordPageRoute extends GoRouteData
    with $AddBloodRecordPageRoute {
  const AddBloodRecordPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => AddBloodRecordBloc(
        bloodRepository: context.read<BloodRepository>(),
        challengeRepository: context.read<ChallengeRepository>(),
        mlKitService: context.read<MLKitService>(),
      ),
      child: const AddBloodRecordPageWrapper(),
    );
  }
}
