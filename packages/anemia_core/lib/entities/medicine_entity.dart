part of '../anemia_core.dart';

class MedicineEntity extends Equatable {
  final String id;
  final String userId;
  final String name;
  final String dose;
  final String time; // HH:mm format
  final List<int> daysList; // 1 to 7 where 1 is Monday
  final bool isTakenToday;
  final int streakDays;
  final DateTime? lastTakenAt;

  const MedicineEntity({
    required this.id,
    required this.userId,
    required this.name,
    required this.dose,
    required this.time,
    required this.daysList,
    this.isTakenToday = false,
    this.streakDays = 0,
    this.lastTakenAt,
  });

  /// Returns true if this medicine is scheduled for today (1 = Monday, 7 = Sunday)
  bool get isScheduledForToday => daysList.contains(DateTime.now().weekday);

  /// Calculates the new streak when a dose is taken at [takenAt].
  int calculateStreakOnTaken({DateTime? takenAt}) {
    final now = takenAt ?? DateTime.now();
    if (lastTakenAt == null) {
      return 1;
    }

    // If already taken today
    if (lastTakenAt!.year == now.year &&
        lastTakenAt!.month == now.month &&
        lastTakenAt!.day == now.day) {
      return streakDays > 0 ? streakDays : 1;
    }

    // Find the most recent scheduled day strictly before today
    var checkDate = DateTime(
      now.year,
      now.month,
      now.day,
    ).subtract(const Duration(days: 1));
    DateTime? lastScheduledDate;
    for (var i = 0; i < 7; i++) {
      if (daysList.contains(checkDate.weekday)) {
        lastScheduledDate = checkDate;
        break;
      }
      checkDate = checkDate.subtract(const Duration(days: 1));
    }

    if (lastScheduledDate == null) {
      return streakDays + 1;
    }

    final prevTakenDate = DateTime(
      lastTakenAt!.year,
      lastTakenAt!.month,
      lastTakenAt!.day,
    );

    if (prevTakenDate.isAtSameMomentAs(lastScheduledDate) ||
        prevTakenDate.isAfter(lastScheduledDate)) {
      return streakDays + 1;
    } else {
      return 1;
    }
  }

  static const placeHolder = MedicineEntity(
    id: 'medicine_placeholder',
    userId: 'user_placeholder',
    name: 'أقراص الحديد (Ferrous Sulfate)',
    dose: '1 قرص يومياً',
    time: '08:00',
    daysList: [1, 2, 3, 4, 5, 6, 7],
    isTakenToday: false,
    streakDays: 3,
  );

  MedicineEntity copyWith({
    String? id,
    String? userId,
    String? name,
    String? dose,
    String? time,
    List<int>? daysList,
    bool? isTakenToday,
    int? streakDays,
    DateTime? lastTakenAt,
    bool clearLastTakenAt = false,
  }) {
    return MedicineEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      dose: dose ?? this.dose,
      time: time ?? this.time,
      daysList: daysList ?? this.daysList,
      isTakenToday: isTakenToday ?? this.isTakenToday,
      streakDays: streakDays ?? this.streakDays,
      lastTakenAt: clearLastTakenAt ? null : (lastTakenAt ?? this.lastTakenAt),
    );
  }

  @override
  List<Object?> get props => [
    id,
    userId,
    name,
    dose,
    time,
    daysList,
    isTakenToday,
    streakDays,
    lastTakenAt,
  ];
}
