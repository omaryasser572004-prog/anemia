///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsEn extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsEn({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsEn _root = this; // ignore: unused_field

	@override 
	TranslationsEn $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEn(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$shared$en shared = _Translations$shared$en._(_root);
	@override late final _Translations$auth$en auth = _Translations$auth$en._(_root);
	@override late final _Translations$onboarding$en onboarding = _Translations$onboarding$en._(_root);
	@override late final _Translations$home$en home = _Translations$home$en._(_root);
	@override late final _Translations$blood$en blood = _Translations$blood$en._(_root);
	@override late final _Translations$medicine$en medicine = _Translations$medicine$en._(_root);
	@override late final _Translations$challenges$en challenges = _Translations$challenges$en._(_root);
	@override late final _Translations$diet$en diet = _Translations$diet$en._(_root);
	@override late final _Translations$profile$en profile = _Translations$profile$en._(_root);
	@override late final _Translations$scan$en scan = _Translations$scan$en._(_root);
}

// Path: shared
class _Translations$shared$en extends Translations$shared$ar {
	_Translations$shared$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get appName => 'Anemia Care';
	@override String get getStarted => 'Get Started';
	@override String get save => 'Save';
	@override String get cancel => 'Cancel';
	@override String get delete => 'Delete';
	@override String get edit => 'Edit';
	@override String get confirm => 'Confirm';
	@override String get retry => 'Retry';
	@override String get loading => 'Loading...';
	@override String get errorOccurred => 'An unexpected error occurred';
	@override String get noData => 'No data available';
	@override String get viewAll => 'View All';
	@override String get success => 'Success';
	@override String get search => 'Search...';
	@override String get continueText => 'Continue';
	@override String get back => 'Back';
	@override String get done => 'Done';
	@override String get close => 'Close';
	@override String pageNotFound({required String uri}) => 'Page not found: ${uri}';
	@override String get saturday => 'Saturday';
	@override String get sunday => 'Sunday';
	@override String get monday => 'Monday';
	@override String get tuesday => 'Tuesday';
	@override String get wednesday => 'Wednesday';
	@override String get thursday => 'Thursday';
	@override String get friday => 'Friday';
	@override String get commaSeparator => ', ';
}

// Path: auth
class _Translations$auth$en extends Translations$auth$ar {
	_Translations$auth$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get loginTitle => 'Sign In';
	@override String get loginSubtitle => 'Welcome back! Please enter your details to continue';
	@override String get signUpTitle => 'Create Account';
	@override String get signUpSubtitle => 'Join us to track your health and treat anemia accurately';
	@override String get email => 'Email Address';
	@override String get emailHint => 'example@email.com';
	@override String get emailRequired => 'Email is required';
	@override String get emailInvalid => 'Please enter a valid email address';
	@override String get password => 'Password';
	@override String get passwordHint => '••••••••';
	@override String get passwordRequired => 'Password is required';
	@override String get passwordTooShort => 'Password must be at least 6 characters';
	@override String get confirmPassword => 'Confirm Password';
	@override String get confirmPasswordRequired => 'Please confirm your password';
	@override String get passwordsDoNotMatch => 'Passwords do not match';
	@override String get name => 'Full Name';
	@override String get nameHint => 'John Doe';
	@override String get nameRequired => 'Name is required';
	@override String get nameTooShort => 'Name must be at least 2 characters';
	@override String get age => 'Age';
	@override String get ageHint => 'e.g. 25';
	@override String get ageRequired => 'Age is required';
	@override String get ageInvalid => 'Please enter a valid age (1-120)';
	@override String get gender => 'Gender';
	@override String get male => 'Male';
	@override String get female => 'Female';
	@override String get forgotPassword => 'Forgot Password?';
	@override String get forgotPasswordTitle => 'Reset Password';
	@override String get forgotPasswordSubtitle => 'Enter your email and we\'ll send you a password reset link';
	@override String get sendResetLink => 'Send Reset Link';
	@override String get resetLinkSent => 'Password reset link sent to your email';
	@override String get login => 'Sign In';
	@override String get signUp => 'Sign Up';
	@override String get dontHaveAccount => 'Don\'t have an account?';
	@override String get alreadyHaveAccount => 'Already have an account?';
	@override String get orContinueWith => 'Or continue with';
	@override String get googleSignIn => 'Continue with Google';
	@override String get logout => 'Log Out';
	@override String get logoutConfirmTitle => 'Confirm Logout';
	@override String get logoutConfirmMessage => 'Are you sure you want to log out?';
	@override String get deleteAccount => 'Delete Account Permanently';
	@override String get deleteAccountConfirm => 'Are you sure you want to delete your account? All medical records and data will be permanently removed.';
	@override String get deleteAccountSuccess => 'Account deleted successfully';
	@override String get loginFailed => 'Failed to log in';
	@override String get registerFailed => 'Failed to create account';
	@override String get weight => 'Weight (kg)';
	@override String get weightHint => 'e.g. 70';
	@override String get height => 'Height (cm)';
	@override String get heightHint => 'e.g. 175';
	@override String get weightOptional => 'Weight (kg)';
	@override String get heightOptional => 'Height (cm)';
	@override String get weightInvalid => 'Please enter a valid weight (20-300 kg)';
	@override String get heightInvalid => 'Please enter a valid height (40-250 cm)';
	@override String get bodyMetricsSection => 'Body Metrics (for BMI & Nutrition)';
	@override String get foodAllergiesOptional => 'Food Allergies & Restrictions (optional)';
}

// Path: onboarding
class _Translations$onboarding$en extends Translations$onboarding$ar {
	_Translations$onboarding$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title1 => 'Track Hemoglobin Levels';
	@override String get subtitle1 => 'Log blood test results and monitor iron recovery accurately';
	@override String get title2 => 'Smart Medication Reminders';
	@override String get subtitle2 => 'Never miss a dose again with daily scheduling and streak tracking';
	@override String get title3 => 'Smart Dietary Guidance';
	@override String get subtitle3 => 'Personalized nutrition recommendations powered by AI to boost iron absorption';
}

// Path: home
class _Translations$home$en extends Translations$home$ar {
	_Translations$home$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Home';
	@override String get greeting => 'Hello';
	@override String greetingUser({required String name}) => 'Hello, ${name}';
	@override String get welcomeBack => 'Welcome back!';
	@override String get overview => 'Health Overview';
	@override String get latestHb => 'Latest Hemoglobin';
	@override String get statusNormal => 'Normal';
	@override String get statusMild => 'Mild Anemia';
	@override String get statusModerate => 'Moderate Anemia';
	@override String get statusSevere => 'Severe Anemia';
	@override String get todayMedicines => 'Today\'s Medications';
	@override String get medicineStreak => 'Adherence Streak';
	@override String streakDays({required int count}) => '${count} days streak';
	@override String get howAreYouFeeling => 'How are you feeling today?';
	@override String get symptomLogged => 'Your condition has been logged, thank you!';
	@override String get feelingGreat => 'Great';
	@override String get feelingGood => 'Good';
	@override String get feelingTired => 'Tired';
	@override String get feelingDizzy => 'Dizzy';
	@override String get quickActions => 'Quick Actions';
	@override String get addBloodRecord => 'Add Blood Test';
	@override String get addMedicine => 'Add Medicine';
	@override String get scanLabTest => 'Scan Lab Report';
	@override String get scanHub => 'Scan Hub';
	@override String get scanHistory => 'Scan History';
	@override String get scanHistorySubtitle => 'Track AI screening and doctor report sharing';
	@override String get challenges => 'Health Challenges';
	@override String get hbChartTitle => 'Hemoglobin Trend (Hb)';
	@override String get hbChartEmptySubtitle => 'Log your tests to track your recovery curve visually';
	@override String get hbChartSingleRecordSubtitle => 'Add another periodic blood test to view the chart and compare results.';
	@override String get statusCritical => 'Critical';
	@override String get normalMin => 'Normal Min (12.0)';
	@override String get normalMax => 'Normal Max (16.0)';
	@override String recentTestsRecorded({required int count}) => 'Last ${count} recorded tests';
	@override String get opticalScan => 'Optical AI Scan';
	@override String get allDosesCompleted => 'All doses completed for today! 🎉';
	@override String get nutritionTipTitle => 'Daily Iron Nutrition Tip';
	@override String get exploreDiet => 'Explore Diet Plan & Foods';
	@override String get allergyAlertTitle => 'Clinical Allergy & Safety Notice';
	@override String get favismAlertNotice => 'Favism (G6PD): Strictly avoid fava beans, broad beans, and oxidative medications to prevent acute hemolysis.';
	@override String get celiacAlertNotice => 'Celiac / Gluten: Strictly avoid gluten-containing grains to ensure optimal intestinal iron absorption.';
	@override String get todayChallenge => 'Today\'s Challenge';
	@override String get completeChallenge => 'Complete';
	@override String get completed => 'Completed';
	@override late final _Translations$home$nutritionTips$en nutritionTips = _Translations$home$nutritionTips$en._(_root);
}

// Path: blood
class _Translations$blood$en extends Translations$blood$ar {
	_Translations$blood$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Blood Records';
	@override String get addRecord => 'Add Blood Record';
	@override String get editRecord => 'Edit Record';
	@override String get recordDetails => 'Record Details';
	@override String get date => 'Record Date';
	@override String get hemoglobin => 'Hemoglobin (Hb)';
	@override String get hemoglobinUnit => 'g/dL';
	@override String get rbc => 'Red Blood Cells (RBC)';
	@override String get rbcUnit => 'million/μL';
	@override String get mcv => 'Mean Corpuscular Volume (MCV)';
	@override String get mcvUnit => 'fL';
	@override String get ferritin => 'Ferritin';
	@override String get ferritinUnit => 'ng/mL';
	@override String get b12 => 'Vitamin B12';
	@override String get b12Unit => 'pg/mL';
	@override String get notes => 'Additional Notes';
	@override String get notesHint => 'e.g. Fasting test taken in morning...';
	@override String get scanWithOcr => 'Scan Lab Report with AI OCR';
	@override String get exportPdf => 'Export PDF Report for Doctor';
	@override String get history => 'Previous Records';
	@override String get noRecords => 'No blood records added yet';
	@override String get deleteConfirm => 'Are you sure you want to delete this record?';
	@override String get ocrSubtitle => 'Take a photo of your test report and numbers will auto-fill';
	@override String get ocrSuccess => 'Data extracted successfully from report!';
	@override String get ocrFailed => 'Failed to read report, please enter data manually';
	@override String get recordSavedSuccess => 'Blood record saved successfully';
	@override String get exportPdfSuccess => 'Report exported successfully';
	@override String get hemoglobinRequired => 'Hemoglobin value is required';
	@override String get invalidNumber => 'Please enter a valid number';
	@override String get hemoglobinHint => 'e.g. 12.5';
	@override String get rbcHint => 'e.g. 4.5';
	@override String get mcvHint => 'e.g. 85.0';
	@override String get ferritinHint => 'e.g. 45.0';
	@override String get b12Hint => 'e.g. 320.0';
	@override String get takePhotoCamera => 'Take Photo with Camera';
	@override String get chooseFromGallery => 'Choose from Gallery';
	@override String get criticalAlert => 'Critical Medical Alert';
	@override String get criticalHbWarning => 'Hemoglobin level is critically low (< 7.0 g/dL). Please seek immediate emergency medical care.';
	@override String get mentzerIndex => 'Mentzer Index';
	@override String get mentzerIronHint => 'Suggests Iron Deficiency (>= 13)';
	@override String get mentzerThalHint => 'Suggests Thalassemia Trait (< 13)';
	@override String get mentzerMacrocytic => 'Macrocytic (> 100)';
	@override String get mentzerNormal => 'Normal Size (80 - 100)';
	@override String get criticalConfirmSave => 'Do you want to confirm saving this record to track your progress?';
	@override String get reviewAction => 'Edit';
	@override String get saveAndTrackAction => 'Save & Track';
	@override String get scanAction => 'Scan';
	@override String get labTestValues => 'Lab Test Values';
	@override String get labValuesSubtitle => 'Hemoglobin is required; other values are optional from your report';
	@override String get safeZone => 'Safe Zone (12.0 - 16.0)';
	@override String get normalRange => 'Normal Range';
	@override String get hct => 'Hematocrit (HCT)';
	@override String get hctUnit => '%';
	@override String get hctHint => 'e.g. 41.7';
	@override String get mch => 'Mean Corpuscular Hb (MCH)';
	@override String get mchUnit => 'pg';
	@override String get mchHint => 'e.g. 30.5';
	@override String get mchc => 'Mean Corpuscular Hb Conc (MCHC)';
	@override String get mchcUnit => 'g/dL';
	@override String get mchcHint => 'e.g. 35.5';
	@override String get rdw => 'Red Cell Distribution Width (RDW)';
	@override String get rdwUnit => '%';
	@override String get rdwHint => 'e.g. 11.7';
	@override String get platelets => 'Platelets (PLT)';
	@override String get plateletsUnit => 'x10³/μL';
	@override String get plateletsHint => 'e.g. 214';
	@override String get wbc => 'White Blood Cells (WBC)';
	@override String get wbcUnit => 'x10³/μL';
	@override String get wbcHint => 'e.g. 4.4';
	@override String get differentialSection => 'Differential White Cell Count';
	@override String get neutrophils => 'Neutrophils %';
	@override String get neutrophilsUnit => '%';
	@override String get neutrophilsHint => 'e.g. 58.1';
	@override String get lymphocytes => 'Lymphocytes %';
	@override String get lymphocytesUnit => '%';
	@override String get lymphocytesHint => 'e.g. 34.8';
	@override String get monocytes => 'Monocytes %';
	@override String get monocytesUnit => '%';
	@override String get monocytesHint => 'e.g. 4.0';
	@override String get eosinophils => 'Eosinophils %';
	@override String get eosinophilsUnit => '%';
	@override String get eosinophilsHint => 'e.g. 3.0';
	@override String get basophils => 'Basophils %';
	@override String get basophilsUnit => '%';
	@override String get basophilsHint => 'e.g. 0.1';
	@override String get plateletsAndWbcSection => 'Platelets & White Blood Cells';
	@override String get rbcPanelSection => 'Red Blood Cell Panel (RBC Indices)';
	@override String get ironAndB12Section => 'Iron Stores & Vitamins';
}

// Path: medicine
class _Translations$medicine$en extends Translations$medicine$ar {
	_Translations$medicine$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'My Medications';
	@override String get addMedicine => 'Add New Medicine';
	@override String get name => 'Medicine Name';
	@override String get nameHint => 'e.g. Feroglobin Capsules';
	@override String get dose => 'Dosage';
	@override String get doseHint => 'e.g. 1 capsule after lunch';
	@override late final _Translations$medicine$suggestedNames$en suggestedNames = _Translations$medicine$suggestedNames$en._(_root);
	@override late final _Translations$medicine$suggestedDoses$en suggestedDoses = _Translations$medicine$suggestedDoses$en._(_root);
	@override String get time => 'Dose Time';
	@override String get days => 'Days of the Week';
	@override String get allDays => 'Everyday';
	@override String get taken => 'Dose Taken';
	@override String get notTaken => 'Not Taken Yet';
	@override String get notScheduledToday => 'Not scheduled today';
	@override String get noDosesToday => 'No doses scheduled for today';
	@override String lastTakenToday({required String time}) => 'Last taken: Today ${time}';
	@override String lastTakenYesterday({required String time}) => 'Last taken: Yesterday ${time}';
	@override String lastTakenDate({required String date, required String time}) => 'Last taken: ${date} ${time}';
	@override String streak({required int days}) => 'Streak: ${days} days';
	@override String get deleteConfirm => 'Are you sure you want to delete this medication?';
	@override String get noMedicines => 'No medications added yet';
	@override String get nameRequired => 'Medicine name is required';
	@override String get doseRequired => 'Dosage is required';
	@override String get addSuccess => 'Medicine added successfully';
	@override String streakDays({required int days}) => '${days} days';
	@override String reminderTitle({required String name}) => 'Medication Reminder: ${name}';
	@override String reminderBody({required String dose}) => 'Dosage: ${dose}';
	@override String get snoozeTitle => 'Snoozed Reminder';
	@override String get snoozeBody => 'Time to take your medication (after snooze)';
	@override String get snoozeAction => 'Snooze (10 min)';
	@override String get dosesCompletedToday => 'Great! Today\'s doses completed 🎉';
	@override String get todayDosesTracking => 'Today\'s Doses Tracking';
	@override String dosesProgress({required int taken, required int total}) => '${taken} of ${total} doses completed';
	@override String get ironAbsorptionTip => 'Avoid tea, coffee, and milk for 2 hours before or after taking iron for optimal absorption.';
	@override String get withVitaminC => 'With Vitamin C';
	@override String get ironGuidanceTip => 'Take iron with Vitamin C (e.g. orange juice). Avoid tea, coffee, or milk for 2 hours before and after.';
	@override String get am => 'AM';
	@override String get pm => 'PM';
	@override String get medicineDetails => 'Medication Details';
	@override String get scheduleAndReminder => 'Schedule & Reminder';
	@override String get daily => 'Daily (Every Day)';
	@override String get customDays => 'Specific Days';
	@override String get tapToSetTime => 'Tap to change time';
	@override String get quickSuggestions => 'Quick Suggestions';
	@override String get dailyReminderNote => 'Reminder will ring daily at the scheduled time';
	@override String get specificDaysReminderNote => 'Reminder will ring on selected days only';
	@override String get sat => 'Sat';
	@override String get sun => 'Sun';
	@override String get mon => 'Mon';
	@override String get tue => 'Tue';
	@override String get wed => 'Wed';
	@override String get thu => 'Thu';
	@override String get fri => 'Fri';
}

// Path: challenges
class _Translations$challenges$en extends Translations$challenges$ar {
	_Translations$challenges$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Adherence Challenges';
	@override String get subtitle => 'Stay healthy and earn accomplishment badges';
	@override String get completed => 'Completed!';
	@override String get inProgress => 'In Progress';
	@override String get badgeEarned => 'Badge Earned 🎖️';
	@override String get emptySubtitle => 'Stay consistent with your medications and regular tests to unlock health challenge badges';
	@override String get goToHome => 'Go to Home';
}

// Path: diet
class _Translations$diet$en extends Translations$diet$ar {
	_Translations$diet$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Diet & Nutrition';
	@override String get tabFoods => 'Iron-Rich Foods';
	@override String get tabAiPlan => 'AI Nutrition Plan';
	@override String get ironContent => 'Iron Content';
	@override String get benefits => 'Health Benefits';
	@override String get generatePlan => 'Generate Custom Nutrition Plan';
	@override String get generatingPlan => 'AI is analyzing your lab tests and crafting your plan...';
	@override String get planSubtitle => 'Personalized plan based on your latest blood tests and ferritin';
	@override String get refreshPlan => 'Refresh Nutrition Plan';
	@override String get aiEmptyPrompt => 'Tap the button to generate personalized nutrition recommendations from AI based on your latest blood tests.';
	@override String get planGeneratedSuccess => 'Nutrition plan generated successfully';
	@override String get categoryAll => 'All';
	@override String get categoryProtein => 'Proteins';
	@override String get categoryVegetables => 'Vegetables';
	@override String get categoryLegumes => 'Legumes';
	@override String get categoryNuts => 'Nuts & Seeds';
	@override String get categoryFruits => 'Fruits & Dried';
	@override String get categoryGrains => 'Whole Grains';
	@override String get categoryOther => 'Other';
	@override String get emptyCategoryDesc => 'No foods found in this category right now';
	@override String get viewAllFoods => 'View All Foods';
	@override String get sharePlan => 'Share Plan';
	@override String get copyPlan => 'Copy Plan';
	@override String get planCopied => 'Diet plan copied to clipboard';
	@override String get yourAiPlanTitle => 'Your Personalized Diet Plan';
	@override String get allergiesProtectedBanner => 'Your food allergies have been safely excluded from meal recommendations';
}

// Path: profile
class _Translations$profile$en extends Translations$profile$ar {
	_Translations$profile$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Profile';
	@override String get editProfile => 'Edit Profile Details';
	@override String get settings => 'Settings';
	@override String get appearance => 'Appearance';
	@override String get themeMode => 'Theme';
	@override String get darkMode => 'Dark Mode';
	@override String get lightMode => 'Light Mode';
	@override String get language => 'Language';
	@override String get arabic => 'العربية';
	@override String get english => 'English';
	@override String get notifications => 'Reminders & Notifications';
	@override String get aboutApp => 'About App';
	@override String version({required String version}) => 'Version ${version}';
	@override String get terms => 'Terms & Conditions';
	@override String get privacy => 'Privacy Policy';
	@override String get defaultUser => 'User';
	@override String get weight => 'Weight (kg)';
	@override String get height => 'Height (cm)';
	@override String get weightHint => 'e.g. 70';
	@override String get heightHint => 'e.g. 175';
	@override String get age => 'Age';
	@override String get ageHint => 'e.g. 25';
	@override String get gender => 'Gender';
	@override String get male => 'Male';
	@override String get female => 'Female';
	@override String get name => 'Full Name';
	@override String get nameHint => 'John Doe';
	@override String get updateSuccess => 'Profile updated successfully';
	@override String get updateFailed => 'Failed to update profile';
	@override String get bmi => 'Body Mass Index (BMI)';
	@override String bmiValue({required String value}) => '${value} kg/m²';
	@override String get personalInfo => 'Vital Info';
	@override String get healthMetrics => 'Physical Metrics';
	@override String get changePhoto => 'Change Profile Photo';
	@override String get changePhotoSubtitle => 'Tap to update photo via camera or gallery';
	@override String get choosePhotoSource => 'Choose Photo Source';
	@override String get foodAllergies => 'Food Allergies & Restrictions';
	@override String get foodAllergiesSubtitle => 'Select foods to strictly exclude from your AI nutrition recommendations';
	@override String get noAllergies => 'No food allergies recorded';
	@override String get addAllergiesPrompt => 'Tap to add dietary restrictions to protect your AI meal plan';
	@override String get allergyFavism => 'Favism / Legumes (G6PD)';
	@override String get allergyGluten => 'Gluten / Celiac Disease';
	@override String get allergyDairy => 'Dairy / Lactose';
	@override String get allergyEggs => 'Eggs';
	@override String get allergyNuts => 'Nuts & Peanuts';
	@override String get allergySeafood => 'Seafood & Shellfish';
	@override String get allergySoy => 'Soybeans';
}

// Path: scan
class _Translations$scan$en extends Translations$scan$ar {
	_Translations$scan$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Scan & Test Center';
	@override String get subtitle => 'Integrated smart screening for anemia and blood tests';
	@override String get anemiaScanTitle => 'Smart Anemia Scan';
	@override String get anemiaScanDesc => 'AI evaluation of clinical signs and risk indicators';
	@override String get bloodScanTitle => 'Blood Test Scan (OCR)';
	@override String get bloodScanDesc => 'Capture lab test photo to extract CBC values automatically';
	@override String get startScan => 'Start Scan Now';
	@override String get scanHistory => 'Scan Verification History';
	@override String get scanHistorySubtitle => 'Track AI screening, generate medical report & share with doctor';
	@override String get noHistory => 'No scans recorded in history yet';
	@override String get stage1Title => 'Stage 1: AI Screening';
	@override String get stage1Desc => 'Initial smart model analysis of reported symptoms and lab metrics';
	@override String get stage2Title => 'Stage 2: Doctor Report & Consultation';
	@override String get stage2Desc => 'Prepare and share a comprehensive medical report directly with your doctor';
	@override String get stage3Title => 'Stage 3: Treatment Plan & Recovery';
	@override String get stage3Desc => 'Follow prescribed regimen, schedule supplements, and track adherence';
	@override String get stageCompleted => 'Completed';
	@override String get stageInProgress => 'In Review';
	@override String get stagePending => 'Pending';
	@override String get anemiaQuestionnaireTitle => 'Clinical Symptoms Questionnaire';
	@override String get anemiaQuestionnaireSubtitle => 'Select symptoms you regularly experience for immediate assessment';
	@override String get fatigue => 'Pale skin or facial pallor';
	@override String get dizziness => 'Frequent dizziness or lightheadedness when standing';
	@override String get weakness => 'Constant general fatigue and weakness';
	@override String get shortBreath => 'Shortness of breath on light exertion';
	@override String get coldHands => 'Cold hands and feet';
	@override String get headache => 'Persistent headaches or difficulty concentrating';
	@override String get checkResultTitle => 'AI Screening Result';
	@override String get riskLow => 'Low Risk';
	@override String get riskModerate => 'Moderate Risk';
	@override String get riskHigh => 'High Risk';
	@override String get checkLow => 'Low probability of anemia (mild symptoms)';
	@override String get checkModerate => 'Moderate probability; a CBC blood test is recommended';
	@override String get checkHigh => 'High probability of anemia; please consult a doctor and check ferritin immediately';
	@override String get stageNotStarted => 'Not Started';
	@override String get stageNeedsLab => 'Lab Test Required';
	@override String get stageActive => 'Active & Approved';
	@override String get stageRecsReady => 'Recommendations Ready';
	@override String get stageVerified => 'Lab Verified';
	@override String get retakeScan => 'Retake Symptom Scan';
	@override String get startSymptomsScan => 'Start Symptom Scan Now';
	@override String get startOpticalScan => 'Start Optical Pallor Scan';
	@override String get addBloodTest => 'Add Lab Blood Test';
	@override String get addMedicine => 'Add Medicine / Supplement';
	@override String get viewMedicines => 'View Treatment Plan';
	@override String get verificationProgress => 'Verification Progress';
	@override String stageProgress({required int current, required int total}) => 'Stage ${current} of ${total}';
	@override String get noSymptomScanYet => 'Clinical symptom assessment not performed yet';
	@override String get noSymptomScanDesc => 'Smart screening evaluates 6 clinical signs to assess anemia risk';
	@override String symptomsDetected({required int count}) => 'Reported symptoms: ${count} of 6 clinical signs';
	@override String lastScanDate({required String date}) => 'Scan date: ${date}';
	@override String get stage2PendingOn1 => 'Requires completing initial AI symptom screening first';
	@override String get stage2NeedsBloodRecord => 'Recommended to attach a CBC blood test to match and verify lab metrics';
	@override String get stage2ScanReportTip => 'You can scan your lab report with OCR or enter values manually';
	@override String stage2VerifiedHb({required String hb, required String status}) => 'Latest Hemoglobin: ${hb} g/dL (${status})';
	@override String stage2LabDate({required String date}) => 'Lab test date: ${date}';
	@override String get stage2LabVerified => 'Clinically verified and matched with lab metrics';
	@override String get stage2ReadyToShare => 'Clinical Report Ready to Share with Doctor';
	@override String get stage2Shared => 'Report Shared with Doctor';
	@override String stage2SharedOn({required String date}) => 'Report shared on: ${date}';
	@override String get shareWithDoctor => 'Share Report with Doctor';
	@override String get reportSharedSuccess => 'Medical report shared successfully';
	@override String get aiScanIncluded => 'AI Symptoms Screening: Included in report';
	@override String get cbcMetricsIncluded => 'CBC Blood Test Metrics: Included in report';
	@override String get attachBloodRecordTip => 'You can also add or scan a CBC report to include lab readings';
	@override String get updateBloodTest => 'Update CBC Blood Test';
	@override String get viewDoctorReport => 'Preview Medical Report';
	@override String get shareDoctorMessage => 'Hello Doctor, I am sharing my Anemia screening and health report from Anemia Care app.';
	@override String get stage3Pending => 'Treatment plan is finalized after clinical and lab verification';
	@override String get stage3RecsDesc => 'Based on findings, iron supplementation and diet adjustments are recommended';
	@override String get stage3AddMedTip => 'Add prescribed medication to enable daily smart reminders';
	@override String stage3ActiveMeds({required int count}) => 'Treatment plan: ${count} active medications scheduled';
	@override String get stage3RemindersActive => 'Daily reminders enabled for adherence tracking';
	@override String get stage3DietTip => 'Medical tip: Take iron with Vitamin C for optimal absorption';
	@override String get allStagesCompleted => 'Completed 3/3';
	@override String get aiDiagnosticHeader => 'AI Diagnostic Screening (Edge AI):';
	@override String accuracyPercent({required int percent}) => 'Accuracy ${percent}%';
	@override String observedFactors({required String factors}) => 'Observed Factors: ${factors}';
	@override String get eyeScanTitle => 'Eye Scan';
	@override String get eyeScanDesc => 'AI evaluation of inner eyelid microvascular redness & pallor';
	@override String get fingerScanTitle => 'Fingernail Bed Scan';
	@override String get fingerScanDesc => 'AI optical analysis of nailbed capillary pallor';
	@override String get faceScanTitle => 'Face Scan';
	@override String get faceScanDesc => 'AI optical analysis of facial dermal perfusion and lip pallor';
	@override String get symptomsScanTitle => 'Clinical Symptoms Check';
	@override String get symptomsScanDesc => 'Multi-factor clinical evaluation based on personal symptoms';
	@override String get eyeGuideTitle => 'Eye Alignment Guide';
	@override String get eyeGuideDesc => 'Gently pull down your lower eyelid to reveal the pink/red inner eyelid tissue inside the oval frame.';
	@override String get fingerGuideTitle => 'Fingernail Alignment Guide';
	@override String get fingerGuideDesc => 'Place your thumb or index fingernail flat inside the square frame under uniform lighting.';
	@override String get faceGuideTitle => 'Face Alignment Guide';
	@override String get faceGuideDesc => 'Center your face inside the oval frame in even lighting with clear cheeks and lips visible.';
	@override String get retake => 'Retake Photo';
	@override String get analyze => 'Analyze Pallor with AI';
	@override String get analyzingImage => 'Analyzing vascular color and capillary pallor...';
	@override String get opticalResultTitle => 'Optical Pallor Assessment';
	@override String get pallorDetected => 'Pallor Detected (Suggests Anemia)';
	@override String get normalVascularity => 'Normal Microvascular Redness';
	@override String get erythemaScore => 'Tissue Erythema Index';
	@override String get opticalDisclaimer => 'This optical analysis is a non-invasive preliminary screening tool and does not replace a venous blood CBC test.';
	@override String get consultDoctorRecommendation => 'A confirmatory CBC blood test is recommended to verify hemoglobin and iron reserves.';
	@override String get opticalScanSavedSuccess => 'Optical screening result saved successfully';
	@override String get eyeConjunctiva => 'Eye';
	@override String get fingernailBed => 'Nails';
	@override String get facePallor => 'Face';
	@override String get scanAccuracyTips => 'Scan Accuracy Tips';
	@override String get scanAccuracySubtitle => 'For the highest clinical screening fidelity';
	@override String get alignmentTipTitle => 'Precise Framing';
	@override String get lightingTipTitle => 'Balanced Natural Light';
	@override String get steadyTipTitle => 'Sharp Camera Focus';
	@override String get readyForAnalysis => 'Image ready for AI screening';
	@override String get lightingTip => 'Ensure clear, balanced ambient light and avoid intense specular flash glare.';
	@override String get steadyTip => 'Hold camera steady to capture sharp focus of microvascular capillaries.';
	@override String get rednessRatio => 'Redness Ratio';
	@override String get estimatedHb => 'Estimated Hb';
	@override String get aiConfidence => 'AI Confidence';
	@override String get visionInsight => 'Multimodal Vision Insight';
	@override String get confirmWithCbc => 'Confirm with CBC Blood Test';
	@override String get pallorNormal => 'Normal Microvascular Redness';
	@override String get pallorMild => 'Mild Pallor (Potential Borderline Anemia)';
	@override String get pallorModerate => 'Moderate Pallor (Suspected Anemia)';
	@override String get pallorSevere => 'Severe Pallor (High Anemia Probability)';
	@override String get tabProtocolJourney => 'Diagnostic Journey';
	@override String get tabActivityHistory => 'Scans & Lab History';
	@override String get historyLogEmpty => 'No previous lab tests or scans recorded yet';
	@override String get historyLogEmptyDesc => 'Your recorded blood tests and screening sessions will appear here chronologically.';
	@override String get recordTypeBlood => 'CBC Blood Test';
	@override String get recordTypeSymptom => 'Symptoms Screening';
	@override String get recordTypeOptical => 'Camera Optical Scan';
	@override String opticalScanSummary({required Object target, required Object grade}) => 'Optical Screening: ${target} (${grade})';
	@override String opticalScanDetails({required Object target, required Object grade}) => 'Target: ${target} • Result: ${grade}';
	@override String get latestTest => 'Latest Test';
	@override String get allStagesVerified => 'All Stages Verified 🌟';
	@override String totalTestsLogged({required int count}) => '${count} Recorded Tests';
	@override String protocolProgress({required int percent}) => '${percent}% Completed';
	@override String get symptomsTagTitle => 'Identified Symptoms';
	@override String get opticalScanTagTitle => 'Optical Pallor Result';
	@override String get activePrescriptionsTitle => 'Active Prescriptions';
	@override String get verifiedBadge => 'Verified';
	@override String get pendingBadge => 'Pending';
	@override String get inProgressBadge => 'In Progress';
	@override String get onDeviceTflite => 'On-device neural network model (TensorFlow Lite)';
	@override String get neuralDistribution => 'Neural Network Probabilities Distribution:';
	@override String get askGemini => 'Consult AI Co-Pilot (Gemini)';
	@override String get consultingGemini => 'Consulting AI Co-Pilot...';
	@override String get requestGemini => 'Request Detailed Gemini AI Insight';
	@override String get geminiKeyNotice => 'Gemini AI requires GEMINI_API_KEY or active internet connection.';
	@override String get stage1Prefix => 'Stage 1: ';
	@override String get stage2Prefix => 'Stage 2: ';
	@override String get stage3Prefix => 'Stage 3: ';
}

// Path: home.nutritionTips
class _Translations$home$nutritionTips$en extends Translations$home$nutritionTips$ar {
	_Translations$home$nutritionTips$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get vitaminCTitle => 'Vitamin C Absorption Booster';
	@override String get vitaminCBody => 'Pairing orange juice or bell peppers with plant-based iron increases iron absorption by up to 3 times.';
	@override String get teaCoffeeTitle => 'Tea & Coffee Separation';
	@override String get teaCoffeeBody => 'Black tea and coffee contain tannins that inhibit iron absorption. Keep them 1 to 2 hours away from meals.';
	@override String get calciumTitle => 'Calcium & Iron Interference';
	@override String get calciumBody => 'Calcium competes with iron in intestinal absorption. Separate dairy from iron-rich meals by at least 2 hours.';
	@override String get hemeIronTitle => 'Heme (Animal) Iron';
	@override String get hemeIronBody => 'Iron in red meats and poultry is absorbed 2 to 3 times faster than non-heme plant iron without inhibition.';
	@override String get castIronTitle => 'Cooking in Cast Iron Skillets';
	@override String get castIronBody => 'Cooking acidic foods like tomato sauce in cast iron cookware naturally elevates the iron content of meals.';
}

// Path: medicine.suggestedNames
class _Translations$medicine$suggestedNames$en extends Translations$medicine$suggestedNames$ar {
	_Translations$medicine$suggestedNames$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get feroglobin => 'Feroglobin Capsules';
	@override String get ferrotron => 'Ferrotron Capsules';
	@override String get vitaminC => 'Vitamin C';
	@override String get folicAcid => 'Folic Acid';
}

// Path: medicine.suggestedDoses
class _Translations$medicine$suggestedDoses$en extends Translations$medicine$suggestedDoses$ar {
	_Translations$medicine$suggestedDoses$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get oneDaily => '1 capsule daily';
	@override String get twoDaily => '2 capsules daily';
	@override String get afterMeals => '5 ml after meals';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEn {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'shared.appName' => 'Anemia Care',
			'shared.getStarted' => 'Get Started',
			'shared.save' => 'Save',
			'shared.cancel' => 'Cancel',
			'shared.delete' => 'Delete',
			'shared.edit' => 'Edit',
			'shared.confirm' => 'Confirm',
			'shared.retry' => 'Retry',
			'shared.loading' => 'Loading...',
			'shared.errorOccurred' => 'An unexpected error occurred',
			'shared.noData' => 'No data available',
			'shared.viewAll' => 'View All',
			'shared.success' => 'Success',
			'shared.search' => 'Search...',
			'shared.continueText' => 'Continue',
			'shared.back' => 'Back',
			'shared.done' => 'Done',
			'shared.close' => 'Close',
			'shared.pageNotFound' => ({required String uri}) => 'Page not found: ${uri}',
			'shared.saturday' => 'Saturday',
			'shared.sunday' => 'Sunday',
			'shared.monday' => 'Monday',
			'shared.tuesday' => 'Tuesday',
			'shared.wednesday' => 'Wednesday',
			'shared.thursday' => 'Thursday',
			'shared.friday' => 'Friday',
			'shared.commaSeparator' => ', ',
			'auth.loginTitle' => 'Sign In',
			'auth.loginSubtitle' => 'Welcome back! Please enter your details to continue',
			'auth.signUpTitle' => 'Create Account',
			'auth.signUpSubtitle' => 'Join us to track your health and treat anemia accurately',
			'auth.email' => 'Email Address',
			'auth.emailHint' => 'example@email.com',
			'auth.emailRequired' => 'Email is required',
			'auth.emailInvalid' => 'Please enter a valid email address',
			'auth.password' => 'Password',
			'auth.passwordHint' => '••••••••',
			'auth.passwordRequired' => 'Password is required',
			'auth.passwordTooShort' => 'Password must be at least 6 characters',
			'auth.confirmPassword' => 'Confirm Password',
			'auth.confirmPasswordRequired' => 'Please confirm your password',
			'auth.passwordsDoNotMatch' => 'Passwords do not match',
			'auth.name' => 'Full Name',
			'auth.nameHint' => 'John Doe',
			'auth.nameRequired' => 'Name is required',
			'auth.nameTooShort' => 'Name must be at least 2 characters',
			'auth.age' => 'Age',
			'auth.ageHint' => 'e.g. 25',
			'auth.ageRequired' => 'Age is required',
			'auth.ageInvalid' => 'Please enter a valid age (1-120)',
			'auth.gender' => 'Gender',
			'auth.male' => 'Male',
			'auth.female' => 'Female',
			'auth.forgotPassword' => 'Forgot Password?',
			'auth.forgotPasswordTitle' => 'Reset Password',
			'auth.forgotPasswordSubtitle' => 'Enter your email and we\'ll send you a password reset link',
			'auth.sendResetLink' => 'Send Reset Link',
			'auth.resetLinkSent' => 'Password reset link sent to your email',
			'auth.login' => 'Sign In',
			'auth.signUp' => 'Sign Up',
			'auth.dontHaveAccount' => 'Don\'t have an account?',
			'auth.alreadyHaveAccount' => 'Already have an account?',
			'auth.orContinueWith' => 'Or continue with',
			'auth.googleSignIn' => 'Continue with Google',
			'auth.logout' => 'Log Out',
			'auth.logoutConfirmTitle' => 'Confirm Logout',
			'auth.logoutConfirmMessage' => 'Are you sure you want to log out?',
			'auth.deleteAccount' => 'Delete Account Permanently',
			'auth.deleteAccountConfirm' => 'Are you sure you want to delete your account? All medical records and data will be permanently removed.',
			'auth.deleteAccountSuccess' => 'Account deleted successfully',
			'auth.loginFailed' => 'Failed to log in',
			'auth.registerFailed' => 'Failed to create account',
			'auth.weight' => 'Weight (kg)',
			'auth.weightHint' => 'e.g. 70',
			'auth.height' => 'Height (cm)',
			'auth.heightHint' => 'e.g. 175',
			'auth.weightOptional' => 'Weight (kg)',
			'auth.heightOptional' => 'Height (cm)',
			'auth.weightInvalid' => 'Please enter a valid weight (20-300 kg)',
			'auth.heightInvalid' => 'Please enter a valid height (40-250 cm)',
			'auth.bodyMetricsSection' => 'Body Metrics (for BMI & Nutrition)',
			'auth.foodAllergiesOptional' => 'Food Allergies & Restrictions (optional)',
			'onboarding.title1' => 'Track Hemoglobin Levels',
			'onboarding.subtitle1' => 'Log blood test results and monitor iron recovery accurately',
			'onboarding.title2' => 'Smart Medication Reminders',
			'onboarding.subtitle2' => 'Never miss a dose again with daily scheduling and streak tracking',
			'onboarding.title3' => 'Smart Dietary Guidance',
			'onboarding.subtitle3' => 'Personalized nutrition recommendations powered by AI to boost iron absorption',
			'home.title' => 'Home',
			'home.greeting' => 'Hello',
			'home.greetingUser' => ({required String name}) => 'Hello, ${name}',
			'home.welcomeBack' => 'Welcome back!',
			'home.overview' => 'Health Overview',
			'home.latestHb' => 'Latest Hemoglobin',
			'home.statusNormal' => 'Normal',
			'home.statusMild' => 'Mild Anemia',
			'home.statusModerate' => 'Moderate Anemia',
			'home.statusSevere' => 'Severe Anemia',
			'home.todayMedicines' => 'Today\'s Medications',
			'home.medicineStreak' => 'Adherence Streak',
			'home.streakDays' => ({required int count}) => '${count} days streak',
			'home.howAreYouFeeling' => 'How are you feeling today?',
			'home.symptomLogged' => 'Your condition has been logged, thank you!',
			'home.feelingGreat' => 'Great',
			'home.feelingGood' => 'Good',
			'home.feelingTired' => 'Tired',
			'home.feelingDizzy' => 'Dizzy',
			'home.quickActions' => 'Quick Actions',
			'home.addBloodRecord' => 'Add Blood Test',
			'home.addMedicine' => 'Add Medicine',
			'home.scanLabTest' => 'Scan Lab Report',
			'home.scanHub' => 'Scan Hub',
			'home.scanHistory' => 'Scan History',
			'home.scanHistorySubtitle' => 'Track AI screening and doctor report sharing',
			'home.challenges' => 'Health Challenges',
			'home.hbChartTitle' => 'Hemoglobin Trend (Hb)',
			'home.hbChartEmptySubtitle' => 'Log your tests to track your recovery curve visually',
			'home.hbChartSingleRecordSubtitle' => 'Add another periodic blood test to view the chart and compare results.',
			'home.statusCritical' => 'Critical',
			'home.normalMin' => 'Normal Min (12.0)',
			'home.normalMax' => 'Normal Max (16.0)',
			'home.recentTestsRecorded' => ({required int count}) => 'Last ${count} recorded tests',
			'home.opticalScan' => 'Optical AI Scan',
			'home.allDosesCompleted' => 'All doses completed for today! 🎉',
			'home.nutritionTipTitle' => 'Daily Iron Nutrition Tip',
			'home.exploreDiet' => 'Explore Diet Plan & Foods',
			'home.allergyAlertTitle' => 'Clinical Allergy & Safety Notice',
			'home.favismAlertNotice' => 'Favism (G6PD): Strictly avoid fava beans, broad beans, and oxidative medications to prevent acute hemolysis.',
			'home.celiacAlertNotice' => 'Celiac / Gluten: Strictly avoid gluten-containing grains to ensure optimal intestinal iron absorption.',
			'home.todayChallenge' => 'Today\'s Challenge',
			'home.completeChallenge' => 'Complete',
			'home.completed' => 'Completed',
			'home.nutritionTips.vitaminCTitle' => 'Vitamin C Absorption Booster',
			'home.nutritionTips.vitaminCBody' => 'Pairing orange juice or bell peppers with plant-based iron increases iron absorption by up to 3 times.',
			'home.nutritionTips.teaCoffeeTitle' => 'Tea & Coffee Separation',
			'home.nutritionTips.teaCoffeeBody' => 'Black tea and coffee contain tannins that inhibit iron absorption. Keep them 1 to 2 hours away from meals.',
			'home.nutritionTips.calciumTitle' => 'Calcium & Iron Interference',
			'home.nutritionTips.calciumBody' => 'Calcium competes with iron in intestinal absorption. Separate dairy from iron-rich meals by at least 2 hours.',
			'home.nutritionTips.hemeIronTitle' => 'Heme (Animal) Iron',
			'home.nutritionTips.hemeIronBody' => 'Iron in red meats and poultry is absorbed 2 to 3 times faster than non-heme plant iron without inhibition.',
			'home.nutritionTips.castIronTitle' => 'Cooking in Cast Iron Skillets',
			'home.nutritionTips.castIronBody' => 'Cooking acidic foods like tomato sauce in cast iron cookware naturally elevates the iron content of meals.',
			'blood.title' => 'Blood Records',
			'blood.addRecord' => 'Add Blood Record',
			'blood.editRecord' => 'Edit Record',
			'blood.recordDetails' => 'Record Details',
			'blood.date' => 'Record Date',
			'blood.hemoglobin' => 'Hemoglobin (Hb)',
			'blood.hemoglobinUnit' => 'g/dL',
			'blood.rbc' => 'Red Blood Cells (RBC)',
			'blood.rbcUnit' => 'million/μL',
			'blood.mcv' => 'Mean Corpuscular Volume (MCV)',
			'blood.mcvUnit' => 'fL',
			'blood.ferritin' => 'Ferritin',
			'blood.ferritinUnit' => 'ng/mL',
			'blood.b12' => 'Vitamin B12',
			'blood.b12Unit' => 'pg/mL',
			'blood.notes' => 'Additional Notes',
			'blood.notesHint' => 'e.g. Fasting test taken in morning...',
			'blood.scanWithOcr' => 'Scan Lab Report with AI OCR',
			'blood.exportPdf' => 'Export PDF Report for Doctor',
			'blood.history' => 'Previous Records',
			'blood.noRecords' => 'No blood records added yet',
			'blood.deleteConfirm' => 'Are you sure you want to delete this record?',
			'blood.ocrSubtitle' => 'Take a photo of your test report and numbers will auto-fill',
			'blood.ocrSuccess' => 'Data extracted successfully from report!',
			'blood.ocrFailed' => 'Failed to read report, please enter data manually',
			'blood.recordSavedSuccess' => 'Blood record saved successfully',
			'blood.exportPdfSuccess' => 'Report exported successfully',
			'blood.hemoglobinRequired' => 'Hemoglobin value is required',
			'blood.invalidNumber' => 'Please enter a valid number',
			'blood.hemoglobinHint' => 'e.g. 12.5',
			'blood.rbcHint' => 'e.g. 4.5',
			'blood.mcvHint' => 'e.g. 85.0',
			'blood.ferritinHint' => 'e.g. 45.0',
			'blood.b12Hint' => 'e.g. 320.0',
			'blood.takePhotoCamera' => 'Take Photo with Camera',
			'blood.chooseFromGallery' => 'Choose from Gallery',
			'blood.criticalAlert' => 'Critical Medical Alert',
			'blood.criticalHbWarning' => 'Hemoglobin level is critically low (< 7.0 g/dL). Please seek immediate emergency medical care.',
			'blood.mentzerIndex' => 'Mentzer Index',
			'blood.mentzerIronHint' => 'Suggests Iron Deficiency (>= 13)',
			'blood.mentzerThalHint' => 'Suggests Thalassemia Trait (< 13)',
			'blood.mentzerMacrocytic' => 'Macrocytic (> 100)',
			'blood.mentzerNormal' => 'Normal Size (80 - 100)',
			'blood.criticalConfirmSave' => 'Do you want to confirm saving this record to track your progress?',
			'blood.reviewAction' => 'Edit',
			'blood.saveAndTrackAction' => 'Save & Track',
			'blood.scanAction' => 'Scan',
			'blood.labTestValues' => 'Lab Test Values',
			'blood.labValuesSubtitle' => 'Hemoglobin is required; other values are optional from your report',
			'blood.safeZone' => 'Safe Zone (12.0 - 16.0)',
			'blood.normalRange' => 'Normal Range',
			'blood.hct' => 'Hematocrit (HCT)',
			'blood.hctUnit' => '%',
			'blood.hctHint' => 'e.g. 41.7',
			'blood.mch' => 'Mean Corpuscular Hb (MCH)',
			'blood.mchUnit' => 'pg',
			'blood.mchHint' => 'e.g. 30.5',
			'blood.mchc' => 'Mean Corpuscular Hb Conc (MCHC)',
			'blood.mchcUnit' => 'g/dL',
			'blood.mchcHint' => 'e.g. 35.5',
			'blood.rdw' => 'Red Cell Distribution Width (RDW)',
			'blood.rdwUnit' => '%',
			'blood.rdwHint' => 'e.g. 11.7',
			'blood.platelets' => 'Platelets (PLT)',
			'blood.plateletsUnit' => 'x10³/μL',
			'blood.plateletsHint' => 'e.g. 214',
			'blood.wbc' => 'White Blood Cells (WBC)',
			'blood.wbcUnit' => 'x10³/μL',
			'blood.wbcHint' => 'e.g. 4.4',
			'blood.differentialSection' => 'Differential White Cell Count',
			'blood.neutrophils' => 'Neutrophils %',
			'blood.neutrophilsUnit' => '%',
			'blood.neutrophilsHint' => 'e.g. 58.1',
			'blood.lymphocytes' => 'Lymphocytes %',
			'blood.lymphocytesUnit' => '%',
			'blood.lymphocytesHint' => 'e.g. 34.8',
			'blood.monocytes' => 'Monocytes %',
			'blood.monocytesUnit' => '%',
			'blood.monocytesHint' => 'e.g. 4.0',
			'blood.eosinophils' => 'Eosinophils %',
			'blood.eosinophilsUnit' => '%',
			'blood.eosinophilsHint' => 'e.g. 3.0',
			'blood.basophils' => 'Basophils %',
			'blood.basophilsUnit' => '%',
			'blood.basophilsHint' => 'e.g. 0.1',
			'blood.plateletsAndWbcSection' => 'Platelets & White Blood Cells',
			'blood.rbcPanelSection' => 'Red Blood Cell Panel (RBC Indices)',
			'blood.ironAndB12Section' => 'Iron Stores & Vitamins',
			'medicine.title' => 'My Medications',
			'medicine.addMedicine' => 'Add New Medicine',
			'medicine.name' => 'Medicine Name',
			'medicine.nameHint' => 'e.g. Feroglobin Capsules',
			'medicine.dose' => 'Dosage',
			'medicine.doseHint' => 'e.g. 1 capsule after lunch',
			'medicine.suggestedNames.feroglobin' => 'Feroglobin Capsules',
			'medicine.suggestedNames.ferrotron' => 'Ferrotron Capsules',
			'medicine.suggestedNames.vitaminC' => 'Vitamin C',
			'medicine.suggestedNames.folicAcid' => 'Folic Acid',
			'medicine.suggestedDoses.oneDaily' => '1 capsule daily',
			'medicine.suggestedDoses.twoDaily' => '2 capsules daily',
			'medicine.suggestedDoses.afterMeals' => '5 ml after meals',
			'medicine.time' => 'Dose Time',
			'medicine.days' => 'Days of the Week',
			'medicine.allDays' => 'Everyday',
			'medicine.taken' => 'Dose Taken',
			'medicine.notTaken' => 'Not Taken Yet',
			'medicine.notScheduledToday' => 'Not scheduled today',
			'medicine.noDosesToday' => 'No doses scheduled for today',
			'medicine.lastTakenToday' => ({required String time}) => 'Last taken: Today ${time}',
			'medicine.lastTakenYesterday' => ({required String time}) => 'Last taken: Yesterday ${time}',
			'medicine.lastTakenDate' => ({required String date, required String time}) => 'Last taken: ${date} ${time}',
			'medicine.streak' => ({required int days}) => 'Streak: ${days} days',
			'medicine.deleteConfirm' => 'Are you sure you want to delete this medication?',
			'medicine.noMedicines' => 'No medications added yet',
			'medicine.nameRequired' => 'Medicine name is required',
			'medicine.doseRequired' => 'Dosage is required',
			'medicine.addSuccess' => 'Medicine added successfully',
			'medicine.streakDays' => ({required int days}) => '${days} days',
			'medicine.reminderTitle' => ({required String name}) => 'Medication Reminder: ${name}',
			'medicine.reminderBody' => ({required String dose}) => 'Dosage: ${dose}',
			'medicine.snoozeTitle' => 'Snoozed Reminder',
			'medicine.snoozeBody' => 'Time to take your medication (after snooze)',
			'medicine.snoozeAction' => 'Snooze (10 min)',
			'medicine.dosesCompletedToday' => 'Great! Today\'s doses completed 🎉',
			'medicine.todayDosesTracking' => 'Today\'s Doses Tracking',
			'medicine.dosesProgress' => ({required int taken, required int total}) => '${taken} of ${total} doses completed',
			'medicine.ironAbsorptionTip' => 'Avoid tea, coffee, and milk for 2 hours before or after taking iron for optimal absorption.',
			'medicine.withVitaminC' => 'With Vitamin C',
			'medicine.ironGuidanceTip' => 'Take iron with Vitamin C (e.g. orange juice). Avoid tea, coffee, or milk for 2 hours before and after.',
			'medicine.am' => 'AM',
			'medicine.pm' => 'PM',
			'medicine.medicineDetails' => 'Medication Details',
			'medicine.scheduleAndReminder' => 'Schedule & Reminder',
			'medicine.daily' => 'Daily (Every Day)',
			'medicine.customDays' => 'Specific Days',
			'medicine.tapToSetTime' => 'Tap to change time',
			'medicine.quickSuggestions' => 'Quick Suggestions',
			'medicine.dailyReminderNote' => 'Reminder will ring daily at the scheduled time',
			'medicine.specificDaysReminderNote' => 'Reminder will ring on selected days only',
			'medicine.sat' => 'Sat',
			'medicine.sun' => 'Sun',
			'medicine.mon' => 'Mon',
			'medicine.tue' => 'Tue',
			'medicine.wed' => 'Wed',
			'medicine.thu' => 'Thu',
			'medicine.fri' => 'Fri',
			'challenges.title' => 'Adherence Challenges',
			'challenges.subtitle' => 'Stay healthy and earn accomplishment badges',
			'challenges.completed' => 'Completed!',
			'challenges.inProgress' => 'In Progress',
			'challenges.badgeEarned' => 'Badge Earned 🎖️',
			'challenges.emptySubtitle' => 'Stay consistent with your medications and regular tests to unlock health challenge badges',
			'challenges.goToHome' => 'Go to Home',
			'diet.title' => 'Diet & Nutrition',
			'diet.tabFoods' => 'Iron-Rich Foods',
			'diet.tabAiPlan' => 'AI Nutrition Plan',
			'diet.ironContent' => 'Iron Content',
			'diet.benefits' => 'Health Benefits',
			'diet.generatePlan' => 'Generate Custom Nutrition Plan',
			'diet.generatingPlan' => 'AI is analyzing your lab tests and crafting your plan...',
			'diet.planSubtitle' => 'Personalized plan based on your latest blood tests and ferritin',
			'diet.refreshPlan' => 'Refresh Nutrition Plan',
			'diet.aiEmptyPrompt' => 'Tap the button to generate personalized nutrition recommendations from AI based on your latest blood tests.',
			'diet.planGeneratedSuccess' => 'Nutrition plan generated successfully',
			'diet.categoryAll' => 'All',
			'diet.categoryProtein' => 'Proteins',
			'diet.categoryVegetables' => 'Vegetables',
			'diet.categoryLegumes' => 'Legumes',
			'diet.categoryNuts' => 'Nuts & Seeds',
			'diet.categoryFruits' => 'Fruits & Dried',
			'diet.categoryGrains' => 'Whole Grains',
			'diet.categoryOther' => 'Other',
			'diet.emptyCategoryDesc' => 'No foods found in this category right now',
			'diet.viewAllFoods' => 'View All Foods',
			'diet.sharePlan' => 'Share Plan',
			'diet.copyPlan' => 'Copy Plan',
			'diet.planCopied' => 'Diet plan copied to clipboard',
			'diet.yourAiPlanTitle' => 'Your Personalized Diet Plan',
			'diet.allergiesProtectedBanner' => 'Your food allergies have been safely excluded from meal recommendations',
			'profile.title' => 'Profile',
			'profile.editProfile' => 'Edit Profile Details',
			'profile.settings' => 'Settings',
			'profile.appearance' => 'Appearance',
			'profile.themeMode' => 'Theme',
			'profile.darkMode' => 'Dark Mode',
			'profile.lightMode' => 'Light Mode',
			'profile.language' => 'Language',
			'profile.arabic' => 'العربية',
			'profile.english' => 'English',
			'profile.notifications' => 'Reminders & Notifications',
			'profile.aboutApp' => 'About App',
			'profile.version' => ({required String version}) => 'Version ${version}',
			'profile.terms' => 'Terms & Conditions',
			'profile.privacy' => 'Privacy Policy',
			'profile.defaultUser' => 'User',
			'profile.weight' => 'Weight (kg)',
			'profile.height' => 'Height (cm)',
			'profile.weightHint' => 'e.g. 70',
			'profile.heightHint' => 'e.g. 175',
			'profile.age' => 'Age',
			'profile.ageHint' => 'e.g. 25',
			'profile.gender' => 'Gender',
			'profile.male' => 'Male',
			'profile.female' => 'Female',
			'profile.name' => 'Full Name',
			'profile.nameHint' => 'John Doe',
			'profile.updateSuccess' => 'Profile updated successfully',
			'profile.updateFailed' => 'Failed to update profile',
			'profile.bmi' => 'Body Mass Index (BMI)',
			'profile.bmiValue' => ({required String value}) => '${value} kg/m²',
			'profile.personalInfo' => 'Vital Info',
			'profile.healthMetrics' => 'Physical Metrics',
			'profile.changePhoto' => 'Change Profile Photo',
			'profile.changePhotoSubtitle' => 'Tap to update photo via camera or gallery',
			'profile.choosePhotoSource' => 'Choose Photo Source',
			'profile.foodAllergies' => 'Food Allergies & Restrictions',
			'profile.foodAllergiesSubtitle' => 'Select foods to strictly exclude from your AI nutrition recommendations',
			'profile.noAllergies' => 'No food allergies recorded',
			'profile.addAllergiesPrompt' => 'Tap to add dietary restrictions to protect your AI meal plan',
			'profile.allergyFavism' => 'Favism / Legumes (G6PD)',
			'profile.allergyGluten' => 'Gluten / Celiac Disease',
			'profile.allergyDairy' => 'Dairy / Lactose',
			'profile.allergyEggs' => 'Eggs',
			'profile.allergyNuts' => 'Nuts & Peanuts',
			'profile.allergySeafood' => 'Seafood & Shellfish',
			'profile.allergySoy' => 'Soybeans',
			'scan.title' => 'Scan & Test Center',
			'scan.subtitle' => 'Integrated smart screening for anemia and blood tests',
			'scan.anemiaScanTitle' => 'Smart Anemia Scan',
			'scan.anemiaScanDesc' => 'AI evaluation of clinical signs and risk indicators',
			'scan.bloodScanTitle' => 'Blood Test Scan (OCR)',
			'scan.bloodScanDesc' => 'Capture lab test photo to extract CBC values automatically',
			'scan.startScan' => 'Start Scan Now',
			'scan.scanHistory' => 'Scan Verification History',
			'scan.scanHistorySubtitle' => 'Track AI screening, generate medical report & share with doctor',
			'scan.noHistory' => 'No scans recorded in history yet',
			'scan.stage1Title' => 'Stage 1: AI Screening',
			'scan.stage1Desc' => 'Initial smart model analysis of reported symptoms and lab metrics',
			'scan.stage2Title' => 'Stage 2: Doctor Report & Consultation',
			'scan.stage2Desc' => 'Prepare and share a comprehensive medical report directly with your doctor',
			'scan.stage3Title' => 'Stage 3: Treatment Plan & Recovery',
			'scan.stage3Desc' => 'Follow prescribed regimen, schedule supplements, and track adherence',
			'scan.stageCompleted' => 'Completed',
			'scan.stageInProgress' => 'In Review',
			'scan.stagePending' => 'Pending',
			'scan.anemiaQuestionnaireTitle' => 'Clinical Symptoms Questionnaire',
			'scan.anemiaQuestionnaireSubtitle' => 'Select symptoms you regularly experience for immediate assessment',
			'scan.fatigue' => 'Pale skin or facial pallor',
			'scan.dizziness' => 'Frequent dizziness or lightheadedness when standing',
			'scan.weakness' => 'Constant general fatigue and weakness',
			'scan.shortBreath' => 'Shortness of breath on light exertion',
			'scan.coldHands' => 'Cold hands and feet',
			'scan.headache' => 'Persistent headaches or difficulty concentrating',
			'scan.checkResultTitle' => 'AI Screening Result',
			'scan.riskLow' => 'Low Risk',
			'scan.riskModerate' => 'Moderate Risk',
			'scan.riskHigh' => 'High Risk',
			'scan.checkLow' => 'Low probability of anemia (mild symptoms)',
			'scan.checkModerate' => 'Moderate probability; a CBC blood test is recommended',
			'scan.checkHigh' => 'High probability of anemia; please consult a doctor and check ferritin immediately',
			'scan.stageNotStarted' => 'Not Started',
			'scan.stageNeedsLab' => 'Lab Test Required',
			'scan.stageActive' => 'Active & Approved',
			'scan.stageRecsReady' => 'Recommendations Ready',
			'scan.stageVerified' => 'Lab Verified',
			'scan.retakeScan' => 'Retake Symptom Scan',
			'scan.startSymptomsScan' => 'Start Symptom Scan Now',
			'scan.startOpticalScan' => 'Start Optical Pallor Scan',
			'scan.addBloodTest' => 'Add Lab Blood Test',
			'scan.addMedicine' => 'Add Medicine / Supplement',
			'scan.viewMedicines' => 'View Treatment Plan',
			'scan.verificationProgress' => 'Verification Progress',
			'scan.stageProgress' => ({required int current, required int total}) => 'Stage ${current} of ${total}',
			'scan.noSymptomScanYet' => 'Clinical symptom assessment not performed yet',
			'scan.noSymptomScanDesc' => 'Smart screening evaluates 6 clinical signs to assess anemia risk',
			'scan.symptomsDetected' => ({required int count}) => 'Reported symptoms: ${count} of 6 clinical signs',
			'scan.lastScanDate' => ({required String date}) => 'Scan date: ${date}',
			'scan.stage2PendingOn1' => 'Requires completing initial AI symptom screening first',
			'scan.stage2NeedsBloodRecord' => 'Recommended to attach a CBC blood test to match and verify lab metrics',
			'scan.stage2ScanReportTip' => 'You can scan your lab report with OCR or enter values manually',
			'scan.stage2VerifiedHb' => ({required String hb, required String status}) => 'Latest Hemoglobin: ${hb} g/dL (${status})',
			'scan.stage2LabDate' => ({required String date}) => 'Lab test date: ${date}',
			'scan.stage2LabVerified' => 'Clinically verified and matched with lab metrics',
			'scan.stage2ReadyToShare' => 'Clinical Report Ready to Share with Doctor',
			'scan.stage2Shared' => 'Report Shared with Doctor',
			'scan.stage2SharedOn' => ({required String date}) => 'Report shared on: ${date}',
			'scan.shareWithDoctor' => 'Share Report with Doctor',
			'scan.reportSharedSuccess' => 'Medical report shared successfully',
			'scan.aiScanIncluded' => 'AI Symptoms Screening: Included in report',
			'scan.cbcMetricsIncluded' => 'CBC Blood Test Metrics: Included in report',
			'scan.attachBloodRecordTip' => 'You can also add or scan a CBC report to include lab readings',
			'scan.updateBloodTest' => 'Update CBC Blood Test',
			'scan.viewDoctorReport' => 'Preview Medical Report',
			'scan.shareDoctorMessage' => 'Hello Doctor, I am sharing my Anemia screening and health report from Anemia Care app.',
			'scan.stage3Pending' => 'Treatment plan is finalized after clinical and lab verification',
			'scan.stage3RecsDesc' => 'Based on findings, iron supplementation and diet adjustments are recommended',
			'scan.stage3AddMedTip' => 'Add prescribed medication to enable daily smart reminders',
			'scan.stage3ActiveMeds' => ({required int count}) => 'Treatment plan: ${count} active medications scheduled',
			'scan.stage3RemindersActive' => 'Daily reminders enabled for adherence tracking',
			'scan.stage3DietTip' => 'Medical tip: Take iron with Vitamin C for optimal absorption',
			'scan.allStagesCompleted' => 'Completed 3/3',
			'scan.aiDiagnosticHeader' => 'AI Diagnostic Screening (Edge AI):',
			'scan.accuracyPercent' => ({required int percent}) => 'Accuracy ${percent}%',
			'scan.observedFactors' => ({required String factors}) => 'Observed Factors: ${factors}',
			'scan.eyeScanTitle' => 'Eye Scan',
			'scan.eyeScanDesc' => 'AI evaluation of inner eyelid microvascular redness & pallor',
			'scan.fingerScanTitle' => 'Fingernail Bed Scan',
			'scan.fingerScanDesc' => 'AI optical analysis of nailbed capillary pallor',
			'scan.faceScanTitle' => 'Face Scan',
			'scan.faceScanDesc' => 'AI optical analysis of facial dermal perfusion and lip pallor',
			'scan.symptomsScanTitle' => 'Clinical Symptoms Check',
			'scan.symptomsScanDesc' => 'Multi-factor clinical evaluation based on personal symptoms',
			'scan.eyeGuideTitle' => 'Eye Alignment Guide',
			'scan.eyeGuideDesc' => 'Gently pull down your lower eyelid to reveal the pink/red inner eyelid tissue inside the oval frame.',
			'scan.fingerGuideTitle' => 'Fingernail Alignment Guide',
			'scan.fingerGuideDesc' => 'Place your thumb or index fingernail flat inside the square frame under uniform lighting.',
			'scan.faceGuideTitle' => 'Face Alignment Guide',
			'scan.faceGuideDesc' => 'Center your face inside the oval frame in even lighting with clear cheeks and lips visible.',
			'scan.retake' => 'Retake Photo',
			'scan.analyze' => 'Analyze Pallor with AI',
			'scan.analyzingImage' => 'Analyzing vascular color and capillary pallor...',
			'scan.opticalResultTitle' => 'Optical Pallor Assessment',
			'scan.pallorDetected' => 'Pallor Detected (Suggests Anemia)',
			'scan.normalVascularity' => 'Normal Microvascular Redness',
			'scan.erythemaScore' => 'Tissue Erythema Index',
			'scan.opticalDisclaimer' => 'This optical analysis is a non-invasive preliminary screening tool and does not replace a venous blood CBC test.',
			'scan.consultDoctorRecommendation' => 'A confirmatory CBC blood test is recommended to verify hemoglobin and iron reserves.',
			'scan.opticalScanSavedSuccess' => 'Optical screening result saved successfully',
			'scan.eyeConjunctiva' => 'Eye',
			'scan.fingernailBed' => 'Nails',
			'scan.facePallor' => 'Face',
			'scan.scanAccuracyTips' => 'Scan Accuracy Tips',
			'scan.scanAccuracySubtitle' => 'For the highest clinical screening fidelity',
			'scan.alignmentTipTitle' => 'Precise Framing',
			'scan.lightingTipTitle' => 'Balanced Natural Light',
			'scan.steadyTipTitle' => 'Sharp Camera Focus',
			'scan.readyForAnalysis' => 'Image ready for AI screening',
			'scan.lightingTip' => 'Ensure clear, balanced ambient light and avoid intense specular flash glare.',
			'scan.steadyTip' => 'Hold camera steady to capture sharp focus of microvascular capillaries.',
			'scan.rednessRatio' => 'Redness Ratio',
			'scan.estimatedHb' => 'Estimated Hb',
			'scan.aiConfidence' => 'AI Confidence',
			'scan.visionInsight' => 'Multimodal Vision Insight',
			'scan.confirmWithCbc' => 'Confirm with CBC Blood Test',
			'scan.pallorNormal' => 'Normal Microvascular Redness',
			'scan.pallorMild' => 'Mild Pallor (Potential Borderline Anemia)',
			'scan.pallorModerate' => 'Moderate Pallor (Suspected Anemia)',
			'scan.pallorSevere' => 'Severe Pallor (High Anemia Probability)',
			'scan.tabProtocolJourney' => 'Diagnostic Journey',
			'scan.tabActivityHistory' => 'Scans & Lab History',
			'scan.historyLogEmpty' => 'No previous lab tests or scans recorded yet',
			'scan.historyLogEmptyDesc' => 'Your recorded blood tests and screening sessions will appear here chronologically.',
			'scan.recordTypeBlood' => 'CBC Blood Test',
			'scan.recordTypeSymptom' => 'Symptoms Screening',
			'scan.recordTypeOptical' => 'Camera Optical Scan',
			'scan.opticalScanSummary' => ({required Object target, required Object grade}) => 'Optical Screening: ${target} (${grade})',
			'scan.opticalScanDetails' => ({required Object target, required Object grade}) => 'Target: ${target} • Result: ${grade}',
			'scan.latestTest' => 'Latest Test',
			'scan.allStagesVerified' => 'All Stages Verified 🌟',
			'scan.totalTestsLogged' => ({required int count}) => '${count} Recorded Tests',
			'scan.protocolProgress' => ({required int percent}) => '${percent}% Completed',
			'scan.symptomsTagTitle' => 'Identified Symptoms',
			'scan.opticalScanTagTitle' => 'Optical Pallor Result',
			'scan.activePrescriptionsTitle' => 'Active Prescriptions',
			'scan.verifiedBadge' => 'Verified',
			'scan.pendingBadge' => 'Pending',
			'scan.inProgressBadge' => 'In Progress',
			'scan.onDeviceTflite' => 'On-device neural network model (TensorFlow Lite)',
			'scan.neuralDistribution' => 'Neural Network Probabilities Distribution:',
			'scan.askGemini' => 'Consult AI Co-Pilot (Gemini)',
			_ => null,
		} ?? switch (path) {
			'scan.consultingGemini' => 'Consulting AI Co-Pilot...',
			'scan.requestGemini' => 'Request Detailed Gemini AI Insight',
			'scan.geminiKeyNotice' => 'Gemini AI requires GEMINI_API_KEY or active internet connection.',
			'scan.stage1Prefix' => 'Stage 1: ',
			'scan.stage2Prefix' => 'Stage 2: ',
			'scan.stage3Prefix' => 'Stage 3: ',
			_ => null,
		};
	}
}
