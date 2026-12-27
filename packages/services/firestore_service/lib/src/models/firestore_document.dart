final class FirestoreDocument {
  final String id;
  final Map<String, dynamic> data;

  const FirestoreDocument({required this.id, required this.data});

  T? get<T>(String field) => data[field] as T?;

  @override
  String toString() => 'FirestoreDocument(id: $id, data: $data)';
}
