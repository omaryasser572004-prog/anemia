import 'package:anemia_core/anemia_core.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'diet_event.dart';
part 'diet_state.dart';

final class DietBloc extends Bloc<DietEvent, DietState>
    with BlocPresentationMixin<DietState, DietPresentationEvent> {
  static const _genericDietPlanKey = 'last_diet_ai_plan';
  final DietRepository _dietRepository;
  final BloodRepository _bloodRepository;
  final CacheRepository _cacheRepository;

  DietBloc({
    required DietRepository dietRepository,
    required BloodRepository bloodRepository,
    required CacheRepository cacheRepository,
  }) : _dietRepository = dietRepository,
       _bloodRepository = bloodRepository,
       _cacheRepository = cacheRepository,
       super(const DietState()) {
    on<DietFoodsRequested>(_onDietFoodsRequested);
    on<DietAiPlanRequested>(_onDietAiPlanRequested);
  }

  Future<void> _onDietFoodsRequested(
    DietFoodsRequested event,
    Emitter<DietState> emit,
  ) async {
    emit(state.copyWith(status: DietStatus.loading));
    try {
      final foodsFuture = _dietRepository.getIronRichFoods();

      String? cachedPlan;
      final userId = event.userId;
      if (userId != null && userId.isNotEmpty) {
        cachedPlan = await _cacheRepository.get('cached_diet_ai_plan_$userId');
      }
      cachedPlan ??= await _cacheRepository.get(_genericDietPlanKey);

      final foods = await foodsFuture;
      emit(
        state.copyWith(
          status: DietStatus.success,
          foods: foods,
          aiPlan: cachedPlan ?? state.aiPlan,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: DietStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onDietAiPlanRequested(
    DietAiPlanRequested event,
    Emitter<DietState> emit,
  ) async {
    emit(state.copyWith(isGeneratingAi: true));
    try {
      final records = await _bloodRepository.getLatestRecords(
        userId: event.userId,
        limit: 1,
      );
      final plan = await _dietRepository.generateAiDietPlan(
        records: records,
        user: event.user,
      );

      if (plan.isNotEmpty) {
        await Future.wait([
          _cacheRepository.put('cached_diet_ai_plan_${event.userId}', plan),
          _cacheRepository.put(_genericDietPlanKey, plan),
        ]);
      }

      emit(state.copyWith(isGeneratingAi: false, aiPlan: plan));
      emitPresentation(const DietAiPlanGeneratedPresentationEvent());
    } catch (e) {
      emit(state.copyWith(isGeneratingAi: false));
      emitPresentation(DietErrorPresentationEvent(e.toString()));
    }
  }
}
