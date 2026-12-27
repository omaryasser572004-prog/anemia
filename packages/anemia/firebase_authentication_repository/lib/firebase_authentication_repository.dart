import 'dart:async';

import 'package:anemia_core/anemia_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firestore_service/firestore_service.dart';

final class FirebaseAuthenticationRepository
    implements AuthenticationRepository {
  final FirebaseAuth _firebaseAuth;
  final FirestoreService _firestoreService;
  final CacheRepository? _cacheRepository;
  final AnemiaLogger _logger = const AnemiaLogger(
    'FirebaseAuthenticationRepository',
  );

  FirebaseAuthenticationRepository({
    FirebaseAuth? firebaseAuth,
    FirestoreService? firestoreService,
    FirebaseFirestore? firestore,
    CacheRepository? cacheRepository,
  }) : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
       _firestoreService =
           firestoreService ??
           (firestore != null
               ? FirestoreService(firestore: firestore)
               : FirestoreService()),
       _cacheRepository = cacheRepository;

  @override
  Future<void> initialize() async {}

  @override
  Stream<UserEntity?> get onAuthStateChanged {
    return _firebaseAuth.authStateChanges().asyncMap((firebaseUser) async {
      if (firebaseUser == null) return null;
      return _mapFirebaseUserToEntity(firebaseUser);
    });
  }

  Future<UserEntity> _mapFirebaseUserToEntity(User firebaseUser) async {
    try {
      final data = await _firestoreService.getDocumentData(
        collection: 'users',
        id: firebaseUser.uid,
      );

      String? localPhoto;
      try {
        localPhoto = await _cacheRepository?.get(
          'local_user_photo_${firebaseUser.uid}',
        );
      } catch (_) {}

      final resolvedPhoto = (localPhoto != null && localPhoto.isNotEmpty)
          ? localPhoto
          : (data?['photoUrl'] as String? ?? firebaseUser.photoURL);

      final allergiesRaw = data?['foodAllergies'];
      final foodAllergies = (allergiesRaw is List)
          ? allergiesRaw.map((e) => e.toString()).toList()
          : const <String>[];

      return UserEntity(
        id: firebaseUser.uid,
        email: firebaseUser.email ?? '',
        name: data?['name'] as String? ?? firebaseUser.displayName,
        photoUrl: resolvedPhoto,
        age: data?['age'] as int?,
        gender: data?['gender'] as String?,
        weight: (data?['weight'] as num?)?.toDouble(),
        height: (data?['height'] as num?)?.toDouble(),
        foodAllergies: foodAllergies,
      );
    } catch (e, stackTrace) {
      _logger.error(
        'Failed to load user document from firestore',
        e,
        stackTrace,
      );
      String? localPhoto;
      try {
        localPhoto = await _cacheRepository?.get(
          'local_user_photo_${firebaseUser.uid}',
        );
      } catch (_) {}

      return UserEntity(
        id: firebaseUser.uid,
        email: firebaseUser.email ?? '',
        name: firebaseUser.displayName,
        photoUrl: localPhoto ?? firebaseUser.photoURL,
      );
    }
  }

  @override
  Future<UserEntity> login({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = credential.user;
      if (user == null) {
        throw AuthenticationRepositoryException(
          code: AuthenticationRepositoryExceptionCode.userNotFound,
          message: 'المستخدم غير موجود',
        );
      }
      return await _mapFirebaseUserToEntity(user);
    } on FirebaseAuthException catch (e, s) {
      _logger.error('Login error', e, s);
      if (e.code == 'user-not-found') {
        throw AuthenticationRepositoryException(
          code: AuthenticationRepositoryExceptionCode.userNotFound,
          message: 'البريد الإلكتروني غير مسجل',
        );
      } else if (e.code == 'wrong-password' || e.code == 'invalid-credential') {
        throw AuthenticationRepositoryException(
          code: AuthenticationRepositoryExceptionCode.invalidCredentials,
          message: 'كلمة المرور أو البريد الإلكتروني غير صحيح',
        );
      } else if (e.code == 'network-request-failed') {
        throw AuthenticationRepositoryException(
          code: AuthenticationRepositoryExceptionCode.networkError,
          message: 'تعذر الاتصال بالشبكة',
        );
      }
      throw AuthenticationRepositoryException(
        code: AuthenticationRepositoryExceptionCode.failedToLogin,
        message: e.message ?? 'فشل تسجيل الدخول',
      );
    } catch (e, s) {
      _logger.error('Unexpected login error', e, s);
      throw AuthenticationRepositoryException(
        code: AuthenticationRepositoryExceptionCode.failedToLogin,
        message: e.toString(),
      );
    }
  }

  @override
  Future<UserEntity> signUp({
    required String name,
    required String email,
    required String password,
    required int age,
    required String gender,
    double? weight,
    double? height,
    List<String>? foodAllergies,
  }) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = credential.user;
      if (user == null) {
        throw AuthenticationRepositoryException(
          code: AuthenticationRepositoryExceptionCode.failedToSignUp,
          message: 'تعذر إنشاء الحساب',
        );
      }

      await user.updateDisplayName(name);

      await _firestoreService.setDocument(
        collection: 'users',
        id: user.uid,
        data: {
          'id': user.uid,
          'email': email.trim(),
          'name': name.trim(),
          'age': age,
          'gender': gender,
          if (weight != null) 'weight': weight,
          if (height != null) 'height': height,
          if (foodAllergies != null && foodAllergies.isNotEmpty)
            'foodAllergies': foodAllergies,
          'createdAt': FieldValue.serverTimestamp(),
        },
      );

      return UserEntity(
        id: user.uid,
        email: email.trim(),
        name: name.trim(),
        age: age,
        gender: gender,
        weight: weight,
        height: height,
        foodAllergies: foodAllergies ?? const [],
      );
    } on FirebaseAuthException catch (e, s) {
      _logger.error('SignUp error', e, s);
      if (e.code == 'email-already-in-use') {
        throw AuthenticationRepositoryException(
          code: AuthenticationRepositoryExceptionCode.emailAlreadyInUse,
          message: 'هذا البريد الإلكتروني مستخدم بالفعل',
        );
      } else if (e.code == 'weak-password') {
        throw AuthenticationRepositoryException(
          code: AuthenticationRepositoryExceptionCode.weakPassword,
          message: 'كلمة المرور ضعيفة جداً',
        );
      }
      throw AuthenticationRepositoryException(
        code: AuthenticationRepositoryExceptionCode.failedToSignUp,
        message: e.message ?? 'فشل إنشاء الحساب',
      );
    } catch (e, s) {
      _logger.error('Unexpected signUp error', e, s);
      throw AuthenticationRepositoryException(
        code: AuthenticationRepositoryExceptionCode.failedToSignUp,
        message: e.toString(),
      );
    }
  }

  @override
  Future<void> forgotPassword({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e, s) {
      _logger.error('Forgot password error', e, s);
      throw AuthenticationRepositoryException(
        code: AuthenticationRepositoryExceptionCode.failedToForgotPassword,
        message: e.message ?? 'فشل إرسال رابط استعادة كلمة المرور',
      );
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _firebaseAuth.signOut();
    } catch (e, s) {
      _logger.error('Logout error', e, s);
      throw AuthenticationRepositoryException(
        code: AuthenticationRepositoryExceptionCode.failedToLogout,
        message: e.toString(),
      );
    }
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    final user = _firebaseAuth.currentUser;
    if (user == null) return null;
    return await _mapFirebaseUserToEntity(user);
  }

  @override
  Future<UserEntity> updateProfile({
    String? name,
    int? age,
    String? gender,
    double? weight,
    double? height,
    String? photoUrl,
    List<String>? foodAllergies,
  }) async {
    final user = _firebaseAuth.currentUser;
    if (user == null) {
      throw AuthenticationRepositoryException(
        code: AuthenticationRepositoryExceptionCode.userNotFound,
        message: 'لا يوجد مستخدم مسجل حالياً',
      );
    }

    try {
      final data = <String, dynamic>{};
      if (name != null) data['name'] = name.trim();
      if (age != null) data['age'] = age;
      if (gender != null) data['gender'] = gender;
      if (weight != null) data['weight'] = weight;
      if (height != null) data['height'] = height;
      if (photoUrl != null) data['photoUrl'] = photoUrl;
      if (foodAllergies != null) data['foodAllergies'] = foodAllergies;

      if (data.isNotEmpty) {
        await _firestoreService.setDocument(
          collection: 'users',
          id: user.uid,
          data: data,
          merge: true,
        );
      }

      if (name != null) {
        await user.updateDisplayName(name.trim());
      }

      if (photoUrl != null) {
        try {
          await _cacheRepository?.put('local_user_photo_${user.uid}', photoUrl);
        } catch (e, s) {
          _logger.error('Failed to cache local profile photo', e, s);
        }
      }

      return await _mapFirebaseUserToEntity(user);
    } catch (e, s) {
      _logger.error('Update profile error', e, s);
      throw AuthenticationRepositoryException(
        code: AuthenticationRepositoryExceptionCode.failedToUpdateProfile,
        message: e.toString(),
      );
    }
  }

  @override
  Future<void> deleteAccount() async {
    final user = _firebaseAuth.currentUser;
    if (user == null) return;

    try {
      final uid = user.uid;
      // Delete user documents
      await _firestoreService.deleteDocument(collection: 'users', id: uid);

      // Delete associated user data
      final collections = [
        'blood_records',
        'medicines',
        'symptoms',
        'challenges',
      ];
      for (final coll in collections) {
        await _firestoreService.deleteDocumentsWhere(
          collection: coll,
          field: 'userId',
          value: uid,
        );
      }

      await user.delete();
    } catch (e, s) {
      _logger.error('Delete account error', e, s);
      throw AuthenticationRepositoryException(
        code: AuthenticationRepositoryExceptionCode.failedToDeleteAccount,
        message: e.toString(),
      );
    }
  }
}
