import 'dart:async';

import 'package:anemia_core/anemia_core.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'app_authentication_state.dart';

final class AppAuthenticationCubit extends Cubit<AppAuthenticationState> {
  final AuthenticationRepository _authRepository;
  StreamSubscription<UserEntity?>? _authSubscription;

  AppAuthenticationCubit({
    required AuthenticationRepository authenticationRepository,
    UserEntity? initialUser,
  }) : _authRepository = authenticationRepository,
       super(
         initialUser != null
             ? AppAuthenticated(user: initialUser)
             : const AppAuthenticationInitial(),
       ) {
    _init();
  }

  void _init() {
    _authSubscription = _authRepository.onAuthStateChanged.listen((user) {
      if (user != null) {
        emit(AppAuthenticated(user: user));
      } else {
        emit(const AppUnauthenticated());
      }
    });
  }

  Future<void> checkAuthStatus() async {
    try {
      final user = await _authRepository.getCurrentUser();
      if (user != null) {
        emit(AppAuthenticated(user: user));
      } else {
        emit(const AppUnauthenticated());
      }
    } catch (_) {
      emit(const AppUnauthenticated());
    }
  }

  Future<UserEntity> updateProfile({
    String? name,
    int? age,
    String? gender,
    double? weight,
    double? height,
    String? photoUrl,
    List<String>? foodAllergies,
  }) async {
    final updated = await _authRepository.updateProfile(
      name: name,
      age: age,
      gender: gender,
      weight: weight,
      height: height,
      photoUrl: photoUrl,
      foodAllergies: foodAllergies,
    );
    emit(AppAuthenticated(user: updated));
    return updated;
  }

  void onUserUpdated(UserEntity user) {
    emit(AppAuthenticated(user: user));
  }

  Future<void> logout() async {
    try {
      await _authRepository.logout();
      emit(const AppUnauthenticated());
    } catch (_) {
      emit(const AppUnauthenticated());
    }
  }

  Future<void> deleteAccount() async {
    try {
      await _authRepository.deleteAccount();
      emit(const AppUnauthenticated());
    } catch (_) {
      emit(const AppUnauthenticated());
    }
  }

  @override
  Future<void> close() {
    _authSubscription?.cancel();
    return super.close();
  }
}
