import 'package:anemia_core/anemia_core.dart';
import 'package:firestore_service/firestore_service.dart';

final class FirestoreMedicineRepository implements MedicineRepository {
  final FirestoreService _firestoreService;
  final AnemiaLogger _logger = const AnemiaLogger(
    'FirestoreMedicineRepository',
  );

  FirestoreMedicineRepository({
    FirestoreService? firestoreService,
    FirebaseFirestore? firestore,
  }) : _firestoreService =
           firestoreService ??
           (firestore != null
               ? FirestoreService(firestore: firestore)
               : FirestoreService());

  static const String _collectionName = 'medicines';

  @override
  Future<void> initialize() async {}

  @override
  Future<List<MedicineEntity>> getMedicines({required String userId}) async {
    try {
      final docs = await _firestoreService.getDocuments(
        collection: _collectionName,
        filters: [FirestoreFilter.isEqualTo('userId', userId)],
      );

      final medicines = docs.map((doc) => _mapDocToEntity(doc)).toList();
      medicines.sort((a, b) => a.name.compareTo(b.name));
      return medicines;
    } catch (e, s) {
      _logger.error('Failed to get medicines', e, s);
      throw MedicineRepositoryException(
        code: MedicineRepositoryExceptionCode.failedToGetMedicines,
        message: 'فشل في جلب الأدوية: $e',
      );
    }
  }

  @override
  Future<void> addMedicine({required MedicineEntity medicine}) async {
    try {
      await _firestoreService.setDocument(
        collection: _collectionName,
        id: medicine.id,
        data: _mapEntityToMap(medicine),
      );
    } catch (e, s) {
      _logger.error('Failed to add medicine', e, s);
      throw MedicineRepositoryException(
        code: MedicineRepositoryExceptionCode.failedToAddMedicine,
        message: 'فشل في إضافة الدواء: $e',
      );
    }
  }

  @override
  Future<void> updateMedicine({required MedicineEntity medicine}) async {
    try {
      await _firestoreService.updateDocument(
        collection: _collectionName,
        id: medicine.id,
        data: _mapEntityToMap(medicine),
      );
    } catch (e, s) {
      _logger.error('Failed to update medicine', e, s);
      throw MedicineRepositoryException(
        code: MedicineRepositoryExceptionCode.failedToUpdateMedicine,
        message: 'فشل في تحديث الدواء: $e',
      );
    }
  }

  @override
  Future<void> deleteMedicine({
    required String id,
    required String userId,
  }) async {
    try {
      await _firestoreService.deleteDocument(
        collection: _collectionName,
        id: id,
      );
    } catch (e, s) {
      _logger.error('Failed to delete medicine', e, s);
      throw MedicineRepositoryException(
        code: MedicineRepositoryExceptionCode.failedToDeleteMedicine,
        message: 'فشل في حذف الدواء: $e',
      );
    }
  }

  @override
  Future<void> toggleMedicineTaken({
    required String id,
    required bool isTaken,
  }) async {
    try {
      final doc = await _firestoreService.getDocument(
        collection: _collectionName,
        id: id,
      );
      if (doc == null) {
        throw MedicineRepositoryException(
          code: MedicineRepositoryExceptionCode.failedToToggleMedicineTaken,
          message: 'الدواء غير موجود',
        );
      }

      final entity = _mapDocToEntity(doc);
      final now = DateTime.now();
      final newStreak = isTaken
          ? entity.calculateStreakOnTaken(takenAt: now)
          : (entity.streakDays > 0 ? entity.streakDays - 1 : 0);

      await _firestoreService.updateDocument(
        collection: _collectionName,
        id: id,
        data: {
          'isTakenToday': isTaken,
          'streakDays': newStreak,
          'lastTakenAt': isTaken ? now.toIso8601String() : null,
        },
      );
    } catch (e, s) {
      _logger.error('Failed to toggle medicine taken', e, s);
      throw MedicineRepositoryException(
        code: MedicineRepositoryExceptionCode.failedToToggleMedicineTaken,
        message: 'فشل في تحديث حالة أخذ الدواء: $e',
      );
    }
  }

  MedicineEntity _mapDocToEntity(FirestoreDocument doc) {
    final map = doc.data;
    DateTime? lastTakenAt;
    final rawLastTaken = map['lastTakenAt'];
    if (rawLastTaken != null) {
      if (rawLastTaken is DateTime) {
        lastTakenAt = rawLastTaken;
      } else if (rawLastTaken is String && rawLastTaken.isNotEmpty) {
        lastTakenAt = DateTime.tryParse(rawLastTaken);
      }
    }

    final bool isTakenToday;
    if (lastTakenAt != null) {
      final now = DateTime.now();
      isTakenToday =
          lastTakenAt.year == now.year &&
          lastTakenAt.month == now.month &&
          lastTakenAt.day == now.day;
    } else {
      isTakenToday = map['isTakenToday'] as bool? ?? false;
    }

    return MedicineEntity(
      id: doc.id.isNotEmpty ? doc.id : (map['id'] as String? ?? ''),
      userId: map['userId'] as String? ?? '',
      name: map['name'] as String? ?? '',
      dose: map['dose'] as String? ?? '',
      time: map['time'] as String? ?? '',
      daysList: List<int>.from(
        map['daysList'] as List? ?? [1, 2, 3, 4, 5, 6, 7],
      ),
      isTakenToday: isTakenToday,
      streakDays: (map['streakDays'] as num?)?.toInt() ?? 0,
      lastTakenAt: lastTakenAt,
    );
  }

  Map<String, dynamic> _mapEntityToMap(MedicineEntity entity) {
    return {
      'id': entity.id,
      'userId': entity.userId,
      'name': entity.name,
      'dose': entity.dose,
      'time': entity.time,
      'daysList': entity.daysList,
      'isTakenToday': entity.isTakenToday,
      'streakDays': entity.streakDays,
      'lastTakenAt': entity.lastTakenAt?.toIso8601String(),
    };
  }
}
