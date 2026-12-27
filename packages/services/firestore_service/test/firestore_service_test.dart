import 'package:firestore_service/firestore_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FirestoreDocument', () {
    test('instantiates with id and data correctly', () {
      const doc = FirestoreDocument(
        id: 'doc_123',
        data: {'name': 'test', 'value': 42},
      );

      expect(doc.id, equals('doc_123'));
      expect(doc.data['name'], equals('test'));
      expect(doc.get<int>('value'), equals(42));
      expect(doc.get<String>('name'), equals('test'));
      expect(doc.get<bool>('missing'), isNull);
    });
  });

  group('FirestoreFilter', () {
    test('creates equality filter correctly', () {
      const filter = FirestoreFilter.isEqualTo('userId', 'u123');
      expect(filter.field, equals('userId'));
      expect(filter.operator, equals(FirestoreFilterOperator.isEqualTo));
      expect(filter.value, equals('u123'));
    });

    test('creates comparison and array filters correctly', () {
      const gte = FirestoreFilter.isGreaterThanOrEqualTo('date', '2026-01-01');
      expect(
        gte.operator,
        equals(FirestoreFilterOperator.isGreaterThanOrEqualTo),
      );

      const arr = FirestoreFilter.arrayContains('tags', 'iron');
      expect(arr.operator, equals(FirestoreFilterOperator.arrayContains));
    });
  });
}
