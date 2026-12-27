import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/widgets.dart';

/// Centralized validators for auth form fields.
final class AuthValidators {
  AuthValidators._();

  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  /// Validates email address field.
  static String? email(BuildContext context, String? value) {
    return emailWithTr(context.tr, value);
  }

  /// Validates email address field with [Translations].
  static String? emailWithTr(Translations tr, String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) {
      return tr.auth.emailRequired;
    }
    if (!_emailRegex.hasMatch(trimmed)) {
      return tr.auth.emailInvalid;
    }
    return null;
  }

  /// Validates password field (required, minimum 6 characters).
  static String? password(BuildContext context, String? value) {
    return passwordWithTr(context.tr, value);
  }

  /// Validates password field with [Translations].
  static String? passwordWithTr(Translations tr, String? value) {
    if (value == null || value.isEmpty) {
      return tr.auth.passwordRequired;
    }
    if (value.length < 6) {
      return tr.auth.passwordTooShort;
    }
    return null;
  }

  /// Validates confirm password field against original password.
  static String? confirmPassword(
    BuildContext context,
    String? value,
    String originalPassword,
  ) {
    return confirmPasswordWithTr(context.tr, value, originalPassword);
  }

  /// Validates confirm password field with [Translations].
  static String? confirmPasswordWithTr(
    Translations tr,
    String? value,
    String originalPassword,
  ) {
    if (value == null || value.isEmpty) {
      return tr.auth.confirmPasswordRequired;
    }
    if (value != originalPassword) {
      return tr.auth.passwordsDoNotMatch;
    }
    return null;
  }

  /// Validates full name field (required, minimum 2 characters).
  static String? name(BuildContext context, String? value) {
    return nameWithTr(context.tr, value);
  }

  /// Validates full name field with [Translations].
  static String? nameWithTr(Translations tr, String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) {
      return tr.auth.nameRequired;
    }
    if (trimmed.length < 2) {
      return tr.auth.nameTooShort;
    }
    return null;
  }

  static String _normalizeNumber(String input) {
    const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    const latin = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    var str = input.trim();
    for (var i = 0; i < arabic.length; i++) {
      str = str.replaceAll(arabic[i], latin[i]);
    }
    return str;
  }

  /// Validates age field (required, integer between 1 and 120).
  static String? age(BuildContext context, String? value) {
    return ageWithTr(context.tr, value);
  }

  /// Validates age field with [Translations].
  static String? ageWithTr(Translations tr, String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) {
      return tr.auth.ageRequired;
    }
    final normalized = _normalizeNumber(trimmed);
    final parsed = int.tryParse(normalized);
    if (parsed == null || parsed < 1 || parsed > 120) {
      return tr.auth.ageInvalid;
    }
    return null;
  }

  /// Validates optional weight field (in kg, between 20 and 350).
  static String? weight(BuildContext context, String? value) {
    return weightWithTr(context.tr, value);
  }

  /// Validates optional weight field with [Translations].
  static String? weightWithTr(Translations tr, String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) {
      return null;
    }
    final normalized = _normalizeNumber(trimmed);
    final parsed = double.tryParse(normalized);
    if (parsed == null || parsed < 20 || parsed > 350) {
      return tr.auth.weightInvalid;
    }
    return null;
  }

  /// Validates optional height field (in cm, between 40 and 250).
  static String? height(BuildContext context, String? value) {
    return heightWithTr(context.tr, value);
  }

  /// Validates optional height field with [Translations].
  static String? heightWithTr(Translations tr, String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) {
      return null;
    }
    final normalized = _normalizeNumber(trimmed);
    final parsed = double.tryParse(normalized);
    if (parsed == null || parsed < 40 || parsed > 250) {
      return tr.auth.heightInvalid;
    }
    return null;
  }
}
