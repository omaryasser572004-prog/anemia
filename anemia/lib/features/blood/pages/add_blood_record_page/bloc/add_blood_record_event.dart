import 'package:anemia_core/anemia_core.dart';
import 'package:equatable/equatable.dart';

sealed class AddBloodRecordEvent extends Equatable {
  const AddBloodRecordEvent();

  @override
  List<Object?> get props => [];
}

final class AddBloodRecordSubmitted extends AddBloodRecordEvent {
  final BloodRecordEntity record;

  const AddBloodRecordSubmitted({required this.record});

  @override
  List<Object?> get props => [record];
}

final class AddBloodRecordScanRequested extends AddBloodRecordEvent {
  final String imagePath;

  const AddBloodRecordScanRequested({required this.imagePath});

  @override
  List<Object?> get props => [imagePath];
}
