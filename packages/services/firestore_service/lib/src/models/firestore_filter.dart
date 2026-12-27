enum FirestoreFilterOperator {
  isEqualTo,
  isNotEqualTo,
  isLessThan,
  isLessThanOrEqualTo,
  isGreaterThan,
  isGreaterThanOrEqualTo,
  arrayContains,
  arrayContainsAny,
  whereIn,
  whereNotIn,
  isNull,
}

final class FirestoreFilter {
  final String field;
  final FirestoreFilterOperator operator;
  final Object? value;

  const FirestoreFilter(this.field, this.operator, [this.value]);

  const FirestoreFilter.isEqualTo(this.field, Object this.value)
    : operator = FirestoreFilterOperator.isEqualTo;

  const FirestoreFilter.isNotEqualTo(this.field, Object this.value)
    : operator = FirestoreFilterOperator.isNotEqualTo;

  const FirestoreFilter.isGreaterThan(this.field, Object this.value)
    : operator = FirestoreFilterOperator.isGreaterThan;

  const FirestoreFilter.isGreaterThanOrEqualTo(this.field, Object this.value)
    : operator = FirestoreFilterOperator.isGreaterThanOrEqualTo;

  const FirestoreFilter.isLessThan(this.field, Object this.value)
    : operator = FirestoreFilterOperator.isLessThan;

  const FirestoreFilter.isLessThanOrEqualTo(this.field, Object this.value)
    : operator = FirestoreFilterOperator.isLessThanOrEqualTo;

  const FirestoreFilter.arrayContains(this.field, Object this.value)
    : operator = FirestoreFilterOperator.arrayContains;

  const FirestoreFilter.whereIn(this.field, List<Object?> this.value)
    : operator = FirestoreFilterOperator.whereIn;

  const FirestoreFilter.isNull(this.field)
    : operator = FirestoreFilterOperator.isNull,
      value = null;
}
