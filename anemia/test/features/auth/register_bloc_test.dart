import 'package:anemia/features/auth/pages/register_page/bloc/register_bloc.dart';
import 'package:anemia_core/anemia_core.dart';
import 'package:flutter_test/flutter_test.dart';

class MockAuthRepository extends Fake implements AuthenticationRepository {
  UserEntity? userToReturn;
  Object? errorToThrow;

  String? capturedName;
  String? capturedEmail;
  String? capturedPassword;
  int? capturedAge;
  String? capturedGender;
  double? capturedWeight;
  double? capturedHeight;
  List<String>? capturedFoodAllergies;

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
    capturedName = name;
    capturedEmail = email;
    capturedPassword = password;
    capturedAge = age;
    capturedGender = gender;
    capturedWeight = weight;
    capturedHeight = height;
    capturedFoodAllergies = foodAllergies;

    if (errorToThrow != null) {
      throw errorToThrow!;
    }
    return userToReturn ??
        UserEntity(
          id: 'mock_uid',
          name: name,
          email: email,
          age: age,
          gender: gender,
          weight: weight,
          height: height,
          foodAllergies: foodAllergies ?? const [],
        );
  }
}

void main() {
  late MockAuthRepository mockAuthRepository;
  late RegisterBloc registerBloc;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    registerBloc = RegisterBloc(authenticationRepository: mockAuthRepository);
  });

  tearDown(() {
    registerBloc.close();
  });

  group('RegisterBloc', () {
    test('initial state is RegisterStatus.initial', () {
      expect(registerBloc.state.status, equals(RegisterStatus.initial));
      expect(registerBloc.state.errorMessage, isNull);
    });

    test(
      'RegisterSubmitted forwards complete user data (weight, height, allergies) and emits success',
      () async {
        final presentationEvents = <RegisterPresentationEvent>[];
        registerBloc.presentation.listen(presentationEvents.add);

        registerBloc.add(
          const RegisterSubmitted(
            name: 'Fatima Zahra',
            email: 'fatima@test.com',
            password: 'password123',
            age: 24,
            gender: 'female',
            weight: 58.5,
            height: 165,
            foodAllergies: ['gluten', 'soy'],
          ),
        );

        await expectLater(
          registerBloc.stream,
          emitsInOrder([
            const RegisterState(status: RegisterStatus.loading),
            const RegisterState(status: RegisterStatus.success),
          ]),
        );

        expect(mockAuthRepository.capturedName, equals('Fatima Zahra'));
        expect(mockAuthRepository.capturedEmail, equals('fatima@test.com'));
        expect(mockAuthRepository.capturedAge, equals(24));
        expect(mockAuthRepository.capturedGender, equals('female'));
        expect(mockAuthRepository.capturedWeight, equals(58.5));
        expect(mockAuthRepository.capturedHeight, equals(165));
        expect(
          mockAuthRepository.capturedFoodAllergies,
          equals(['gluten', 'soy']),
        );

        expect(presentationEvents.length, equals(1));
        final presentation =
            presentationEvents.first as RegisterSuccessPresentationEvent;
        expect(presentation.user.name, equals('Fatima Zahra'));
        expect(presentation.user.weight, equals(58.5));
        expect(presentation.user.height, equals(165));
      },
    );

    test('RegisterSubmitted emits failure on repository exception', () async {
      mockAuthRepository.errorToThrow = AuthenticationRepositoryException(
        code: AuthenticationRepositoryExceptionCode.emailAlreadyInUse,
        message: 'البريد مستخدم بالفعل',
      );

      final presentationEvents = <RegisterPresentationEvent>[];
      registerBloc.presentation.listen(presentationEvents.add);

      registerBloc.add(
        const RegisterSubmitted(
          name: 'Ahmed',
          email: 'exists@test.com',
          password: 'password123',
          age: 30,
          gender: 'male',
        ),
      );

      await expectLater(
        registerBloc.stream,
        emitsInOrder([
          const RegisterState(status: RegisterStatus.loading),
          const RegisterState(
            status: RegisterStatus.failure,
            errorMessage: 'البريد مستخدم بالفعل',
          ),
        ]),
      );

      expect(presentationEvents.length, equals(1));
      final presentation =
          presentationEvents.first as RegisterErrorPresentationEvent;
      expect(presentation.message, equals('البريد مستخدم بالفعل'));
    });
  });
}
