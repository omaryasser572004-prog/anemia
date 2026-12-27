part of 'register_bloc.dart';

sealed class RegisterEvent extends Equatable {
  const RegisterEvent();

  @override
  List<Object?> get props => [];
}

final class RegisterSubmitted extends RegisterEvent {
  final String name;
  final String email;
  final String password;
  final int age;
  final String gender;
  final double? weight;
  final double? height;
  final List<String>? foodAllergies;

  const RegisterSubmitted({
    required this.name,
    required this.email,
    required this.password,
    required this.age,
    required this.gender,
    this.weight,
    this.height,
    this.foodAllergies,
  });

  @override
  List<Object?> get props => [
    name,
    email,
    password,
    age,
    gender,
    weight,
    height,
    foodAllergies,
  ];
}
