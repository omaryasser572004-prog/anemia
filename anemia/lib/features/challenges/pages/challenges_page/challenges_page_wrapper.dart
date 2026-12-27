import 'package:anemia_ui/anemia_ui.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/blocs/blocs.dart';
import '../../bloc/challenges_bloc.dart';
import 'challenges_page.dart';

final class ChallengesPageWrapper extends StatelessWidget {
  const ChallengesPageWrapper({super.key});

  void _onPresentationEvent(
    BuildContext context,
    ChallengesPresentationEvent event,
  ) {
    switch (event) {
      case ChallengesErrorPresentationEvent(:final message):
        AnemiaToast.showError(message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final challenges = context.select<ChallengesBloc, List<ChallengeEntity>>(
      (bloc) => bloc.state.challenges,
    );
    final isLoading = context.select<ChallengesBloc, bool>(
      (bloc) => bloc.state.status == ChallengesStatus.loading,
    );
    final hasError = context.select<ChallengesBloc, bool>(
      (bloc) => bloc.state.status == ChallengesStatus.failure,
    );
    final errorMessage = context.select<ChallengesBloc, String?>(
      (bloc) => bloc.state.errorMessage,
    );

    final dailyChallenge = context.select<ChallengesBloc, ChallengeEntity?>(
      (bloc) => bloc.state.dailyChallenge,
    );

    final userId = context.select<AppAuthenticationCubit, String>((cubit) {
      final authState = cubit.state;
      return authState is AppAuthenticated ? authState.user.id : '';
    });

    return BlocPresentationListener<
      ChallengesBloc,
      ChallengesPresentationEvent
    >(
      listener: _onPresentationEvent,
      child: ChallengesPage(
        challenges: challenges,
        dailyChallenge: dailyChallenge,
        onToggleDailyChallenge: (id, val) {
          context.read<ChallengesBloc>().add(
            ChallengesDailyChallengeToggled(challengeId: id, isCompleted: val),
          );
        },
        isLoading: isLoading,
        hasError: hasError,
        errorMessage: errorMessage,
        onRefresh: () {
          if (userId.isNotEmpty) {
            final bloc = context.read<ChallengesBloc>();
            bloc.add(ChallengesRequested(userId: userId));
          }
        },
      ),
    );
  }
}
