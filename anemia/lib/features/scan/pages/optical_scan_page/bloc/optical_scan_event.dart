part of 'optical_scan_bloc.dart';

sealed class OpticalScanEvent extends Equatable {
  const OpticalScanEvent();

  @override
  List<Object?> get props => [];
}

final class OpticalScanTargetChanged extends OpticalScanEvent {
  final OpticalScreeningTarget target;

  const OpticalScanTargetChanged(this.target);

  @override
  List<Object?> get props => [target];
}

final class OpticalScanImagePicked extends OpticalScanEvent {
  final String imagePath;

  const OpticalScanImagePicked(this.imagePath);

  @override
  List<Object?> get props => [imagePath];
}

final class OpticalScanImageCleared extends OpticalScanEvent {
  const OpticalScanImageCleared();
}

final class OpticalScanAnalyzeRequested extends OpticalScanEvent {
  final String languageCode;

  const OpticalScanAnalyzeRequested({required this.languageCode});

  @override
  List<Object?> get props => [languageCode];
}
