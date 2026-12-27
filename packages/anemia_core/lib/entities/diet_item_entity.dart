part of '../anemia_core.dart';

class DietItemEntity extends Equatable {
  final String id;
  final String name;
  final String ironContent;
  final String icon;
  final String category;
  final String? benefits;

  const DietItemEntity({
    required this.id,
    required this.name,
    required this.ironContent,
    required this.icon,
    required this.category,
    this.benefits,
  });

  static const placeHolder = DietItemEntity(
    id: 'diet_placeholder',
    name: 'السبانخ الطازجة',
    ironContent: '2.7 mg / 100g',
    icon: '🥬',
    category: 'خضروات ورقية',
    benefits: 'غنية بالحديد ومضادات الأكسدة وتعزز امتصاص فيتامين C',
  );

  DietItemEntity copyWith({
    String? id,
    String? name,
    String? ironContent,
    String? icon,
    String? category,
    AnemiaNullableValue<String?>? benefits,
  }) {
    return DietItemEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      ironContent: ironContent ?? this.ironContent,
      icon: icon ?? this.icon,
      category: category ?? this.category,
      benefits: benefits != null ? benefits.value : this.benefits,
    );
  }

  @override
  List<Object?> get props => [id, name, ironContent, icon, category, benefits];
}
