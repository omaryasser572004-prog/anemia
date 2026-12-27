import 'package:anemia_core/anemia_core.dart';
import 'package:firestore_service/firestore_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_notification_service/local_notification_service.dart';
import 'package:ml_kit_service/ml_kit_service.dart';
import 'package:report_service/report_service.dart';

import '../../core/services/optical_screening_service.dart';

final class AppRepositories {
  final CacheRepository cacheRepository;
  final AuthenticationRepository authenticationRepository;
  final BloodRepository bloodRepository;
  final MedicineRepository medicineRepository;
  final ChallengeRepository challengeRepository;
  final SymptomRepository symptomRepository;
  final DietRepository dietRepository;

  // Services
  final FirestoreService firestoreService;
  final LocalNotificationService localNotificationService;
  final MLKitService mlKitService;
  final ReportService reportService;
  final OpticalScreeningService opticalScreeningService;

  const AppRepositories({
    required this.cacheRepository,
    required this.authenticationRepository,
    required this.bloodRepository,
    required this.medicineRepository,
    required this.challengeRepository,
    required this.symptomRepository,
    required this.dietRepository,
    required this.firestoreService,
    required this.localNotificationService,
    required this.mlKitService,
    required this.reportService,
    required this.opticalScreeningService,
  });

  List<RepositoryProvider<Object>> toProviders() {
    return [
      RepositoryProvider<CacheRepository>.value(value: cacheRepository),
      RepositoryProvider<AuthenticationRepository>.value(
        value: authenticationRepository,
      ),
      RepositoryProvider<BloodRepository>.value(value: bloodRepository),
      RepositoryProvider<MedicineRepository>.value(value: medicineRepository),
      RepositoryProvider<ChallengeRepository>.value(value: challengeRepository),
      RepositoryProvider<SymptomRepository>.value(value: symptomRepository),
      RepositoryProvider<DietRepository>.value(value: dietRepository),
      RepositoryProvider<FirestoreService>.value(value: firestoreService),
      RepositoryProvider<LocalNotificationService>.value(
        value: localNotificationService,
      ),
      RepositoryProvider<MLKitService>.value(value: mlKitService),
      RepositoryProvider<ReportService>.value(value: reportService),
      RepositoryProvider<OpticalScreeningService>.value(
        value: opticalScreeningService,
      ),
    ];
  }
}
