part of '../anemia_core.dart';

class AnemiaException<T> implements Exception {
  final T code;
  final String? message;

  const AnemiaException({required this.code, this.message});

  static AnemiaException<String> unknown({String? message}) {
    return AnemiaException<String>(code: 'unknown', message: message);
  }

  static AnemiaException fromError(
    Object? error, {
    String? unknownErrorMessage,
  }) {
    if (error is AnemiaException) return error;
    return AnemiaException.unknown(
      message: unknownErrorMessage ?? error?.toString(),
    );
  }

  String get displayMessage => message ?? code.toString();
}

extension AnemiaExceptionMappingExtension on Object {
  AnemiaException toAnemiaException({String? unknownErrorMessage}) {
    return AnemiaException.fromError(
      this,
      unknownErrorMessage: unknownErrorMessage,
    );
  }
}
