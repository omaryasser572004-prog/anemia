import 'package:anemia/features/auth/utils/auth_validators.dart';
import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late final Translations tr;

  setUpAll(() async {
    tr = await AppLocale.en.build();
  });

  group('AuthValidators.emailWithTr', () {
    test('returns required error when email is null or empty', () {
      expect(AuthValidators.emailWithTr(tr, null), tr.auth.emailRequired);
      expect(AuthValidators.emailWithTr(tr, ''), tr.auth.emailRequired);
      expect(AuthValidators.emailWithTr(tr, '   '), tr.auth.emailRequired);
    });

    test('returns invalid error when email format is invalid', () {
      expect(
        AuthValidators.emailWithTr(tr, 'plainaddress'),
        tr.auth.emailInvalid,
      );
      expect(AuthValidators.emailWithTr(tr, 'test@'), tr.auth.emailInvalid);
      expect(
        AuthValidators.emailWithTr(tr, '@domain.com'),
        tr.auth.emailInvalid,
      );
      expect(
        AuthValidators.emailWithTr(tr, 'user@domain'),
        tr.auth.emailInvalid,
      );
      expect(
        AuthValidators.emailWithTr(tr, 'user@domain.'),
        tr.auth.emailInvalid,
      );
    });

    test('returns null when email format is valid', () {
      expect(AuthValidators.emailWithTr(tr, 'user@example.com'), isNull);
      expect(
        AuthValidators.emailWithTr(tr, '  user.name+tag@sub.domain.org  '),
        isNull,
      );
    });
  });

  group('AuthValidators.passwordWithTr', () {
    test('returns required error when password is null or empty', () {
      expect(AuthValidators.passwordWithTr(tr, null), tr.auth.passwordRequired);
      expect(AuthValidators.passwordWithTr(tr, ''), tr.auth.passwordRequired);
    });

    test(
      'returns too short error when password is fewer than 6 characters',
      () {
        expect(
          AuthValidators.passwordWithTr(tr, '12345'),
          tr.auth.passwordTooShort,
        );
        expect(
          AuthValidators.passwordWithTr(tr, 'abc'),
          tr.auth.passwordTooShort,
        );
      },
    );

    test('returns null when password has 6 or more characters', () {
      expect(AuthValidators.passwordWithTr(tr, '123456'), isNull);
      expect(AuthValidators.passwordWithTr(tr, 'securePassword123'), isNull);
    });
  });

  group('AuthValidators.confirmPasswordWithTr', () {
    test('returns required error when confirm password is null or empty', () {
      expect(
        AuthValidators.confirmPasswordWithTr(tr, null, 'password123'),
        tr.auth.confirmPasswordRequired,
      );
      expect(
        AuthValidators.confirmPasswordWithTr(tr, '', 'password123'),
        tr.auth.confirmPasswordRequired,
      );
    });

    test('returns mismatch error when passwords do not match', () {
      expect(
        AuthValidators.confirmPasswordWithTr(tr, 'password456', 'password123'),
        tr.auth.passwordsDoNotMatch,
      );
    });

    test('returns null when passwords match', () {
      expect(
        AuthValidators.confirmPasswordWithTr(tr, 'password123', 'password123'),
        isNull,
      );
    });
  });

  group('AuthValidators.nameWithTr', () {
    test('returns required error when name is null or empty', () {
      expect(AuthValidators.nameWithTr(tr, null), tr.auth.nameRequired);
      expect(AuthValidators.nameWithTr(tr, ''), tr.auth.nameRequired);
      expect(AuthValidators.nameWithTr(tr, '   '), tr.auth.nameRequired);
    });

    test(
      'returns too short error when trimmed name is less than 2 characters',
      () {
        expect(AuthValidators.nameWithTr(tr, 'A'), tr.auth.nameTooShort);
        expect(AuthValidators.nameWithTr(tr, ' A '), tr.auth.nameTooShort);
      },
    );

    test('returns null when name has 2 or more characters', () {
      expect(AuthValidators.nameWithTr(tr, 'Al'), isNull);
      expect(AuthValidators.nameWithTr(tr, 'John Doe'), isNull);
      expect(AuthValidators.nameWithTr(tr, '  Jane Doe  '), isNull);
    });
  });

  group('AuthValidators.ageWithTr', () {
    test('returns required error when age is null or empty', () {
      expect(AuthValidators.ageWithTr(tr, null), tr.auth.ageRequired);
      expect(AuthValidators.ageWithTr(tr, ''), tr.auth.ageRequired);
      expect(AuthValidators.ageWithTr(tr, '   '), tr.auth.ageRequired);
    });

    test(
      'returns invalid error when age is not an integer or outside 1-120 range',
      () {
        expect(AuthValidators.ageWithTr(tr, 'abc'), tr.auth.ageInvalid);
        expect(AuthValidators.ageWithTr(tr, '0'), tr.auth.ageInvalid);
        expect(AuthValidators.ageWithTr(tr, '-5'), tr.auth.ageInvalid);
        expect(AuthValidators.ageWithTr(tr, '121'), tr.auth.ageInvalid);
        expect(AuthValidators.ageWithTr(tr, '200'), tr.auth.ageInvalid);
      },
    );

    test('returns null when age is between 1 and 120', () {
      expect(AuthValidators.ageWithTr(tr, '1'), isNull);
      expect(AuthValidators.ageWithTr(tr, '25'), isNull);
      expect(AuthValidators.ageWithTr(tr, '120'), isNull);
      expect(AuthValidators.ageWithTr(tr, '  40  '), isNull);
      expect(AuthValidators.ageWithTr(tr, '٢٥'), isNull);
      expect(AuthValidators.ageWithTr(tr, '١٢٠'), isNull);
    });

    test('returns invalid error when Arabic numeral age is outside 1-120', () {
      expect(AuthValidators.ageWithTr(tr, '٠'), tr.auth.ageInvalid);
      expect(AuthValidators.ageWithTr(tr, '١٢١'), tr.auth.ageInvalid);
    });
  });

  group('AuthValidators.weightWithTr', () {
    test(
      'returns null when weight is null, empty or whitespace (optional)',
      () {
        expect(AuthValidators.weightWithTr(tr, null), isNull);
        expect(AuthValidators.weightWithTr(tr, ''), isNull);
        expect(AuthValidators.weightWithTr(tr, '   '), isNull);
      },
    );

    test('returns invalid error when weight is not a number', () {
      expect(AuthValidators.weightWithTr(tr, 'abc'), tr.auth.weightInvalid);
    });

    test('returns invalid error when weight is outside 20-350 kg', () {
      expect(AuthValidators.weightWithTr(tr, '15'), tr.auth.weightInvalid);
      expect(AuthValidators.weightWithTr(tr, '400'), tr.auth.weightInvalid);
    });

    test(
      'returns null for valid weight (including decimals and Arabic numerals)',
      () {
        expect(AuthValidators.weightWithTr(tr, '70'), isNull);
        expect(AuthValidators.weightWithTr(tr, '65.5'), isNull);
        expect(AuthValidators.weightWithTr(tr, ' 80 '), isNull);
        expect(AuthValidators.weightWithTr(tr, '٧٠'), isNull);
      },
    );
  });

  group('AuthValidators.heightWithTr', () {
    test(
      'returns null when height is null, empty or whitespace (optional)',
      () {
        expect(AuthValidators.heightWithTr(tr, null), isNull);
        expect(AuthValidators.heightWithTr(tr, ''), isNull);
        expect(AuthValidators.heightWithTr(tr, '   '), isNull);
      },
    );

    test('returns invalid error when height is not a number', () {
      expect(AuthValidators.heightWithTr(tr, 'xyz'), tr.auth.heightInvalid);
    });

    test('returns invalid error when height is outside 40-250 cm', () {
      expect(AuthValidators.heightWithTr(tr, '30'), tr.auth.heightInvalid);
      expect(AuthValidators.heightWithTr(tr, '300'), tr.auth.heightInvalid);
    });

    test(
      'returns null for valid height (including decimals and Arabic numerals)',
      () {
        expect(AuthValidators.heightWithTr(tr, '175'), isNull);
        expect(AuthValidators.heightWithTr(tr, '162.5'), isNull);
        expect(AuthValidators.heightWithTr(tr, ' 180 '), isNull);
        expect(AuthValidators.heightWithTr(tr, '١٧٥'), isNull);
      },
    );
  });
}
