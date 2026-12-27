part of 'diet_bloc.dart';

sealed class DietEvent extends Equatable {
  const DietEvent();

  @override
  List<Object?> get props => [];
}

final class DietFoodsRequested extends DietEvent {
  final String? userId;

  const DietFoodsRequested({this.userId});

  @override
  List<Object?> get props => [userId];
}

final class DietAiPlanRequested extends DietEvent {
  final String userId;
  final UserEntity? user;

  const DietAiPlanRequested({required this.userId, this.user});

  @override
  List<Object?> get props => [userId, user];
}
