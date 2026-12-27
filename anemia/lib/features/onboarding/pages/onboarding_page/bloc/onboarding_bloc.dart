import 'package:anemia_core/anemia_core.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'onboarding_event.dart';
part 'onboarding_state.dart';

final class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  final CacheRepository _cacheRepository;

  OnboardingBloc({required CacheRepository cacheRepository})
    : _cacheRepository = cacheRepository,
      super(const OnboardingState()) {
    on<OnboardingCompleted>(_onCompleted);
  }

  Future<void> _onCompleted(
    OnboardingCompleted event,
    Emitter<OnboardingState> emit,
  ) async {
    emit(const OnboardingState(status: OnboardingStatus.completing));
    await _cacheRepository.put('hasSeenOnboarding', 'true');
    emit(const OnboardingState(status: OnboardingStatus.completed));
  }
}
