part of '../anemia_core.dart';

/// Clinical food allergy and dietary restrictions relevant to anemia and clinical safety.
enum FoodAllergy {
  favism(
    key: 'favism',
    displayNameAr: 'أنيميا الفول / البقوليات',
    displayNameEn: 'Favism / Legumes (G6PD)',
    iconEmoji: '🫘',
    descriptionAr:
        'يمنع الفول والبقوليات لتجنب تكسر خلايا الدم وانحلال الهيموجلوبين',
  ),
  gluten(
    key: 'gluten',
    displayNameAr: 'القمح والجلوتين (السيلياك)',
    displayNameEn: 'Gluten / Celiac Disease',
    iconEmoji: '🌾',
    descriptionAr:
        'يمنع الجلوتين لحماية خملات الأمعاء الدقيقة وتعزيز امتصاص الحديد',
  ),
  dairy(
    key: 'dairy',
    displayNameAr: 'الحليب ومشتقاته (اللاكتوز)',
    displayNameEn: 'Dairy / Lactose',
    iconEmoji: '🥛',
    descriptionAr:
        'استبعاد منتجات الألبان واقتراح بدائل كالسيوم وفيتامين د نباتية',
  ),
  eggs(
    key: 'eggs',
    displayNameAr: 'البيض',
    displayNameEn: 'Eggs',
    iconEmoji: '🥚',
    descriptionAr: 'استبعاد البيض ومشتقاته من مصادر فيتامين B12 والبروتين',
  ),
  nuts(
    key: 'nuts',
    displayNameAr: 'المكسرات والفول السوداني',
    displayNameEn: 'Nuts & Peanuts',
    iconEmoji: '🥜',
    descriptionAr: 'استبعاد المكسرات واستبدالها ببذور آمنة لتعزيز المعادن',
  ),
  seafood(
    key: 'seafood',
    displayNameAr: 'المأكولات البحرية والأسماك',
    displayNameEn: 'Seafood & Shellfish',
    iconEmoji: '🐟',
    descriptionAr:
        'استبعاد الأسماك وثمار البحر والتركيز على اللحوم الحمراء والدواجن',
  ),
  soy(
    key: 'soy',
    displayNameAr: 'فول الصويا',
    displayNameEn: 'Soybeans',
    iconEmoji: '🌿',
    descriptionAr: 'استبعاد منتجات الصويا لتعزيز الامتصاص الطبيعي للمعادن',
  );

  final String key;
  final String displayNameAr;
  final String displayNameEn;
  final String iconEmoji;
  final String descriptionAr;

  const FoodAllergy({
    required this.key,
    required this.displayNameAr,
    required this.displayNameEn,
    required this.iconEmoji,
    required this.descriptionAr,
  });

  static FoodAllergy? fromKey(String? key) {
    if (key == null) return null;
    for (final allergy in values) {
      if (allergy.key.toLowerCase() == key.toLowerCase()) {
        return allergy;
      }
    }
    return null;
  }
}
