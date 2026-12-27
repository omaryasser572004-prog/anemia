import 'package:anemia_ui/anemia_ui.dart';
import 'package:firebase_authentication_repository/firebase_authentication_repository.dart';
import 'package:firestore_blood_repository/firestore_blood_repository.dart';
import 'package:firestore_challenge_repository/firestore_challenge_repository.dart';
import 'package:firestore_medicine_repository/firestore_medicine_repository.dart';
import 'package:firestore_service/firestore_service.dart';
import 'package:firestore_symptom_repository/firestore_symptom_repository.dart';
import 'package:flutter_secure_storage_cache_repository/flutter_secure_storage_cache_repository.dart';
import 'package:gemini_diet_repository/gemini_diet_repository.dart';
import 'package:local_notification_service/local_notification_service.dart';
import 'package:ml_kit_service/ml_kit_service.dart';
import 'package:report_service/report_service.dart';

import '../../core/services/optical_screening_service.dart';
import '../../core/utils/env.dart';
import '../models/app_repositories.dart';

final class RepositoriesFactory {
  RepositoriesFactory._();

  static late final String initialLanguageCode;

  static Future<CacheRepository>? _cacheRepositoryFuture;
  static Future<FirestoreService>? _firestoreServiceFuture;
  static Future<LocalNotificationService>? _localNotificationServiceFuture;

  static String _defaultLanguageCode() {
    final supportedLocales = LocaleSettings.instance.supportedLocalesRaw;
    return supportedLocales.contains('ar') ? 'ar' : supportedLocales.first;
  }

  static Future<CacheRepository> _initCacheRepository() {
    return _cacheRepositoryFuture ??= () async {
      final cacheRepository = FlutterSecureStorageCacheRepository();
      await cacheRepository.initialize();
      return cacheRepository;
    }();
  }

  static Future<FirestoreService> _initFirestoreService() {
    return _firestoreServiceFuture ??= () async {
      final firestoreService = FirestoreService();
      await firestoreService.initialize();
      return firestoreService;
    }();
  }

  static Future<AuthenticationRepository> _initAuthenticationRepository(
    FirestoreService firestoreService,
    CacheRepository cacheRepository,
  ) async {
    final authenticationRepository = FirebaseAuthenticationRepository(
      firestoreService: firestoreService,
      cacheRepository: cacheRepository,
    );
    await authenticationRepository.initialize();
    return authenticationRepository;
  }

  static Future<BloodRepository> _initBloodRepository(
    FirestoreService firestoreService,
  ) async {
    final bloodRepository = FirestoreBloodRepository(
      firestoreService: firestoreService,
    );
    await bloodRepository.initialize();
    return bloodRepository;
  }

  static Future<MedicineRepository> _initMedicineRepository(
    FirestoreService firestoreService,
  ) async {
    final medicineRepository = FirestoreMedicineRepository(
      firestoreService: firestoreService,
    );
    await medicineRepository.initialize();
    return medicineRepository;
  }

  static Future<ChallengeRepository> _initChallengeRepository(
    FirestoreService firestoreService,
  ) async {
    final challengeRepository = FirestoreChallengeRepository(
      firestoreService: firestoreService,
    );
    await challengeRepository.initialize();
    return challengeRepository;
  }

  static Future<SymptomRepository> _initSymptomRepository(
    FirestoreService firestoreService,
  ) async {
    final symptomRepository = FirestoreSymptomRepository(
      firestoreService: firestoreService,
    );
    await symptomRepository.initialize();
    return symptomRepository;
  }

  static Future<DietRepository> _initDietRepository() async {
    const geminiApiKey = Env.geminiApiKey;
    final dietRepository = GeminiDietRepository(
      apiKey: geminiApiKey.isNotEmpty ? geminiApiKey : null,
    );
    await dietRepository.initialize();
    return dietRepository;
  }

  static Future<LocalNotificationService> _initLocalNotificationService() {
    return _localNotificationServiceFuture ??= () async {
      final localNotificationService = LocalNotificationService();
      await localNotificationService.init(
        snoozeTitle: t.medicine.snoozeTitle,
        snoozeBody: t.medicine.snoozeBody,
        snoozeActionTitle: t.medicine.snoozeAction,
      );
      return localNotificationService;
    }();
  }

  static MLKitService _initMLKitService() => MLKitService();

  static ReportService _initReportService() => const ReportService();

  static OpticalScreeningService _initOpticalScreeningService() {
    const geminiApiKey = Env.geminiApiKey;
    return OpticalScreeningService(
      apiKey: geminiApiKey.isNotEmpty ? geminiApiKey : null,
    );
  }

  static Future<AppRepositories> create() => initRepositories();

  static Future<AppRepositories> initRepositories() async {
    final cacheRepository = await _initCacheRepository();

    initialLanguageCode =
        await cacheRepository.get(CacheKeys.locale) ?? _defaultLanguageCode();

    final firestoreService = await _initFirestoreService();

    final authenticationRepositoryFuture = _initAuthenticationRepository(
      firestoreService,
      cacheRepository,
    );
    final bloodRepositoryFuture = _initBloodRepository(firestoreService);
    final medicineRepositoryFuture = _initMedicineRepository(firestoreService);
    final challengeRepositoryFuture = _initChallengeRepository(
      firestoreService,
    );
    final symptomRepositoryFuture = _initSymptomRepository(firestoreService);
    final dietRepositoryFuture = _initDietRepository();
    final localNotificationServiceFuture = _initLocalNotificationService();
    final mlKitService = _initMLKitService();
    final reportService = _initReportService();
    final opticalScreeningService = _initOpticalScreeningService();

    final authenticationRepository = await authenticationRepositoryFuture;
    final bloodRepository = await bloodRepositoryFuture;
    final medicineRepository = await medicineRepositoryFuture;
    final challengeRepository = await challengeRepositoryFuture;
    final symptomRepository = await symptomRepositoryFuture;
    final dietRepository = await dietRepositoryFuture;
    final localNotificationService = await localNotificationServiceFuture;

    return AppRepositories(
      cacheRepository: cacheRepository,
      authenticationRepository: authenticationRepository,
      bloodRepository: bloodRepository,
      medicineRepository: medicineRepository,
      challengeRepository: challengeRepository,
      symptomRepository: symptomRepository,
      dietRepository: dietRepository,
      firestoreService: firestoreService,
      localNotificationService: localNotificationService,
      mlKitService: mlKitService,
      reportService: reportService,
      opticalScreeningService: opticalScreeningService,
    );
  }
}
