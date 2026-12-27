part of 'home_bloc.dart';

sealed class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

final class HomeDataRequested extends HomeEvent {
  final String userId;

  const HomeDataRequested({required this.userId});

  @override
  List<Object?> get props => [userId];
}

final class HomeDataSilentRefreshRequested extends HomeEvent {
  final String userId;

  const HomeDataSilentRefreshRequested({required this.userId});

  @override
  List<Object?> get props => [userId];
}

final class HomeSymptomLogged extends HomeEvent {
  final String userId;
  final String emoji;
  final String label;

  const HomeSymptomLogged({
    required this.userId,
    required this.emoji,
    required this.label,
  });

  @override
  List<Object?> get props => [userId, emoji, label];
}

final class HomeMedicineToggled extends HomeEvent {
  final String medicineId;
  final bool isTaken;
  final String userId;

  const HomeMedicineToggled({
    required this.medicineId,
    required this.isTaken,
    required this.userId,
  });

  @override
  List<Object?> get props => [medicineId, isTaken, userId];
}

final class HomeDailyChallengeToggled extends HomeEvent {
  final String challengeId;
  final bool isCompleted;
  final String userId;

  const HomeDailyChallengeToggled({
    required this.challengeId,
    required this.isCompleted,
    required this.userId,
  });

  @override
  List<Object?> get props => [challengeId, isCompleted, userId];
}

