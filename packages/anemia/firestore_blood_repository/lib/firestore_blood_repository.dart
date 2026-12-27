import 'dart:async';

import 'package:anemia_core/anemia_core.dart';
import 'package:firestore_service/firestore_service.dart';

final class FirestoreBloodRepository implements BloodRepository {
  final FirestoreService _firestoreService;
  final AnemiaLogger _logger = const AnemiaLogger('FirestoreBloodRepository');

  FirestoreBloodRepository({
    FirestoreService? firestoreService,
    FirebaseFirestore? firestore,
  }) : _firestoreService =
           firestoreService ??
           (firestore != null
               ? FirestoreService(firestore: firestore)
               : FirestoreService());

  static const String _collectionName = 'blood_records';
  final StreamController<void> _changesController =
      StreamController<void>.broadcast();
  List<BloodRecordEntity>? _cachedRecords;
  String? _cachedUserId;

  @override
  Stream<void> get changes => _changesController.stream;

  @override
  Future<void> initialize() async {}

  @override
  Future<List<BloodRecordEntity>> getBloodRecords({
    required String userId,
  }) async {
    if (_cachedRecords != null && _cachedUserId == userId) {
      return _cachedRecords!;
    }
    try {
      final docs = await _firestoreService.getDocuments(
        collection: _collectionName,
        filters: [FirestoreFilter.isEqualTo('userId', userId)],
      );

      final records = docs.map((doc) => _mapDocToEntity(doc)).toList();
      records.sort((a, b) => b.date.compareTo(a.date));
      _cachedRecords = records;
      _cachedUserId = userId;
      return records;
    } catch (e, s) {
      _logger.error('Failed to get blood records', e, s);
      throw BloodRepositoryException(
        code: BloodRepositoryExceptionCode.failedToGetBloodRecords,
        message: 'فشل في جلب سجلات الدم: $e',
      );
    }
  }

  @override
  Future<List<BloodRecordEntity>> getLatestRecords({
    required String userId,
    int limit = 5,
  }) async {
    try {
      final records = await getBloodRecords(userId: userId);
      return records.take(limit).toList();
    } catch (e, s) {
      _logger.error('Failed to get latest blood records', e, s);
      throw BloodRepositoryException(
        code: BloodRepositoryExceptionCode.failedToGetLatestRecords,
        message: 'فشل في جلب أحدث سجلات الدم: $e',
      );
    }
  }

  @override
  Future<void> addBloodRecord({required BloodRecordEntity record}) async {
    final previous = _cachedRecords;
    final previousUserId = _cachedUserId;
    final updated = [
      record,
      ...?_cachedRecords?.where((r) => r.id != record.id),
    ]..sort((a, b) => b.date.compareTo(a.date));
    _cachedRecords = updated;
    _cachedUserId = record.userId;
    _changesController.add(null);

    try {
      await _firestoreService.setDocument(
        collection: _collectionName,
        id: record.id,
        data: _mapEntityToMap(record),
      );
    } catch (e, s) {
      _cachedRecords = previous;
      _cachedUserId = previousUserId;
      _changesController.add(null);
      _logger.error('Failed to add blood record', e, s);
      throw BloodRepositoryException(
        code: BloodRepositoryExceptionCode.failedToAddBloodRecord,
        message: 'فشل في إضافة سجل الدم: $e',
      );
    }
  }

  @override
  Future<void> updateBloodRecord({required BloodRecordEntity record}) async {
    final previous = _cachedRecords;
    final previousUserId = _cachedUserId;
    _cachedRecords = _cachedRecords
        ?.map((r) => r.id == record.id ? record : r)
        .toList();
    _cachedUserId = record.userId;
    _changesController.add(null);

    try {
      await _firestoreService.updateDocument(
        collection: _collectionName,
        id: record.id,
        data: _mapEntityToMap(record),
      );
    } catch (e, s) {
      _cachedRecords = previous;
      _cachedUserId = previousUserId;
      _changesController.add(null);
      _logger.error('Failed to update blood record', e, s);
      throw BloodRepositoryException(
        code: BloodRepositoryExceptionCode.failedToUpdateBloodRecord,
        message: 'فشل في تحديث سجل الدم: $e',
      );
    }
  }

  @override
  Future<void> deleteBloodRecord({required String id}) async {
    final previous = _cachedRecords;
    _cachedRecords = _cachedRecords?.where((r) => r.id != id).toList();
    _changesController.add(null);

    try {
      await _firestoreService.deleteDocument(
        collection: _collectionName,
        id: id,
      );
    } catch (e, s) {
      _cachedRecords = previous;
      _changesController.add(null);
      _logger.error('Failed to delete blood record', e, s);
      throw BloodRepositoryException(
        code: BloodRepositoryExceptionCode.failedToDeleteBloodRecord,
        message: 'فشل في حذف سجل الدم: $e',
      );
    }
  }

  BloodRecordEntity _mapDocToEntity(FirestoreDocument doc) {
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

    return BloodRecordEntity(
      id: doc.id.isNotEmpty ? doc.id : (map['id'] as String? ?? ''),
      userId: map['userId'] as String? ?? '',
      date: date,
      hemoglobin: (map['hemoglobin'] as num?)?.toDouble() ?? 0.0,
      rbc: (map['rbc'] as num?)?.toDouble() ?? 0.0,
      mcv: (map['mcv'] as num?)?.toDouble() ?? 0.0,
      ferritin: (map['ferritin'] as num?)?.toDouble() ?? 0.0,
      b12: (map['b12'] as num?)?.toDouble() ?? 0.0,
      hct: (map['hct'] as num?)?.toDouble() ?? 0.0,
      mch: (map['mch'] as num?)?.toDouble() ?? 0.0,
      mchc: (map['mchc'] as num?)?.toDouble() ?? 0.0,
      rdw: (map['rdw'] as num?)?.toDouble() ?? 0.0,
      platelets: (map['platelets'] as num?)?.toDouble() ?? 0.0,
      wbc: (map['wbc'] as num?)?.toDouble() ?? 0.0,
      neutrophils: (map['neutrophils'] as num?)?.toDouble() ?? 0.0,
      lymphocytes: (map['lymphocytes'] as num?)?.toDouble() ?? 0.0,
      monocytes: (map['monocytes'] as num?)?.toDouble() ?? 0.0,
      eosinophils: (map['eosinophils'] as num?)?.toDouble() ?? 0.0,
      basophils: (map['basophils'] as num?)?.toDouble() ?? 0.0,
      notes: map['notes'] as String?,
    );
  }

  Map<String, dynamic> _mapEntityToMap(BloodRecordEntity entity) {
    return {
      'id': entity.id,
      'userId': entity.userId,
      'date': entity.date.toIso8601String(),
      'hemoglobin': entity.hemoglobin,
      'rbc': entity.rbc,
      'mcv': entity.mcv,
      'ferritin': entity.ferritin,
      'b12': entity.b12,
      'hct': entity.hct,
      'mch': entity.mch,
      'mchc': entity.mchc,
      'rdw': entity.rdw,
      'platelets': entity.platelets,
      'wbc': entity.wbc,
      'neutrophils': entity.neutrophils,
      'lymphocytes': entity.lymphocytes,
      'monocytes': entity.monocytes,
      'eosinophils': entity.eosinophils,
      'basophils': entity.basophils,
      'notes': entity.notes,
    };
  }
}
