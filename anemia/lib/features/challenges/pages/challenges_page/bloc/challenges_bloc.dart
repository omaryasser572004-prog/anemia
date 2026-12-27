import 'package:anemia_core/anemia_core.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'challenges_event.dart';
part 'challenges_state.dart';

final class ChallengesBloc extends Bloc<ChallengesEvent, ChallengesState>
    with BlocPresentationMixin<ChallengesState, ChallengesPresentationEvent> {
  final ChallengeRepository _challengeRepository;
  final BloodRepository? _bloodRepository;
  final MedicineRepository? _medicineRepository;

  String _currentUserId = '';

  ChallengesBloc({
    required ChallengeRepository challengeRepository,
    BloodRepository? bloodRepository,
    MedicineRepository? medicineRepository,
  }) : _challengeRepository = challengeRepository,
       _bloodRepository = bloodRepository,
       _medicineRepository = medicineRepository,
       super(const ChallengesState()) {
    on<ChallengesRequested>(_onChallengesRequested);
    on<ChallengesDailyChallengeToggled>(_onDailyChallengeToggled);
  }

  Future<void> _syncChallenges(String userId) async {
    try {
      if (_bloodRepository != null) {
        final records = await _bloodRepository.getBloodRecords(userId: userId);
        await _challengeRepository.setProgress(
          userId: userId,
          type: ChallengeType.bloodTest,
          value: records.length.toDouble(),
        );

        if (records.length >= 2) {
          final sorted = List.of(records)
            ..sort((a, b) => a.date.compareTo(b.date));
          final firstHb = sorted.first.hemoglobin;
          final latestHb = sorted.last.hemoglobin;
          final improvement = latestHb - firstHb;
          await _challengeRepository.setProgress(
            userId: userId,
            type: ChallengeType.hbImprovement,
            value: improvement > 0 ? improvement : 0.0,
          );
        }
      }

      if (_medicineRepository != null) {
        final medicines = await _medicineRepository.getMedicines(
          userId: userId,
        );
        var maxStreak = 0;
        for (final m in medicines) {
          if (m.streakDays > maxStreak) {
            maxStreak = m.streakDays;
          }
        }
        await _challengeRepository.setProgress(
          userId: userId,
          type: ChallengeType.medicine,
          value: maxStreak.toDouble(),
        );
      }
    } catch (_) {
      // Ignore evaluation errors to ensure challenge list still displays
    }
  }

  Future<void> _onChallengesRequested(
    ChallengesRequested event,
    Emitter<ChallengesState> emit,
  ) async {
    emit(state.copyWith(status: ChallengesStatus.loading));
    _currentUserId = event.userId;
    try {
      if (event.userId.isNotEmpty) {
        await _syncChallenges(event.userId);
      }
      final challenges = await _challengeRepository.getChallenges(
        userId: event.userId,
      );
      final daily = challenges.isNotEmpty ? challenges.first : null;
      emit(
        state.copyWith(
          status: ChallengesStatus.success,
          challenges: challenges,
          dailyChallenge: daily,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ChallengesStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onDailyChallengeToggled(
    ChallengesDailyChallengeToggled event,
    Emitter<ChallengesState> emit,
  ) async {
    final current = state.dailyChallenge;
    if (current == null || current.id != event.challengeId) return;

    final updated = current.copyWith(
      isCompleted: event.isCompleted,
      currentValue: event.isCompleted ? current.targetValue : 0.0,
    );
    emit(state.copyWith(dailyChallenge: updated));

    try {
      await _challengeRepository.setProgress(
        userId: _currentUserId,
        type: current.type,
        value: event.isCompleted ? current.targetValue : 0.0,
      );
    } catch (_) {
      // Revert if failed
      emit(state.copyWith(dailyChallenge: current));
    }
  }
}
