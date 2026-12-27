import 'dart:async';
import 'package:anemia_core/anemia_core.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'home_event.dart';
part 'home_state.dart';

final class HomeBloc extends Bloc<HomeEvent, HomeState>
    with BlocPresentationMixin<HomeState, HomePresentationEvent> {
  final BloodRepository _bloodRepository;
  final MedicineRepository _medicineRepository;
  final SymptomRepository _symptomRepository;
  final CacheRepository? _cacheRepository;
  final ChallengeRepository? _challengeRepository;
  StreamSubscription<void>? _bloodSubscription;
  String _currentUserId = '';

  HomeBloc({
    required BloodRepository bloodRepository,
    required MedicineRepository medicineRepository,
    required SymptomRepository symptomRepository,
    CacheRepository? cacheRepository,
    ChallengeRepository? challengeRepository,
  }) : _bloodRepository = bloodRepository,
       _medicineRepository = medicineRepository,
       _symptomRepository = symptomRepository,
       _cacheRepository = cacheRepository,
       _challengeRepository = challengeRepository,
       super(const HomeState()) {
    on<HomeDataRequested>(_onHomeDataRequested);
    on<HomeDataSilentRefreshRequested>(_onHomeDataSilentRefreshRequested);
    on<HomeSymptomLogged>(_onHomeSymptomLogged);
    on<HomeMedicineToggled>(_onHomeMedicineToggled);
    on<HomeDailyChallengeToggled>(_onHomeDailyChallengeToggled);

    _bloodSubscription = _bloodRepository.changes.listen((_) {
      if (_currentUserId.isNotEmpty) {
        add(HomeDataSilentRefreshRequested(userId: _currentUserId));
      }
    });
  }

  @override
  Future<void> close() {
    _bloodSubscription?.cancel();
    return super.close();
  }

  Future<void> _onHomeDataRequested(
    HomeDataRequested event,
    Emitter<HomeState> emit,
  ) async {
    _currentUserId = event.userId;
    emit(state.copyWith(status: HomeStatus.loading));
    await _fetchAndEmitData(event.userId, emit);
  }

  Future<void> _onHomeDataSilentRefreshRequested(
    HomeDataSilentRefreshRequested event,
    Emitter<HomeState> emit,
  ) async {
    _currentUserId = event.userId;
    await _fetchAndEmitData(event.userId, emit);
  }

  Future<void> _fetchAndEmitData(String userId, Emitter<HomeState> emit) async {
    try {
      final bloodFuture = _bloodRepository
          .getLatestRecords(userId: userId, limit: 7)
          .then<List<BloodRecordEntity>?>((v) => v)
          .catchError((_) => null);

      final medsFuture = _medicineRepository
          .getMedicines(userId: userId)
          .then<List<MedicineEntity>?>((v) => v)
          .catchError((_) => null);

      final symptomFuture = _symptomRepository
          .getTodaySymptom(userId: userId)
          .then<SymptomRecordEntity?>((v) => v)
          .catchError((_) => null);

      final aiScanFuture = _cacheRepository != null
          ? _cacheRepository.get('last_ai_scan_date').catchError((_) => null)
          : Future<String?>.value(null);

      final challengeFuture = _challengeRepository != null
          ? _challengeRepository
                .getChallenges(userId: userId)
                .then<ChallengeEntity?>((c) => c.isNotEmpty ? c.first : null)
                .catchError((_) => null)
          : Future<ChallengeEntity?>.value(null);

      final results = await Future.wait([
        bloodFuture,
        medsFuture,
        symptomFuture,
        aiScanFuture,
        challengeFuture,
      ]);
      final records = results[0] as List<BloodRecordEntity>? ?? [];
      final medicines = results[1] as List<MedicineEntity>? ?? [];
      final symptom = results[2] as SymptomRecordEntity?;
      final scanDateStr = results[3] as String?;
      final hasAiScan = scanDateStr != null && scanDateStr.isNotEmpty;
      final dailyChallenge = results[4] as ChallengeEntity?;

      final todayWeekday = DateTime.now().weekday; // 1 = Monday, 7 = Sunday
      final todayMeds = medicines
          .where((m) => m.daysList.contains(todayWeekday))
          .toList();

      emit(
        state.copyWith(
          status: HomeStatus.success,
          latestBloodRecord: records.isNotEmpty ? records.first : null,
          recentBloodRecords: records,
          todayMedicines: todayMeds,
          todaySymptom: symptom,
          dailyChallenge: dailyChallenge,
          hasAiScan: hasAiScan,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: HomeStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onHomeSymptomLogged(
    HomeSymptomLogged event,
    Emitter<HomeState> emit,
  ) async {
    final previousSymptom = state.todaySymptom;
    // Optimistic immediate UI update
    final optimisticSymptom = SymptomRecordEntity(
      id: 'optimistic_${DateTime.now().millisecondsSinceEpoch}',
      userId: event.userId,
      date: DateTime.now(),
      emoji: event.emoji,
      label: event.label,
    );
    emit(state.copyWith(todaySymptom: optimisticSymptom));
    emitPresentation(HomeSymptomLoggedPresentationEvent(event.label));

    // Background asynchronous persistence
    try {
      await _symptomRepository.logSymptom(
        userId: event.userId,
        emoji: event.emoji,
        label: event.label,
      );
    } catch (e) {
      // Revert on failure
      emit(state.copyWith(todaySymptom: previousSymptom));
      emitPresentation(HomeErrorPresentationEvent(e.toString()));
    }
  }

  Future<void> _onHomeMedicineToggled(
    HomeMedicineToggled event,
    Emitter<HomeState> emit,
  ) async {
    final previousMedicines = state.todayMedicines;
    // Optimistic immediate UI update
    final optimisticMedicines = state.todayMedicines.map((m) {
      if (m.id == event.medicineId) {
        return m.copyWith(isTakenToday: event.isTaken);
      }
      return m;
    }).toList();
    emit(state.copyWith(todayMedicines: optimisticMedicines));

    // Background asynchronous persistence
    try {
      await _medicineRepository.toggleMedicineTaken(
        id: event.medicineId,
        isTaken: event.isTaken,
      );
    } catch (e) {
      // Revert on failure
      emit(state.copyWith(todayMedicines: previousMedicines));
      emitPresentation(HomeErrorPresentationEvent(e.toString()));
    }
  }

  Future<void> _onHomeDailyChallengeToggled(
    HomeDailyChallengeToggled event,
    Emitter<HomeState> emit,
  ) async {
    final current = state.dailyChallenge;
    if (current == null) return;
    final updated = current.copyWith(
      isCompleted: event.isCompleted,
      currentValue: event.isCompleted ? current.targetValue : 0.0,
    );
    emit(state.copyWith(dailyChallenge: updated));
    try {
      if (_challengeRepository != null) {
        await _challengeRepository.setProgress(
          userId: event.userId,
          type: current.type,
          value: event.isCompleted ? current.targetValue : 0.0,
        );
      }
    } catch (e) {
      emit(state.copyWith(dailyChallenge: current));
      emitPresentation(HomeErrorPresentationEvent(e.toString()));
    }
  }
}
