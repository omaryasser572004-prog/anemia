part of '../anemia_core.dart';

class SymptomRecordEntity extends Equatable {
  final String id;
  final String userId;
  final String emoji;
  final String label;
  final DateTime date;

  const SymptomRecordEntity({
    required this.id,
    required this.userId,
    required this.emoji,
    required this.label,
    required this.date,
  });

  static final placeHolder = SymptomRecordEntity(
    id: 'symptom_placeholder',
    userId: 'user_placeholder',
    emoji: '😊',
    label: 'جيد',
    date: DateTime.now(),
  );

  SymptomRecordEntity copyWith({
    String? id,
    String? userId,
    String? emoji,
    String? label,
    DateTime? date,
  }) {
    return SymptomRecordEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      emoji: emoji ?? this.emoji,
      label: label ?? this.label,
      date: date ?? this.date,
    );
  }

  @override
  List<Object?> get props => [id, userId, emoji, label, date];
}
