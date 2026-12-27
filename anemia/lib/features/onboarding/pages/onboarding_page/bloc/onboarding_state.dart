part of 'onboarding_bloc.dart';

enum OnboardingStatus { initial, completing, completed }

final class OnboardingState extends Equatable {
  final OnboardingStatus status;

  const OnboardingState({this.status = OnboardingStatus.initial});

  @override
  List<Object?> get props => [status];
}
