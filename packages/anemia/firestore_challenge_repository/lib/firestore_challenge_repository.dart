import 'package:anemia_core/anemia_core.dart';
import 'package:firestore_service/firestore_service.dart';

final class FirestoreChallengeRepository implements ChallengeRepository {
  final FirestoreService _firestoreService;
  final AnemiaLogger _logger = const AnemiaLogger(
    'FirestoreChallengeRepository',
  );

  FirestoreChallengeRepository({
    FirestoreService? firestoreService,
    FirebaseFirestore? firestore,
  }) : _firestoreService =
           firestoreService ??
           (firestore != null
               ? FirestoreService(firestore: firestore)
               : FirestoreService());

  static const String _collectionName = 'challenges';

  @override
  Future<void> initialize() async {}

  @override
  Future<List<ChallengeEntity>> getChallenges({required String userId}) async {
    try {
      final docs = await _firestoreService.getDocuments(
        collection: _collectionName,
        filters: [FirestoreFilter.isEqualTo('userId', userId)],
      );

      if (docs.isEmpty) {
        await _initializeDefaultChallenges(userId);
        final freshDocs = await _firestoreService.getDocuments(
          collection: _collectionName,
          filters: [FirestoreFilter.isEqualTo('userId', userId)],
        );
        return freshDocs.map((doc) => _mapDocToEntity(doc)).toList();
      }

      return docs.map((doc) => _mapDocToEntity(doc)).toList();
    } catch (e, s) {
      _logger.error('Failed to get challenges', e, s);
      throw ChallengeRepositoryException(
        code: ChallengeRepositoryExceptionCode.failedToGetChallenges,
        message: 'فشل في جلب التحديات: $e',
      );
    }
  }

  @override
  Future<void> updateProgress({
    required String userId,
    required ChallengeType type,
    required double increment,
  }) async {
    try {
      final docs = await _firestoreService.getDocuments(
        collection: _collectionName,
        filters: [
          FirestoreFilter.isEqualTo('userId', userId),
          FirestoreFilter.isEqualTo('type', type.name),
        ],
      );

      if (docs.isEmpty) return;

      final doc = docs.first;
      final current = (doc.data['currentValue'] as num?)?.toDouble() ?? 0.0;
      final target = (doc.data['targetValue'] as num?)?.toDouble() ?? 1.0;
      final newValue = current + increment;
      final isCompleted = newValue >= target;

      await _firestoreService.updateDocument(
        collection: _collectionName,
        id: doc.id,
        data: {'currentValue': newValue, 'isCompleted': isCompleted},
      );
    } catch (e, s) {
      _logger.error('Failed to update challenge progress', e, s);
      throw ChallengeRepositoryException(
        code: ChallengeRepositoryExceptionCode.failedToUpdateProgress,
        message: 'فشل في تحديث تقدم التحدي: $e',
      );
    }
  }

  @override
  Future<void> setProgress({
    required String userId,
    required ChallengeType type,
    required double value,
  }) async {
    try {
      var docs = await _firestoreService.getDocuments(
        collection: _collectionName,
        filters: [
          FirestoreFilter.isEqualTo('userId', userId),
          FirestoreFilter.isEqualTo('type', type.name),
        ],
      );

      if (docs.isEmpty) {
        await _initializeDefaultChallenges(userId);
        docs = await _firestoreService.getDocuments(
          collection: _collectionName,
          filters: [
            FirestoreFilter.isEqualTo('userId', userId),
            FirestoreFilter.isEqualTo('type', type.name),
          ],
        );
      }

      if (docs.isEmpty) return;

      final doc = docs.first;
      final target = (doc.data['targetValue'] as num?)?.toDouble() ?? 1.0;
      final isCompleted = value >= target;

      await _firestoreService.updateDocument(
        collection: _collectionName,
        id: doc.id,
        data: {'currentValue': value, 'isCompleted': isCompleted},
      );
    } catch (e, s) {
      _logger.error('Failed to set challenge progress', e, s);
      throw ChallengeRepositoryException(
        code: ChallengeRepositoryExceptionCode.failedToUpdateProgress,
        message: 'فشل في تحديث تقدم التحدي: $e',
      );
    }
  }

  Future<void> _initializeDefaultChallenges(String userId) async {
    final defaults = [
      ChallengeEntity(
        id: '${userId}_ch_blood',
        title: 'متتبع تحاليل الدم',
        description: 'سجل 3 تحاليل دم في التطبيق للمتابعة الدورية',
        targetValue: 3.0,
        currentValue: 0.0,
        isCompleted: false,
        type: ChallengeType.bloodTest,
        badgeIcon: '🩸',
      ),
      ChallengeEntity(
        id: '${userId}_ch_med',
        title: 'بطل الالتزام بالدواء',
        description: 'التزم بتناول أدويتك بانتظام لمدة 7 أيام متتالية',
        targetValue: 7.0,
        currentValue: 0.0,
        isCompleted: false,
        type: ChallengeType.medicine,
        badgeIcon: '💊',
      ),
      ChallengeEntity(
        id: '${userId}_ch_hb',
        title: 'رافع الهيموجلوبين',
        description: 'حقق تحسناً بمقدار نقطة واحدة في الهيموجلوبين',
        targetValue: 1.0,
        currentValue: 0.0,
        isCompleted: false,
        type: ChallengeType.hbImprovement,
        badgeIcon: '📈',
      ),
    ];

    final documents = defaults.map((ch) {
      final map = _mapEntityToMap(ch);
      map['userId'] = userId;
      return FirestoreDocument(id: ch.id, data: map);
    }).toList();

    await _firestoreService.batchSet(
      collection: _collectionName,
      documents: documents,
    );
  }

  ChallengeEntity _mapDocToEntity(FirestoreDocument doc) {
    final map = doc.data;
    return ChallengeEntity(
      id: doc.id.isNotEmpty ? doc.id : (map['id'] as String? ?? ''),
      title: map['title'] as String? ?? '',
      description: map['description'] as String? ?? '',
      targetValue: (map['targetValue'] as num?)?.toDouble() ?? 1.0,
      currentValue: (map['currentValue'] as num?)?.toDouble() ?? 0.0,
      isCompleted: map['isCompleted'] as bool? ?? false,
      type: ChallengeType.fromString(map['type'] as String? ?? ''),
      badgeIcon: map['badgeIcon'] as String? ?? '🏆',
    );
  }

  Map<String, dynamic> _mapEntityToMap(ChallengeEntity entity) {
    return {
      'id': entity.id,
      'title': entity.title,
      'description': entity.description,
      'targetValue': entity.targetValue,
      'currentValue': entity.currentValue,
      'isCompleted': entity.isCompleted,
      'type': entity.type.name,
      'badgeIcon': entity.badgeIcon,
    };
  }
}
