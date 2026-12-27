part of '../anemia_core.dart';

class UserEntity extends Equatable {
  final String id;
  final String email;
  final String? name;
  final String? photoUrl;
  final int? age;
  final String? gender;
  final double? weight;
  final double? height;
  final List<String> foodAllergies;

  const UserEntity({
    required this.id,
    required this.email,
    this.name,
    this.photoUrl,
    this.age,
    this.gender,
    this.weight,
    this.height,
    this.foodAllergies = const [],
  });

  bool get isEmpty => id.isEmpty;
  bool get isNotEmpty => id.isNotEmpty;

  static const placeHolder = UserEntity(
    id: 'user_placeholder',
    email: 'user@example.com',
    name: 'مستخدم تجريبي',
    age: 25,
    gender: 'ذكر',
    weight: 70.0,
    height: 175.0,
    foodAllergies: [],
  );

  UserEntity copyWith({
    String? id,
    String? email,
    AnemiaNullableValue<String?>? name,
    AnemiaNullableValue<String?>? photoUrl,
    AnemiaNullableValue<int?>? age,
    AnemiaNullableValue<String?>? gender,
    AnemiaNullableValue<double?>? weight,
    AnemiaNullableValue<double?>? height,
    List<String>? foodAllergies,
  }) {
    return UserEntity(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name != null ? name.value : this.name,
      photoUrl: photoUrl != null ? photoUrl.value : this.photoUrl,
      age: age != null ? age.value : this.age,
      gender: gender != null ? gender.value : this.gender,
      weight: weight != null ? weight.value : this.weight,
      height: height != null ? height.value : this.height,
      foodAllergies: foodAllergies ?? this.foodAllergies,
    );
  }

  @override
  List<Object?> get props => [
    id,
    email,
    name,
    photoUrl,
    age,
    gender,
    weight,
    height,
    foodAllergies,
  ];
}
