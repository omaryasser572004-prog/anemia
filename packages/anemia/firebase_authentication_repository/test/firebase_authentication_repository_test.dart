import 'package:anemia_core/anemia_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_authentication_repository/firebase_authentication_repository.dart';
import 'package:firestore_service/firestore_service.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeUser extends Fake implements User {
  final String _uid;
  final String? _email;
  String? _displayName;
  final String? _photoURL;
  bool isDeleted = false;

  FakeUser({
    required String uid,
    String? email,
    String? displayName,
    String? photoURL,
  }) : _uid = uid,
       _email = email,
       _displayName = displayName,
       _photoURL = photoURL;

  @override
  String get uid => _uid;

  @override
  String? get email => _email;

  @override
  String? get displayName => _displayName;

  @override
  String? get photoURL => _photoURL;

  @override
  Future<void> updateDisplayName(String? name) async {
    _displayName = name;
  }

  @override
  Future<void> delete() async {
    isDeleted = true;
  }
}

class FakeUserCredential extends Fake implements UserCredential {
  final User _user;
  FakeUserCredential(this._user);

  @override
  User get user => _user;
}

class FakeFirebaseAuth extends Fake implements FirebaseAuth {
  User? _currentUser;
  bool signedOut = false;

  FakeFirebaseAuth({User? currentUser}) : _currentUser = currentUser;

  @override
  User? get currentUser => _currentUser;

  set currentUser(User? user) => _currentUser = user;

  @override
  Stream<User?> authStateChanges() => Stream.value(_currentUser);

  @override
  Future<UserCredential> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final user = FakeUser(uid: 'registered_uid', email: email);
    _currentUser = user;
    return FakeUserCredential(user);
  }

  @override
  Future<void> signOut() async {
    signedOut = true;
    _currentUser = null;
  }
}

class FakeFirestoreService extends Fake implements FirestoreService {
  final Map<String, Map<String, dynamic>> storage = {};
  bool shouldThrow = false;

  @override
  Future<Map<String, dynamic>?> getDocumentData({
    required String collection,
    required String id,
  }) async {
    if (shouldThrow) throw Exception('Firestore connection failed');
    return storage['$collection/$id'];
  }

  @override
  Future<void> setDocument({
    required String collection,
    required String id,
    required Map<String, dynamic> data,
    bool merge = false,
  }) async {
    if (shouldThrow) throw Exception('Firestore write failed');
    final key = '$collection/$id';
    if (merge && storage.containsKey(key)) {
      storage[key] = {...storage[key]!, ...data};
    } else {
      storage[key] = Map.from(data);
    }
  }

  @override
  Future<void> deleteDocument({
    required String collection,
    required String id,
  }) async {
    storage.remove('$collection/$id');
  }

  @override
  Future<void> deleteDocumentsWhere({
    required String collection,
    required String field,
    required Object value,
  }) async {
    storage.removeWhere(
      (key, val) => key.startsWith('$collection/') && val[field] == value,
    );
  }
}

class FakeCacheRepository extends Fake implements CacheRepository {
  final Map<String, String> cache = {};

  @override
  Future<String?> get(String key) async => cache[key];

  @override
  Future<void> put(String key, String value) async {
    cache[key] = value;
  }

  @override
  Future<void> remove(String key) async {
    cache.remove(key);
  }

  @override
  Future<void> clear() async {
    cache.clear();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeFirebaseAuth fakeAuth;
  late FakeFirestoreService fakeFirestore;
  late FakeCacheRepository fakeCache;
  late FirebaseAuthenticationRepository repository;

  setUp(() {
    fakeAuth = FakeFirebaseAuth();
    fakeFirestore = FakeFirestoreService();
    fakeCache = FakeCacheRepository();
    repository = FirebaseAuthenticationRepository(
      firebaseAuth: fakeAuth,
      firestoreService: fakeFirestore,
      cacheRepository: fakeCache,
    );
  });

  group('FirebaseAuthenticationRepository Lifecycle & User Resolution', () {
    test('initialize completes normally', () async {
      await expectLater(repository.initialize(), completes);
    });

    test('getCurrentUser returns null when no user is signed in', () async {
      fakeAuth.currentUser = null;
      final user = await repository.getCurrentUser();
      expect(user, isNull);
    });

    test('getCurrentUser resolves profile from Firestore and Auth', () async {
      final fakeUser = FakeUser(
        uid: 'user_abc',
        email: 'ahmed@test.com',
        displayName: 'Ahmed Ali',
        photoURL: 'https://example.com/auth_photo.jpg',
      );
      fakeAuth.currentUser = fakeUser;

      fakeFirestore.storage['users/user_abc'] = {
        'name': 'Ahmed Ali El-Sayed',
        'age': 32,
        'gender': 'ذكر',
        'weight': 75.5,
        'height': 176.0,
        'foodAllergies': ['dairy', 'nuts'],
        'photoUrl': 'https://example.com/firestore_photo.jpg',
      };

      final user = await repository.getCurrentUser();

      expect(user, isNotNull);
      expect(user!.id, equals('user_abc'));
      expect(user.email, equals('ahmed@test.com'));
      expect(user.name, equals('Ahmed Ali El-Sayed'));
      expect(user.age, equals(32));
      expect(user.gender, equals('ذكر'));
      expect(user.weight, equals(75.5));
      expect(user.height, equals(176.0));
      expect(user.foodAllergies, equals(['dairy', 'nuts']));
      expect(user.photoUrl, equals('https://example.com/firestore_photo.jpg'));
    });

    test(
      'getCurrentUser prefers local cached photo over remote photo',
      () async {
        final fakeUser = FakeUser(
          uid: 'user_abc',
          email: 'ahmed@test.com',
          displayName: 'Ahmed Ali',
        );
        fakeAuth.currentUser = fakeUser;

        fakeFirestore.storage['users/user_abc'] = {
          'name': 'Ahmed Ali',
          'photoUrl': 'https://example.com/remote.jpg',
        };

        fakeCache.cache['local_user_photo_user_abc'] = '/local/path/avatar.png';

        final user = await repository.getCurrentUser();
        expect(user!.photoUrl, equals('/local/path/avatar.png'));
      },
    );

    test(
      'getCurrentUser falls back to Auth user data if Firestore fails',
      () async {
        final fakeUser = FakeUser(
          uid: 'user_fallback',
          email: 'fallback@test.com',
          displayName: 'Fallback Name',
          photoURL: 'https://example.com/fb.jpg',
        );
        fakeAuth.currentUser = fakeUser;
        fakeFirestore.shouldThrow = true;

        final user = await repository.getCurrentUser();
        expect(user, isNotNull);
        expect(user!.id, equals('user_fallback'));
        expect(user.email, equals('fallback@test.com'));
        expect(user.name, equals('Fallback Name'));
        expect(user.photoUrl, equals('https://example.com/fb.jpg'));
      },
    );

    test('onAuthStateChanged emits mapped UserEntity', () async {
      final fakeUser = FakeUser(
        uid: 'stream_user',
        email: 'stream@test.com',
        displayName: 'Stream User',
      );
      fakeAuth.currentUser = fakeUser;

      final emitted = await repository.onAuthStateChanged.first;
      expect(emitted, isNotNull);
      expect(emitted!.id, equals('stream_user'));
      expect(emitted.email, equals('stream@test.com'));
    });

    test('logout calls signOut on FirebaseAuth', () async {
      fakeAuth.currentUser = FakeUser(uid: 'logout_user');
      await repository.logout();
      expect(fakeAuth.signedOut, isTrue);
      expect(fakeAuth.currentUser, isNull);
    });
  });

  group('FirebaseAuthenticationRepository Profile Updates & Deletion', () {
    test(
      'updateProfile throws userNotFound exception when currentUser is null',
      () async {
        fakeAuth.currentUser = null;

        expect(
          () => repository.updateProfile(name: 'New Name'),
          throwsA(
            isA<AuthenticationRepositoryException>().having(
              (e) => e.code,
              'code',
              equals(AuthenticationRepositoryExceptionCode.userNotFound),
            ),
          ),
        );
      },
    );

    test('updateProfile updates Firestore document and cache', () async {
      final fakeUser = FakeUser(
        uid: 'profile_user',
        email: 'profile@test.com',
        displayName: 'Old Name',
      );
      fakeAuth.currentUser = fakeUser;

      fakeFirestore.storage['users/profile_user'] = {
        'name': 'Old Name',
        'age': 25,
      };

      final updated = await repository.updateProfile(
        name: 'New Name',
        age: 26,
        gender: 'أنثى',
        weight: 60.0,
        height: 165.0,
        photoUrl: '/local/avatar_updated.png',
        foodAllergies: ['gluten'],
      );

      expect(updated.name, equals('New Name'));
      expect(fakeUser.displayName, equals('New Name'));
      expect(
        fakeCache.cache['local_user_photo_profile_user'],
        equals('/local/avatar_updated.png'),
      );
      expect(fakeFirestore.storage['users/profile_user']!['age'], equals(26));
      expect(
        fakeFirestore.storage['users/profile_user']!['gender'],
        equals('أنثى'),
      );
      expect(
        fakeFirestore.storage['users/profile_user']!['foodAllergies'],
        equals(['gluten']),
      );
    });

    test(
      'deleteAccount deletes user document, collections data and user auth',
      () async {
        final fakeUser = FakeUser(uid: 'delete_user');
        fakeAuth.currentUser = fakeUser;

        fakeFirestore.storage['users/delete_user'] = {'name': 'To Delete'};
        fakeFirestore.storage['blood_records/r1'] = {'userId': 'delete_user'};
        fakeFirestore.storage['medicines/m1'] = {'userId': 'delete_user'};
        fakeFirestore.storage['symptoms/s1'] = {'userId': 'delete_user'};
        fakeFirestore.storage['challenges/c1'] = {'userId': 'delete_user'};

        await repository.deleteAccount();

        expect(fakeFirestore.storage.containsKey('users/delete_user'), isFalse);
        expect(fakeFirestore.storage.containsKey('blood_records/r1'), isFalse);
        expect(fakeFirestore.storage.containsKey('medicines/m1'), isFalse);
        expect(fakeFirestore.storage.containsKey('symptoms/s1'), isFalse);
        expect(fakeFirestore.storage.containsKey('challenges/c1'), isFalse);
        expect(fakeUser.isDeleted, isTrue);
      },
    );

    test('deleteAccount does nothing when currentUser is null', () async {
      fakeAuth.currentUser = null;
      await expectLater(repository.deleteAccount(), completes);
    });
  });

  group('FirebaseAuthenticationRepository SignUp', () {
    test(
      'signUp creates user, saves all profile & body metrics, and returns UserEntity',
      () async {
        final result = await repository.signUp(
          name: 'Sarah Connor',
          email: 'sarah@example.com',
          password: 'Password123!',
          age: 28,
          gender: 'female',
          weight: 62.5,
          height: 168.0,
          foodAllergies: ['peanuts', 'shellfish'],
        );

        expect(result.id, equals('registered_uid'));
        expect(result.name, equals('Sarah Connor'));
        expect(result.email, equals('sarah@example.com'));
        expect(result.age, equals(28));
        expect(result.gender, equals('female'));
        expect(result.weight, equals(62.5));
        expect(result.height, equals(168.0));
        expect(result.foodAllergies, equals(['peanuts', 'shellfish']));

        final doc = fakeFirestore.storage['users/registered_uid'];
        expect(doc, isNotNull);
        expect(doc!['id'], equals('registered_uid'));
        expect(doc['name'], equals('Sarah Connor'));
        expect(doc['email'], equals('sarah@example.com'));
        expect(doc['age'], equals(28));
        expect(doc['gender'], equals('female'));
        expect(doc['weight'], equals(62.5));
        expect(doc['height'], equals(168.0));
        expect(doc['foodAllergies'], equals(['peanuts', 'shellfish']));
      },
    );

    test('signUp handles optional fields when omitted', () async {
      final result = await repository.signUp(
        name: 'John Connor',
        email: 'john@example.com',
        password: 'Password123!',
        age: 18,
        gender: 'male',
      );

      expect(result.id, equals('registered_uid'));
      expect(result.weight, isNull);
      expect(result.height, isNull);
      expect(result.foodAllergies, isEmpty);

      final doc = fakeFirestore.storage['users/registered_uid'];
      expect(doc, isNotNull);
      expect(doc!.containsKey('weight'), isFalse);
      expect(doc.containsKey('height'), isFalse);
      expect(doc.containsKey('foodAllergies'), isFalse);
    });
  });
}
