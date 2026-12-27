import 'package:anemia_core/anemia_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'models/firestore_document.dart';
import 'models/firestore_filter.dart';

class FirestoreService {
  final FirebaseFirestore _firestore;
  final AnemiaLogger _logger = const AnemiaLogger('FirestoreService');

  FirestoreService({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  FirebaseFirestore get firestore => _firestore;

  Future<void> initialize() async {}

  CollectionReference<Map<String, dynamic>> collection(String path) =>
      _firestore.collection(path);

  DocumentReference<Map<String, dynamic>> doc(String collection, String id) =>
      _firestore.collection(collection).doc(id);

  WriteBatch batch() => _firestore.batch();

  Future<FirestoreDocument?> getDocument({
    required String collection,
    required String id,
  }) async {
    try {
      final snapshot = await _firestore.collection(collection).doc(id).get();
      if (!snapshot.exists || snapshot.data() == null) {
        return null;
      }
      return FirestoreDocument(id: snapshot.id, data: snapshot.data()!);
    } catch (e, s) {
      _logger.error('Failed to get document [$collection/$id]', e, s);
      rethrow;
    }
  }

  Future<Map<String, dynamic>?> getDocumentData({
    required String collection,
    required String id,
  }) async {
    final doc = await getDocument(collection: collection, id: id);
    return doc?.data;
  }

  Future<void> setDocument({
    required String collection,
    required String id,
    required Map<String, dynamic> data,
    bool merge = false,
  }) async {
    try {
      await _firestore
          .collection(collection)
          .doc(id)
          .set(data, SetOptions(merge: merge));
    } catch (e, s) {
      _logger.error('Failed to set document [$collection/$id]', e, s);
      rethrow;
    }
  }

  Future<void> updateDocument({
    required String collection,
    required String id,
    required Map<String, dynamic> data,
  }) async {
    try {
      await _firestore.collection(collection).doc(id).update(data);
    } catch (e, s) {
      _logger.error('Failed to update document [$collection/$id]', e, s);
      rethrow;
    }
  }

  Future<void> deleteDocument({
    required String collection,
    required String id,
  }) async {
    try {
      await _firestore.collection(collection).doc(id).delete();
    } catch (e, s) {
      _logger.error('Failed to delete document [$collection/$id]', e, s);
      rethrow;
    }
  }

  Future<List<FirestoreDocument>> getDocuments({
    required String collection,
    List<FirestoreFilter> filters = const [],
    String? orderBy,
    bool descending = false,
    int? limit,
  }) async {
    try {
      Query<Map<String, dynamic>> query = _firestore.collection(collection);

      for (final filter in filters) {
        switch (filter.operator) {
          case FirestoreFilterOperator.isEqualTo:
            query = query.where(filter.field, isEqualTo: filter.value);
            break;
          case FirestoreFilterOperator.isNotEqualTo:
            query = query.where(filter.field, isNotEqualTo: filter.value);
            break;
          case FirestoreFilterOperator.isLessThan:
            query = query.where(filter.field, isLessThan: filter.value);
            break;
          case FirestoreFilterOperator.isLessThanOrEqualTo:
            query = query.where(
              filter.field,
              isLessThanOrEqualTo: filter.value,
            );
            break;
          case FirestoreFilterOperator.isGreaterThan:
            query = query.where(filter.field, isGreaterThan: filter.value);
            break;
          case FirestoreFilterOperator.isGreaterThanOrEqualTo:
            query = query.where(
              filter.field,
              isGreaterThanOrEqualTo: filter.value,
            );
            break;
          case FirestoreFilterOperator.arrayContains:
            query = query.where(filter.field, arrayContains: filter.value);
            break;
          case FirestoreFilterOperator.arrayContainsAny:
            query = query.where(
              filter.field,
              arrayContainsAny: filter.value as List<Object?>?,
            );
            break;
          case FirestoreFilterOperator.whereIn:
            query = query.where(
              filter.field,
              whereIn: filter.value as List<Object?>?,
            );
            break;
          case FirestoreFilterOperator.whereNotIn:
            query = query.where(
              filter.field,
              whereNotIn: filter.value as List<Object?>?,
            );
            break;
          case FirestoreFilterOperator.isNull:
            query = query.where(filter.field, isNull: true);
            break;
        }
      }

      if (orderBy != null) {
        query = query.orderBy(orderBy, descending: descending);
      }

      if (limit != null) {
        query = query.limit(limit);
      }

      final snapshot = await query.get();
      return snapshot.docs
          .map((d) => FirestoreDocument(id: d.id, data: d.data()))
          .toList();
    } catch (e, s) {
      _logger.error('Failed to query documents in [$collection]', e, s);
      rethrow;
    }
  }

  Future<void> deleteDocumentsWhere({
    required String collection,
    required String field,
    required Object value,
  }) async {
    try {
      final snapshot = await _firestore
          .collection(collection)
          .where(field, isEqualTo: value)
          .get();

      if (snapshot.docs.isEmpty) return;

      final batch = _firestore.batch();
      for (final doc in snapshot.docs) {
        batch.delete(doc.reference);
      }
      await batch.commit();
    } catch (e, s) {
      _logger.error(
        'Failed to batch delete in [$collection] where $field=$value',
        e,
        s,
      );
      rethrow;
    }
  }

  Future<void> batchSet({
    required String collection,
    required List<FirestoreDocument> documents,
  }) async {
    try {
      final batch = _firestore.batch();
      for (final doc in documents) {
        final docRef = _firestore.collection(collection).doc(doc.id);
        batch.set(docRef, doc.data);
      }
      await batch.commit();
    } catch (e, s) {
      _logger.error('Failed to batch set in [$collection]', e, s);
      rethrow;
    }
  }
}
