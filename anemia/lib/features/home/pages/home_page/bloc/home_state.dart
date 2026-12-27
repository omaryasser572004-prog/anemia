part of 'home_bloc.dart';

sealed class HomePresentationEvent extends Equatable {
  const HomePresentationEvent();

  @override
  List<Object?> get props => [];
}

final class HomeSymptomLoggedPresentationEvent extends HomePresentationEvent {
  final String label;

  const HomeSymptomLoggedPresentationEvent(this.label);

  @override
  List<Object?> get props => [label];
}

final class HomeErrorPresentationEvent extends HomePresentationEvent {
  final String message;

  const HomeErrorPresentationEvent(this.message);

  @override
  List<Object?> get props => [message];
}

enum HomeStatus { initial, loading, success, failure }

final class HomeState extends Equatable {
  final HomeStatus status;
  final BloodRecordEntity? latestBloodRecord;
  final List<BloodRecordEntity> recentBloodRecords;
  final List<MedicineEntity> todayMedicines;
  final SymptomRecordEntity? todaySymptom;
  final ChallengeEntity? dailyChallenge;
  final bool hasAiScan;
  final String? errorMessage;

  const HomeState({
    this.status = HomeStatus.initial,
    this.latestBloodRecord,
    this.recentBloodRecords = const [],
    this.todayMedicines = const [],
    this.todaySymptom,
    this.dailyChallenge,
    this.hasAiScan = false,
    this.errorMessage,
  });

  bool get isStage1Completed => hasAiScan || todaySymptom != null;
  bool get isStage2Completed => latestBloodRecord != null;
  bool get isStage3Completed => todayMedicines.isNotEmpty;

  int get completedStagesCount {
    var count = 0;
    if (isStage1Completed) count++;
    if (isStage2Completed) count++;
    if (isStage3Completed) count++;
    return count;
  }

  HomeState copyWith({
    HomeStatus? status,
    BloodRecordEntity? latestBloodRecord,
    List<BloodRecordEntity>? recentBloodRecords,
    List<MedicineEntity>? todayMedicines,
    SymptomRecordEntity? todaySymptom,
    ChallengeEntity? dailyChallenge,
    bool? hasAiScan,
    String? errorMessage,
  }) {
    return HomeState(
      status: status ?? this.status,
      latestBloodRecord: latestBloodRecord ?? this.latestBloodRecord,
      recentBloodRecords: recentBloodRecords ?? this.recentBloodRecords,
      todayMedicines: todayMedicines ?? this.todayMedicines,
      todaySymptom: todaySymptom ?? this.todaySymptom,
      dailyChallenge: dailyChallenge ?? this.dailyChallenge,
      hasAiScan: hasAiScan ?? this.hasAiScan,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    latestBloodRecord,
    recentBloodRecords,
    todayMedicines,
    todaySymptom,
    dailyChallenge,
    hasAiScan,
    errorMessage,
  ];
}
