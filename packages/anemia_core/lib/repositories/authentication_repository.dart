part of '../anemia_core.dart';

enum AuthenticationRepositoryExceptionCode {
  unknown,
  failedToLogin,
  failedToSignUp,
  failedToForgotPassword,
  failedToLogout,
  failedToGetCurrentUser,
  failedToUpdateProfile,
  failedToDeleteAccount,
  invalidCredentials,
  emailAlreadyInUse,
  userNotFound,
  weakPassword,
  networkError,
}

final class AuthenticationRepositoryException
    extends AnemiaException<AuthenticationRepositoryExceptionCode> {
  AuthenticationRepositoryException({required super.code, super.message});
}

abstract interface class AuthenticationRepository {
  Future<void> initialize();

  Stream<UserEntity?> get onAuthStateChanged;

  Future<UserEntity> login({required String email, required String password});

  Future<UserEntity> signUp({
    required String name,
    required String email,
    required String password,
    required int age,
    required String gender,
    double? weight,
    double? height,
    List<String>? foodAllergies,
  });

  Future<void> forgotPassword({required String email});

  Future<void> logout();

  Future<UserEntity?> getCurrentUser();

  Future<UserEntity> updateProfile({
    String? name,
    int? age,
    String? gender,
    double? weight,
    double? height,
    String? photoUrl,
    List<String>? foodAllergies,
  });

  Future<void> deleteAccount();
}
