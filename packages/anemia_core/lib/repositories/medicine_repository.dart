part of '../anemia_core.dart';

enum MedicineRepositoryExceptionCode {
  unknown,
  failedToGetMedicines,
  failedToAddMedicine,
  failedToUpdateMedicine,
  failedToDeleteMedicine,
  failedToToggleMedicineTaken,
  medicineNotFound,
}

final class MedicineRepositoryException
    extends AnemiaException<MedicineRepositoryExceptionCode> {
  MedicineRepositoryException({required super.code, super.message});
}

abstract interface class MedicineRepository {
  Future<void> initialize();

  Future<List<MedicineEntity>> getMedicines({required String userId});

  Future<void> addMedicine({required MedicineEntity medicine});

  Future<void> updateMedicine({required MedicineEntity medicine});

  Future<void> deleteMedicine({required String id, required String userId});

  Future<void> toggleMedicineTaken({required String id, required bool isTaken});
}
