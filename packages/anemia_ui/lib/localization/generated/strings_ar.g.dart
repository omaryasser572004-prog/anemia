///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsAr = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ar,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ar>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$shared$ar shared = Translations$shared$ar.internal(_root);
	late final Translations$auth$ar auth = Translations$auth$ar.internal(_root);
	late final Translations$onboarding$ar onboarding = Translations$onboarding$ar.internal(_root);
	late final Translations$home$ar home = Translations$home$ar.internal(_root);
	late final Translations$blood$ar blood = Translations$blood$ar.internal(_root);
	late final Translations$medicine$ar medicine = Translations$medicine$ar.internal(_root);
	late final Translations$challenges$ar challenges = Translations$challenges$ar.internal(_root);
	late final Translations$diet$ar diet = Translations$diet$ar.internal(_root);
	late final Translations$profile$ar profile = Translations$profile$ar.internal(_root);
	late final Translations$scan$ar scan = Translations$scan$ar.internal(_root);
}

// Path: shared
class Translations$shared$ar {
	Translations$shared$ar.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ar: 'أنيميا كير'
	String get appName => 'أنيميا كير';

	/// ar: 'ابدأ الآن'
	String get getStarted => 'ابدأ الآن';

	/// ar: 'حفظ'
	String get save => 'حفظ';

	/// ar: 'إلغاء'
	String get cancel => 'إلغاء';

	/// ar: 'حذف'
	String get delete => 'حذف';

	/// ar: 'تعديل'
	String get edit => 'تعديل';

	/// ar: 'تأكيد'
	String get confirm => 'تأكيد';

	/// ar: 'إعادة المحاولة'
	String get retry => 'إعادة المحاولة';

	/// ar: 'جاري التحميل...'
	String get loading => 'جاري التحميل...';

	/// ar: 'حدث خطأ غير متوقع'
	String get errorOccurred => 'حدث خطأ غير متوقع';

	/// ar: 'لا توجد بيانات متاحة'
	String get noData => 'لا توجد بيانات متاحة';

	/// ar: 'عرض الكل'
	String get viewAll => 'عرض الكل';

	/// ar: 'تم بنجاح'
	String get success => 'تم بنجاح';

	/// ar: 'بحث...'
	String get search => 'بحث...';

	/// ar: 'متابعة'
	String get continueText => 'متابعة';

	/// ar: 'رجوع'
	String get back => 'رجوع';

	/// ar: 'تم'
	String get done => 'تم';

	/// ar: 'إغلاق'
	String get close => 'إغلاق';

	/// ar: 'صفحة غير موجودة: ${uri: String}'
	String pageNotFound({required String uri}) => 'صفحة غير موجودة: ${uri}';

	/// ar: 'السبت'
	String get saturday => 'السبت';

	/// ar: 'الأحد'
	String get sunday => 'الأحد';

	/// ar: 'الاثنين'
	String get monday => 'الاثنين';

	/// ar: 'الثلاثاء'
	String get tuesday => 'الثلاثاء';

	/// ar: 'الأربعاء'
	String get wednesday => 'الأربعاء';

	/// ar: 'الخميس'
	String get thursday => 'الخميس';

	/// ar: 'الجمعة'
	String get friday => 'الجمعة';

	/// ar: '، '
	String get commaSeparator => '، ';
}

// Path: auth
class Translations$auth$ar {
	Translations$auth$ar.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ar: 'تسجيل الدخول'
	String get loginTitle => 'تسجيل الدخول';

	/// ar: 'أهلاً بك مجدداً! يرجى إدخال بياناتك للمتابعة'
	String get loginSubtitle => 'أهلاً بك مجدداً! يرجى إدخال بياناتك للمتابعة';

	/// ar: 'إنشاء حساب جديد'
	String get signUpTitle => 'إنشاء حساب جديد';

	/// ar: 'سجل معنا لمتابعة صحتك وعلاج الأنيميا بدقة'
	String get signUpSubtitle => 'سجل معنا لمتابعة صحتك وعلاج الأنيميا بدقة';

	/// ar: 'البريد الإلكتروني'
	String get email => 'البريد الإلكتروني';

	/// ar: 'example@email.com'
	String get emailHint => 'example@email.com';

	/// ar: 'البريد الإلكتروني مطلوب'
	String get emailRequired => 'البريد الإلكتروني مطلوب';

	/// ar: 'يرجى إدخال بريد إلكتروني صحيح'
	String get emailInvalid => 'يرجى إدخال بريد إلكتروني صحيح';

	/// ar: 'كلمة المرور'
	String get password => 'كلمة المرور';

	/// ar: '••••••••'
	String get passwordHint => '••••••••';

	/// ar: 'كلمة المرور مطلوبة'
	String get passwordRequired => 'كلمة المرور مطلوبة';

	/// ar: 'كلمة المرور يجب أن لا تقل عن 6 أحرف'
	String get passwordTooShort => 'كلمة المرور يجب أن لا تقل عن 6 أحرف';

	/// ar: 'تأكيد كلمة المرور'
	String get confirmPassword => 'تأكيد كلمة المرور';

	/// ar: 'يرجى تأكيد كلمة المرور'
	String get confirmPasswordRequired => 'يرجى تأكيد كلمة المرور';

	/// ar: 'كلمتا المرور غير متطابقتين'
	String get passwordsDoNotMatch => 'كلمتا المرور غير متطابقتين';

	/// ar: 'الاسم الكامل'
	String get name => 'الاسم الكامل';

	/// ar: 'محمد أحمد'
	String get nameHint => 'محمد أحمد';

	/// ar: 'الاسم مطلوب'
	String get nameRequired => 'الاسم مطلوب';

	/// ar: 'الاسم يجب أن لا يقل عن حرفين'
	String get nameTooShort => 'الاسم يجب أن لا يقل عن حرفين';

	/// ar: 'العمر'
	String get age => 'العمر';

	/// ar: 'مثال: 25'
	String get ageHint => 'مثال: 25';

	/// ar: 'العمر مطلوب'
	String get ageRequired => 'العمر مطلوب';

	/// ar: 'يرجى إدخال عمر صحيح (1-120)'
	String get ageInvalid => 'يرجى إدخال عمر صحيح (1-120)';

	/// ar: 'الجنس'
	String get gender => 'الجنس';

	/// ar: 'ذكر'
	String get male => 'ذكر';

	/// ar: 'أنثى'
	String get female => 'أنثى';

	/// ar: 'نسيت كلمة المرور؟'
	String get forgotPassword => 'نسيت كلمة المرور؟';

	/// ar: 'استعادة كلمة المرور'
	String get forgotPasswordTitle => 'استعادة كلمة المرور';

	/// ar: 'أدخل بريدك الإلكتروني وسنرسل لك رابط إعادة تعيين كلمة المرور'
	String get forgotPasswordSubtitle => 'أدخل بريدك الإلكتروني وسنرسل لك رابط إعادة تعيين كلمة المرور';

	/// ar: 'إرسال رابط الاستعادة'
	String get sendResetLink => 'إرسال رابط الاستعادة';

	/// ar: 'تم إرسال رابط استعادة كلمة المرور إلى بريدك'
	String get resetLinkSent => 'تم إرسال رابط استعادة كلمة المرور إلى بريدك';

	/// ar: 'دخول'
	String get login => 'دخول';

	/// ar: 'تسجيل جديد'
	String get signUp => 'تسجيل جديد';

	/// ar: 'ليس لديك حساب؟'
	String get dontHaveAccount => 'ليس لديك حساب؟';

	/// ar: 'لديك حساب بالفعل؟'
	String get alreadyHaveAccount => 'لديك حساب بالفعل؟';

	/// ar: 'أو تابع باستخدام'
	String get orContinueWith => 'أو تابع باستخدام';

	/// ar: 'المتابعة باستخدام Google'
	String get googleSignIn => 'المتابعة باستخدام Google';

	/// ar: 'تسجيل الخروج'
	String get logout => 'تسجيل الخروج';

	/// ar: 'تأكيد تسجيل الخروج'
	String get logoutConfirmTitle => 'تأكيد تسجيل الخروج';

	/// ar: 'هل أنت متأكد من رغبتك في تسجيل الخروج؟'
	String get logoutConfirmMessage => 'هل أنت متأكد من رغبتك في تسجيل الخروج؟';

	/// ar: 'حذف الحساب نهائياً'
	String get deleteAccount => 'حذف الحساب نهائياً';

	/// ar: 'هل أنت متأكد من حذف حسابك؟ سيتم حذف جميع سجلاتك الطبية وبياناتك بشكل نهائي ولا يمكن التراجع عن ذلك.'
	String get deleteAccountConfirm => 'هل أنت متأكد من حذف حسابك؟ سيتم حذف جميع سجلاتك الطبية وبياناتك بشكل نهائي ولا يمكن التراجع عن ذلك.';

	/// ar: 'تم حذف الحساب بنجاح'
	String get deleteAccountSuccess => 'تم حذف الحساب بنجاح';

	/// ar: 'فشل تسجيل الدخول'
	String get loginFailed => 'فشل تسجيل الدخول';

	/// ar: 'فشل إنشاء الحساب'
	String get registerFailed => 'فشل إنشاء الحساب';

	/// ar: 'الوزن (كجم)'
	String get weight => 'الوزن (كجم)';

	/// ar: 'مثال: 70'
	String get weightHint => 'مثال: 70';

	/// ar: 'الطول (سم)'
	String get height => 'الطول (سم)';

	/// ar: 'مثال: 175'
	String get heightHint => 'مثال: 175';

	/// ar: 'الوزن (كجم)'
	String get weightOptional => 'الوزن (كجم)';

	/// ar: 'الطول (سم)'
	String get heightOptional => 'الطول (سم)';

	/// ar: 'يرجى إدخال وزن صحيح (20-300 كجم)'
	String get weightInvalid => 'يرجى إدخال وزن صحيح (20-300 كجم)';

	/// ar: 'يرجى إدخال طول صحيح (40-250 سم)'
	String get heightInvalid => 'يرجى إدخال طول صحيح (40-250 سم)';

	/// ar: 'القياسات الحيوية (لحساب BMI والتغذية)'
	String get bodyMetricsSection => 'القياسات الحيوية (لحساب BMI والتغذية)';

	/// ar: 'الحساسيات والقيود الغذائية (اختياري)'
	String get foodAllergiesOptional => 'الحساسيات والقيود الغذائية (اختياري)';
}

// Path: onboarding
class Translations$onboarding$ar {
	Translations$onboarding$ar.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ar: 'تتبع مستويات الهيموجلوبين'
	String get title1 => 'تتبع مستويات الهيموجلوبين';

	/// ar: 'سجل تحاليل الدم وراقب تحسن مخزون الحديد بدقة وسهولة متناهية'
	String get subtitle1 => 'سجل تحاليل الدم وراقب تحسن مخزون الحديد بدقة وسهولة متناهية';

	/// ar: 'تذكيرات ذكية للأدوية'
	String get title2 => 'تذكيرات ذكية للأدوية';

	/// ar: 'لن تفوت جرعة دواء بعد اليوم مع نظام التذكيرات والمواظبة اليومية'
	String get subtitle2 => 'لن تفوت جرعة دواء بعد اليوم مع نظام التذكيرات والمواظبة اليومية';

	/// ar: 'خطط غذائية ذكية'
	String get title3 => 'خطط غذائية ذكية';

	/// ar: 'توصيات غذائية مخصصة مدعومة بالذكاء الاصطناعي لرفع كفاءة امتصاص الحديد'
	String get subtitle3 => 'توصيات غذائية مخصصة مدعومة بالذكاء الاصطناعي لرفع كفاءة امتصاص الحديد';
}

// Path: home
class Translations$home$ar {
	Translations$home$ar.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ar: 'الرئيسية'
	String get title => 'الرئيسية';

	/// ar: 'مرحباً'
	String get greeting => 'مرحباً';

	/// ar: 'مرحباً، ${name: String}'
	String greetingUser({required String name}) => 'مرحباً، ${name}';

	/// ar: 'أهلاً بك مجدداً!'
	String get welcomeBack => 'أهلاً بك مجدداً!';

	/// ar: 'نظرة عامة على صحتك'
	String get overview => 'نظرة عامة على صحتك';

	/// ar: 'آخر هيموجلوبين'
	String get latestHb => 'آخر هيموجلوبين';

	/// ar: 'طبيعي'
	String get statusNormal => 'طبيعي';

	/// ar: 'أنيميا خفيفة'
	String get statusMild => 'أنيميا خفيفة';

	/// ar: 'أنيميا متوسطة'
	String get statusModerate => 'أنيميا متوسطة';

	/// ar: 'أنيميا شديدة'
	String get statusSevere => 'أنيميا شديدة';

	/// ar: 'أدوية اليوم'
	String get todayMedicines => 'أدوية اليوم';

	/// ar: 'سلسلة الالتزام'
	String get medicineStreak => 'سلسلة الالتزام';

	/// ar: '${count: int} أيام متتالية'
	String streakDays({required int count}) => '${count} أيام متتالية';

	/// ar: 'كيف تشعر اليوم؟'
	String get howAreYouFeeling => 'كيف تشعر اليوم؟';

	/// ar: 'تم تسجيل حالتك اليوم، شكراً لك!'
	String get symptomLogged => 'تم تسجيل حالتك اليوم، شكراً لك!';

	/// ar: 'ممتاز'
	String get feelingGreat => 'ممتاز';

	/// ar: 'جيد'
	String get feelingGood => 'جيد';

	/// ar: 'مرهق'
	String get feelingTired => 'مرهق';

	/// ar: 'دوخة'
	String get feelingDizzy => 'دوخة';

	/// ar: 'إجراءات سريعة'
	String get quickActions => 'إجراءات سريعة';

	/// ar: 'إضافة تحليل'
	String get addBloodRecord => 'إضافة تحليل';

	/// ar: 'إضافة دواء'
	String get addMedicine => 'إضافة دواء';

	/// ar: 'مسح تقرير معملي'
	String get scanLabTest => 'مسح تقرير معملي';

	/// ar: 'مركز الفحص'
	String get scanHub => 'مركز الفحص';

	/// ar: 'سجل الفحوصات'
	String get scanHistory => 'سجل الفحوصات';

	/// ar: 'متابعة فحص الأعراض الذكي ومشاركة تقرير الطبيب'
	String get scanHistorySubtitle => 'متابعة فحص الأعراض الذكي ومشاركة تقرير الطبيب';

	/// ar: 'تحديات الصحة'
	String get challenges => 'تحديات الصحة';

	/// ar: 'منحنى الهيموجلوبين (Hb)'
	String get hbChartTitle => 'منحنى الهيموجلوبين (Hb)';

	/// ar: 'سجل فحوصاتك لمتابعة منحنى تعافيك بيانياً'
	String get hbChartEmptySubtitle => 'سجل فحوصاتك لمتابعة منحنى تعافيك بيانياً';

	/// ar: 'أضف فحص دم دوري آخر لعرض المخطط البياني ومقارنة النتائج.'
	String get hbChartSingleRecordSubtitle => 'أضف فحص دم دوري آخر لعرض المخطط البياني ومقارنة النتائج.';

	/// ar: 'حرج جداً'
	String get statusCritical => 'حرج جداً';

	/// ar: 'الحد الطبيعي (12.0)'
	String get normalMin => 'الحد الطبيعي (12.0)';

	/// ar: 'الحد الأعلى (16.0)'
	String get normalMax => 'الحد الأعلى (16.0)';

	/// ar: 'آخر ${count: int} فحوصات مسجلة'
	String recentTestsRecorded({required int count}) => 'آخر ${count} فحوصات مسجلة';

	/// ar: 'فحص بصري ذكي'
	String get opticalScan => 'فحص بصري ذكي';

	/// ar: 'تم تناول جميع الجرعات المقررة لليوم! 🎉'
	String get allDosesCompleted => 'تم تناول جميع الجرعات المقررة لليوم! 🎉';

	/// ar: 'نصيحة اليوم لامتصاص الحديد'
	String get nutritionTipTitle => 'نصيحة اليوم لامتصاص الحديد';

	/// ar: 'استكشف خطة التغذية والأطعمة'
	String get exploreDiet => 'استكشف خطة التغذية والأطعمة';

	/// ar: 'تنبيه طبي للحساسية وسلامة الغذاء'
	String get allergyAlertTitle => 'تنبيه طبي للحساسية وسلامة الغذاء';

	/// ar: 'أنيميا الفول (G6PD): يمنع منعاً باتاً تناول الفول والبقوليات لتجنب تكسر كريات الدم.'
	String get favismAlertNotice => 'أنيميا الفول (G6PD): يمنع منعاً باتاً تناول الفول والبقوليات لتجنب تكسر كريات الدم.';

	/// ar: 'حساسية القمح (السيلياك): تجنب الجلوتين لحماية خملات الأمعاء وضمان امتصاص الحديد.'
	String get celiacAlertNotice => 'حساسية القمح (السيلياك): تجنب الجلوتين لحماية خملات الأمعاء وضمان امتصاص الحديد.';

	/// ar: 'تحدي اليوم'
	String get todayChallenge => 'تحدي اليوم';

	/// ar: 'إتمام'
	String get completeChallenge => 'إتمام';

	/// ar: 'مكتمل'
	String get completed => 'مكتمل';

	late final Translations$home$nutritionTips$ar nutritionTips = Translations$home$nutritionTips$ar.internal(_root);
}

// Path: blood
class Translations$blood$ar {
	Translations$blood$ar.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ar: 'سجلات الدم'
	String get title => 'سجلات الدم';

	/// ar: 'إضافة فحص دم'
	String get addRecord => 'إضافة فحص دم';

	/// ar: 'تعديل الفحص'
	String get editRecord => 'تعديل الفحص';

	/// ar: 'تفاصيل الفحص'
	String get recordDetails => 'تفاصيل الفحص';

	/// ar: 'تاريخ الفحص'
	String get date => 'تاريخ الفحص';

	/// ar: 'الهيموجلوبين (Hb)'
	String get hemoglobin => 'الهيموجلوبين (Hb)';

	/// ar: 'g/dL'
	String get hemoglobinUnit => 'g/dL';

	/// ar: 'كريات الدم الحمراء (RBC)'
	String get rbc => 'كريات الدم الحمراء (RBC)';

	/// ar: 'million/μL'
	String get rbcUnit => 'million/μL';

	/// ar: 'متوسط حجم الكرية (MCV)'
	String get mcv => 'متوسط حجم الكرية (MCV)';

	/// ar: 'fL'
	String get mcvUnit => 'fL';

	/// ar: 'مخزون الحديد (Ferritin)'
	String get ferritin => 'مخزون الحديد (Ferritin)';

	/// ar: 'ng/mL'
	String get ferritinUnit => 'ng/mL';

	/// ar: 'فيتامين ب12 (B12)'
	String get b12 => 'فيتامين ب12 (B12)';

	/// ar: 'pg/mL'
	String get b12Unit => 'pg/mL';

	/// ar: 'ملاحظات إضافية'
	String get notes => 'ملاحظات إضافية';

	/// ar: 'مثال: تم الفحص أثناء الصيام...'
	String get notesHint => 'مثال: تم الفحص أثناء الصيام...';

	/// ar: 'مسح ضوئي ذكي للتقرير'
	String get scanWithOcr => 'مسح ضوئي ذكي للتقرير';

	/// ar: 'تصدير تقرير PDF للطبيب'
	String get exportPdf => 'تصدير تقرير PDF للطبيب';

	/// ar: 'سجل الفحوصات السابقة'
	String get history => 'سجل الفحوصات السابقة';

	/// ar: 'لم تقم بإضافة أي فحص دم بعد'
	String get noRecords => 'لم تقم بإضافة أي فحص دم بعد';

	/// ar: 'هل أنت متأكد من حذف هذا السجل؟'
	String get deleteConfirm => 'هل أنت متأكد من حذف هذا السجل؟';

	/// ar: 'التقط صورة لنتيجة التحليل وسنقوم بملء الأرقام تلقائياً'
	String get ocrSubtitle => 'التقط صورة لنتيجة التحليل وسنقوم بملء الأرقام تلقائياً';

	/// ar: 'تم استخراج البيانات بنجاح من التقرير!'
	String get ocrSuccess => 'تم استخراج البيانات بنجاح من التقرير!';

	/// ar: 'تعذر قراءة التقرير، يرجى إدخال البيانات يدوياً'
	String get ocrFailed => 'تعذر قراءة التقرير، يرجى إدخال البيانات يدوياً';

	/// ar: 'تم حفظ الفحص بنجاح'
	String get recordSavedSuccess => 'تم حفظ الفحص بنجاح';

	/// ar: 'تم تصدير التقرير بنجاح'
	String get exportPdfSuccess => 'تم تصدير التقرير بنجاح';

	/// ar: 'قيمة الهيموجلوبين مطلوبة'
	String get hemoglobinRequired => 'قيمة الهيموجلوبين مطلوبة';

	/// ar: 'يرجى إدخال رقم صحيح'
	String get invalidNumber => 'يرجى إدخال رقم صحيح';

	/// ar: 'مثال: 12.5'
	String get hemoglobinHint => 'مثال: 12.5';

	/// ar: 'مثال: 4.5'
	String get rbcHint => 'مثال: 4.5';

	/// ar: 'مثال: 85.0'
	String get mcvHint => 'مثال: 85.0';

	/// ar: 'مثال: 45.0'
	String get ferritinHint => 'مثال: 45.0';

	/// ar: 'مثال: 320.0'
	String get b12Hint => 'مثال: 320.0';

	/// ar: 'التقاط صورة بالكاميرا'
	String get takePhotoCamera => 'التقاط صورة بالكاميرا';

	/// ar: 'اختيار من المعرض'
	String get chooseFromGallery => 'اختيار من المعرض';

	/// ar: 'تنبيه طبي عاجل'
	String get criticalAlert => 'تنبيه طبي عاجل';

	/// ar: 'مستوى الهيموجلوبين منخفض بشكل حاد (< 7.0 g/dL). يُرجى التوجه فوراً إلى أقرب مستشفى أو طبيب مختص.'
	String get criticalHbWarning => 'مستوى الهيموجلوبين منخفض بشكل حاد (< 7.0 g/dL). يُرجى التوجه فوراً إلى أقرب مستشفى أو طبيب مختص.';

	/// ar: 'مؤشر مينتزر'
	String get mentzerIndex => 'مؤشر مينتزر';

	/// ar: 'يرجح نقص الحديد (>= 13)'
	String get mentzerIronHint => 'يرجح نقص الحديد (>= 13)';

	/// ar: 'يرجح سمة الثلاسيميا (< 13)'
	String get mentzerThalHint => 'يرجح سمة الثلاسيميا (< 13)';

	/// ar: 'كبر حجم الكريات (> 100)'
	String get mentzerMacrocytic => 'كبر حجم الكريات (> 100)';

	/// ar: 'حجم طبيعي (80 - 100)'
	String get mentzerNormal => 'حجم طبيعي (80 - 100)';

	/// ar: 'هل تريد بالتأكيد حفظ التحليل ومتابعة حالتك؟'
	String get criticalConfirmSave => 'هل تريد بالتأكيد حفظ التحليل ومتابعة حالتك؟';

	/// ar: 'مراجعة'
	String get reviewAction => 'مراجعة';

	/// ar: 'حفظ ومتابعة'
	String get saveAndTrackAction => 'حفظ ومتابعة';

	/// ar: 'مسح'
	String get scanAction => 'مسح';

	/// ar: 'القيم والنتائج المخبرية'
	String get labTestValues => 'القيم والنتائج المخبرية';

	/// ar: 'الهيموجلوبين مطلوب، وباقي القيم اختيارية حسب تقرير الفحص'
	String get labValuesSubtitle => 'الهيموجلوبين مطلوب، وباقي القيم اختيارية حسب تقرير الفحص';

	/// ar: 'المنطقة الآمنة (12.0 - 16.0)'
	String get safeZone => 'المنطقة الآمنة (12.0 - 16.0)';

	/// ar: 'المعدل الطبيعي'
	String get normalRange => 'المعدل الطبيعي';

	/// ar: 'حجم الخلايا المكدسة (HCT)'
	String get hct => 'حجم الخلايا المكدسة (HCT)';

	/// ar: '%'
	String get hctUnit => '%';

	/// ar: 'مثال: 41.7'
	String get hctHint => 'مثال: 41.7';

	/// ar: 'متوسط هيموجلوبين الكرية (MCH)'
	String get mch => 'متوسط هيموجلوبين الكرية (MCH)';

	/// ar: 'pg'
	String get mchUnit => 'pg';

	/// ar: 'مثال: 30.5'
	String get mchHint => 'مثال: 30.5';

	/// ar: 'تركيز هيموجلوبين الكريات (MCHC)'
	String get mchc => 'تركيز هيموجلوبين الكريات (MCHC)';

	/// ar: 'g/dL'
	String get mchcUnit => 'g/dL';

	/// ar: 'مثال: 35.5'
	String get mchcHint => 'مثال: 35.5';

	/// ar: 'تفاوت حجم الكريات الحمراء (RDW)'
	String get rdw => 'تفاوت حجم الكريات الحمراء (RDW)';

	/// ar: '%'
	String get rdwUnit => '%';

	/// ar: 'مثال: 11.7'
	String get rdwHint => 'مثال: 11.7';

	/// ar: 'الصفائح الدموية (Platelets)'
	String get platelets => 'الصفائح الدموية (Platelets)';

	/// ar: 'x10³/μL'
	String get plateletsUnit => 'x10³/μL';

	/// ar: 'مثال: 214'
	String get plateletsHint => 'مثال: 214';

	/// ar: 'كرات الدم البيضاء (WBC)'
	String get wbc => 'كرات الدم البيضاء (WBC)';

	/// ar: 'x10³/μL'
	String get wbcUnit => 'x10³/μL';

	/// ar: 'مثال: 4.4'
	String get wbcHint => 'مثال: 4.4';

	/// ar: 'العد التفريقي لخلايا الدم البيضاء (Differential)'
	String get differentialSection => 'العد التفريقي لخلايا الدم البيضاء (Differential)';

	/// ar: 'الخلايا المتعادلة (Neutrophils)'
	String get neutrophils => 'الخلايا المتعادلة (Neutrophils)';

	/// ar: '%'
	String get neutrophilsUnit => '%';

	/// ar: 'مثال: 58.1'
	String get neutrophilsHint => 'مثال: 58.1';

	/// ar: 'الخلايا اللمفاوية (Lymphocytes)'
	String get lymphocytes => 'الخلايا اللمفاوية (Lymphocytes)';

	/// ar: '%'
	String get lymphocytesUnit => '%';

	/// ar: 'مثال: 34.8'
	String get lymphocytesHint => 'مثال: 34.8';

	/// ar: 'وحيدات النواة (Monocytes)'
	String get monocytes => 'وحيدات النواة (Monocytes)';

	/// ar: '%'
	String get monocytesUnit => '%';

	/// ar: 'مثال: 4.0'
	String get monocytesHint => 'مثال: 4.0';

	/// ar: 'الخلايا الحامضية (Eosinophils)'
	String get eosinophils => 'الخلايا الحامضية (Eosinophils)';

	/// ar: '%'
	String get eosinophilsUnit => '%';

	/// ar: 'مثال: 3.0'
	String get eosinophilsHint => 'مثال: 3.0';

	/// ar: 'الخلايا القاعدية (Basophils)'
	String get basophils => 'الخلايا القاعدية (Basophils)';

	/// ar: '%'
	String get basophilsUnit => '%';

	/// ar: 'مثال: 0.1'
	String get basophilsHint => 'مثال: 0.1';

	/// ar: 'الصفائح وكريات الدم البيضاء'
	String get plateletsAndWbcSection => 'الصفائح وكريات الدم البيضاء';

	/// ar: 'مؤشرات خلايا الدم الحمراء (RBC Panel)'
	String get rbcPanelSection => 'مؤشرات خلايا الدم الحمراء (RBC Panel)';

	/// ar: 'مخزون الحديد والفيتامينات'
	String get ironAndB12Section => 'مخزون الحديد والفيتامينات';
}

// Path: medicine
class Translations$medicine$ar {
	Translations$medicine$ar.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ar: 'أدويتي ومكملاتي'
	String get title => 'أدويتي ومكملاتي';

	/// ar: 'إضافة دواء جديد'
	String get addMedicine => 'إضافة دواء جديد';

	/// ar: 'اسم الدواء'
	String get name => 'اسم الدواء';

	/// ar: 'مثال: أقراص فيروجلوبين'
	String get nameHint => 'مثال: أقراص فيروجلوبين';

	/// ar: 'الجرعة'
	String get dose => 'الجرعة';

	/// ar: 'مثال: قرص واحد بعد الغداء'
	String get doseHint => 'مثال: قرص واحد بعد الغداء';

	late final Translations$medicine$suggestedNames$ar suggestedNames = Translations$medicine$suggestedNames$ar.internal(_root);
	late final Translations$medicine$suggestedDoses$ar suggestedDoses = Translations$medicine$suggestedDoses$ar.internal(_root);

	/// ar: 'موعد الجرعة'
	String get time => 'موعد الجرعة';

	/// ar: 'أيام الأسبوع'
	String get days => 'أيام الأسبوع';

	/// ar: 'كل الأيام'
	String get allDays => 'كل الأيام';

	/// ar: 'تم أخذ الجرعة'
	String get taken => 'تم أخذ الجرعة';

	/// ar: 'لم تؤخذ بعد'
	String get notTaken => 'لم تؤخذ بعد';

	/// ar: 'غير مجدول اليوم'
	String get notScheduledToday => 'غير مجدول اليوم';

	/// ar: 'لا توجد جرعات مجدولة لليوم'
	String get noDosesToday => 'لا توجد جرعات مجدولة لليوم';

	/// ar: 'آخر جرعة: اليوم ${time: String}'
	String lastTakenToday({required String time}) => 'آخر جرعة: اليوم ${time}';

	/// ar: 'آخر جرعة: أمس ${time: String}'
	String lastTakenYesterday({required String time}) => 'آخر جرعة: أمس ${time}';

	/// ar: 'آخر جرعة: ${date: String} ${time: String}'
	String lastTakenDate({required String date, required String time}) => 'آخر جرعة: ${date} ${time}';

	/// ar: 'المواظبة: ${days: int} أيام'
	String streak({required int days}) => 'المواظبة: ${days} أيام';

	/// ar: 'هل أنت متأكد من حذف هذا الدواء؟'
	String get deleteConfirm => 'هل أنت متأكد من حذف هذا الدواء؟';

	/// ar: 'لم تقم بإضافة أي أدوية بعد'
	String get noMedicines => 'لم تقم بإضافة أي أدوية بعد';

	/// ar: 'اسم الدواء مطلوب'
	String get nameRequired => 'اسم الدواء مطلوب';

	/// ar: 'الجرعة مطلوبة'
	String get doseRequired => 'الجرعة مطلوبة';

	/// ar: 'تمت إضافة الدواء بنجاح'
	String get addSuccess => 'تمت إضافة الدواء بنجاح';

	/// ar: '${days: int} يوم'
	String streakDays({required int days}) => '${days} يوم';

	/// ar: 'تذكير بموعد الدواء: ${name: String}'
	String reminderTitle({required String name}) => 'تذكير بموعد الدواء: ${name}';

	/// ar: 'الجرعة: ${dose: String}'
	String reminderBody({required String dose}) => 'الجرعة: ${dose}';

	/// ar: 'تذكير مؤجل'
	String get snoozeTitle => 'تذكير مؤجل';

	/// ar: 'حان موعد الدواء (بعد التأجيل)'
	String get snoozeBody => 'حان موعد الدواء (بعد التأجيل)';

	/// ar: 'تأجيل (10 دقائق)'
	String get snoozeAction => 'تأجيل (10 دقائق)';

	/// ar: 'رائع! اكتملت جرعات اليوم 🎉'
	String get dosesCompletedToday => 'رائع! اكتملت جرعات اليوم 🎉';

	/// ar: 'متابعة جرعات اليوم'
	String get todayDosesTracking => 'متابعة جرعات اليوم';

	/// ar: '${taken: int} من ${total: int} جرعات مكتملة'
	String dosesProgress({required int taken, required int total}) => '${taken} من ${total} جرعات مكتملة';

	/// ar: 'تجنب الشاي والقهوة والحليب لمدة ساعتين قبل أو بعد تناول الحديد لضمان أفضل امتصاص.'
	String get ironAbsorptionTip => 'تجنب الشاي والقهوة والحليب لمدة ساعتين قبل أو بعد تناول الحديد لضمان أفضل امتصاص.';

	/// ar: 'مع فيتامين C'
	String get withVitaminC => 'مع فيتامين C';

	/// ar: 'تناول الحديد مع مصدر فيتامين C (مثل عصير البرتقال)، وتجنب الشاي، القهوة، أو الحليب لمدة ساعتين قبل وبعد الجرعة.'
	String get ironGuidanceTip => 'تناول الحديد مع مصدر فيتامين C (مثل عصير البرتقال)، وتجنب الشاي، القهوة، أو الحليب لمدة ساعتين قبل وبعد الجرعة.';

	/// ar: 'صباحاً'
	String get am => 'صباحاً';

	/// ar: 'مساءً'
	String get pm => 'مساءً';

	/// ar: 'بيانات الدواء'
	String get medicineDetails => 'بيانات الدواء';

	/// ar: 'الجدول الزمني والتذكير'
	String get scheduleAndReminder => 'الجدول الزمني والتذكير';

	/// ar: 'يومياً (كل الأيام)'
	String get daily => 'يومياً (كل الأيام)';

	/// ar: 'أيام محددة'
	String get customDays => 'أيام محددة';

	/// ar: 'انقر لتعديل التوقيت'
	String get tapToSetTime => 'انقر لتعديل التوقيت';

	/// ar: 'اقتراحات شائعة'
	String get quickSuggestions => 'اقتراحات شائعة';

	/// ar: 'سيتم إرسال التنبيه يومياً في الموعد المحدد'
	String get dailyReminderNote => 'سيتم إرسال التنبيه يومياً في الموعد المحدد';

	/// ar: 'سيتم إرسال التنبيه في الأيام المحددة فقط'
	String get specificDaysReminderNote => 'سيتم إرسال التنبيه في الأيام المحددة فقط';

	/// ar: 'سبت'
	String get sat => 'سبت';

	/// ar: 'أحد'
	String get sun => 'أحد';

	/// ar: 'اثنين'
	String get mon => 'اثنين';

	/// ar: 'ثلاثاء'
	String get tue => 'ثلاثاء';

	/// ar: 'أربعاء'
	String get wed => 'أربعاء';

	/// ar: 'خميس'
	String get thu => 'خميس';

	/// ar: 'جمعة'
	String get fri => 'جمعة';
}

// Path: challenges
class Translations$challenges$ar {
	Translations$challenges$ar.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ar: 'تحديات الالتزام'
	String get title => 'تحديات الالتزام';

	/// ar: 'حافظ على صحتك واكسب أوسمة الإنجاز'
	String get subtitle => 'حافظ على صحتك واكسب أوسمة الإنجاز';

	/// ar: 'مكتمل!'
	String get completed => 'مكتمل!';

	/// ar: 'قيد التقدم'
	String get inProgress => 'قيد التقدم';

	/// ar: 'تم الحصول على الوسام 🎖️'
	String get badgeEarned => 'تم الحصول على الوسام 🎖️';

	/// ar: 'حافظ على التزامك بالأدوية والفحوصات الدورية لفتح شارات التحدي الصحية'
	String get emptySubtitle => 'حافظ على التزامك بالأدوية والفحوصات الدورية لفتح شارات التحدي الصحية';

	/// ar: 'الذهاب للرئيسية'
	String get goToHome => 'الذهاب للرئيسية';
}

// Path: diet
class Translations$diet$ar {
	Translations$diet$ar.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ar: 'النظام الغذائي'
	String get title => 'النظام الغذائي';

	/// ar: 'أطعمة غنية بالحديد'
	String get tabFoods => 'أطعمة غنية بالحديد';

	/// ar: 'خطة الذكاء الاصطناعي'
	String get tabAiPlan => 'خطة الذكاء الاصطناعي';

	/// ar: 'محتوى الحديد'
	String get ironContent => 'محتوى الحديد';

	/// ar: 'الفوائد الصحية'
	String get benefits => 'الفوائد الصحية';

	/// ar: 'توليد خطة علاجية مخصصة'
	String get generatePlan => 'توليد خطة علاجية مخصصة';

	/// ar: 'يقوم الذكاء الاصطناعي بدراسة تحاليلك وتجهيز الخطة...'
	String get generatingPlan => 'يقوم الذكاء الاصطناعي بدراسة تحاليلك وتجهيز الخطة...';

	/// ar: 'خطة مخصصة مبنية على أحدث تحاليل الدم ومخزون الحديد لديك'
	String get planSubtitle => 'خطة مخصصة مبنية على أحدث تحاليل الدم ومخزون الحديد لديك';

	/// ar: 'تحديث الخطة الغذائية'
	String get refreshPlan => 'تحديث الخطة الغذائية';

	/// ar: 'اضغط على الزر لتوليد نصائح وخطة غذائية مخصصة من الذكاء الاصطناعي بناءً على آخر تحليل دم لك.'
	String get aiEmptyPrompt => 'اضغط على الزر لتوليد نصائح وخطة غذائية مخصصة من الذكاء الاصطناعي بناءً على آخر تحليل دم لك.';

	/// ar: 'تم توليد الخطة الغذائية بنجاح'
	String get planGeneratedSuccess => 'تم توليد الخطة الغذائية بنجاح';

	/// ar: 'الكل'
	String get categoryAll => 'الكل';

	/// ar: 'بروتينات'
	String get categoryProtein => 'بروتينات';

	/// ar: 'خضروات'
	String get categoryVegetables => 'خضروات';

	/// ar: 'بقوليات'
	String get categoryLegumes => 'بقوليات';

	/// ar: 'مكسرات وبذور'
	String get categoryNuts => 'مكسرات وبذور';

	/// ar: 'فواكه ومجففات'
	String get categoryFruits => 'فواكه ومجففات';

	/// ar: 'حبوب كاملة'
	String get categoryGrains => 'حبوب كاملة';

	/// ar: 'أخرى'
	String get categoryOther => 'أخرى';

	/// ar: 'لا توجد أطعمة في هذا التصنيف حالياً، يمكنك تصفح باقي التصنيفات'
	String get emptyCategoryDesc => 'لا توجد أطعمة في هذا التصنيف حالياً، يمكنك تصفح باقي التصنيفات';

	/// ar: 'عرض جميع الأطعمة'
	String get viewAllFoods => 'عرض جميع الأطعمة';

	/// ar: 'مشاركة الخطة'
	String get sharePlan => 'مشاركة الخطة';

	/// ar: 'نسخ الخطة'
	String get copyPlan => 'نسخ الخطة';

	/// ar: 'تم نسخ الخطة الغذائية إلى الحافظة'
	String get planCopied => 'تم نسخ الخطة الغذائية إلى الحافظة';

	/// ar: 'خطتك الغذائية المقترحة'
	String get yourAiPlanTitle => 'خطتك الغذائية المقترحة';

	/// ar: 'تم استبعاد مسببات الحساسية الخاصة بك تلقائياً من خطة الوجبات'
	String get allergiesProtectedBanner => 'تم استبعاد مسببات الحساسية الخاصة بك تلقائياً من خطة الوجبات';
}

// Path: profile
class Translations$profile$ar {
	Translations$profile$ar.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ar: 'الملف الشخصي'
	String get title => 'الملف الشخصي';

	/// ar: 'تعديل البيانات الشخصية'
	String get editProfile => 'تعديل البيانات الشخصية';

	/// ar: 'الإعدادات'
	String get settings => 'الإعدادات';

	/// ar: 'المظهر والعرض'
	String get appearance => 'المظهر والعرض';

	/// ar: 'السمة'
	String get themeMode => 'السمة';

	/// ar: 'الوضع الداكن'
	String get darkMode => 'الوضع الداكن';

	/// ar: 'الوضع الفاتح'
	String get lightMode => 'الوضع الفاتح';

	/// ar: 'اللغة'
	String get language => 'اللغة';

	/// ar: 'العربية'
	String get arabic => 'العربية';

	/// ar: 'English'
	String get english => 'English';

	/// ar: 'إشعارات التذكير'
	String get notifications => 'إشعارات التذكير';

	/// ar: 'عن التطبيق'
	String get aboutApp => 'عن التطبيق';

	/// ar: 'الإصدار ${version: String}'
	String version({required String version}) => 'الإصدار ${version}';

	/// ar: 'الشروط والأحكام'
	String get terms => 'الشروط والأحكام';

	/// ar: 'سياسة الخصوصية'
	String get privacy => 'سياسة الخصوصية';

	/// ar: 'المستخدم'
	String get defaultUser => 'المستخدم';

	/// ar: 'الوزن (كجم)'
	String get weight => 'الوزن (كجم)';

	/// ar: 'الطول (سم)'
	String get height => 'الطول (سم)';

	/// ar: 'مثال: 70'
	String get weightHint => 'مثال: 70';

	/// ar: 'مثال: 175'
	String get heightHint => 'مثال: 175';

	/// ar: 'العمر'
	String get age => 'العمر';

	/// ar: 'مثال: 25'
	String get ageHint => 'مثال: 25';

	/// ar: 'الجنس'
	String get gender => 'الجنس';

	/// ar: 'ذكر'
	String get male => 'ذكر';

	/// ar: 'أنثى'
	String get female => 'أنثى';

	/// ar: 'الاسم الكامل'
	String get name => 'الاسم الكامل';

	/// ar: 'محمد أحمد'
	String get nameHint => 'محمد أحمد';

	/// ar: 'تم تحديث الملف الشخصي بنجاح'
	String get updateSuccess => 'تم تحديث الملف الشخصي بنجاح';

	/// ar: 'فشل في تحديث الملف الشخصي'
	String get updateFailed => 'فشل في تحديث الملف الشخصي';

	/// ar: 'مؤشر كتلة الجسم (BMI)'
	String get bmi => 'مؤشر كتلة الجسم (BMI)';

	/// ar: '${value: String} كجم/م²'
	String bmiValue({required String value}) => '${value} كجم/م²';

	/// ar: 'البيانات الحيوية'
	String get personalInfo => 'البيانات الحيوية';

	/// ar: 'المؤشرات البدنية'
	String get healthMetrics => 'المؤشرات البدنية';

	/// ar: 'تغيير الصورة الشخصية'
	String get changePhoto => 'تغيير الصورة الشخصية';

	/// ar: 'اضغط لتعديل الصورة عبر الكاميرا أو المعرض'
	String get changePhotoSubtitle => 'اضغط لتعديل الصورة عبر الكاميرا أو المعرض';

	/// ar: 'اختيار مصدر الصورة'
	String get choosePhotoSource => 'اختيار مصدر الصورة';

	/// ar: 'الحساسيات والقيود الغذائية'
	String get foodAllergies => 'الحساسيات والقيود الغذائية';

	/// ar: 'حدد الأطعمة التي تسبب لك الحساسية لاستبعادها من توصيات الذكاء الاصطناعي'
	String get foodAllergiesSubtitle => 'حدد الأطعمة التي تسبب لك الحساسية لاستبعادها من توصيات الذكاء الاصطناعي';

	/// ar: 'لا توجد حساسيات مسجلة'
	String get noAllergies => 'لا توجد حساسيات مسجلة';

	/// ar: 'اضغط لإضافة قيودك الغذائية لحماية خطتك مع الذكاء الاصطناعي'
	String get addAllergiesPrompt => 'اضغط لإضافة قيودك الغذائية لحماية خطتك مع الذكاء الاصطناعي';

	/// ar: 'أنيميا الفول / البقوليات'
	String get allergyFavism => 'أنيميا الفول / البقوليات';

	/// ar: 'القمح والجلوتين (السيلياك)'
	String get allergyGluten => 'القمح والجلوتين (السيلياك)';

	/// ar: 'الحليب ومشتقاته (اللاكتوز)'
	String get allergyDairy => 'الحليب ومشتقاته (اللاكتوز)';

	/// ar: 'البيض'
	String get allergyEggs => 'البيض';

	/// ar: 'المكسرات والفول السوداني'
	String get allergyNuts => 'المكسرات والفول السوداني';

	/// ar: 'المأكولات البحرية والأسماك'
	String get allergySeafood => 'المأكولات البحرية والأسماك';

	/// ar: 'فول الصويا'
	String get allergySoy => 'فول الصويا';
}

// Path: scan
class Translations$scan$ar {
	Translations$scan$ar.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ar: 'مركز الفحوصات'
	String get title => 'مركز الفحوصات';

	/// ar: 'فحص ذكي متكامل لتشخيص الأنيميا ومتابعة الدم'
	String get subtitle => 'فحص ذكي متكامل لتشخيص الأنيميا ومتابعة الدم';

	/// ar: 'فحص الأنيميا الذكي'
	String get anemiaScanTitle => 'فحص الأنيميا الذكي';

	/// ar: 'تقييم الأعراض والمؤشرات السريرية بواسطة الذكاء الاصطناعي'
	String get anemiaScanDesc => 'تقييم الأعراض والمؤشرات السريرية بواسطة الذكاء الاصطناعي';

	/// ar: 'مسح تقرير فحص الدم (OCR)'
	String get bloodScanTitle => 'مسح تقرير فحص الدم (OCR)';

	/// ar: 'التقاط صورة للتحليل المخبري واستخراج قيم CBC تلقائياً'
	String get bloodScanDesc => 'التقاط صورة للتحليل المخبري واستخراج قيم CBC تلقائياً';

	/// ar: 'بدء الفحص الآن'
	String get startScan => 'بدء الفحص الآن';

	/// ar: 'سجل مراحل الفحوصات'
	String get scanHistory => 'سجل مراحل الفحوصات';

	/// ar: 'متابعة فحص الأعراض الذكي وإعداد التقرير الطبي ومشاركته مع الطبيب'
	String get scanHistorySubtitle => 'متابعة فحص الأعراض الذكي وإعداد التقرير الطبي ومشاركته مع الطبيب';

	/// ar: 'لا توجد فحوصات مسجلة في السجل بعد'
	String get noHistory => 'لا توجد فحوصات مسجلة في السجل بعد';

	/// ar: 'المرحلة الأولى: فحص الذكاء الاصطناعي'
	String get stage1Title => 'المرحلة الأولى: فحص الذكاء الاصطناعي';

	/// ar: 'تحليل أولي للنتائج والأعراض بواسطة النموذج الطبي الذكي'
	String get stage1Desc => 'تحليل أولي للنتائج والأعراض بواسطة النموذج الطبي الذكي';

	/// ar: 'المرحلة الثانية: تقرير الطبيب والاستشارة'
	String get stage2Title => 'المرحلة الثانية: تقرير الطبيب والاستشارة';

	/// ar: 'إعداد تقرير طبي شامل ومشاركته مباشرة مع الطبيب المعالج دون انتظار'
	String get stage2Desc => 'إعداد تقرير طبي شامل ومشاركته مباشرة مع الطبيب المعالج دون انتظار';

	/// ar: 'المرحلة الثالثة: الخطة العلاجية والمتابعة'
	String get stage3Title => 'المرحلة الثالثة: الخطة العلاجية والمتابعة';

	/// ar: 'تنفيذ الخطة العلاجية وتحديد المكملات والجرعات ومتابعة الالتزام'
	String get stage3Desc => 'تنفيذ الخطة العلاجية وتحديد المكملات والجرعات ومتابعة الالتزام';

	/// ar: 'مكتمل'
	String get stageCompleted => 'مكتمل';

	/// ar: 'قيد المراجعة'
	String get stageInProgress => 'قيد المراجعة';

	/// ar: 'قيد الانتظار'
	String get stagePending => 'قيد الانتظار';

	/// ar: 'استبيان الأعراض السريرية'
	String get anemiaQuestionnaireTitle => 'استبيان الأعراض السريرية';

	/// ar: 'حدد الأعراض التي تعاني منها للحصول على تقييم ذكي فوري'
	String get anemiaQuestionnaireSubtitle => 'حدد الأعراض التي تعاني منها للحصول على تقييم ذكي فوري';

	/// ar: 'شحوب في الوجه والجلد'
	String get fatigue => 'شحوب في الوجه والجلد';

	/// ar: 'دوخة متكررة أو دوار عند الوقوف'
	String get dizziness => 'دوخة متكررة أو دوار عند الوقوف';

	/// ar: 'إرهاق عام وضعف مستمر'
	String get weakness => 'إرهاق عام وضعف مستمر';

	/// ar: 'ضيق في التنفس مع المجهود البسيط'
	String get shortBreath => 'ضيق في التنفس مع المجهود البسيط';

	/// ar: 'برودة الأطراف (اليدين والقدمين)'
	String get coldHands => 'برودة الأطراف (اليدين والقدمين)';

	/// ar: 'صداع مستمر أو صعوبة في التركيز'
	String get headache => 'صداع مستمر أو صعوبة في التركيز';

	/// ar: 'نتيجة فحص الذكاء الاصطناعي'
	String get checkResultTitle => 'نتيجة فحص الذكاء الاصطناعي';

	/// ar: 'احتمالية منخفضة'
	String get riskLow => 'احتمالية منخفضة';

	/// ar: 'احتمالية متوسطة'
	String get riskModerate => 'احتمالية متوسطة';

	/// ar: 'احتمالية مرتفعة'
	String get riskHigh => 'احتمالية مرتفعة';

	/// ar: 'احتمالية منخفضة لوجود أنيميا (أعراض طفيفة)'
	String get checkLow => 'احتمالية منخفضة لوجود أنيميا (أعراض طفيفة)';

	/// ar: 'احتمالية متوسطة لوجود أنيميا، نوصي بإجراء تحليل دم (CBC)'
	String get checkModerate => 'احتمالية متوسطة لوجود أنيميا، نوصي بإجراء تحليل دم (CBC)';

	/// ar: 'احتمالية مرتفعة للإصابة بالأنيميا، يرجى مراجعة الطبيب فوراً وعمل فحص مخزون الحديد'
	String get checkHigh => 'احتمالية مرتفعة للإصابة بالأنيميا، يرجى مراجعة الطبيب فوراً وعمل فحص مخزون الحديد';

	/// ar: 'لم يتم البدء'
	String get stageNotStarted => 'لم يتم البدء';

	/// ar: 'مطلوب فحص مخبري'
	String get stageNeedsLab => 'مطلوب فحص مخبري';

	/// ar: 'معتمدة ونشطة'
	String get stageActive => 'معتمدة ونشطة';

	/// ar: 'توصيات متاحة'
	String get stageRecsReady => 'توصيات متاحة';

	/// ar: 'موثّق مخبرياً'
	String get stageVerified => 'موثّق مخبرياً';

	/// ar: 'إعادة فحص الأعراض'
	String get retakeScan => 'إعادة فحص الأعراض';

	/// ar: 'بدء فحص الأعراض الآن'
	String get startSymptomsScan => 'بدء فحص الأعراض الآن';

	/// ar: 'إجراء فحص الشحوب البصري'
	String get startOpticalScan => 'إجراء فحص الشحوب البصري';

	/// ar: 'إضافة تحليل دم مخبري'
	String get addBloodTest => 'إضافة تحليل دم مخبري';

	/// ar: 'إضافة دواء / مكمل'
	String get addMedicine => 'إضافة دواء / مكمل';

	/// ar: 'عرض الخطة الدوائية'
	String get viewMedicines => 'عرض الخطة الدوائية';

	/// ar: 'مسار تدقيق الفحوصات'
	String get verificationProgress => 'مسار تدقيق الفحوصات';

	/// ar: 'المرحلة ${current: int} من ${total: int}'
	String stageProgress({required int current, required int total}) => 'المرحلة ${current} من ${total}';

	/// ar: 'لم يتم تسجيل فحص الأعراض السريرية بعد'
	String get noSymptomScanYet => 'لم يتم تسجيل فحص الأعراض السريرية بعد';

	/// ar: 'يتيح الفحص الذكي تقييم 6 مؤشرات سريرية رئيسية لتحديد احتمالية الإصابة'
	String get noSymptomScanDesc => 'يتيح الفحص الذكي تقييم 6 مؤشرات سريرية رئيسية لتحديد احتمالية الإصابة';

	/// ar: 'الأعراض المرصودة: ${count: int} من 6 مؤشرات'
	String symptomsDetected({required int count}) => 'الأعراض المرصودة: ${count} من 6 مؤشرات';

	/// ar: 'تاريخ الفحص: ${date: String}'
	String lastScanDate({required String date}) => 'تاريخ الفحص: ${date}';

	/// ar: 'يتطلب أولاً إكمال فحص الأعراض السريرية بالذكاء الاصطناعي'
	String get stage2PendingOn1 => 'يتطلب أولاً إكمال فحص الأعراض السريرية بالذكاء الاصطناعي';

	/// ar: 'يوصى بإرفاق تحليل دم (CBC) لتأكيد نسبة الهيموجلوبين ومطابقة القراءات بالتقرير'
	String get stage2NeedsBloodRecord => 'يوصى بإرفاق تحليل دم (CBC) لتأكيد نسبة الهيموجلوبين ومطابقة القراءات بالتقرير';

	/// ar: 'يمكنك مسح التقرير بالماسح الذكي (OCR) أو إدخال النتائج يدوياً'
	String get stage2ScanReportTip => 'يمكنك مسح التقرير بالماسح الذكي (OCR) أو إدخال النتائج يدوياً';

	/// ar: 'آخر نسبة هيموجلوبين: ${hb: String} g/dL (${status: String})'
	String stage2VerifiedHb({required String hb, required String status}) => 'آخر نسبة هيموجلوبين: ${hb} g/dL (${status})';

	/// ar: 'تاريخ التحليل المخبري: ${date: String}'
	String stage2LabDate({required String date}) => 'تاريخ التحليل المخبري: ${date}';

	/// ar: 'تم التحقق الإكلينيكي ومطابقة القراءات المخبرية'
	String get stage2LabVerified => 'تم التحقق الإكلينيكي ومطابقة القراءات المخبرية';

	/// ar: 'التقرير الطبي جاهز للمشاركة مع الطبيب'
	String get stage2ReadyToShare => 'التقرير الطبي جاهز للمشاركة مع الطبيب';

	/// ar: 'تمت مشاركة التقرير مع الطبيب'
	String get stage2Shared => 'تمت مشاركة التقرير مع الطبيب';

	/// ar: 'تمت المشاركة بتاريخ: ${date: String}'
	String stage2SharedOn({required String date}) => 'تمت المشاركة بتاريخ: ${date}';

	/// ar: 'مشاركة التقرير مع الطبيب'
	String get shareWithDoctor => 'مشاركة التقرير مع الطبيب';

	/// ar: 'تمت مشاركة التقرير الطبي مع الطبيب بنجاح'
	String get reportSharedSuccess => 'تمت مشاركة التقرير الطبي مع الطبيب بنجاح';

	/// ar: 'تقييم الأعراض بالذكاء الاصطناعي: تم تضمينه بالتقرير'
	String get aiScanIncluded => 'تقييم الأعراض بالذكاء الاصطناعي: تم تضمينه بالتقرير';

	/// ar: 'تحليل الدم المخبري CBC: تم تضمين القراءات بالتقرير'
	String get cbcMetricsIncluded => 'تحليل الدم المخبري CBC: تم تضمين القراءات بالتقرير';

	/// ar: 'يوصى بإضافة أو مسح تحليل دم CBC لإرفاقه بالتقرير الطبي'
	String get attachBloodRecordTip => 'يوصى بإضافة أو مسح تحليل دم CBC لإرفاقه بالتقرير الطبي';

	/// ar: 'تحديث تحليل الدم CBC'
	String get updateBloodTest => 'تحديث تحليل الدم CBC';

	/// ar: 'معاينة التقرير الطبي'
	String get viewDoctorReport => 'معاينة التقرير الطبي';

	/// ar: 'مرحباً دكتور، أشاركك تقرير فحص ومتابعة الأنيميا الخاص بي الصادر من تطبيق رعاية الأنيميا.'
	String get shareDoctorMessage => 'مرحباً دكتور، أشاركك تقرير فحص ومتابعة الأنيميا الخاص بي الصادر من تطبيق رعاية الأنيميا.';

	/// ar: 'يتم اعتماد الخطة بعد اكتمال الفحوصات والتدقيق المخبري'
	String get stage3Pending => 'يتم اعتماد الخطة بعد اكتمال الفحوصات والتدقيق المخبري';

	/// ar: 'بناءً على نتائجك، يُوصى ببدء مكملات الحديد وخطة تغذية داعمة'
	String get stage3RecsDesc => 'بناءً على نتائجك، يُوصى ببدء مكملات الحديد وخطة تغذية داعمة';

	/// ar: 'يمكنك إضافة الدواء الموصوف لتفعيل التذكيرات اليومية'
	String get stage3AddMedTip => 'يمكنك إضافة الدواء الموصوف لتفعيل التذكيرات اليومية';

	/// ar: 'الخطة العلاجية: ${count: int} أدوية ومكملات مجدولة'
	String stage3ActiveMeds({required int count}) => 'الخطة العلاجية: ${count} أدوية ومكملات مجدولة';

	/// ar: 'التنبيهات اليومية: مفعلة لمتابعة الالتزام الدوائي'
	String get stage3RemindersActive => 'التنبيهات اليومية: مفعلة لمتابعة الالتزام الدوائي';

	/// ar: 'نصيحة طبية: تناول مكمل الحديد مع مصدر فيتامين C لزيادة الامتصاص'
	String get stage3DietTip => 'نصيحة طبية: تناول مكمل الحديد مع مصدر فيتامين C لزيادة الامتصاص';

	/// ar: 'مكتمل 3/3'
	String get allStagesCompleted => 'مكتمل 3/3';

	/// ar: 'تشخيص النموذج الذكي (Edge AI):'
	String get aiDiagnosticHeader => 'تشخيص النموذج الذكي (Edge AI):';

	/// ar: 'دقة ${percent: int}%'
	String accuracyPercent({required int percent}) => 'دقة ${percent}%';

	/// ar: 'العوامل المرصودة: ${factors: String}'
	String observedFactors({required String factors}) => 'العوامل المرصودة: ${factors}';

	/// ar: 'فحص العين'
	String get eyeScanTitle => 'فحص العين';

	/// ar: 'تحليل ذكي لشحوب الأوعية الدموية في باطن جفن العين'
	String get eyeScanDesc => 'تحليل ذكي لشحوب الأوعية الدموية في باطن جفن العين';

	/// ar: 'فحص الأظافر'
	String get fingerScanTitle => 'فحص الأظافر';

	/// ar: 'فحص بصري ذكي لشحوب الشعيرات الدموية تحت صفيحة الظفر'
	String get fingerScanDesc => 'فحص بصري ذكي لشحوب الشعيرات الدموية تحت صفيحة الظفر';

	/// ar: 'فحص الوجه'
	String get faceScanTitle => 'فحص الوجه';

	/// ar: 'فحص بصري ذكي لشحوب ونضارة بشرة الوجه والشفتين'
	String get faceScanDesc => 'فحص بصري ذكي لشحوب ونضارة بشرة الوجه والشفتين';

	/// ar: 'فحص الأعراض السريرية'
	String get symptomsScanTitle => 'فحص الأعراض السريرية';

	/// ar: 'تقييم متعدد العوامل استناداً إلى الأعراض الشخصية'
	String get symptomsScanDesc => 'تقييم متعدد العوامل استناداً إلى الأعراض الشخصية';

	/// ar: 'دليل محاذاة العين'
	String get eyeGuideTitle => 'دليل محاذاة العين';

	/// ar: 'اسحب جفنك السفلي برفق للأسفل لإظهار باطن الجفن الوردي داخل الإطار البيضاوي.'
	String get eyeGuideDesc => 'اسحب جفنك السفلي برفق للأسفل لإظهار باطن الجفن الوردي داخل الإطار البيضاوي.';

	/// ar: 'دليل محاذاة الظفر'
	String get fingerGuideTitle => 'دليل محاذاة الظفر';

	/// ar: 'ضع ظفر الإبهام أو السبابة مستوياً داخل الإطار المربع في إضاءة جيدة ومتساوية.'
	String get fingerGuideDesc => 'ضع ظفر الإبهام أو السبابة مستوياً داخل الإطار المربع في إضاءة جيدة ومتساوية.';

	/// ar: 'دليل محاذاة الوجه'
	String get faceGuideTitle => 'دليل محاذاة الوجه';

	/// ar: 'وجّه وجهك داخل الإطار البيضاوي في إضاءة متوازنة مع وضوح ملامح الوجنتين والشفاه.'
	String get faceGuideDesc => 'وجّه وجهك داخل الإطار البيضاوي في إضاءة متوازنة مع وضوح ملامح الوجنتين والشفاه.';

	/// ar: 'إعادة الالتقاط'
	String get retake => 'إعادة الالتقاط';

	/// ar: 'تحليل الشحوب بالذكاء الاصطناعي'
	String get analyze => 'تحليل الشحوب بالذكاء الاصطناعي';

	/// ar: 'جاري فحص التروية الدموية والشحوب بالذكاء الاصطناعي...'
	String get analyzingImage => 'جاري فحص التروية الدموية والشحوب بالذكاء الاصطناعي...';

	/// ar: 'نتيجة الفحص البصري للشحوب'
	String get opticalResultTitle => 'نتيجة الفحص البصري للشحوب';

	/// ar: 'تم رصد شحوب ملحوظ (يرجح احتمالية الأنيميا)'
	String get pallorDetected => 'تم رصد شحوب ملحوظ (يرجح احتمالية الأنيميا)';

	/// ar: 'تروية دموية طبيعية وصحية'
	String get normalVascularity => 'تروية دموية طبيعية وصحية';

	/// ar: 'مؤشر احمرار الأنسجة'
	String get erythemaScore => 'مؤشر احمرار الأنسجة';

	/// ar: 'هذا الفحص البصري هو فحص استرشادي غير جراحي ولا يغني عن إجراء تحليل صورة الدم الكاملة (CBC) في المختبر.'
	String get opticalDisclaimer => 'هذا الفحص البصري هو فحص استرشادي غير جراحي ولا يغني عن إجراء تحليل صورة الدم الكاملة (CBC) في المختبر.';

	/// ar: 'يُوصى بإجراء تحليل دم مخبري لتأكيد نسبة الهيموجلوبين ومخزون الحديد.'
	String get consultDoctorRecommendation => 'يُوصى بإجراء تحليل دم مخبري لتأكيد نسبة الهيموجلوبين ومخزون الحديد.';

	/// ar: 'تم حفظ نتيجة الفحص البصري بنجاح'
	String get opticalScanSavedSuccess => 'تم حفظ نتيجة الفحص البصري بنجاح';

	/// ar: 'العين'
	String get eyeConjunctiva => 'العين';

	/// ar: 'الأظافر'
	String get fingernailBed => 'الأظافر';

	/// ar: 'الوجه'
	String get facePallor => 'الوجه';

	/// ar: 'إرشادات دقة الفحص'
	String get scanAccuracyTips => 'إرشادات دقة الفحص';

	/// ar: 'للحصول على أدق نتيجة سريرية ممكنة'
	String get scanAccuracySubtitle => 'للحصول على أدق نتيجة سريرية ممكنة';

	/// ar: 'المحاذاة الدقيقة'
	String get alignmentTipTitle => 'المحاذاة الدقيقة';

	/// ar: 'إضاءة طبيعية متوازنة'
	String get lightingTipTitle => 'إضاءة طبيعية متوازنة';

	/// ar: 'ثبات ووضوح الكاميرا'
	String get steadyTipTitle => 'ثبات ووضوح الكاميرا';

	/// ar: 'الصورة جاهزة للتحليل'
	String get readyForAnalysis => 'الصورة جاهزة للتحليل';

	/// ar: 'تأكد من وجود إضاءة طبيعية واضحة ومتوازنة وتجنب الفلاش المباشر القوي.'
	String get lightingTip => 'تأكد من وجود إضاءة طبيعية واضحة ومتوازنة وتجنب الفلاش المباشر القوي.';

	/// ar: 'ثبّت الكاميرا للتأكد من وضوح تفاصيل التروية الدموية والشعيرات.'
	String get steadyTip => 'ثبّت الكاميرا للتأكد من وضوح تفاصيل التروية الدموية والشعيرات.';

	/// ar: 'نسبة الاحمرار'
	String get rednessRatio => 'نسبة الاحمرار';

	/// ar: 'الهيموجلوبين التقديري'
	String get estimatedHb => 'الهيموجلوبين التقديري';

	/// ar: 'دقة الخوارزمية'
	String get aiConfidence => 'دقة الخوارزمية';

	/// ar: 'رؤية الذكاء الاصطناعي السريرية'
	String get visionInsight => 'رؤية الذكاء الاصطناعي السريرية';

	/// ar: 'تأكيد النتيجة بتحليل دم (CBC)'
	String get confirmWithCbc => 'تأكيد النتيجة بتحليل دم (CBC)';

	/// ar: 'تروية دموية طبيعية (احمرار صحي)'
	String get pallorNormal => 'تروية دموية طبيعية (احمرار صحي)';

	/// ar: 'شحوب خفيف (احتمالية أنيميا طفيفة)'
	String get pallorMild => 'شحوب خفيف (احتمالية أنيميا طفيفة)';

	/// ar: 'شحوب متوسط (اشتباه أنيميا)'
	String get pallorModerate => 'شحوب متوسط (اشتباه أنيميا)';

	/// ar: 'شحوب شديد (يرجح وجود أنيميا واضحة)'
	String get pallorSevere => 'شحوب شديد (يرجح وجود أنيميا واضحة)';

	/// ar: 'مسار البروتوكول الطبي'
	String get tabProtocolJourney => 'مسار البروتوكول الطبي';

	/// ar: 'سجل الفحوصات والتحاليل'
	String get tabActivityHistory => 'سجل الفحوصات والتحاليل';

	/// ar: 'لم يتم تسجيل تحاليل دم أو فحوصات سابقة بعد'
	String get historyLogEmpty => 'لم يتم تسجيل تحاليل دم أو فحوصات سابقة بعد';

	/// ar: 'ستظهر هنا جميع تحاليل الدم وفحوصات الشحوب المسجلة مرتبة زمنياً.'
	String get historyLogEmptyDesc => 'ستظهر هنا جميع تحاليل الدم وفحوصات الشحوب المسجلة مرتبة زمنياً.';

	/// ar: 'تحليل دم مخبري (CBC)'
	String get recordTypeBlood => 'تحليل دم مخبري (CBC)';

	/// ar: 'تقييم الأعراض السريرية'
	String get recordTypeSymptom => 'تقييم الأعراض السريرية';

	/// ar: 'فحص الشحوب البصري'
	String get recordTypeOptical => 'فحص الشحوب البصري';

	/// ar: 'فحص الشحوب البصري: ${target} (${grade})'
	String opticalScanSummary({required Object target, required Object grade}) => 'فحص الشحوب البصري: ${target} (${grade})';

	/// ar: 'الموضع: ${target} • النتيجة: ${grade}'
	String opticalScanDetails({required Object target, required Object grade}) => 'الموضع: ${target} • النتيجة: ${grade}';

	/// ar: 'أحدث فحص'
	String get latestTest => 'أحدث فحص';

	/// ar: 'اكتملت جميع المراحل 🌟'
	String get allStagesVerified => 'اكتملت جميع المراحل 🌟';

	/// ar: '${count: int} فحوصات مسجلة'
	String totalTestsLogged({required int count}) => '${count} فحوصات مسجلة';

	/// ar: 'اكتملت بنسبة ${percent: int}%'
	String protocolProgress({required int percent}) => 'اكتملت بنسبة ${percent}%';

	/// ar: 'الأعراض المرصودة'
	String get symptomsTagTitle => 'الأعراض المرصودة';

	/// ar: 'نتيجة فحص الشحوب'
	String get opticalScanTagTitle => 'نتيجة فحص الشحوب';

	/// ar: 'الأدوية الموصوفة المجدولة'
	String get activePrescriptionsTitle => 'الأدوية الموصوفة المجدولة';

	/// ar: 'تم التحقق'
	String get verifiedBadge => 'تم التحقق';

	/// ar: 'قيد الانتظار'
	String get pendingBadge => 'قيد الانتظار';

	/// ar: 'قيد المتابعة'
	String get inProgressBadge => 'قيد المتابعة';

	/// ar: 'نموذج عصبي حقيقي يعمل على الجهاز (TensorFlow Lite)'
	String get onDeviceTflite => 'نموذج عصبي حقيقي يعمل على الجهاز (TensorFlow Lite)';

	/// ar: 'توزيع احتمالات الشبكة العصبية:'
	String get neuralDistribution => 'توزيع احتمالات الشبكة العصبية:';

	/// ar: 'استشارة الذكاء الاصطناعي (Gemini)'
	String get askGemini => 'استشارة الذكاء الاصطناعي (Gemini)';

	/// ar: 'جاري استشارة الذكاء الاصطناعي...'
	String get consultingGemini => 'جاري استشارة الذكاء الاصطناعي...';

	/// ar: 'طلب استشارة مفصلة من Gemini AI'
	String get requestGemini => 'طلب استشارة مفصلة من Gemini AI';

	/// ar: 'خدمة Gemini AI تتطلب ضبط مفتاح GEMINI_API_KEY أو التحقق من الاتصال بالإنترنت.'
	String get geminiKeyNotice => 'خدمة Gemini AI تتطلب ضبط مفتاح GEMINI_API_KEY أو التحقق من الاتصال بالإنترنت.';

	/// ar: 'المرحلة الأولى: '
	String get stage1Prefix => 'المرحلة الأولى: ';

	/// ar: 'المرحلة الثانية: '
	String get stage2Prefix => 'المرحلة الثانية: ';

	/// ar: 'المرحلة الثالثة: '
	String get stage3Prefix => 'المرحلة الثالثة: ';
}

// Path: home.nutritionTips
class Translations$home$nutritionTips$ar {
	Translations$home$nutritionTips$ar.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ar: 'معزز فيتامين C للامتصاص'
	String get vitaminCTitle => 'معزز فيتامين C للامتصاص';

	/// ar: 'تناول عصير البرتقال أو الفلفل الرومي مع الأطعمة الغنية بالحديد النباتي يزيد نسبة امتصاص الحديد حتى 3 أضعاف.'
	String get vitaminCBody => 'تناول عصير البرتقال أو الفلفل الرومي مع الأطعمة الغنية بالحديد النباتي يزيد نسبة امتصاص الحديد حتى 3 أضعاف.';

	/// ar: 'فاصل الشاي والقهوة'
	String get teaCoffeeTitle => 'فاصل الشاي والقهوة';

	/// ar: 'تحتوي القهوة والشاي الأسود على مركبات التانين التي تمنع امتصاص الحديد. يفضل تأجيلها ساعة إلى ساعتين بعد الوجبة.'
	String get teaCoffeeBody => 'تحتوي القهوة والشاي الأسود على مركبات التانين التي تمنع امتصاص الحديد. يفضل تأجيلها ساعة إلى ساعتين بعد الوجبة.';

	/// ar: 'تداخل الكالسيوم مع الحديد'
	String get calciumTitle => 'تداخل الكالسيوم مع الحديد';

	/// ar: 'يتنافس الكالسيوم ومكملاته مع الحديد في الامتصاص المعوي. افصل بين الحليب والحديد بساعتين على الأقل.'
	String get calciumBody => 'يتنافس الكالسيوم ومكملاته مع الحديد في الامتصاص المعوي. افصل بين الحليب والحديد بساعتين على الأقل.';

	/// ar: 'الحديد الحيواني (الهيمي)'
	String get hemeIronTitle => 'الحديد الحيواني (الهيمي)';

	/// ar: 'يمتص الجسم الحديد الموجود في اللحوم الحمراء والدواجن أسرع بمرتين إلى ثلاث من الحديد النباتي ودون تأثر بالمواد المثبطة.'
	String get hemeIronBody => 'يمتص الجسم الحديد الموجود في اللحوم الحمراء والدواجن أسرع بمرتين إلى ثلاث من الحديد النباتي ودون تأثر بالمواد المثبطة.';

	/// ar: 'الطبخ في أواني الحديد الزهر'
	String get castIronTitle => 'الطبخ في أواني الحديد الزهر';

	/// ar: 'طهي الأطعمة الحمضية كصلصة الطماطم في أواني الحديد الزهر (Cast Iron) يزيد محتوى الحديد في وجبتك بشكل طبيعي.'
	String get castIronBody => 'طهي الأطعمة الحمضية كصلصة الطماطم في أواني الحديد الزهر (Cast Iron) يزيد محتوى الحديد في وجبتك بشكل طبيعي.';
}

// Path: medicine.suggestedNames
class Translations$medicine$suggestedNames$ar {
	Translations$medicine$suggestedNames$ar.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ar: 'أقراص فيروجلوبين'
	String get feroglobin => 'أقراص فيروجلوبين';

	/// ar: 'أقراص فيروترون'
	String get ferrotron => 'أقراص فيروترون';

	/// ar: 'فيتامين C'
	String get vitaminC => 'فيتامين C';

	/// ar: 'حمض الفوليك'
	String get folicAcid => 'حمض الفوليك';
}

// Path: medicine.suggestedDoses
class Translations$medicine$suggestedDoses$ar {
	Translations$medicine$suggestedDoses$ar.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ar: 'قرص واحد يومياً'
	String get oneDaily => 'قرص واحد يومياً';

	/// ar: 'قرصين يومياً'
	String get twoDaily => 'قرصين يومياً';

	/// ar: '٥ مل بعد الأكل'
	String get afterMeals => '٥ مل بعد الأكل';
}

/// The flat map containing all translations for locale <ar>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'shared.appName' => 'أنيميا كير',
			'shared.getStarted' => 'ابدأ الآن',
			'shared.save' => 'حفظ',
			'shared.cancel' => 'إلغاء',
			'shared.delete' => 'حذف',
			'shared.edit' => 'تعديل',
			'shared.confirm' => 'تأكيد',
			'shared.retry' => 'إعادة المحاولة',
			'shared.loading' => 'جاري التحميل...',
			'shared.errorOccurred' => 'حدث خطأ غير متوقع',
			'shared.noData' => 'لا توجد بيانات متاحة',
			'shared.viewAll' => 'عرض الكل',
			'shared.success' => 'تم بنجاح',
			'shared.search' => 'بحث...',
			'shared.continueText' => 'متابعة',
			'shared.back' => 'رجوع',
			'shared.done' => 'تم',
			'shared.close' => 'إغلاق',
			'shared.pageNotFound' => ({required String uri}) => 'صفحة غير موجودة: ${uri}',
			'shared.saturday' => 'السبت',
			'shared.sunday' => 'الأحد',
			'shared.monday' => 'الاثنين',
			'shared.tuesday' => 'الثلاثاء',
			'shared.wednesday' => 'الأربعاء',
			'shared.thursday' => 'الخميس',
			'shared.friday' => 'الجمعة',
			'shared.commaSeparator' => '، ',
			'auth.loginTitle' => 'تسجيل الدخول',
			'auth.loginSubtitle' => 'أهلاً بك مجدداً! يرجى إدخال بياناتك للمتابعة',
			'auth.signUpTitle' => 'إنشاء حساب جديد',
			'auth.signUpSubtitle' => 'سجل معنا لمتابعة صحتك وعلاج الأنيميا بدقة',
			'auth.email' => 'البريد الإلكتروني',
			'auth.emailHint' => 'example@email.com',
			'auth.emailRequired' => 'البريد الإلكتروني مطلوب',
			'auth.emailInvalid' => 'يرجى إدخال بريد إلكتروني صحيح',
			'auth.password' => 'كلمة المرور',
			'auth.passwordHint' => '••••••••',
			'auth.passwordRequired' => 'كلمة المرور مطلوبة',
			'auth.passwordTooShort' => 'كلمة المرور يجب أن لا تقل عن 6 أحرف',
			'auth.confirmPassword' => 'تأكيد كلمة المرور',
			'auth.confirmPasswordRequired' => 'يرجى تأكيد كلمة المرور',
			'auth.passwordsDoNotMatch' => 'كلمتا المرور غير متطابقتين',
			'auth.name' => 'الاسم الكامل',
			'auth.nameHint' => 'محمد أحمد',
			'auth.nameRequired' => 'الاسم مطلوب',
			'auth.nameTooShort' => 'الاسم يجب أن لا يقل عن حرفين',
			'auth.age' => 'العمر',
			'auth.ageHint' => 'مثال: 25',
			'auth.ageRequired' => 'العمر مطلوب',
			'auth.ageInvalid' => 'يرجى إدخال عمر صحيح (1-120)',
			'auth.gender' => 'الجنس',
			'auth.male' => 'ذكر',
			'auth.female' => 'أنثى',
			'auth.forgotPassword' => 'نسيت كلمة المرور؟',
			'auth.forgotPasswordTitle' => 'استعادة كلمة المرور',
			'auth.forgotPasswordSubtitle' => 'أدخل بريدك الإلكتروني وسنرسل لك رابط إعادة تعيين كلمة المرور',
			'auth.sendResetLink' => 'إرسال رابط الاستعادة',
			'auth.resetLinkSent' => 'تم إرسال رابط استعادة كلمة المرور إلى بريدك',
			'auth.login' => 'دخول',
			'auth.signUp' => 'تسجيل جديد',
			'auth.dontHaveAccount' => 'ليس لديك حساب؟',
			'auth.alreadyHaveAccount' => 'لديك حساب بالفعل؟',
			'auth.orContinueWith' => 'أو تابع باستخدام',
			'auth.googleSignIn' => 'المتابعة باستخدام Google',
			'auth.logout' => 'تسجيل الخروج',
			'auth.logoutConfirmTitle' => 'تأكيد تسجيل الخروج',
			'auth.logoutConfirmMessage' => 'هل أنت متأكد من رغبتك في تسجيل الخروج؟',
			'auth.deleteAccount' => 'حذف الحساب نهائياً',
			'auth.deleteAccountConfirm' => 'هل أنت متأكد من حذف حسابك؟ سيتم حذف جميع سجلاتك الطبية وبياناتك بشكل نهائي ولا يمكن التراجع عن ذلك.',
			'auth.deleteAccountSuccess' => 'تم حذف الحساب بنجاح',
			'auth.loginFailed' => 'فشل تسجيل الدخول',
			'auth.registerFailed' => 'فشل إنشاء الحساب',
			'auth.weight' => 'الوزن (كجم)',
			'auth.weightHint' => 'مثال: 70',
			'auth.height' => 'الطول (سم)',
			'auth.heightHint' => 'مثال: 175',
			'auth.weightOptional' => 'الوزن (كجم)',
			'auth.heightOptional' => 'الطول (سم)',
			'auth.weightInvalid' => 'يرجى إدخال وزن صحيح (20-300 كجم)',
			'auth.heightInvalid' => 'يرجى إدخال طول صحيح (40-250 سم)',
			'auth.bodyMetricsSection' => 'القياسات الحيوية (لحساب BMI والتغذية)',
			'auth.foodAllergiesOptional' => 'الحساسيات والقيود الغذائية (اختياري)',
			'onboarding.title1' => 'تتبع مستويات الهيموجلوبين',
			'onboarding.subtitle1' => 'سجل تحاليل الدم وراقب تحسن مخزون الحديد بدقة وسهولة متناهية',
			'onboarding.title2' => 'تذكيرات ذكية للأدوية',
			'onboarding.subtitle2' => 'لن تفوت جرعة دواء بعد اليوم مع نظام التذكيرات والمواظبة اليومية',
			'onboarding.title3' => 'خطط غذائية ذكية',
			'onboarding.subtitle3' => 'توصيات غذائية مخصصة مدعومة بالذكاء الاصطناعي لرفع كفاءة امتصاص الحديد',
			'home.title' => 'الرئيسية',
			'home.greeting' => 'مرحباً',
			'home.greetingUser' => ({required String name}) => 'مرحباً، ${name}',
			'home.welcomeBack' => 'أهلاً بك مجدداً!',
			'home.overview' => 'نظرة عامة على صحتك',
			'home.latestHb' => 'آخر هيموجلوبين',
			'home.statusNormal' => 'طبيعي',
			'home.statusMild' => 'أنيميا خفيفة',
			'home.statusModerate' => 'أنيميا متوسطة',
			'home.statusSevere' => 'أنيميا شديدة',
			'home.todayMedicines' => 'أدوية اليوم',
			'home.medicineStreak' => 'سلسلة الالتزام',
			'home.streakDays' => ({required int count}) => '${count} أيام متتالية',
			'home.howAreYouFeeling' => 'كيف تشعر اليوم؟',
			'home.symptomLogged' => 'تم تسجيل حالتك اليوم، شكراً لك!',
			'home.feelingGreat' => 'ممتاز',
			'home.feelingGood' => 'جيد',
			'home.feelingTired' => 'مرهق',
			'home.feelingDizzy' => 'دوخة',
			'home.quickActions' => 'إجراءات سريعة',
			'home.addBloodRecord' => 'إضافة تحليل',
			'home.addMedicine' => 'إضافة دواء',
			'home.scanLabTest' => 'مسح تقرير معملي',
			'home.scanHub' => 'مركز الفحص',
			'home.scanHistory' => 'سجل الفحوصات',
			'home.scanHistorySubtitle' => 'متابعة فحص الأعراض الذكي ومشاركة تقرير الطبيب',
			'home.challenges' => 'تحديات الصحة',
			'home.hbChartTitle' => 'منحنى الهيموجلوبين (Hb)',
			'home.hbChartEmptySubtitle' => 'سجل فحوصاتك لمتابعة منحنى تعافيك بيانياً',
			'home.hbChartSingleRecordSubtitle' => 'أضف فحص دم دوري آخر لعرض المخطط البياني ومقارنة النتائج.',
			'home.statusCritical' => 'حرج جداً',
			'home.normalMin' => 'الحد الطبيعي (12.0)',
			'home.normalMax' => 'الحد الأعلى (16.0)',
			'home.recentTestsRecorded' => ({required int count}) => 'آخر ${count} فحوصات مسجلة',
			'home.opticalScan' => 'فحص بصري ذكي',
			'home.allDosesCompleted' => 'تم تناول جميع الجرعات المقررة لليوم! 🎉',
			'home.nutritionTipTitle' => 'نصيحة اليوم لامتصاص الحديد',
			'home.exploreDiet' => 'استكشف خطة التغذية والأطعمة',
			'home.allergyAlertTitle' => 'تنبيه طبي للحساسية وسلامة الغذاء',
			'home.favismAlertNotice' => 'أنيميا الفول (G6PD): يمنع منعاً باتاً تناول الفول والبقوليات لتجنب تكسر كريات الدم.',
			'home.celiacAlertNotice' => 'حساسية القمح (السيلياك): تجنب الجلوتين لحماية خملات الأمعاء وضمان امتصاص الحديد.',
			'home.todayChallenge' => 'تحدي اليوم',
			'home.completeChallenge' => 'إتمام',
			'home.completed' => 'مكتمل',
			'home.nutritionTips.vitaminCTitle' => 'معزز فيتامين C للامتصاص',
			'home.nutritionTips.vitaminCBody' => 'تناول عصير البرتقال أو الفلفل الرومي مع الأطعمة الغنية بالحديد النباتي يزيد نسبة امتصاص الحديد حتى 3 أضعاف.',
			'home.nutritionTips.teaCoffeeTitle' => 'فاصل الشاي والقهوة',
			'home.nutritionTips.teaCoffeeBody' => 'تحتوي القهوة والشاي الأسود على مركبات التانين التي تمنع امتصاص الحديد. يفضل تأجيلها ساعة إلى ساعتين بعد الوجبة.',
			'home.nutritionTips.calciumTitle' => 'تداخل الكالسيوم مع الحديد',
			'home.nutritionTips.calciumBody' => 'يتنافس الكالسيوم ومكملاته مع الحديد في الامتصاص المعوي. افصل بين الحليب والحديد بساعتين على الأقل.',
			'home.nutritionTips.hemeIronTitle' => 'الحديد الحيواني (الهيمي)',
			'home.nutritionTips.hemeIronBody' => 'يمتص الجسم الحديد الموجود في اللحوم الحمراء والدواجن أسرع بمرتين إلى ثلاث من الحديد النباتي ودون تأثر بالمواد المثبطة.',
			'home.nutritionTips.castIronTitle' => 'الطبخ في أواني الحديد الزهر',
			'home.nutritionTips.castIronBody' => 'طهي الأطعمة الحمضية كصلصة الطماطم في أواني الحديد الزهر (Cast Iron) يزيد محتوى الحديد في وجبتك بشكل طبيعي.',
			'blood.title' => 'سجلات الدم',
			'blood.addRecord' => 'إضافة فحص دم',
			'blood.editRecord' => 'تعديل الفحص',
			'blood.recordDetails' => 'تفاصيل الفحص',
			'blood.date' => 'تاريخ الفحص',
			'blood.hemoglobin' => 'الهيموجلوبين (Hb)',
			'blood.hemoglobinUnit' => 'g/dL',
			'blood.rbc' => 'كريات الدم الحمراء (RBC)',
			'blood.rbcUnit' => 'million/μL',
			'blood.mcv' => 'متوسط حجم الكرية (MCV)',
			'blood.mcvUnit' => 'fL',
			'blood.ferritin' => 'مخزون الحديد (Ferritin)',
			'blood.ferritinUnit' => 'ng/mL',
			'blood.b12' => 'فيتامين ب12 (B12)',
			'blood.b12Unit' => 'pg/mL',
			'blood.notes' => 'ملاحظات إضافية',
			'blood.notesHint' => 'مثال: تم الفحص أثناء الصيام...',
			'blood.scanWithOcr' => 'مسح ضوئي ذكي للتقرير',
			'blood.exportPdf' => 'تصدير تقرير PDF للطبيب',
			'blood.history' => 'سجل الفحوصات السابقة',
			'blood.noRecords' => 'لم تقم بإضافة أي فحص دم بعد',
			'blood.deleteConfirm' => 'هل أنت متأكد من حذف هذا السجل؟',
			'blood.ocrSubtitle' => 'التقط صورة لنتيجة التحليل وسنقوم بملء الأرقام تلقائياً',
			'blood.ocrSuccess' => 'تم استخراج البيانات بنجاح من التقرير!',
			'blood.ocrFailed' => 'تعذر قراءة التقرير، يرجى إدخال البيانات يدوياً',
			'blood.recordSavedSuccess' => 'تم حفظ الفحص بنجاح',
			'blood.exportPdfSuccess' => 'تم تصدير التقرير بنجاح',
			'blood.hemoglobinRequired' => 'قيمة الهيموجلوبين مطلوبة',
			'blood.invalidNumber' => 'يرجى إدخال رقم صحيح',
			'blood.hemoglobinHint' => 'مثال: 12.5',
			'blood.rbcHint' => 'مثال: 4.5',
			'blood.mcvHint' => 'مثال: 85.0',
			'blood.ferritinHint' => 'مثال: 45.0',
			'blood.b12Hint' => 'مثال: 320.0',
			'blood.takePhotoCamera' => 'التقاط صورة بالكاميرا',
			'blood.chooseFromGallery' => 'اختيار من المعرض',
			'blood.criticalAlert' => 'تنبيه طبي عاجل',
			'blood.criticalHbWarning' => 'مستوى الهيموجلوبين منخفض بشكل حاد (< 7.0 g/dL). يُرجى التوجه فوراً إلى أقرب مستشفى أو طبيب مختص.',
			'blood.mentzerIndex' => 'مؤشر مينتزر',
			'blood.mentzerIronHint' => 'يرجح نقص الحديد (>= 13)',
			'blood.mentzerThalHint' => 'يرجح سمة الثلاسيميا (< 13)',
			'blood.mentzerMacrocytic' => 'كبر حجم الكريات (> 100)',
			'blood.mentzerNormal' => 'حجم طبيعي (80 - 100)',
			'blood.criticalConfirmSave' => 'هل تريد بالتأكيد حفظ التحليل ومتابعة حالتك؟',
			'blood.reviewAction' => 'مراجعة',
			'blood.saveAndTrackAction' => 'حفظ ومتابعة',
			'blood.scanAction' => 'مسح',
			'blood.labTestValues' => 'القيم والنتائج المخبرية',
			'blood.labValuesSubtitle' => 'الهيموجلوبين مطلوب، وباقي القيم اختيارية حسب تقرير الفحص',
			'blood.safeZone' => 'المنطقة الآمنة (12.0 - 16.0)',
			'blood.normalRange' => 'المعدل الطبيعي',
			'blood.hct' => 'حجم الخلايا المكدسة (HCT)',
			'blood.hctUnit' => '%',
			'blood.hctHint' => 'مثال: 41.7',
			'blood.mch' => 'متوسط هيموجلوبين الكرية (MCH)',
			'blood.mchUnit' => 'pg',
			'blood.mchHint' => 'مثال: 30.5',
			'blood.mchc' => 'تركيز هيموجلوبين الكريات (MCHC)',
			'blood.mchcUnit' => 'g/dL',
			'blood.mchcHint' => 'مثال: 35.5',
			'blood.rdw' => 'تفاوت حجم الكريات الحمراء (RDW)',
			'blood.rdwUnit' => '%',
			'blood.rdwHint' => 'مثال: 11.7',
			'blood.platelets' => 'الصفائح الدموية (Platelets)',
			'blood.plateletsUnit' => 'x10³/μL',
			'blood.plateletsHint' => 'مثال: 214',
			'blood.wbc' => 'كرات الدم البيضاء (WBC)',
			'blood.wbcUnit' => 'x10³/μL',
			'blood.wbcHint' => 'مثال: 4.4',
			'blood.differentialSection' => 'العد التفريقي لخلايا الدم البيضاء (Differential)',
			'blood.neutrophils' => 'الخلايا المتعادلة (Neutrophils)',
			'blood.neutrophilsUnit' => '%',
			'blood.neutrophilsHint' => 'مثال: 58.1',
			'blood.lymphocytes' => 'الخلايا اللمفاوية (Lymphocytes)',
			'blood.lymphocytesUnit' => '%',
			'blood.lymphocytesHint' => 'مثال: 34.8',
			'blood.monocytes' => 'وحيدات النواة (Monocytes)',
			'blood.monocytesUnit' => '%',
			'blood.monocytesHint' => 'مثال: 4.0',
			'blood.eosinophils' => 'الخلايا الحامضية (Eosinophils)',
			'blood.eosinophilsUnit' => '%',
			'blood.eosinophilsHint' => 'مثال: 3.0',
			'blood.basophils' => 'الخلايا القاعدية (Basophils)',
			'blood.basophilsUnit' => '%',
			'blood.basophilsHint' => 'مثال: 0.1',
			'blood.plateletsAndWbcSection' => 'الصفائح وكريات الدم البيضاء',
			'blood.rbcPanelSection' => 'مؤشرات خلايا الدم الحمراء (RBC Panel)',
			'blood.ironAndB12Section' => 'مخزون الحديد والفيتامينات',
			'medicine.title' => 'أدويتي ومكملاتي',
			'medicine.addMedicine' => 'إضافة دواء جديد',
			'medicine.name' => 'اسم الدواء',
			'medicine.nameHint' => 'مثال: أقراص فيروجلوبين',
			'medicine.dose' => 'الجرعة',
			'medicine.doseHint' => 'مثال: قرص واحد بعد الغداء',
			'medicine.suggestedNames.feroglobin' => 'أقراص فيروجلوبين',
			'medicine.suggestedNames.ferrotron' => 'أقراص فيروترون',
			'medicine.suggestedNames.vitaminC' => 'فيتامين C',
			'medicine.suggestedNames.folicAcid' => 'حمض الفوليك',
			'medicine.suggestedDoses.oneDaily' => 'قرص واحد يومياً',
			'medicine.suggestedDoses.twoDaily' => 'قرصين يومياً',
			'medicine.suggestedDoses.afterMeals' => '٥ مل بعد الأكل',
			'medicine.time' => 'موعد الجرعة',
			'medicine.days' => 'أيام الأسبوع',
			'medicine.allDays' => 'كل الأيام',
			'medicine.taken' => 'تم أخذ الجرعة',
			'medicine.notTaken' => 'لم تؤخذ بعد',
			'medicine.notScheduledToday' => 'غير مجدول اليوم',
			'medicine.noDosesToday' => 'لا توجد جرعات مجدولة لليوم',
			'medicine.lastTakenToday' => ({required String time}) => 'آخر جرعة: اليوم ${time}',
			'medicine.lastTakenYesterday' => ({required String time}) => 'آخر جرعة: أمس ${time}',
			'medicine.lastTakenDate' => ({required String date, required String time}) => 'آخر جرعة: ${date} ${time}',
			'medicine.streak' => ({required int days}) => 'المواظبة: ${days} أيام',
			'medicine.deleteConfirm' => 'هل أنت متأكد من حذف هذا الدواء؟',
			'medicine.noMedicines' => 'لم تقم بإضافة أي أدوية بعد',
			'medicine.nameRequired' => 'اسم الدواء مطلوب',
			'medicine.doseRequired' => 'الجرعة مطلوبة',
			'medicine.addSuccess' => 'تمت إضافة الدواء بنجاح',
			'medicine.streakDays' => ({required int days}) => '${days} يوم',
			'medicine.reminderTitle' => ({required String name}) => 'تذكير بموعد الدواء: ${name}',
			'medicine.reminderBody' => ({required String dose}) => 'الجرعة: ${dose}',
			'medicine.snoozeTitle' => 'تذكير مؤجل',
			'medicine.snoozeBody' => 'حان موعد الدواء (بعد التأجيل)',
			'medicine.snoozeAction' => 'تأجيل (10 دقائق)',
			'medicine.dosesCompletedToday' => 'رائع! اكتملت جرعات اليوم 🎉',
			'medicine.todayDosesTracking' => 'متابعة جرعات اليوم',
			'medicine.dosesProgress' => ({required int taken, required int total}) => '${taken} من ${total} جرعات مكتملة',
			'medicine.ironAbsorptionTip' => 'تجنب الشاي والقهوة والحليب لمدة ساعتين قبل أو بعد تناول الحديد لضمان أفضل امتصاص.',
			'medicine.withVitaminC' => 'مع فيتامين C',
			'medicine.ironGuidanceTip' => 'تناول الحديد مع مصدر فيتامين C (مثل عصير البرتقال)، وتجنب الشاي، القهوة، أو الحليب لمدة ساعتين قبل وبعد الجرعة.',
			'medicine.am' => 'صباحاً',
			'medicine.pm' => 'مساءً',
			'medicine.medicineDetails' => 'بيانات الدواء',
			'medicine.scheduleAndReminder' => 'الجدول الزمني والتذكير',
			'medicine.daily' => 'يومياً (كل الأيام)',
			'medicine.customDays' => 'أيام محددة',
			'medicine.tapToSetTime' => 'انقر لتعديل التوقيت',
			'medicine.quickSuggestions' => 'اقتراحات شائعة',
			'medicine.dailyReminderNote' => 'سيتم إرسال التنبيه يومياً في الموعد المحدد',
			'medicine.specificDaysReminderNote' => 'سيتم إرسال التنبيه في الأيام المحددة فقط',
			'medicine.sat' => 'سبت',
			'medicine.sun' => 'أحد',
			'medicine.mon' => 'اثنين',
			'medicine.tue' => 'ثلاثاء',
			'medicine.wed' => 'أربعاء',
			'medicine.thu' => 'خميس',
			'medicine.fri' => 'جمعة',
			'challenges.title' => 'تحديات الالتزام',
			'challenges.subtitle' => 'حافظ على صحتك واكسب أوسمة الإنجاز',
			'challenges.completed' => 'مكتمل!',
			'challenges.inProgress' => 'قيد التقدم',
			'challenges.badgeEarned' => 'تم الحصول على الوسام 🎖️',
			'challenges.emptySubtitle' => 'حافظ على التزامك بالأدوية والفحوصات الدورية لفتح شارات التحدي الصحية',
			'challenges.goToHome' => 'الذهاب للرئيسية',
			'diet.title' => 'النظام الغذائي',
			'diet.tabFoods' => 'أطعمة غنية بالحديد',
			'diet.tabAiPlan' => 'خطة الذكاء الاصطناعي',
			'diet.ironContent' => 'محتوى الحديد',
			'diet.benefits' => 'الفوائد الصحية',
			'diet.generatePlan' => 'توليد خطة علاجية مخصصة',
			'diet.generatingPlan' => 'يقوم الذكاء الاصطناعي بدراسة تحاليلك وتجهيز الخطة...',
			'diet.planSubtitle' => 'خطة مخصصة مبنية على أحدث تحاليل الدم ومخزون الحديد لديك',
			'diet.refreshPlan' => 'تحديث الخطة الغذائية',
			'diet.aiEmptyPrompt' => 'اضغط على الزر لتوليد نصائح وخطة غذائية مخصصة من الذكاء الاصطناعي بناءً على آخر تحليل دم لك.',
			'diet.planGeneratedSuccess' => 'تم توليد الخطة الغذائية بنجاح',
			'diet.categoryAll' => 'الكل',
			'diet.categoryProtein' => 'بروتينات',
			'diet.categoryVegetables' => 'خضروات',
			'diet.categoryLegumes' => 'بقوليات',
			'diet.categoryNuts' => 'مكسرات وبذور',
			'diet.categoryFruits' => 'فواكه ومجففات',
			'diet.categoryGrains' => 'حبوب كاملة',
			'diet.categoryOther' => 'أخرى',
			'diet.emptyCategoryDesc' => 'لا توجد أطعمة في هذا التصنيف حالياً، يمكنك تصفح باقي التصنيفات',
			'diet.viewAllFoods' => 'عرض جميع الأطعمة',
			'diet.sharePlan' => 'مشاركة الخطة',
			'diet.copyPlan' => 'نسخ الخطة',
			'diet.planCopied' => 'تم نسخ الخطة الغذائية إلى الحافظة',
			'diet.yourAiPlanTitle' => 'خطتك الغذائية المقترحة',
			'diet.allergiesProtectedBanner' => 'تم استبعاد مسببات الحساسية الخاصة بك تلقائياً من خطة الوجبات',
			'profile.title' => 'الملف الشخصي',
			'profile.editProfile' => 'تعديل البيانات الشخصية',
			'profile.settings' => 'الإعدادات',
			'profile.appearance' => 'المظهر والعرض',
			'profile.themeMode' => 'السمة',
			'profile.darkMode' => 'الوضع الداكن',
			'profile.lightMode' => 'الوضع الفاتح',
			'profile.language' => 'اللغة',
			'profile.arabic' => 'العربية',
			'profile.english' => 'English',
			'profile.notifications' => 'إشعارات التذكير',
			'profile.aboutApp' => 'عن التطبيق',
			'profile.version' => ({required String version}) => 'الإصدار ${version}',
			'profile.terms' => 'الشروط والأحكام',
			'profile.privacy' => 'سياسة الخصوصية',
			'profile.defaultUser' => 'المستخدم',
			'profile.weight' => 'الوزن (كجم)',
			'profile.height' => 'الطول (سم)',
			'profile.weightHint' => 'مثال: 70',
			'profile.heightHint' => 'مثال: 175',
			'profile.age' => 'العمر',
			'profile.ageHint' => 'مثال: 25',
			'profile.gender' => 'الجنس',
			'profile.male' => 'ذكر',
			'profile.female' => 'أنثى',
			'profile.name' => 'الاسم الكامل',
			'profile.nameHint' => 'محمد أحمد',
			'profile.updateSuccess' => 'تم تحديث الملف الشخصي بنجاح',
			'profile.updateFailed' => 'فشل في تحديث الملف الشخصي',
			'profile.bmi' => 'مؤشر كتلة الجسم (BMI)',
			'profile.bmiValue' => ({required String value}) => '${value} كجم/م²',
			'profile.personalInfo' => 'البيانات الحيوية',
			'profile.healthMetrics' => 'المؤشرات البدنية',
			'profile.changePhoto' => 'تغيير الصورة الشخصية',
			'profile.changePhotoSubtitle' => 'اضغط لتعديل الصورة عبر الكاميرا أو المعرض',
			'profile.choosePhotoSource' => 'اختيار مصدر الصورة',
			'profile.foodAllergies' => 'الحساسيات والقيود الغذائية',
			'profile.foodAllergiesSubtitle' => 'حدد الأطعمة التي تسبب لك الحساسية لاستبعادها من توصيات الذكاء الاصطناعي',
			'profile.noAllergies' => 'لا توجد حساسيات مسجلة',
			'profile.addAllergiesPrompt' => 'اضغط لإضافة قيودك الغذائية لحماية خطتك مع الذكاء الاصطناعي',
			'profile.allergyFavism' => 'أنيميا الفول / البقوليات',
			'profile.allergyGluten' => 'القمح والجلوتين (السيلياك)',
			'profile.allergyDairy' => 'الحليب ومشتقاته (اللاكتوز)',
			'profile.allergyEggs' => 'البيض',
			'profile.allergyNuts' => 'المكسرات والفول السوداني',
			'profile.allergySeafood' => 'المأكولات البحرية والأسماك',
			'profile.allergySoy' => 'فول الصويا',
			'scan.title' => 'مركز الفحوصات',
			'scan.subtitle' => 'فحص ذكي متكامل لتشخيص الأنيميا ومتابعة الدم',
			'scan.anemiaScanTitle' => 'فحص الأنيميا الذكي',
			'scan.anemiaScanDesc' => 'تقييم الأعراض والمؤشرات السريرية بواسطة الذكاء الاصطناعي',
			'scan.bloodScanTitle' => 'مسح تقرير فحص الدم (OCR)',
			'scan.bloodScanDesc' => 'التقاط صورة للتحليل المخبري واستخراج قيم CBC تلقائياً',
			'scan.startScan' => 'بدء الفحص الآن',
			'scan.scanHistory' => 'سجل مراحل الفحوصات',
			'scan.scanHistorySubtitle' => 'متابعة فحص الأعراض الذكي وإعداد التقرير الطبي ومشاركته مع الطبيب',
			'scan.noHistory' => 'لا توجد فحوصات مسجلة في السجل بعد',
			'scan.stage1Title' => 'المرحلة الأولى: فحص الذكاء الاصطناعي',
			'scan.stage1Desc' => 'تحليل أولي للنتائج والأعراض بواسطة النموذج الطبي الذكي',
			'scan.stage2Title' => 'المرحلة الثانية: تقرير الطبيب والاستشارة',
			'scan.stage2Desc' => 'إعداد تقرير طبي شامل ومشاركته مباشرة مع الطبيب المعالج دون انتظار',
			'scan.stage3Title' => 'المرحلة الثالثة: الخطة العلاجية والمتابعة',
			'scan.stage3Desc' => 'تنفيذ الخطة العلاجية وتحديد المكملات والجرعات ومتابعة الالتزام',
			'scan.stageCompleted' => 'مكتمل',
			'scan.stageInProgress' => 'قيد المراجعة',
			'scan.stagePending' => 'قيد الانتظار',
			'scan.anemiaQuestionnaireTitle' => 'استبيان الأعراض السريرية',
			'scan.anemiaQuestionnaireSubtitle' => 'حدد الأعراض التي تعاني منها للحصول على تقييم ذكي فوري',
			'scan.fatigue' => 'شحوب في الوجه والجلد',
			'scan.dizziness' => 'دوخة متكررة أو دوار عند الوقوف',
			'scan.weakness' => 'إرهاق عام وضعف مستمر',
			'scan.shortBreath' => 'ضيق في التنفس مع المجهود البسيط',
			'scan.coldHands' => 'برودة الأطراف (اليدين والقدمين)',
			'scan.headache' => 'صداع مستمر أو صعوبة في التركيز',
			'scan.checkResultTitle' => 'نتيجة فحص الذكاء الاصطناعي',
			'scan.riskLow' => 'احتمالية منخفضة',
			'scan.riskModerate' => 'احتمالية متوسطة',
			'scan.riskHigh' => 'احتمالية مرتفعة',
			'scan.checkLow' => 'احتمالية منخفضة لوجود أنيميا (أعراض طفيفة)',
			'scan.checkModerate' => 'احتمالية متوسطة لوجود أنيميا، نوصي بإجراء تحليل دم (CBC)',
			'scan.checkHigh' => 'احتمالية مرتفعة للإصابة بالأنيميا، يرجى مراجعة الطبيب فوراً وعمل فحص مخزون الحديد',
			'scan.stageNotStarted' => 'لم يتم البدء',
			'scan.stageNeedsLab' => 'مطلوب فحص مخبري',
			'scan.stageActive' => 'معتمدة ونشطة',
			'scan.stageRecsReady' => 'توصيات متاحة',
			'scan.stageVerified' => 'موثّق مخبرياً',
			'scan.retakeScan' => 'إعادة فحص الأعراض',
			'scan.startSymptomsScan' => 'بدء فحص الأعراض الآن',
			'scan.startOpticalScan' => 'إجراء فحص الشحوب البصري',
			'scan.addBloodTest' => 'إضافة تحليل دم مخبري',
			'scan.addMedicine' => 'إضافة دواء / مكمل',
			'scan.viewMedicines' => 'عرض الخطة الدوائية',
			'scan.verificationProgress' => 'مسار تدقيق الفحوصات',
			'scan.stageProgress' => ({required int current, required int total}) => 'المرحلة ${current} من ${total}',
			'scan.noSymptomScanYet' => 'لم يتم تسجيل فحص الأعراض السريرية بعد',
			'scan.noSymptomScanDesc' => 'يتيح الفحص الذكي تقييم 6 مؤشرات سريرية رئيسية لتحديد احتمالية الإصابة',
			'scan.symptomsDetected' => ({required int count}) => 'الأعراض المرصودة: ${count} من 6 مؤشرات',
			'scan.lastScanDate' => ({required String date}) => 'تاريخ الفحص: ${date}',
			'scan.stage2PendingOn1' => 'يتطلب أولاً إكمال فحص الأعراض السريرية بالذكاء الاصطناعي',
			'scan.stage2NeedsBloodRecord' => 'يوصى بإرفاق تحليل دم (CBC) لتأكيد نسبة الهيموجلوبين ومطابقة القراءات بالتقرير',
			'scan.stage2ScanReportTip' => 'يمكنك مسح التقرير بالماسح الذكي (OCR) أو إدخال النتائج يدوياً',
			'scan.stage2VerifiedHb' => ({required String hb, required String status}) => 'آخر نسبة هيموجلوبين: ${hb} g/dL (${status})',
			'scan.stage2LabDate' => ({required String date}) => 'تاريخ التحليل المخبري: ${date}',
			'scan.stage2LabVerified' => 'تم التحقق الإكلينيكي ومطابقة القراءات المخبرية',
			'scan.stage2ReadyToShare' => 'التقرير الطبي جاهز للمشاركة مع الطبيب',
			'scan.stage2Shared' => 'تمت مشاركة التقرير مع الطبيب',
			'scan.stage2SharedOn' => ({required String date}) => 'تمت المشاركة بتاريخ: ${date}',
			'scan.shareWithDoctor' => 'مشاركة التقرير مع الطبيب',
			'scan.reportSharedSuccess' => 'تمت مشاركة التقرير الطبي مع الطبيب بنجاح',
			'scan.aiScanIncluded' => 'تقييم الأعراض بالذكاء الاصطناعي: تم تضمينه بالتقرير',
			'scan.cbcMetricsIncluded' => 'تحليل الدم المخبري CBC: تم تضمين القراءات بالتقرير',
			'scan.attachBloodRecordTip' => 'يوصى بإضافة أو مسح تحليل دم CBC لإرفاقه بالتقرير الطبي',
			'scan.updateBloodTest' => 'تحديث تحليل الدم CBC',
			'scan.viewDoctorReport' => 'معاينة التقرير الطبي',
			'scan.shareDoctorMessage' => 'مرحباً دكتور، أشاركك تقرير فحص ومتابعة الأنيميا الخاص بي الصادر من تطبيق رعاية الأنيميا.',
			'scan.stage3Pending' => 'يتم اعتماد الخطة بعد اكتمال الفحوصات والتدقيق المخبري',
			'scan.stage3RecsDesc' => 'بناءً على نتائجك، يُوصى ببدء مكملات الحديد وخطة تغذية داعمة',
			'scan.stage3AddMedTip' => 'يمكنك إضافة الدواء الموصوف لتفعيل التذكيرات اليومية',
			'scan.stage3ActiveMeds' => ({required int count}) => 'الخطة العلاجية: ${count} أدوية ومكملات مجدولة',
			'scan.stage3RemindersActive' => 'التنبيهات اليومية: مفعلة لمتابعة الالتزام الدوائي',
			'scan.stage3DietTip' => 'نصيحة طبية: تناول مكمل الحديد مع مصدر فيتامين C لزيادة الامتصاص',
			'scan.allStagesCompleted' => 'مكتمل 3/3',
			'scan.aiDiagnosticHeader' => 'تشخيص النموذج الذكي (Edge AI):',
			'scan.accuracyPercent' => ({required int percent}) => 'دقة ${percent}%',
			'scan.observedFactors' => ({required String factors}) => 'العوامل المرصودة: ${factors}',
			'scan.eyeScanTitle' => 'فحص العين',
			'scan.eyeScanDesc' => 'تحليل ذكي لشحوب الأوعية الدموية في باطن جفن العين',
			'scan.fingerScanTitle' => 'فحص الأظافر',
			'scan.fingerScanDesc' => 'فحص بصري ذكي لشحوب الشعيرات الدموية تحت صفيحة الظفر',
			'scan.faceScanTitle' => 'فحص الوجه',
			'scan.faceScanDesc' => 'فحص بصري ذكي لشحوب ونضارة بشرة الوجه والشفتين',
			'scan.symptomsScanTitle' => 'فحص الأعراض السريرية',
			'scan.symptomsScanDesc' => 'تقييم متعدد العوامل استناداً إلى الأعراض الشخصية',
			'scan.eyeGuideTitle' => 'دليل محاذاة العين',
			'scan.eyeGuideDesc' => 'اسحب جفنك السفلي برفق للأسفل لإظهار باطن الجفن الوردي داخل الإطار البيضاوي.',
			'scan.fingerGuideTitle' => 'دليل محاذاة الظفر',
			'scan.fingerGuideDesc' => 'ضع ظفر الإبهام أو السبابة مستوياً داخل الإطار المربع في إضاءة جيدة ومتساوية.',
			'scan.faceGuideTitle' => 'دليل محاذاة الوجه',
			'scan.faceGuideDesc' => 'وجّه وجهك داخل الإطار البيضاوي في إضاءة متوازنة مع وضوح ملامح الوجنتين والشفاه.',
			'scan.retake' => 'إعادة الالتقاط',
			'scan.analyze' => 'تحليل الشحوب بالذكاء الاصطناعي',
			'scan.analyzingImage' => 'جاري فحص التروية الدموية والشحوب بالذكاء الاصطناعي...',
			'scan.opticalResultTitle' => 'نتيجة الفحص البصري للشحوب',
			'scan.pallorDetected' => 'تم رصد شحوب ملحوظ (يرجح احتمالية الأنيميا)',
			'scan.normalVascularity' => 'تروية دموية طبيعية وصحية',
			'scan.erythemaScore' => 'مؤشر احمرار الأنسجة',
			'scan.opticalDisclaimer' => 'هذا الفحص البصري هو فحص استرشادي غير جراحي ولا يغني عن إجراء تحليل صورة الدم الكاملة (CBC) في المختبر.',
			'scan.consultDoctorRecommendation' => 'يُوصى بإجراء تحليل دم مخبري لتأكيد نسبة الهيموجلوبين ومخزون الحديد.',
			'scan.opticalScanSavedSuccess' => 'تم حفظ نتيجة الفحص البصري بنجاح',
			'scan.eyeConjunctiva' => 'العين',
			'scan.fingernailBed' => 'الأظافر',
			'scan.facePallor' => 'الوجه',
			'scan.scanAccuracyTips' => 'إرشادات دقة الفحص',
			'scan.scanAccuracySubtitle' => 'للحصول على أدق نتيجة سريرية ممكنة',
			'scan.alignmentTipTitle' => 'المحاذاة الدقيقة',
			'scan.lightingTipTitle' => 'إضاءة طبيعية متوازنة',
			'scan.steadyTipTitle' => 'ثبات ووضوح الكاميرا',
			'scan.readyForAnalysis' => 'الصورة جاهزة للتحليل',
			'scan.lightingTip' => 'تأكد من وجود إضاءة طبيعية واضحة ومتوازنة وتجنب الفلاش المباشر القوي.',
			'scan.steadyTip' => 'ثبّت الكاميرا للتأكد من وضوح تفاصيل التروية الدموية والشعيرات.',
			'scan.rednessRatio' => 'نسبة الاحمرار',
			'scan.estimatedHb' => 'الهيموجلوبين التقديري',
			'scan.aiConfidence' => 'دقة الخوارزمية',
			'scan.visionInsight' => 'رؤية الذكاء الاصطناعي السريرية',
			'scan.confirmWithCbc' => 'تأكيد النتيجة بتحليل دم (CBC)',
			'scan.pallorNormal' => 'تروية دموية طبيعية (احمرار صحي)',
			'scan.pallorMild' => 'شحوب خفيف (احتمالية أنيميا طفيفة)',
			'scan.pallorModerate' => 'شحوب متوسط (اشتباه أنيميا)',
			'scan.pallorSevere' => 'شحوب شديد (يرجح وجود أنيميا واضحة)',
			'scan.tabProtocolJourney' => 'مسار البروتوكول الطبي',
			'scan.tabActivityHistory' => 'سجل الفحوصات والتحاليل',
			'scan.historyLogEmpty' => 'لم يتم تسجيل تحاليل دم أو فحوصات سابقة بعد',
			'scan.historyLogEmptyDesc' => 'ستظهر هنا جميع تحاليل الدم وفحوصات الشحوب المسجلة مرتبة زمنياً.',
			'scan.recordTypeBlood' => 'تحليل دم مخبري (CBC)',
			'scan.recordTypeSymptom' => 'تقييم الأعراض السريرية',
			'scan.recordTypeOptical' => 'فحص الشحوب البصري',
			'scan.opticalScanSummary' => ({required Object target, required Object grade}) => 'فحص الشحوب البصري: ${target} (${grade})',
			'scan.opticalScanDetails' => ({required Object target, required Object grade}) => 'الموضع: ${target} • النتيجة: ${grade}',
			'scan.latestTest' => 'أحدث فحص',
			'scan.allStagesVerified' => 'اكتملت جميع المراحل 🌟',
			'scan.totalTestsLogged' => ({required int count}) => '${count} فحوصات مسجلة',
			'scan.protocolProgress' => ({required int percent}) => 'اكتملت بنسبة ${percent}%',
			'scan.symptomsTagTitle' => 'الأعراض المرصودة',
			'scan.opticalScanTagTitle' => 'نتيجة فحص الشحوب',
			'scan.activePrescriptionsTitle' => 'الأدوية الموصوفة المجدولة',
			'scan.verifiedBadge' => 'تم التحقق',
			'scan.pendingBadge' => 'قيد الانتظار',
			'scan.inProgressBadge' => 'قيد المتابعة',
			'scan.onDeviceTflite' => 'نموذج عصبي حقيقي يعمل على الجهاز (TensorFlow Lite)',
			'scan.neuralDistribution' => 'توزيع احتمالات الشبكة العصبية:',
			'scan.askGemini' => 'استشارة الذكاء الاصطناعي (Gemini)',
			_ => null,
		} ?? switch (path) {
			'scan.consultingGemini' => 'جاري استشارة الذكاء الاصطناعي...',
			'scan.requestGemini' => 'طلب استشارة مفصلة من Gemini AI',
			'scan.geminiKeyNotice' => 'خدمة Gemini AI تتطلب ضبط مفتاح GEMINI_API_KEY أو التحقق من الاتصال بالإنترنت.',
			'scan.stage1Prefix' => 'المرحلة الأولى: ',
			'scan.stage2Prefix' => 'المرحلة الثانية: ',
			'scan.stage3Prefix' => 'المرحلة الثالثة: ',
			_ => null,
		};
	}
}
