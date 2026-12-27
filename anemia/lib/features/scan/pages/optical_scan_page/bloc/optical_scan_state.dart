part of 'optical_scan_bloc.dart';

enum OpticalScanStatus { initial, analyzing, success, error }

final class OpticalScanState extends Equatable {
  final OpticalScreeningTarget currentTarget;
  final String? imagePath;
  final OpticalScanStatus status;
  final OpticalScreeningResult? result;
  final String? errorMessage;

  const OpticalScanState({
    this.currentTarget = OpticalScreeningTarget.eyeConjunctiva,
    this.imagePath,
    this.status = OpticalScanStatus.initial,
    this.result,
    this.errorMessage,
  });

  bool get isAnalyzing => status == OpticalScanStatus.analyzing;

  OpticalScanState copyWith({
    OpticalScreeningTarget? currentTarget,
    String? imagePath,
    bool clearImagePath = false,
    OpticalScanStatus? status,
    OpticalScreeningResult? result,
    bool clearResult = false,
    String? errorMessage,
    bool clearError = false,
  }) {
    return OpticalScanState(
      currentTarget: currentTarget ?? this.currentTarget,
      imagePath: clearImagePath ? null : (imagePath ?? this.imagePath),
      status: status ?? this.status,
      result: clearResult ? null : (result ?? this.result),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
    currentTarget,
    imagePath,
    status,
    result,
    errorMessage,
  ];
}
