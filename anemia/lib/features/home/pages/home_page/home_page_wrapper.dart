import 'package:anemia_ui/anemia_ui.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/blocs/blocs.dart';
import '../../../../core/routing/app_routes.dart';
import '../../bloc/home_bloc.dart';
import 'home_page.dart';

final class HomePageWrapper extends StatelessWidget {
  const HomePageWrapper({super.key});

  void _onPresentationEvent(BuildContext context, HomePresentationEvent event) {
    switch (event) {
      case HomeSymptomLoggedPresentationEvent(:final label):
        AnemiaToast.showSuccess('${context.tr.home.symptomLogged} ($label)');
      case HomeErrorPresentationEvent(:final message):
        AnemiaToast.showError(message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.select<HomeBloc, bool>(
      (bloc) =>
          bloc.state.status == HomeStatus.loading &&
          bloc.state.latestBloodRecord == null,
    );
    final hasError = context.select<HomeBloc, bool>(
      (bloc) =>
          bloc.state.status == HomeStatus.failure &&
          bloc.state.latestBloodRecord == null,
    );
    final errorMessage = context.select<HomeBloc, String?>(
      (bloc) => bloc.state.errorMessage,
    );
    final latestBloodRecord = context.select<HomeBloc, BloodRecordEntity?>(
      (bloc) => bloc.state.latestBloodRecord,
    );
    final recentBloodRecords = context
        .select<HomeBloc, List<BloodRecordEntity>>(
          (bloc) => bloc.state.recentBloodRecords,
        );
    final completedStagesCount = context.select<HomeBloc, int>(
      (bloc) => bloc.state.completedStagesCount,
    );
    final todaySymptom = context.select<HomeBloc, SymptomRecordEntity?>(
      (bloc) => bloc.state.todaySymptom,
    );
    final dailyChallenge = context.select<HomeBloc, ChallengeEntity?>(
      (bloc) => bloc.state.dailyChallenge,
    );
    final homeMedicines = context.select<HomeBloc, List<MedicineEntity>>(
      (bloc) => bloc.state.todayMedicines,
    );

    final currentUser = context.select<AppAuthenticationCubit, UserEntity?>((
      cubit,
    ) {
      final authState = cubit.state;
      return authState is AppAuthenticated ? authState.user : null;
    });
    final userId = currentUser?.id ?? '';

    final appTodayMedicines = context
        .select<AppMedicinesCubit, List<MedicineEntity>>(
          (cubit) => cubit.state.todayMedicines,
        );
    final effectiveMedicines = appTodayMedicines.isNotEmpty
        ? appTodayMedicines
        : homeMedicines;

    return BlocPresentationListener<HomeBloc, HomePresentationEvent>(
      listener: _onPresentationEvent,
      child: HomePage(
        isLoading: isLoading,
        hasError: hasError,
        errorMessage: errorMessage,
        latestBloodRecord: latestBloodRecord,
        recentBloodRecords: recentBloodRecords,
        completedStagesCount: completedStagesCount,
        todaySymptom: todaySymptom,
        dailyChallenge: dailyChallenge,
        todayMedicines: effectiveMedicines,
        currentUser: currentUser,
        onRefresh: () {
          if (userId.isNotEmpty) {
            context.read<HomeBloc>().add(HomeDataRequested(userId: userId));
            context.read<AppMedicinesCubit>().loadMedicines(
              userId: userId,
              silent: true,
            );
          }
        },
        onSymptomSelected: (emoji, label) {
          if (userId.isNotEmpty) {
            final bloc = context.read<HomeBloc>();
            bloc.add(
              HomeSymptomLogged(userId: userId, emoji: emoji, label: label),
            );
          }
        },
        onMedicineToggled: (medicineId, isTaken) {
          context.read<AppMedicinesCubit>().toggleMedicineTaken(
            medicineId: medicineId,
            isTaken: isTaken,
            userId: userId,
          );
        },
        onDailyChallengeToggled: (challengeId, isCompleted) {
          if (userId.isNotEmpty) {
            context.read<HomeBloc>().add(
              HomeDailyChallengeToggled(
                challengeId: challengeId,
                isCompleted: isCompleted,
                userId: userId,
              ),
            );
          }
        },
        onAddBloodRecord: () async {
          await const AddBloodRecordPageRoute().push<void>(context);
          if (context.mounted && userId.isNotEmpty) {
            context.read<HomeBloc>().add(HomeDataRequested(userId: userId));
          }
        },
        onOpticalScan: () async {
          await const OpticalScanPageRoute().push<void>(context);
          if (context.mounted && userId.isNotEmpty) {
            context.read<HomeBloc>().add(HomeDataRequested(userId: userId));
          }
        },
        onAddMedicine: () async {
          await const AddMedicinePageRoute().push<void>(context);
          if (context.mounted && userId.isNotEmpty) {
            context.read<AppMedicinesCubit>().loadMedicines(
              userId: userId,
              silent: true,
            );
          }
        },
        onScanReport: () async {
          await const ScanPageRoute().push<void>(context);
          if (context.mounted && userId.isNotEmpty) {
            context.read<HomeBloc>().add(HomeDataRequested(userId: userId));
          }
        },
        onScanHistory: () async {
          await const ScanHistoryPageRoute().push<void>(context);
          if (context.mounted && userId.isNotEmpty) {
            context.read<HomeBloc>().add(HomeDataRequested(userId: userId));
          }
        },
        onProfilePressed: () async {
          await const ProfilePageRoute().push<void>(context);
          if (context.mounted && userId.isNotEmpty) {
            context.read<HomeBloc>().add(HomeDataRequested(userId: userId));
          }
        },
        onRewardsPressed: () async {
          await const ChallengesPageRoute().push<void>(context);
          if (context.mounted && userId.isNotEmpty) {
            context.read<HomeBloc>().add(HomeDataRequested(userId: userId));
          }
        },
        onOpenDiet: () async {
          await const DietPageRoute().push<void>(context);
          if (context.mounted && userId.isNotEmpty) {
            context.read<HomeBloc>().add(HomeDataRequested(userId: userId));
          }
        },
      ),
    );
  }
}
