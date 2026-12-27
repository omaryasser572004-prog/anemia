import 'package:anemia_core/anemia_core.dart';
import 'package:firestore_service/firestore_service.dart';

final class FirestoreSymptomRepository implements SymptomRepository {
  final FirestoreService _firestoreService;
  final AnemiaLogger _logger = const AnemiaLogger('FirestoreSymptomRepository');

  FirestoreSymptomRepository({
    FirestoreService? firestoreService,
    FirebaseFirestore? firestore,
  }) : _firestoreService =
           firestoreService ??
           (firestore != null
               ? FirestoreService(firestore: firestore)
               : FirestoreService());

  static const String _collectionName = 'symptoms';

  @override
  Future<void> initialize() async {}

  @override
  Future<SymptomRecordEntity?> getTodaySymptom({required String userId}) async {
    try {
      final now = DateTime.now();
      final startOfDay = DateTime(now.year, now.month, now.day);
      final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);

      final docs = await _firestoreService.getDocuments(
        collection: _collectionName,
        filters: [FirestoreFilter.isEqualTo('userId', userId)],
      );

      if (docs.isEmpty) return null;

      final todaySymptoms = docs
          .map(_mapDocToEntity)
          .where(
            (s) => !s.date.isBefore(startOfDay) && !s.date.isAfter(endOfDay),
          )
          .toList();

      if (todaySymptoms.isEmpty) return null;

      todaySymptoms.sort((a, b) => b.date.compareTo(a.date));
      return todaySymptoms.first;
    } catch (e, s) {
      _logger.error('Failed to get today symptom', e, s);
      throw SymptomRepositoryException(
        code: SymptomRepositoryExceptionCode.failedToGetTodaySymptoms,
        message: 'فشل في جلب أعراض اليوم: $e',
      );
    }
  }

  SymptomRecordEntity _mapDocToEntity(FirestoreDocument doc) {
    final map = doc.data;
    final rawDate = map['date'];
    DateTime date;
    if (rawDate is Timestamp) {
      date = rawDate.toDate();
    } else if (rawDate is String) {
      date = DateTime.tryParse(rawDate) ?? DateTime.now();
    } else {
      date = DateTime.now();
    }

    return SymptomRecordEntity(
      id: doc.id.isNotEmpty ? doc.id : (map['id'] as String? ?? ''),
      userId: map['userId'] as String? ?? '',
      emoji: map['emoji'] as String? ?? '😊',
      label: map['label'] as String? ?? 'جيد',
      date: date,
    );
  }

  @override
  Future<void> logSymptom({
    required String userId,
    required String emoji,
    required String label,
  }) async {
    try {
      final id = '${userId}_${DateTime.now().millisecondsSinceEpoch}';
      await _firestoreService.setDocument(
        collection: _collectionName,
        id: id,
        data: {
          'id': id,
          'userId': userId,
          'emoji': emoji,
          'label': label,
          'date': DateTime.now().toIso8601String(),
          'createdAt': FieldValue.serverTimestamp(),
        },
      );
    } catch (e, s) {
      _logger.error('Failed to log symptom', e, s);
      throw SymptomRepositoryException(
        code: SymptomRepositoryExceptionCode.failedToLogSymptom,
        message: 'فشل في تسجيل العَرَض: $e',
      );
    }
  }
}
