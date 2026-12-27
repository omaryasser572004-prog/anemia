part of '../anemia_core.dart';

enum ChallengeType {
  bloodTest,
  medicine,
  hbImprovement;

  static ChallengeType fromString(String value) {
    return ChallengeType.values.firstWhere(
      (e) => e.name.toLowerCase() == value.toLowerCase(),
      orElse: () => ChallengeType.bloodTest,
    );
  }
}

class ChallengeEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final double targetValue;
  final double currentValue;
  final bool isCompleted;
  final ChallengeType type;
  final String badgeIcon;

  const ChallengeEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.targetValue,
    required this.currentValue,
    required this.isCompleted,
    required this.type,
    required this.badgeIcon,
  });

  double get progress =>
      targetValue == 0 ? 0.0 : (currentValue / targetValue).clamp(0.0, 1.0);

  static const placeHolder = ChallengeEntity(
    id: 'challenge_placeholder',
    title: 'مواظبة الأسبوع الأول',
    description: 'تناول مكملات الحديد بانتظام لمدة 7 أيام متتالية',
    targetValue: 7.0,
    currentValue: 4.0,
    isCompleted: false,
    type: ChallengeType.medicine,
    badgeIcon: '🔥',
  );

  ChallengeEntity copyWith({
    String? id,
    String? title,
    String? description,
    double? targetValue,
    double? currentValue,
    bool? isCompleted,
    ChallengeType? type,
    String? badgeIcon,
  }) {
    return ChallengeEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      targetValue: targetValue ?? this.targetValue,
      currentValue: currentValue ?? this.currentValue,
      isCompleted: isCompleted ?? this.isCompleted,
      type: type ?? this.type,
      badgeIcon: badgeIcon ?? this.badgeIcon,
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    targetValue,
    currentValue,
    isCompleted,
    type,
    badgeIcon,
  ];
}
