import 'package:anemia_core/anemia_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gemini_diet_repository/gemini_diet_repository.dart';

void main() {
  late GeminiDietRepository repository;

  setUp(() {
    repository = GeminiDietRepository(apiKey: null);
  });

  group('GeminiDietRepository on-device fallback with user data', () {
    test(
      'female patient with normal Hb (>= 12.0) receives female-specific guidance',
      () async {
        const femaleUser = UserEntity(
          id: 'u1',
          email: 'female@test.com',
          gender: 'أنثى',
          age: 26,
          weight: 58.0,
          height: 162.0,
        );

        final records = [
          BloodRecordEntity(
            id: 'r1',
            userId: 'u1',
            date: DateTime.now(),
            hemoglobin: 12.4,
            rbc: 4.5,
            mcv: 88.0,
            ferritin: 45.0,
            b12: 350.0,
          ),
        ];

        final plan = await repository.generateAiDietPlan(
          records: records,
          user: femaleUser,
        );

        expect(plan, contains('عزيزتي'));
        expect(plan, contains('18 ملغ'));
        expect(plan, contains('الدورة الشهرية'));
        expect(plan, contains('ضمن النطاق الطبيعي السليم'));
      },
    );

    test(
      'male patient with 12.4 Hb is recognized as anemic (< 13.0) with male iron target',
      () async {
        const maleUser = UserEntity(
          id: 'u2',
          email: 'male@test.com',
          gender: 'ذكر',
          age: 35,
          weight: 78.0,
          height: 178.0,
        );

        final records = [
          BloodRecordEntity(
            id: 'r2',
            userId: 'u2',
            date: DateTime.now(),
            hemoglobin: 12.4, // < 13.0 for male is anemia!
            rbc: 4.2,
            mcv: 78.0,
            ferritin: 18.0,
            b12: 320.0,
          ),
        ];

        final plan = await repository.generateAiDietPlan(
          records: records,
          user: maleUser,
        );

        expect(plan, contains('عزيزي'));
        expect(plan, contains('8 ملغ'));
        expect(plan, contains('13.0 g/dL للرجال'));
      },
    );

    test('empty records returns guidance to add blood test first', () async {
      final plan = await repository.generateAiDietPlan(records: []);
      expect(plan, contains('يرجى تسجيل تحليل دم أولاً'));
    });

    test(
      'getIronRichFoods returns comprehensive list with 30+ items across 7 categories',
      () async {
        final foods = await repository.getIronRichFoods();
        expect(foods.length, greaterThanOrEqualTo(30));

        final categories = foods.map((f) => f.category).toSet();
        expect(categories, contains('لحوم ومصادر حيوانية'));
        expect(categories, contains('خضروات ورقية'));
        expect(categories, contains('بقوليات'));
        expect(categories, contains('مكسرات وبذور'));
        expect(categories, contains('فواكه ومجففات'));
        expect(categories, contains('حبوب كاملة'));
        expect(categories, contains('أخرى'));

        for (final food in foods) {
          expect(food.id, isNotEmpty);
          expect(food.name, isNotEmpty);
          expect(food.ironContent, isNotEmpty);
          expect(food.icon, isNotEmpty);
          expect(food.benefits, isNotEmpty);
        }
      },
    );
  });
}
