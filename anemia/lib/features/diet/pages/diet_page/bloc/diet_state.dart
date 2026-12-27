part of 'diet_bloc.dart';

sealed class DietPresentationEvent extends Equatable {
  const DietPresentationEvent();

  @override
  List<Object?> get props => [];
}

final class DietAiPlanGeneratedPresentationEvent extends DietPresentationEvent {
  const DietAiPlanGeneratedPresentationEvent();
}

final class DietErrorPresentationEvent extends DietPresentationEvent {
  final String message;

  const DietErrorPresentationEvent(this.message);

  @override
  List<Object?> get props => [message];
}

enum DietStatus { initial, loading, success, failure }

final class DietState extends Equatable {
  final DietStatus status;
  final bool isGeneratingAi;
  final List<DietItemEntity> foods;
  final String? aiPlan;
  final String? errorMessage;

  const DietState({
    this.status = DietStatus.initial,
    this.isGeneratingAi = false,
    this.foods = const [],
    this.aiPlan,
    this.errorMessage,
  });

  DietState copyWith({
    DietStatus? status,
    bool? isGeneratingAi,
    List<DietItemEntity>? foods,
    String? aiPlan,
    String? errorMessage,
  }) {
    return DietState(
      status: status ?? this.status,
      isGeneratingAi: isGeneratingAi ?? this.isGeneratingAi,
      foods: foods ?? this.foods,
      aiPlan: aiPlan ?? this.aiPlan,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    isGeneratingAi,
    foods,
    aiPlan,
    errorMessage,
  ];
}
