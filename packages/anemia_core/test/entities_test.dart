import 'package:anemia_core/anemia_core.dart';
import 'package:test/test.dart';

void main() {
  group('Anemia Core Entities', () {
    test('UserEntity supports value equality and copyWith', () {
      const user1 = UserEntity(
        id: 'u1',
        email: 'test@example.com',
        name: 'User One',
        age: 25,
        foodAllergies: ['favism', 'gluten'],
      );
      const user2 = UserEntity(
        id: 'u1',
        email: 'test@example.com',
        name: 'User One',
        age: 25,
        foodAllergies: ['favism', 'gluten'],
      );

      expect(user1, equals(user2));

      final updated = user1.copyWith(
        name: const AnemiaNullableValue('Updated Name'),
        age: const AnemiaNullableValue(26),
        foodAllergies: ['dairy', 'nuts'],
      );
      expect(updated.name, 'Updated Name');
      expect(updated.age, 26);
      expect(updated.id, 'u1');
      expect(updated.email, 'test@example.com');
      expect(updated.foodAllergies, ['dairy', 'nuts']);
    });

    test('FoodAllergy enum values and helper methods', () {
      expect(FoodAllergy.values.length, 7);
      expect(FoodAllergy.fromKey('favism'), equals(FoodAllergy.favism));
      expect(FoodAllergy.fromKey('GLUTEN'), equals(FoodAllergy.gluten));
      expect(FoodAllergy.fromKey('unknown_key'), isNull);
      expect(FoodAllergy.fromKey(null), isNull);
      expect(FoodAllergy.favism.iconEmoji, '🫘');
      expect(FoodAllergy.favism.displayNameAr, contains('الفول'));
    });

    test('BloodRecordEntity supports value equality and copyWith', () {
      final now = DateTime(2026, 9, 12);
      final record1 = BloodRecordEntity(
        id: 'b1',
        userId: 'u1',
        date: now,
        hemoglobin: 13.5,
        rbc: 4.5,
        mcv: 85.0,
        ferritin: 50.0,
        b12: 300.0,
        hct: 41.5,
        mch: 30.0,
        mchc: 34.0,
        rdw: 12.5,
      );
      final record2 = BloodRecordEntity(
        id: 'b1',
        userId: 'u1',
        date: now,
        hemoglobin: 13.5,
        rbc: 4.5,
        mcv: 85.0,
        ferritin: 50.0,
        b12: 300.0,
        hct: 41.5,
        mch: 30.0,
        mchc: 34.0,
        rdw: 12.5,
      );

      expect(record1, equals(record2));

      final updated = record1.copyWith(
        hemoglobin: 14.0,
        hct: 43.0,
        mch: 31.0,
        mchc: 35.0,
        rdw: 11.9,
        platelets: 214.0,
        wbc: 4.4,
      );
      expect(updated.hemoglobin, 14.0);
      expect(updated.hct, 43.0);
      expect(updated.mch, 31.0);
      expect(updated.mchc, 35.0);
      expect(updated.rdw, 11.9);
      expect(updated.platelets, 214.0);
      expect(updated.wbc, 4.4);
      expect(updated.id, 'b1');
    });

    test('MedicineEntity supports value equality and copyWith', () {
      const med1 = MedicineEntity(
        id: 'm1',
        userId: 'u1',
        name: 'Iron Supplement',
        dose: '1 tablet',
        time: '08:00',
        daysList: [1, 2, 3],
        isTakenToday: false,
      );
      const med2 = MedicineEntity(
        id: 'm1',
        userId: 'u1',
        name: 'Iron Supplement',
        dose: '1 tablet',
        time: '08:00',
        daysList: [1, 2, 3],
        isTakenToday: false,
      );

      expect(med1, equals(med2));

      final now = DateTime.now();
      final toggled = med1.copyWith(
        isTakenToday: true,
        streakDays: 5,
        lastTakenAt: now,
      );
      expect(toggled.isTakenToday, isTrue);
      expect(toggled.streakDays, 5);
      expect(toggled.lastTakenAt, now);

      final scheduledTodayMed = MedicineEntity(
        id: 'm_today',
        userId: 'u1',
        name: 'Iron',
        dose: '1 tab',
        time: '08:00',
        daysList: [DateTime.now().weekday],
      );
      expect(scheduledTodayMed.isScheduledForToday, isTrue);

      final offDayMed = MedicineEntity(
        id: 'm_off',
        userId: 'u1',
        name: 'Iron',
        dose: '1 tab',
        time: '08:00',
        daysList: [
          DateTime.now().weekday == 7 ? 1 : DateTime.now().weekday + 1,
        ],
      );
      expect(offDayMed.isScheduledForToday, isFalse);
    });

    test('ChallengeType.fromString parses values correctly with fallback', () {
      expect(ChallengeType.fromString('bloodTest'), ChallengeType.bloodTest);
      expect(ChallengeType.fromString('medicine'), ChallengeType.medicine);
      expect(
        ChallengeType.fromString('hbImprovement'),
        ChallengeType.hbImprovement,
      );
      expect(ChallengeType.fromString('unknown'), ChallengeType.bloodTest);
    });

    test('SymptomRecordEntity supports value equality and copyWith', () {
      final now = DateTime(2026, 9, 12);
      final sym1 = SymptomRecordEntity(
        id: 's1',
        userId: 'u1',
        emoji: '😊',
        label: 'Good',
        date: now,
      );
      final sym2 = SymptomRecordEntity(
        id: 's1',
        userId: 'u1',
        emoji: '😊',
        label: 'Good',
        date: now,
      );

      expect(sym1, equals(sym2));

      final updated = sym1.copyWith(emoji: '💪', label: 'Energetic');
      expect(updated.emoji, '💪');
      expect(updated.label, 'Energetic');
    });
  });
}
