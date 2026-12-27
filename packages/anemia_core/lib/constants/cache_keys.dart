part of '../anemia_core.dart';

abstract final class CacheKeys {
  static const String user = 'cache_user';
  static const String token = 'cache_token';
  static const String brightness = 'cache_brightness';
  static const String locale = 'cache_locale';
  static const String isFirstTimeOpened = 'cache_is_first_time_opened';
  static const String rememberMe = 'cache_remember_me';

  static const List<String> userDataKeys = [user, token, rememberMe];
}
