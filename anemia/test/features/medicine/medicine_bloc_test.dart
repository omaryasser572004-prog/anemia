import 'package:anemia/features/medicine/bloc/medicine_bloc.dart';
import 'package:anemia_core/anemia_core.dart';
import 'package:flutter_test/flutter_test.dart';

final class FakeMedicineRepo implements MedicineRepository {
  List<MedicineEntity> medicines = [];

  @override
  Future<void> initialize() async {}
  @override
  Future<void> addMedicine({required MedicineEntity medicine}) async =>
      medicines.add(medicine);
  @override
  Future<void> deleteMedicine({
    required String id,
    required String userId,
  }) async => medicines.removeWhere((m) => m.id == id);
  @override
  Future<List<MedicineEntity>> getMedicines({required String userId}) async =>
      medicines;
  @override
  Future<void> toggleMedicineTaken({
    required String id,
    required bool isTaken,
  }) async {
    medicines = medicines
        .map((m) => m.id == id ? m.copyWith(isTakenToday: isTaken) : m)
        .toList();
  }

  @override
  Future<void> updateMedicine({required MedicineEntity medicine}) async {}
}

void main() {
  late FakeMedicineRepo repo;
  late MedicineBloc bloc;

  setUp(() {
    repo = FakeMedicineRepo();
    bloc = MedicineBloc(medicineRepository: repo);
  });

  tearDown(() {
    bloc.close();
  });

  group('MedicineBloc Optimistic UI', () {
    test('optimistically updates toggle state immediately', () async {
      const med = MedicineEntity(
        id: 'med_1',
        userId: 'u1',
        name: 'Iron',
        dose: '1 tablet',
        time: '09:00',
        daysList: [1, 2, 3],
        isTakenToday: false,
      );
      repo.medicines.add(med);

      bloc.add(const MedicinesRequested(userId: 'u1'));
      await expectLater(
        bloc.stream,
        emitsThrough(
          isA<MedicineState>().having(
            (s) => s.medicines.first.isTakenToday,
            'initial isTakenToday',
            isFalse,
          ),
        ),
      );

      bloc.add(const MedicineToggled(id: 'med_1', isTaken: true, userId: 'u1'));
      await expectLater(
        bloc.stream,
        emitsThrough(
          isA<MedicineState>().having(
            (s) => s.medicines.first.isTakenToday,
            'optimistic isTakenToday',
            isTrue,
          ),
        ),
      );
    });

    test(
      'optimistically removes deleted medicine immediately from list',
      () async {
        const med1 = MedicineEntity(
          id: 'med_1',
          userId: 'u1',
          name: 'Iron',
          dose: '1 tablet',
          time: '09:00',
          daysList: [1, 2, 3],
        );
        const med2 = MedicineEntity(
          id: 'med_2',
          userId: 'u1',
          name: 'Folic Acid',
          dose: '1 tablet',
          time: '12:00',
          daysList: [1, 2, 3],
        );
        repo.medicines.addAll([med1, med2]);

        bloc.add(const MedicinesRequested(userId: 'u1'));
        await expectLater(
          bloc.stream,
          emitsThrough(
            isA<MedicineState>().having((s) => s.medicines.length, 'length', 2),
          ),
        );

        bloc.add(const MedicineDeleted(id: 'med_1', userId: 'u1'));
        await expectLater(
          bloc.stream,
          emitsThrough(
            isA<MedicineState>()
                .having((s) => s.medicines.length, 'length after delete', 1)
                .having((s) => s.medicines.first.id, 'remaining med', 'med_2'),
          ),
        );
      },
    );
  });
}
