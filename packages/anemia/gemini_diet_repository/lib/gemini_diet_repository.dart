import 'package:anemia_core/anemia_core.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

final class GeminiDietRepository implements DietRepository {
  final String? _apiKey;
  final AnemiaLogger _logger = const AnemiaLogger('GeminiDietRepository');

  GeminiDietRepository({String? apiKey}) : _apiKey = apiKey;

  @override
  Future<void> initialize() async {}

  @override
  Future<List<DietItemEntity>> getIronRichFoods() async {
    return const [
      // 1. Proteins & Animal Sources (لحوم ومصادر حيوانية)
      DietItemEntity(
        id: 'food_1',
        name: 'الكبدة البقرية',
        ironContent: '6.5 mg / 100g',
        icon: '🥘',
        category: 'لحوم ومصادر حيوانية',
        benefits: 'أعلى مصدر للحديد الهيمي سهل وسريع الامتصاص في الجسم',
      ),
      DietItemEntity(
        id: 'food_2',
        name: 'اللحوم الحمراء الهبر',
        ironContent: '2.6 mg / 100g',
        icon: '🥩',
        category: 'لحوم ومصادر حيوانية',
        benefits: 'مصدر رئيسي للحديد الهيمي والبروتين والزنك وفيتامين B12',
      ),
      DietItemEntity(
        id: 'food_3',
        name: 'كبدة الدجاج',
        ironContent: '9.0 mg / 100g',
        icon: '🍗',
        category: 'لحوم ومصادر حيوانية',
        benefits: 'تركيز فائق من الحديد وفيتامينات B المركبة وحمض الفوليك',
      ),
      DietItemEntity(
        id: 'food_4',
        name: 'صدور الديك الرومي والدجاج',
        ironContent: '1.4 mg / 100g',
        icon: '🍖',
        category: 'لحوم ومصادر حيوانية',
        benefits: 'بروتين خفيف وسهل الهضم يدعم بناء الهيموجلوبين وخلايا الدم',
      ),
      DietItemEntity(
        id: 'food_5',
        name: 'سمك السردين المعلب',
        ironContent: '2.9 mg / 100g',
        icon: '🐟',
        category: 'لحوم ومصادر حيوانية',
        benefits: 'غني بالحديد الهيمي والكالسيوم وأحماض أوميغا-3 المفيدة للقلب',
      ),
      DietItemEntity(
        id: 'food_6',
        name: 'سمك التونة الطبيعي',
        ironContent: '1.6 mg / 100g',
        icon: '🍣',
        category: 'لحوم ومصادر حيوانية',
        benefits: 'مصدر ممتاز للبروتين والحديد وفيتامين B12 والسلينيوم',
      ),
      DietItemEntity(
        id: 'food_7',
        name: 'صفار البيض البلدي',
        ironContent: '2.7 mg / 100g',
        icon: '🍳',
        category: 'لحوم ومصادر حيوانية',
        benefits: 'يحتوي على الحديد واللوتين والزنك والكولين المغذي للأعصاب',
      ),
      DietItemEntity(
        id: 'food_8',
        name: 'المحار والمأكولات البحرية',
        ironContent: '6.8 mg / 100g',
        icon: '🦪',
        category: 'لحوم ومصادر حيوانية',
        benefits: 'منجم للحديد الهيمي عالي الامتصاص والزنك وفيتامين B12',
      ),

      // 2. Leafy Vegetables (خضروات ورقية)
      DietItemEntity(
        id: 'food_9',
        name: 'السبانخ الطازجة',
        ironContent: '2.7 mg / 100g',
        icon: '🥬',
        category: 'خضروات ورقية',
        benefits: 'غنية بالحديد وفيتامينات A و C ومضادات الأكسدة الطبيعية',
      ),
      DietItemEntity(
        id: 'food_10',
        name: 'البروكلي الأخضر',
        ironContent: '1.0 mg / 100g',
        icon: '🥦',
        category: 'خضروات ورقية',
        benefits: 'يحتوي على فيتامين C بنسب عالية يعزز امتصاص الحديد تلقائياً',
      ),
      DietItemEntity(
        id: 'food_11',
        name: 'البنجر (الشمندر) المسلوق',
        ironContent: '1.8 mg / 100g',
        icon: '🥗',
        category: 'خضروات ورقية',
        benefits: 'غني بحمض الفوليك والحديد والنترات الداعمة لتدفق الدم ونشاطه',
      ),
      DietItemEntity(
        id: 'food_12',
        name: 'الملوخية الخضراء',
        ironContent: '3.2 mg / 100g',
        icon: '🍲',
        category: 'خضروات ورقية',
        benefits: 'وجبة تقليدية غنية جداً بالحديد والألياف والمغنيسيوم المهدئ',
      ),
      DietItemEntity(
        id: 'food_13',
        name: 'الجرجير وأوراق السلق',
        ironContent: '2.2 mg / 100g',
        icon: '🌿',
        category: 'خضروات ورقية',
        benefits: 'خضار ورقية داكنة غنية بالكلوروفيل والحديد وحمض الفوليك',
      ),
      DietItemEntity(
        id: 'food_14',
        name: 'الخرشوف المطهو',
        ironContent: '1.5 mg / 100g',
        icon: '🫑',
        category: 'خضروات ورقية',
        benefits: 'غني بمضادات الأكسدة والحديد النباتي ويدعم تنقية الكبد',
      ),

      // 3. Legumes (بقوليات)
      DietItemEntity(
        id: 'food_15',
        name: 'العدس المسلوق',
        ironContent: '3.3 mg / 100g',
        icon: '🍲',
        category: 'بقوليات',
        benefits:
            'غني بالحديد النباتي والألياف وحمض الفوليك الضروري لتكوين الدم',
      ),
      DietItemEntity(
        id: 'food_16',
        name: 'الحمص المطهو',
        ironContent: '2.9 mg / 100g',
        icon: '🧆',
        category: 'بقوليات',
        benefits: 'يمد الجسم بالحديد والبروتين، ويفضل تناوله مع قطرات الليمون',
      ),
      DietItemEntity(
        id: 'food_17',
        name: 'الفاصوليا البيضاء',
        ironContent: '3.7 mg / 100g',
        icon: '🫘',
        category: 'بقوليات',
        benefits: 'من أعلى البقوليات تركيزاً بالحديد النباتي والألياف الذائبة',
      ),
      DietItemEntity(
        id: 'food_18',
        name: 'الفاصوليا الحمراء (Kidney)',
        ironContent: '2.9 mg / 100g',
        icon: '🫘',
        category: 'بقوليات',
        benefits: 'تدعم صحة القلب ومخزون الحديد ونشاط الدورة الدموية',
      ),
      DietItemEntity(
        id: 'food_19',
        name: 'الفول المدمس البلدي',
        ironContent: '2.1 mg / 100g',
        icon: '🥣',
        category: 'بقوليات',
        benefits: 'وجبة فطور متكاملة تمد الجسم بالطاقة والحديد والبروتين',
      ),
      DietItemEntity(
        id: 'food_20',
        name: 'فول الصويا والإدامامي',
        ironContent: '3.5 mg / 100g',
        icon: '🌱',
        category: 'بقوليات',
        benefits: 'بروتين نباتي كامل مع نسبة ممتازة من الحديد والنحاس',
      ),
      DietItemEntity(
        id: 'food_21',
        name: 'اللوبيا ذات العين السوداء',
        ironContent: '2.5 mg / 100g',
        icon: '🫘',
        category: 'بقوليات',
        benefits: 'غنية بالزنك والحديد والفولات وتناسب الحميات المتوازنة',
      ),

      // 4. Nuts & Seeds (مكسرات وبذور)
      DietItemEntity(
        id: 'food_22',
        name: 'بذور اليقطين (اللب الأبيض)',
        ironContent: '8.8 mg / 100g',
        icon: '🎃',
        category: 'مكسرات وبذور',
        benefits: 'وجبة خفيفة مركزة بالحديد والمغنيسيوم والزنك الداعم للمناعة',
      ),
      DietItemEntity(
        id: 'food_23',
        name: 'السمسم والطحينة الخام',
        ironContent: '14.6 mg / 100g',
        icon: '🥯',
        category: 'مكسرات وبذور',
        benefits:
            'أعلى البذور تركيزاً بالحديد والكالسيوم والدهون الصحية المفيدة',
      ),
      DietItemEntity(
        id: 'food_24',
        name: 'بذور الشيا العضوية',
        ironContent: '7.7 mg / 100g',
        icon: '🌾',
        category: 'مكسرات وبذور',
        benefits: 'كنز من الحديد وأحماض أوميغا-3 ومضادات الأكسدة والألياف',
      ),
      DietItemEntity(
        id: 'food_25',
        name: 'الكاجو المحمص',
        ironContent: '6.7 mg / 100g',
        icon: '🥜',
        category: 'مكسرات وبذور',
        benefits:
            'مصدر لذيذ للحديد والنحاس الضروري لتثبيت الحديد في الهيموجلوبين',
      ),
      DietItemEntity(
        id: 'food_26',
        name: 'اللوز المقشر',
        ironContent: '3.7 mg / 100g',
        icon: '🌰',
        category: 'مكسرات وبذور',
        benefits: 'غني بفيتامين E والحديد والمغنيسيوم ومضادات الأكسدة',
      ),
      DietItemEntity(
        id: 'food_27',
        name: 'بذور الكتان المطحونة',
        ironContent: '5.7 mg / 100g',
        icon: '🌾',
        category: 'مكسرات وبذور',
        benefits: 'تدعم صحة الأوعية الدموية وتوفر الحديد وألياف الهضم المفيدة',
      ),

      // 5. Fruits & Dried Fruits (فواكه ومجففات)
      DietItemEntity(
        id: 'food_28',
        name: 'التمر المجفف الطبيعي',
        ironContent: '1.2 mg / 100g',
        icon: '🌴',
        category: 'فواكه ومجففات',
        benefits: 'طاقة حيوية سريعة ومصدر رائع للحديد والبوتاسيوم والألياف',
      ),
      DietItemEntity(
        id: 'food_29',
        name: 'التين المجفف والزبيب الأسود',
        ironContent: '2.0 mg / 100g',
        icon: '🫐',
        category: 'فواكه ومجففات',
        benefits:
            'تركيز فائق للحديد والكالسيوم لتعزيز تصنيع كريات الدم الحمراء',
      ),
      DietItemEntity(
        id: 'food_30',
        name: 'المشمش المجفف',
        ironContent: '2.7 mg / 100g',
        icon: '🍑',
        category: 'فواكه ومجففات',
        benefits: 'غني بالحديد وفيتامين A لدعم المناعة ومحاربة الشحوب والإرهاق',
      ),
      DietItemEntity(
        id: 'food_31',
        name: 'الرمان وعصيره الطبيعي',
        ironContent: '0.6 mg / 100g',
        icon: '🍷',
        category: 'فواكه ومجففات',
        benefits:
            'مضادات أكسدة قوية مع فيتامين C يعزز امتصاص الحديد في الأمعاء',
      ),

      // 6. Whole Grains (حبوب كاملة)
      DietItemEntity(
        id: 'food_32',
        name: 'الشوفان الكامل',
        ironContent: '4.7 mg / 100g',
        icon: '🥣',
        category: 'حبوب كاملة',
        benefits: 'غني ببيتا جلوكان والحديد النباتي وفيتامينات B المركبة',
      ),
      DietItemEntity(
        id: 'food_33',
        name: 'حبوب الإفطار المدعمة بالحديد',
        ironContent: '18.0 mg / 100g',
        icon: '🥣',
        category: 'حبوب كاملة',
        benefits: 'مدعمة بنسبة 100% من الاحتياج اليومي للحديد وحمض الفوليك',
      ),
      DietItemEntity(
        id: 'food_34',
        name: 'الكينوا المطهوة',
        ironContent: '1.5 mg / 100g',
        icon: '🍚',
        category: 'حبوب كاملة',
        benefits:
            'حبوب خالية من الغلوتين تمد الجسم بجميع الأحماض الأمينية والحديد',
      ),

      // 7. Other & Fortified (أخرى وأغذية مدعمة)
      DietItemEntity(
        id: 'food_35',
        name: 'الشوكولاتة الداكنة (70%+)',
        ironContent: '11.9 mg / 100g',
        icon: '🍫',
        category: 'أخرى',
        benefits:
            'غنية جداً بالحديد ومضادات الأكسدة والفلافونويد لصحة القلب والأوعية',
      ),
      DietItemEntity(
        id: 'food_36',
        name: 'العسل الأسود (دبس قصب السكر)',
        ironContent: '4.7 mg / 100g',
        icon: '🍯',
        category: 'أخرى',
        benefits:
            'علاج تقليدي مثبت لرفع مخزون الحديد مدعوماً بالبوتاسيوم والمغنيسيوم',
      ),
      DietItemEntity(
        id: 'food_37',
        name: 'دبس التمر الطبيعي',
        ironContent: '3.0 mg / 100g',
        icon: '🍯',
        category: 'أخرى',
        benefits:
            'محلّي غذائي طبيعي مركز بالحديد والمعادن لرفع النشاط والحيوية',
      ),
    ];
  }

  @override
  Future<String> generateAiDietPlan({
    required List<BloodRecordEntity> records,
    UserEntity? user,
  }) async {
    if (records.isEmpty) {
      return 'يرجى تسجيل تحليل دم أولاً لتتمكن خوارزمية الذكاء الاصطناعي من تحليل النتائج وتقديم خطة غذائية مناسبة لحالتك بدقة.';
    }

    final latest = records.first;
    if (_apiKey == null || _apiKey.isEmpty) {
      return _generateOnDeviceDietPlan(latest, user);
    }

    final candidateModels = const [
      'gemini-2.5-flash',
      'gemini-2.5-flash-lite',
      'gemini-2.0-flash',
      'gemini-2.0-flash-lite',
      'gemini-1.5-flash',
      'gemini-1.5-flash-8b',
      'gemini-2.5-pro',
      'gemini-1.5-pro',
    ];

    final systemPrompt = _buildSystemPrompt(user);
    final prompt = _buildUserPrompt(latest, user);
    final content = [Content.text(prompt)];

    for (final candidate in candidateModels) {
      try {
        final model = GenerativeModel(
          model: candidate,
          apiKey: _apiKey,
          systemInstruction: Content.system(systemPrompt),
        );
        final response = await model.generateContent(content);
        final text = response.text;
        if (text != null && text.trim().isNotEmpty) {
          _logger.info('Successfully generated diet plan with model: $candidate');
          return text;
        }
      } catch (e, s) {
        _logger.warning(
          'Gemini model "$candidate" failed or reached rate limit ($e). Attempting next backup model...',
          e,
          s,
        );
      }
    }

    _logger.info(
      'All Gemini models exhausted or rate-limited. Falling back to on-device simulated diet plan.',
    );
    return _generateOnDeviceDietPlan(latest, user);
  }

  String _buildSystemPrompt(UserEntity? user) {
    final genderStr = user?.gender?.trim();
    final isMale = genderStr == 'ذكر' || genderStr?.toLowerCase() == 'male';
    final isFemale =
        genderStr == 'أنثى' || genderStr?.toLowerCase() == 'female';

    final genderDisplay = isMale
        ? 'ذكر (Male)'
        : isFemale
        ? 'أنثى (Female)'
        : (genderStr != null && genderStr.isNotEmpty ? genderStr : 'غير محدد');

    final ageText = user?.age != null ? '${user!.age} سنة' : 'غير محدد';
    final weightText = user?.weight != null
        ? '${user!.weight} كجم'
        : 'غير محدد';
    final heightText = user?.height != null ? '${user!.height} سم' : 'غير محدد';

    String bmiText = 'غير محدد';
    if (user?.weight != null &&
        user?.height != null &&
        user!.height! > 0 &&
        user.weight! > 0) {
      final h = user.height! / 100.0;
      final bmi = user.weight! / (h * h);
      final cat = bmi < 18.5
          ? 'نقص في الوزن'
          : bmi < 25.0
          ? 'وزن طبيعي'
          : bmi < 30.0
          ? 'وزن زائد'
          : 'سمنة';
      bmiText = '${bmi.toStringAsFixed(1)} ($cat)';
    }

    final genderSpecificRules = isFemale
        ? '''
- المريضة أنثى: يجب مخاطبتها لغوياً بصيغة التأنيث دائماً (عزيزتي، يمكنكِ، تناولي، احرصي).
- المعايير السريرية للإناث البالغات: المعدل الطبيعي للهيموجلوبين (Hb) هو 12.0 إلى 15.5 g/dL (أي قراءة تحت 12.0 تُعد أنيميا).
- الاحتياج اليومي للحديد لدى الإناث في سن الإنجاب يرتفع إلى قرابة 18 ملغ/يوم لتعويض الفاقد الدوري للدم في الدورة الشهرية.
- ركّزي على الأغذية الغنية بالحديد سهل الامتصاص وفيتامين C وحمض الفوليك (Folate) لتعويض الفاقد بشكل مستمر.'''
        : isMale
        ? '''
- المريض ذكر: يجب مخاطبته لغوياً بصيغة التذكير دائماً (عزيزي، يمكنك، تناول، احرص).
- المعايير السريرية للذكور البالغين: المعدل الطبيعي للهيموجلوبين (Hb) هو 13.0 إلى 17.5 g/dL (أي قراءة تحت 13.0 تُعد أنيميا).
- الاحتياج اليومي للحديد لدى الذكور البالغين هو قرابة 8 ملغ/يوم فقط. حدوث أنيميا نقص الحديد لدى الرجال يتطلب انتباهاً سريرياً لمصادر الفقد أو مشاكل الامتصاص الهضمي.'''
        : '''
- خاطب المريض بنبرة مشجعة ومحترمة، واعتمد المعايير السريرية الملائمة للجنس المحدد عند تحليلك للمؤشرات.''';

    final allergies = user?.foodAllergies ?? const [];
    final allergiesNames = allergies
        .map((k) => FoodAllergy.fromKey(k)?.displayNameAr ?? k)
        .toList();
    final allergiesText = allergiesNames.isNotEmpty
        ? allergiesNames.join('، ')
        : 'لا توجد قيود أو حساسيات مسجلة';

    final allergyRules = allergies.isNotEmpty
        ? '''
- المريض يعاني من الحساسيات والقيود الغذائية التالية: $allergiesText.
- 🚨 قاعدة أمان سريرية صارمة: استبعد تماماً وبشكل قاطع أي وجبات أو مكونات أو وصفات تحتوي على هذه العناصر أو مشتقاتها.
${allergies.contains('favism') ? '- ⚠️ تنبيه حرج لأنيميا الفول (G6PD): يُحظر تماماً الفول والبقوليات لتجنب تكسر خلايا الدم وانحلال الهيموجلوبين الحاد!' : ''}
${allergies.contains('gluten') ? '- ⚠️ تنبيه حساسية القمح (السيلياك): استبعد الجلوتين والقمح والشعير تماماً، واقترح حبوباً بديلة خالية من الجلوتين (مثل الكينوا، الحنطة السوداء، الأرز).' : ''}
${allergies.contains('dairy') ? '- ⚠️ تنبيه حساسية الألبان: استبعد الحليب ومشتقاته، واقترح بدائل نباتية غنية بالكالسيوم والمعادن.' : ''}
${allergies.contains('eggs') ? '- ⚠️ تنبيه حساسية البيض: استبعد البيض ومشتقاته بالكامل، وعوّض البروتين ومصادر B12 باللحوم والدواجن.' : ''}
${allergies.contains('nuts') ? '- ⚠️ تنبيه حساسية المكسرات: استبعد المكسرات والفول السوداني واستبدلها بالبذور الآمنة.' : ''}
${allergies.contains('seafood') ? '- ⚠️ تنبيه حساسية المأكولات البحرية: استبعد الأسماك وثمار البحر وعوّض الحديد الحيواني باللحوم الحمراء والدواجن.' : ''}
${allergies.contains('soy') ? '- ⚠️ تنبيه حساسية الصويا: استبعد فول الصويا والتوفو ومشتقاته.' : ''}
- قدّم بدائل غذائية غنية بالحديد سهلة الامتصاص لتعويض العناصر المستبعدة.'''
        : '- المريض ليس لديه أي حساسية طعام مسجلة.';

    return '''
أنت استشاري خبير في أمراض الدم والتغذية العلاجية السريرية المتخصصة في إدارة وعلاج فقر الدم (الأنيميا).
مهمتك: توليد خطة غذائية علاجية مخصصة، عملية، ومبنية على أحدث الأدلة العلمية باللغة العربية بناءً على الملف البيولوجي للمريض ومؤشرات تحاليل الدم المخبرية (CBC، مخزون الحديد Ferritin، وفيتامين B12).

=== ملف المريض الحيوي والمطابق للنظام ===
- الجنس: $genderDisplay
- العمر: $ageText
- الوزن: $weightText
- الطول: $heightText
- مؤشر كتلة الجسم (BMI): $bmiText
- القيود والحساسيات الغذائية: $allergiesText
${user?.name != null && user!.name!.isNotEmpty ? '- الاسم: ${user.name}' : ''}

=== القواعد والتوجيهات السريرية الإلزامية ===
1. مراعاة الفروق البيولوجية للجنس:
$genderSpecificRules

2. السلامة السريرية والقيود الغذائية:
$allergyRules

3. مواءمة الخطة مع القياسات الجسدية والعمر:
   - مراعاة الوزن ومؤشر كتلة الجسم في تحديد حجم الحصص والبروتين المطلوب.
   - تحديد الاحتياج المائي اليومي المناسب لوزنه (حوالي 30-35 مل لكل كيلوجرام).

4. تقييم مؤشرات الدم وتصنيف الحالة:
   - أنيميا نقص الحديد (صغر حجم الكريات MCV < 80 أو هبوط Ferritin < 30): أولوية قصوى للحديد الهيمي الحيواني (كبدة، لحوم حمراء، دواجن) متبوعاً بالحديد النباتي المعزز بفيتامين C مع مراعاة الحساسيات.
   - أنيميا تضخم الكريات (كبر حجم MCV > 100 أو انخفاض B12 < 200): التركيز على مصادر B12 وحمض الفوليك (مع استبعاد أي مسبب حساسية).
   - اشتباه سمة الثلاسيميا (صغر الكريات MCV < 80 مع مؤشر مينتزر MCV/RBC < 13): التحذير الواضح من تناول جرعات حديد عشوائية دون فحص الفيريتين لتجنب تراكم الحديد.

5. محاذير تثبيط الامتصاص:
   - التأكيد الصارم على تجنب الشاي والقهوة والمشروبات الغازية والألبان الغنية بالكالسيوم أثناء الوجبات الغنية بالحديد ولمدة ساعتين قبلها وبعدها.

6. هيكلية التقرير وأسلوب العرض:
   - استخدم تنسيق Markdown أنيق وواضح (عناوين # و ##، نقاط -، وخط عريض **).
   - قسّم الرد إلى:
     * تقييم سريري مطمئن للحالة يراعي جنس وعمر المريض وأي حساسيات تم استبعادها.
     * الأغذية ذات الأولوية والبدائل الآمنة المناسبة لحالته.
     * خطة وجبات يومية مقترحة (إفطار، غداء، عشاء، وجبات خفيفة) خالية تماماً من مسببات الحساسية المحددة.
     * نصائح الامتصاص وتجنب المثبطات.
     * نصيحة يومية لرفع النشاط ومحاربة الإرهاق.
   - اختم بتنويه طبي موجز: هذه الإرشادات دعم غذائي وليست بديلاً عن الاستشارة الطبية المباشرة أو الأدوية الموصوفة.
''';
  }

  String _buildUserPrompt(BloodRecordEntity latest, UserEntity? user) {
    final genderStr = user?.gender?.trim();
    final isFemale =
        genderStr == 'أنثى' || genderStr?.toLowerCase() == 'female';

    final agePart = user?.age != null ? '- العمر: ${user!.age} سنة\n' : '';
    final weightPart = user?.weight != null
        ? '- الوزن: ${user!.weight} كجم\n'
        : '';
    final heightPart = user?.height != null
        ? '- الطول: ${user!.height} سم\n'
        : '';
    final hctPart = latest.hct > 0
        ? '- حجم الخلايا المكدسة (HCT): ${latest.hct}%\n'
        : '';
    final mchPart = latest.mch > 0
        ? '- متوسط هيموجلوبين الكرية (MCH): ${latest.mch} pg\n'
        : '';
    final mchcPart = latest.mchc > 0
        ? '- تركيز هيموجلوبين الكريات (MCHC): ${latest.mchc} g/dL\n'
        : '';
    final rdwPart = latest.rdw > 0
        ? '- تفاوت حجم الكريات الحمراء (RDW): ${latest.rdw}%\n'
        : '';

    final allergies = user?.foodAllergies ?? const [];
    final allergiesNames = allergies
        .map((k) => FoodAllergy.fromKey(k)?.displayNameAr ?? k)
        .toList();
    final allergiesText = allergiesNames.isNotEmpty
        ? allergiesNames.join('، ')
        : 'لا توجد';

    return '''
أنا ${isFemale ? 'مريضة' : 'مريض'} أنيميا، وهذه بياناتي الحيوية ونتائج تحليل الدم الأخيرة:

الملف الشخصي:
- الجنس: ${user?.gender ?? 'غير محدد'}
$agePart$weightPart$heightPart- الحساسية الغذائية والقيود: $allergiesText

نتائج تحليل الدم:
- الهيموجلوبين (Hb): ${latest.hemoglobin} g/dL
- كريات الدم الحمراء (RBC): ${latest.rbc} million/μL
- متوسط حجم الكرية (MCV): ${latest.mcv} fL
$hctPart$mchPart$mchcPart$rdwPart- الفيريتين مخزون الحديد (Ferritin): ${latest.ferritin} ng/mL
- فيتامين ب12 (Vitamin B12): ${latest.b12} pg/mL

يرجى تزويدي بخطة غذائية علاجية مخصصة ومفصلة تراعي جنسي ومؤشراتي وتستبعد تماماً أي أطعمة تسبب لي الحساسية.
''';
  }

  String _generateOnDeviceDietPlan(BloodRecordEntity latest, UserEntity? user) {
    final hb = latest.hemoglobin;
    final mcv = latest.mcv;
    final rbc = latest.rbc;
    final b12 = latest.b12;
    final ferritin = latest.ferritin;

    final genderStr = user?.gender?.trim();
    final isMale = genderStr == 'ذكر' || genderStr?.toLowerCase() == 'male';
    final isFemale =
        genderStr == 'أنثى' || genderStr?.toLowerCase() == 'female';

    final normalHbMin = isMale ? 13.0 : 12.0;
    final salutation = isFemale ? 'عزيزتي' : 'عزيزي';
    final ironRequirementText = isFemale
        ? 'تحتاج الإناث في سن الإنجاب لحوالي 18 ملغ من الحديد يومياً لتعويض الفاقد أثناء الدورة الشهرية.'
        : 'يحتاج الذكور البالغون لحوالي 8 ملغ من الحديد يومياً للحفاظ على توازن الدم الطبيعي.';

    // Normal Blood Level
    if (hb >= normalHbMin) {
      return '''
# خطة غذائية للحفاظ على صحة الدم والنشاط ($salutation، الهيموجلوبين: ${hb.toStringAsFixed(1)} g/dL):

## 1. التقييم السريري:
مستويات الهيموجلوبين لديك ضمن النطاق الطبيعي السليم (${isMale ? '≥ 13.0 g/dL' : '≥ 12.0 g/dL'}). الهدف الآن هو الحفاظ على هذا التوازن وتأمين الاحتياج اليومي.
- ملاحظة سريرية: $ironRequirementText

## 2. النظام الوقائي اليومي:
- حافظ على تنويع مصادر البروتين بين اللحوم الخفيفة، الأسماك، والبقوليات كالعدس والفول.
- احرص على تناول حصتين يومياً من الخضروات الورقية الطازجة (جرجير، سبانخ، خس).
- تناول الفواكه الغنية بمضادات الأكسدة وفيتامين C (برتقال، كيوي، جوافة، فراولة).

## 3. عادات صحية مستدامة:
- اشرب ما لا يقل عن 2 إلى 2.5 لتر من الماء يومياً.
- مارس نشاطاً بدنياً معتدلاً لتحسين تدفق الدورة الدموية وتوصيل الأكسجين للأنسجة.
''';
    }

    // Macrocytic / B12 / Folate Pattern
    if (mcv > 100.0 || (b12 > 0 && b12 < 200.0)) {
      return '''
# خطة غذائية علاجية لأنيميا نقص فيتامين ب12 / تضخم الكريات (MCV: ${mcv > 0 ? mcv.toStringAsFixed(1) : "مرتفع"}):

## 1. الأطعمة ذات الأولوية القصوى (مصادر B12 والفولات):
- **البيض والألبان**: تناول بيضة مسلوقة يومياً مع كوب حليب أو زبادي.
- **الأسماك والمأكولات البحرية**: التونة، السلمون، والسردين غنية جداً بـ B12 سهل الامتصاص.
- **اللحوم والكبدة**: تناول كبدة الأبقار أو الدجاج مرة أسبوعياً لاحتوائها على تركيز عالٍ من B12 والحديد.
- **الخضار الداكنة والبقوليات**: لتأمين حمض الفوليك (Folate) الضروري لانقسام الخلايا.

## 2. إرشادات علاجية هامة:
- فيتامين ب12 يتأثر بأدوية حموضة المعدة، لذا استشر طبيبك إذا كنت تتناول مضادات الحموضة بانتظام.
- إذا كنت تتبع نظاماً نباتياً، يُنصح بالاعتماد على الحبوب المدعمة ومكمل B12 تحت إشراف طبي.
''';
    }

    // Suspected Thalassemia Trait Pattern (Microcytosis with Mentzer Index < 13)
    if (mcv > 0 &&
        mcv < 80.0 &&
        rbc > 0 &&
        (mcv / rbc) < 13.0 &&
        (ferritin <= 0 || ferritin >= 20.0)) {
      final mentzer = (mcv / rbc).toStringAsFixed(1);
      return '''
# إرشادات غذائية خاصة لحالات صغر الكريات ومؤشر مينتزر منخفض ($mentzer):

## 1. ملاحظة سريرية هامة:
مؤشر مينتزر لديك أقل من 13، مما يرجح احتمالية سمة الثلاسيميا (حامل للثلاسيميا) أكثر من نقص الحديد الشائع.
- **تنبيه:** لا تتناول مكملات الحديد بجرعات عالية إلا بعد فحص مخزون الحديد (Ferritin) لتجنب تراكم الحديد في الكبد والقلب.

## 2. التغذية الداعمة:
- ركز على الأطعمة الغنية بحمض الفوليك (السبانخ، البروكلي، الهليون، الفاصوليا).
- أكثر من مضادات الأكسدة (فيتامين E و C) لحماية غشاء كريات الدم الحمراء من التكسر.
- اعتمد على نظام غذائي متوازن دون الإفراط في اللحوم الحمراء الكثيفة.
''';
    }

    // Iron Deficiency Anemia Pattern (Standard Microcytic)
    return '''
# خطة غذائية مكثفة لتعويض نقص الحديد ($salutation، الهيموجلوبين: ${hb.toStringAsFixed(1)} g/dL):

## 1. الاحتياج المستهدف والتوجيه الحيوي:
- $ironRequirementText
- مستوى الهيموجلوبين الحالي (${hb.toStringAsFixed(1)} g/dL) أقل من المعدل الطبيعي (${isMale ? '13.0 g/dL للرجال' : '12.0 g/dL للنساء'}).

## 2. الأغذية الأساسية لرفع مخزون الحديد:
- **الحديد الحيواني (Heme Iron)**: اللحوم الحمراء الخالية من الدهون، الكبدة، ولحم الدجاج الداكن. يُمتص بنسبة 20-30%.
- **الحديد النباتي (Non-Heme Iron)**: العدس، الحمص، الفاصوليا البيضاء، السبانخ، وبذور اليقطين.

## 3. قاعدة التعزيز الذهبية (فيتامين C):
- اعصر نصف ليمونة على طبق الفول أو السلطة، أو تناول حبة كيوي أو برتقال مباشرة بعد الوجبة؛ فيتامين C يضاعف امتصاص الحديد النباتي حتى 4 أضعاف.

## 4. محاذير تمنع امتصاص الحديد:
- **فصل الشاي والقهوة**: امتنع تماماً عن الشاي والقهوة والمشروبات الغازية لمدة ساعتين قبل وبعد الوجبة.
- **الكالسيوم**: لا تتناول الحليب أو الجبن في نفس الوجبة الغنية بالحديد، بل اجعل بينهما ساعتين.

## 5. نصيحة عملية للطاقة:
- ابدأ يومك بملعقة عسل أسود مع قليل من الطحينة وقطرات ليمون صباحاً لتعزيز الحيوية والنشاط.
''';
  }
}
