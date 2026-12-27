import 'package:anemia/features/auth/pages/register_page/register_page.dart';
import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _buildTestApp(Widget child) {
  return AnemiaThemeProvider(
    brightness: Brightness.light,
    child: TranslationProvider(
      child: MaterialApp(
        theme: AnemiaThemes.buildMaterialTheme(Brightness.light),
        home: child,
      ),
    ),
  );
}

void main() {
  setUpAll(() {
    LocaleSettings.setLocale(AppLocale.en);
  });

  group('RegisterPage Widget Tests', () {
    late TextEditingController nameController;
    late TextEditingController emailController;
    late TextEditingController passwordController;
    late TextEditingController confirmPasswordController;
    late TextEditingController ageController;
    late TextEditingController weightController;
    late TextEditingController heightController;
    late GlobalKey<FormState> formKey;

    setUp(() {
      nameController = TextEditingController();
      emailController = TextEditingController();
      passwordController = TextEditingController();
      confirmPasswordController = TextEditingController();
      ageController = TextEditingController();
      weightController = TextEditingController();
      heightController = TextEditingController();
      formKey = GlobalKey<FormState>();
    });

    tearDown(() {
      nameController.dispose();
      emailController.dispose();
      passwordController.dispose();
      confirmPasswordController.dispose();
      ageController.dispose();
      weightController.dispose();
      heightController.dispose();
    });

    testWidgets('renders all fields including weight and height', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildTestApp(
          RegisterPage(
            nameController: nameController,
            emailController: emailController,
            passwordController: passwordController,
            confirmPasswordController: confirmPasswordController,
            ageController: ageController,
            weightController: weightController,
            heightController: heightController,
            selectedGender: 'female',
            onGenderChanged: (_) {},
            formKey: formKey,
            isLoading: false,
            obscurePassword: true,
            obscureConfirmPassword: true,
            onToggleObscurePassword: () {},
            onToggleObscureConfirmPassword: () {},
            onRegisterPressed: () {},
            onSignInPressed: () {},
          ),
        ),
      );

      // Verify labels exist
      expect(find.text(t.auth.name), findsOneWidget);
      expect(find.text(t.auth.email), findsOneWidget);
      expect(find.text(t.auth.age), findsOneWidget);
      expect(find.text(t.auth.weightOptional), findsOneWidget);
      expect(find.text(t.auth.heightOptional), findsOneWidget);
      expect(find.text(t.auth.password), findsOneWidget);
      expect(find.text(t.auth.confirmPassword), findsOneWidget);
    });

    testWidgets('validates invalid weight and height on submit', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildTestApp(
          RegisterPage(
            nameController: nameController,
            emailController: emailController,
            passwordController: passwordController,
            confirmPasswordController: confirmPasswordController,
            ageController: ageController,
            weightController: weightController,
            heightController: heightController,
            selectedGender: 'female',
            onGenderChanged: (_) {},
            formKey: formKey,
            autovalidateMode: AutovalidateMode.always,
            isLoading: false,
            obscurePassword: true,
            obscureConfirmPassword: true,
            onToggleObscurePassword: () {},
            onToggleObscureConfirmPassword: () {},
            onRegisterPressed: () {},
            onSignInPressed: () {},
          ),
        ),
      );

      weightController.text = '10'; // Below 20 kg
      heightController.text = '25'; // Below 40 cm
      await tester.pumpAndSettle();

      expect(find.text(t.auth.weightInvalid), findsOneWidget);
      expect(find.text(t.auth.heightInvalid), findsOneWidget);
    });

    testWidgets('calls onRegisterPressed when submit button is tapped', (
      tester,
    ) async {
      var pressed = false;
      await tester.pumpWidget(
        _buildTestApp(
          RegisterPage(
            nameController: nameController,
            emailController: emailController,
            passwordController: passwordController,
            confirmPasswordController: confirmPasswordController,
            ageController: ageController,
            weightController: weightController,
            heightController: heightController,
            selectedGender: 'female',
            onGenderChanged: (_) {},
            formKey: formKey,
            isLoading: false,
            obscurePassword: true,
            obscureConfirmPassword: true,
            onToggleObscurePassword: () {},
            onToggleObscureConfirmPassword: () {},
            onRegisterPressed: () {
              pressed = true;
            },
            onSignInPressed: () {},
          ),
        ),
      );

      // Scroll into view and tap Register button
      final buttonFinder = find.byType(AnemiaPrimaryButton).first;
      await tester.ensureVisible(buttonFinder);
      await tester.pumpAndSettle();
      await tester.tap(buttonFinder);
      expect(pressed, isTrue);
    });
  });
}
