import 'package:anemia_core/anemia_core.dart';
import 'package:equatable/equatable.dart';

enum AppMedicinesStatus { initial, loading, success, failure }

final class AppMedicinesState extends Equatable {
  final AppMedicinesStatus status;
  final List<MedicineEntity> medicines;
  final String? errorMessage;

  const AppMedicinesState({
    this.status = AppMedicinesStatus.initial,
    this.medicines = const [],
    this.errorMessage,
  });

  /// Returns medicines scheduled for today (1 = Monday, 7 = Sunday)
  List<MedicineEntity> get todayMedicines {
    final todayWeekday = DateTime.now().weekday;
    return medicines.where((m) => m.daysList.contains(todayWeekday)).toList();
  }

  AppMedicinesState copyWith({
    AppMedicinesStatus? status,
    List<MedicineEntity>? medicines,
    String? errorMessage,
  }) {
    return AppMedicinesState(
      status: status ?? this.status,
      medicines: medicines ?? this.medicines,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, medicines, errorMessage];
}
