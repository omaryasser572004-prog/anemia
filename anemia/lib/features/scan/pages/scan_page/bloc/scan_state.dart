part of 'scan_bloc.dart';

enum ScanStatus { initial, saving, success, failure }

final class ScanState extends Equatable {
  final ScanStatus status;
  final String? errorMessage;

  const ScanState({this.status = ScanStatus.initial, this.errorMessage});

  ScanState copyWith({ScanStatus? status, String? Function()? errorMessage}) {
    return ScanState(
      status: status ?? this.status,
      errorMessage: errorMessage != null ? errorMessage() : this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage];
}
