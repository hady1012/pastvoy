// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'PastVoy';

  @override
  String get languageSelectorTooltip => 'اختيار اللغة';

  @override
  String get languageSelectorTitle => 'اللغة';

  @override
  String get systemLanguage => 'استخدام لغة الجهاز';

  @override
  String get translationCoverageNotice =>
      'ترجمة الواجهة إلى العربية مسودة تتطلب مراجعة بشرية. لا يزال معظم المحتوى التاريخي متاحًا باللغة الإنجليزية فقط.';

  @override
  String get aboutOfflineAccessTooltip => 'حول الاستخدام بلا اتصال بالإنترنت';

  @override
  String get brandSemantics =>
      '\u2068PastVoy\u2069، استكشف الماضي وعِش التاريخ.';

  @override
  String get featuredDestinations => 'وجهات مميزة';

  @override
  String get viewAll => 'عرض الكل';

  @override
  String get discoverHistoricalDestinations => 'اكتشاف وجهات تاريخية';

  @override
  String get homeEyebrow => 'استكشف بالوتيرة التي تناسبك · بلا تسجيل دخول';

  @override
  String get homeTagline => 'استكشف الماضي. عِش التاريخ.';

  @override
  String get homeDescription =>
      'اكتشف الأماكن وافهم سياقها وشاهد كيف يمكن لتطبيق \u2068PastVoy\u2069 أن يبعث القصص التي خضعت للمراجعة إلى الحياة.';

  @override
  String get searchHistoricalDestinationsSemantics => 'البحث عن وجهات تاريخية';

  @override
  String get homeSearchPrompt => 'أين تريد أن تستكشف؟';

  @override
  String get offlineByDesign => 'مصمم للعمل بلا اتصال بالإنترنت';

  @override
  String get offlineCurrentCapabilities =>
      'تتضمن هذه النسخة الأولية للدورة ملفات الوجهات والمشاهد البانورامية الاصطناعية التفاعلية والسرد والتسميات التوضيحية والنصوص المكتوبة وبيانات المصدر. لا يلزم تسجيل الدخول أو استخدام \u2068GPS\u2069 أو حساب سحابي أو اتصال بالشبكة.';

  @override
  String get offlineFutureCapabilities =>
      'الخرائط وحزم المحتوى القابلة للتنزيل والإرشاد المباشر بالذكاء الاصطناعي وعمليات إعادة البناء الخاضعة للمراجعة التاريخية أعمال مستقبلية وغير متاحة في هذا الإصدار.';

  @override
  String get discoverTitle => 'اكتشف';

  @override
  String get discoverHeading => 'اعثر على قصتك التالية';

  @override
  String get discoverDisclosure =>
      'تصفح ملفات العرض المحلية. لم تُعتمد الروايات التاريخية للنشر بعد.';

  @override
  String get searchDestinationsLabel => 'البحث عن وجهات';

  @override
  String get searchDestinationsHint => 'الاسم أو الموقع';

  @override
  String get clearSearchTooltip => 'مسح البحث';

  @override
  String get categoryLabel => 'الفئة';

  @override
  String get categoryAncientCities => 'مدن قديمة';

  @override
  String get categoryArchitecture => 'عمارة';

  @override
  String get categoryArchaeology => 'آثار';

  @override
  String get allLabel => 'الكل';

  @override
  String get countryLabel => 'الدولة';

  @override
  String get allCountries => 'كل الدول';

  @override
  String destinationResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '\u2068$count\u2069 وجهة',
      many: '\u2068$count\u2069 وجهة',
      few: '\u2068$count\u2069 وجهات',
      two: 'وجهتان',
      one: 'وجهة واحدة',
      zero: 'لا توجد وجهات',
    );
    return '$_temp0';
  }

  @override
  String get noDestinationsFound => 'لم يُعثر على وجهات';

  @override
  String get emptyDestinationGuidance =>
      'جرّب بحثًا مختلفًا أو أعد ضبط عوامل التصفية.';

  @override
  String get resetFilters => 'إعادة ضبط عوامل التصفية';

  @override
  String get explore => 'استكشف';

  @override
  String get demoContentBadge => 'محتوى تجريبي';

  @override
  String get demoContentSemantics => 'محتوى تجريبي غير معتمد تاريخيًا';

  @override
  String get illustratedPlaceholder => 'رسم توضيحي مؤقت';

  @override
  String illustratedPlaceholderSemantics(String destinationName) {
    return 'رسم توضيحي مؤقت للوجهة \u2068$destinationName\u2069';
  }

  @override
  String destinationLocation(String location, String country) {
    return '\u2068$location\u2069، \u2068$country\u2069';
  }

  @override
  String get aboutThisProfile => 'حول هذا الملف';

  @override
  String get demonstrationProfileDisclosure =>
      'ملف تجريبي: لا تتضمن هذه النسخة الأولية للدورة مصادر على مستوى الادعاءات أو مراجعة تاريخية متخصصة أو صورًا مرخصة لهذا الموقع الحقيقي.';

  @override
  String get availableExperiences => 'التجارب المتاحة';

  @override
  String get takeMeBack => 'أعِدني إلى الماضي';

  @override
  String get validatingOfflineContentPack =>
      'جارٍ التحقق من حزمة المحتوى غير المتصل…';

  @override
  String get staticFallback => 'بديل ثابت';

  @override
  String get contentPackFailure =>
      'تعذر تحميل حزمة المحتوى الاصطناعي المتحقق منها. لن تُعرض أي بيانات بانورامية أو سردية غير متحقق منها.';

  @override
  String get retryValidation => 'إعادة التحقق';

  @override
  String get syntheticInteractiveFixture =>
      'نموذج اصطناعي · بانوراما تفاعلية بزاوية ٣٦٠°';

  @override
  String openedFromDestinationDisclosure(String destinationName) {
    return 'فُتحت التجربة من \u2068$destinationName\u2069، لكن هذا النموذج الهندسي لا يصور \u2068$destinationName\u2069 ولا أي مكان حقيقي.';
  }

  @override
  String get requestedPeriodLoadFailure => 'تعذر تحميل الفترة المطلوبة.';

  @override
  String get narrationPausedForPeriodLoad =>
      'أُوقف السرد مؤقتًا أثناء تحميل الفترة الخيالية التالية.';

  @override
  String get narrationUnavailableForPeriod =>
      'السرد غير متاح لهذه الفترة الخيالية. تظل الصورة والإفصاح متاحين بلا اتصال بالإنترنت.';

  @override
  String get backToSiteDetails => 'العودة إلى تفاصيل الموقع';

  @override
  String get selectFictionalPeriod => 'اختيار فترة خيالية';

  @override
  String get fictionalPeriodDisclosure =>
      'قيم اصطناعية لاختبار الواجهة فقط. ليست تواريخ أثرية ولا عمليات إعادة بناء.';

  @override
  String get loadingSelectedPeriodSemantics =>
      'جارٍ تحميل بانوراما الفترة الخيالية المحددة';

  @override
  String get loadingSelectedPanorama => 'جارٍ تحميل البانوراما المحددة…';

  @override
  String get selectedState => 'محدد';

  @override
  String get loadingState => 'جارٍ التحميل';

  @override
  String get notSelectedState => 'غير محدد';

  @override
  String periodSemantics(String periodName, String dateLabel, String namedEra) {
    return '\u2068$periodName\u2069، \u2068$dateLabel\u2069، \u2068$namedEra\u2069';
  }

  @override
  String periodSelectedAnnouncement(String periodName) {
    return 'تم تحديد \u2068$periodName\u2069. البانوراما جاهزة.';
  }

  @override
  String periodLoadFailedAnnouncement(String periodName) {
    return 'تعذر تحميل \u2068$periodName\u2069. تم الاحتفاظ بالبانوراما السابقة.';
  }

  @override
  String get loadingValidatedFictionalPanorama =>
      'جارٍ تحميل البانوراما الخيالية المتحقق منها…';

  @override
  String previousPanoramaRetained(String message) {
    return '\u2068$message\u2069 تم الاحتفاظ بالبانوراما السابقة.';
  }

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get verifiedEvidence => 'أدلة متحقق منها';

  @override
  String get expertReviewedInterpretation => 'تفسير راجعه خبير';

  @override
  String get unreviewedSyntheticDemonstration => 'عرض اصطناعي لم يخضع للمراجعة';

  @override
  String get aiGeneratedSyntheticFixture =>
      'نموذج اصطناعي مولد بالذكاء الاصطناعي';

  @override
  String periodReviewSummary(String confidence, String reviewStatus) {
    return '\u2068$confidence\u2069 · \u2068$reviewStatus\u2069';
  }

  @override
  String get validatedProvenance => 'مصدر متحقق منه';

  @override
  String validatedAssetCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'اجتاز \u2068$count\u2069 أصل مضمّن فحوص طول الملف و\u2068SHA-256\u2069.',
      many:
          'اجتاز \u2068$count\u2069 أصلًا مضمّنًا فحوص طول الملف و\u2068SHA-256\u2069.',
      few:
          'اجتازت \u2068$count\u2069 أصول مضمّنة فحوص طول الملف و\u2068SHA-256\u2069.',
      two: 'اجتاز أصلان مضمّنان فحوص طول الملف و\u2068SHA-256\u2069.',
      one: 'اجتاز أصل مضمّن واحد فحوص طول الملف و\u2068SHA-256\u2069.',
      zero: 'لم يجتز أي أصل مضمّن فحوص طول الملف و\u2068SHA-256\u2069.',
    );
    return '$_temp0';
  }

  @override
  String packReviewSummary(String packId, String reviewStatus) {
    return 'الحزمة: \u2068$packId\u2069 · حالة المراجعة: \u2068$reviewStatus\u2069';
  }

  @override
  String evidenceConfidenceLabel(String confidence) {
    return 'درجة الثقة في الأدلة: \u2068$confidence\u2069';
  }

  @override
  String licenseLabel(String licenseName) {
    return 'الترخيص: \u2068$licenseName\u2069';
  }

  @override
  String attributionLabel(String attribution) {
    return 'نَسب المحتوى: \u2068$attribution\u2069';
  }

  @override
  String get offlineExperienceDisclosure =>
      'متاح بلا اتصال بالإنترنت: البانوراما والبديل والسرد والتسميات التوضيحية والنص المكتوب وبيانات المصدر مضمّنة ويُتحقق من سلامتها قبل الاستخدام.';

  @override
  String get staticPanoramaSemantics => 'بديل ثابت للبانوراما الاصطناعية';

  @override
  String get interactivePanoramaSemantics =>
      'بانوراما اصطناعية تفاعلية بزاوية ٣٦٠ درجة. اسحب للتدوير وقرّب أو باعد بإصبعين.';

  @override
  String get zoomOutTooltip => 'تصغير';

  @override
  String get resetView => 'إعادة ضبط العرض';

  @override
  String get zoomInTooltip => 'تكبير';

  @override
  String get interactiveView => 'عرض تفاعلي';

  @override
  String get staticFallbackActive =>
      'البديل الثابت نشط. يظل النموذج الاصطناعي الكامل ظاهرًا دون عناصر التحكم بالحركة.';

  @override
  String panoramaGestureInstructions(String zoom) {
    return 'اسحب للنظر حولك · قرّب أو باعد بإصبعين أو استخدم عناصر التكبير · \u2068$zoom\u2069×';
  }

  @override
  String get interactiveImageUnavailable => 'الصورة التفاعلية غير متاحة';

  @override
  String get interactiveImageUnavailableGuidance =>
      'استخدم النص المكتوب المتاح وتفاصيل المصدر أدناه.';

  @override
  String get loadingBundledSyntheticFixture =>
      'جارٍ تحميل النموذج الاصطناعي المضمّن…';

  @override
  String get loadingVerifiedOfflinePanorama =>
      'جارٍ تحميل البانوراما المتحقق منها بلا اتصال…';

  @override
  String get narrationComplete => 'اكتمل السرد.';

  @override
  String get noCaptionAtPosition => 'لا توجد تسمية توضيحية عند هذا الموضع.';

  @override
  String get hideTranscript => 'إخفاء النص المكتوب';

  @override
  String get fullTranscript => 'النص المكتوب بالكامل';

  @override
  String get syntheticNarrationAndCaptions => 'سرد وتسميات توضيحية اصطناعية';

  @override
  String get syntheticNarrationDisclosure =>
      'صوت هندسي مضمّن يعمل بلا اتصال. لا يصف مكانًا حقيقيًا أو فترة تاريخية أو عملية إعادة بناء.';

  @override
  String get loadingVerifiedNarration => 'جارٍ تحميل السرد المحلي المتحقق منه…';

  @override
  String get narrationUnavailable => 'السرد غير متاح.';

  @override
  String get narrationPositionSemantics => 'موضع السرد';

  @override
  String narrationPositionValue(String position, String duration) {
    return '\u2068$position\u2069 من \u2068$duration\u2069';
  }

  @override
  String currentCaptionSemantics(String caption) {
    return 'التسمية التوضيحية الحالية: \u2068$caption\u2069';
  }

  @override
  String get pauseNarration => 'إيقاف السرد مؤقتًا';

  @override
  String get replayNarration => 'إعادة تشغيل السرد';

  @override
  String get resumeNarration => 'استئناف السرد';

  @override
  String get playNarration => 'تشغيل السرد';

  @override
  String get backFiveSeconds => 'الرجوع ٥ ثوانٍ';

  @override
  String get forwardFiveSeconds => 'التقدم ٥ ثوانٍ';

  @override
  String get askPastVoy => 'اسأل \u2068PastVoy\u2069';

  @override
  String get offlineDemoNotLiveAi =>
      'عرض بلا اتصال · ليس ذكاءً اصطناعيًا مباشرًا';

  @override
  String get askPastVoyDisclosure =>
      'استكشف تفسيرات مرتبطة بالمصادر لهذا النموذج الاصطناعي. تبقى الأسئلة على هذا الجهاز وتُطابق بإجابات تعليمية محددة مسبقًا.';

  @override
  String get openAskPastVoy => 'فتح اسأل \u2068PastVoy\u2069';

  @override
  String get guideQuestionSemantics =>
      'سؤال للعرض التوضيحي غير المتصل من \u2068PastVoy\u2069';

  @override
  String get guideQuestionLabel => 'اسأل عن هذه التجربة';

  @override
  String get guideQuestionHint => 'ما التفاصيل التي تم التحقق منها تاريخيًا؟';

  @override
  String get suggestedQuestions => 'أسئلة مقترحة';

  @override
  String get findOfflineAnswer => 'البحث عن إجابة بلا اتصال';

  @override
  String get findingOfflineAnswerSemantics =>
      'جارٍ البحث عن إجابة غير متصلة مرتبطة بمصدر';

  @override
  String get noGuideAnswerSelectedSemantics => 'لم تُحدد إجابة من المرشد بعد';

  @override
  String get guideEmptyState =>
      'اختر سؤالًا مقترحًا أو أدخل سؤالك. تتلقى الأسئلة غير المدعومة تفسيرًا آمنًا بدلًا من التخمين.';

  @override
  String get tryAgain => 'المحاولة مرة أخرى';

  @override
  String get offlineGuideAnswerSemantics => 'إجابة المرشد بلا اتصال';

  @override
  String get unsupportedQuestionResponseSemantics => 'رد على سؤال غير مدعوم';

  @override
  String get offlineAnswer => 'إجابة بلا اتصال';

  @override
  String get historicalUncertainty => 'عدم اليقين التاريخي';

  @override
  String get sources => 'المصادر';

  @override
  String sourceMetadataDisclosure(String locator) {
    return '\u2068$locator\u2069 · بيانات هندسية وليست دليلًا تاريخيًا';
  }

  @override
  String get guideGenericFailure =>
      'تعذر على المرشد غير المتصل الإجابة الآن. لم يُنشأ أي ادعاء تاريخي.';

  @override
  String get guideEmptyQuestionError => 'أدخل سؤالًا أولًا.';

  @override
  String guideQuestionTooLongError(int maxLength) {
    return 'اجعل السؤال أقل من \u2068$maxLength\u2069 حرفًا.';
  }

  @override
  String get guideUnsupportedCharactersError =>
      'يحتوي السؤال على محارف غير مدعومة.';

  @override
  String get savedDestinations => 'الوجهات المحفوظة';

  @override
  String get saveDestination => 'حفظ الوجهة';

  @override
  String get removeSavedDestination => 'إزالة الوجهة المحفوظة';

  @override
  String get savedDestinationsEmpty =>
      'لا توجد وجهات محفوظة بعد. افتح وجهة لحفظها.';

  @override
  String get savedDestinationsOffline =>
      'يمكن فتح المحتوى المحلي المتاح دون اتصال بالإنترنت.';

  @override
  String get savedDestinationsUnavailable => 'تعذّر تحميل الوجهات المحفوظة.';

  @override
  String get savedDestinationWriteFailed => 'تعذّر حفظ التغيير. حاول مرة أخرى.';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsTooltip => 'فتح الإعدادات';

  @override
  String get settingsGeneralSection => 'عام';

  @override
  String get settingsLanguage => 'لغة التطبيق';

  @override
  String get settingsDisplaySection => 'العرض وإمكانية الوصول';

  @override
  String get settingsTextSize => 'حجم النص';

  @override
  String get textSizeStandard => 'عادي';

  @override
  String get textSizeLarge => 'كبير';

  @override
  String get textSizeExtraLarge => 'كبير جدًا';

  @override
  String get settingsTextSizePreview =>
      'معاينة: استكشف الماضي بالحجم المريح لك.';

  @override
  String get settingsReduceMotion => 'تقليل الحركة';

  @override
  String get settingsReduceMotionSubtitle =>
      'إيقاف حركات الانتقال بين الصفحات واللوحات';

  @override
  String get settingsAboutSection => 'حول التطبيق';

  @override
  String get settingsAboutBody =>
      'نسخة MVP للمساق، الإصدار 1.0.0. طوّرها هادي عماشة وريم عباس ضمن مساق تطوير تطبيقات الهواتف الذكية.';

  @override
  String get settingsSaveFailed => 'تعذّر حفظ هذا الإعداد. حاول مرة أخرى.';

  @override
  String get quizStart => 'اختبر معلوماتك';

  @override
  String quizTitle(String destination) {
    return 'اختبار $destination';
  }

  @override
  String quizQuestionProgress(int current, int total) {
    return 'السؤال $current من $total';
  }

  @override
  String get quizCorrect => 'إجابة صحيحة!';

  @override
  String quizIncorrect(String answer) {
    return 'ليس تمامًا. الإجابة الصحيحة هي: $answer';
  }

  @override
  String get quizNext => 'السؤال التالي';

  @override
  String get quizSeeResults => 'عرض النتيجة';

  @override
  String get quizResultTitle => 'انتهى الاختبار';

  @override
  String quizScore(int score, int total) {
    return 'حصلت على $score من $total';
  }

  @override
  String get quizNewBest => 'رقم قياسي شخصي جديد!';

  @override
  String quizBestScore(int score, int total) {
    return 'أفضل نتيجة لك: $score من $total';
  }

  @override
  String get quizTryAgain => 'حاول مرة أخرى';

  @override
  String get quizBackToDestination => 'العودة إلى الوجهة';

  @override
  String get quizDisclosure =>
      'الأسئلة باللغة الإنجليزية وتعتمد على حقائق عامة موثقة على نطاق واسع. إنها وسيلة تعليمية وليست ادعاءً تاريخيًا خضع للمراجعة.';

  @override
  String get onboardingSkip => 'تخطٍّ';

  @override
  String get onboardingNext => 'التالي';

  @override
  String get onboardingGetStarted => 'لنبدأ';

  @override
  String get onboardingDiscoverTitle => 'اكتشف الأماكن التاريخية';

  @override
  String get onboardingDiscoverBody =>
      'تصفّح وجهات مختارة، وابحث بالاسم، وصفِّ النتائج حسب الفئة أو الدولة. لا حاجة إلى حساب.';

  @override
  String get onboardingTakeMeBackTitle => 'أعدني إلى الماضي';

  @override
  String get onboardingTakeMeBackBody =>
      'ادخل إلى مشهد تفاعلي بزاوية 360°، واستمع إلى السرد وتابع الترجمة النصية والنص الكامل.';

  @override
  String get onboardingRememberTitle => 'تعلّم واحفظ وتذكّر';

  @override
  String get onboardingRememberBody =>
      'احفظ الأماكن، واختبر نفسك في اختبار قصير، ودوّن ملاحظات زيارتك الشخصية. كل شيء يعمل دون اتصال.';

  @override
  String onboardingPageIndicator(int current, int total) {
    return 'الصفحة $current من $total';
  }

  @override
  String get settingsShowIntro => 'عرض المقدمة مرة أخرى';

  @override
  String get yourJourneyTitle => 'رحلتك';

  @override
  String get visitNotesTitle => 'ملاحظات زيارتي';

  @override
  String visitNotesOpen(int count) {
    return 'ملاحظات زيارتي ($count)';
  }

  @override
  String get visitNotesEmptyForPlace => 'لم تكتب شيئًا عن هذا المكان بعد.';

  @override
  String get visitNotesAdd => 'إضافة ملاحظة';

  @override
  String get visitNotesEdit => 'تعديل الملاحظة';

  @override
  String get visitNotesHint => 'ماذا رأيت أو شعرت أو تعلّمت هنا؟';

  @override
  String get visitNotesSave => 'حفظ';

  @override
  String get visitNotesDelete => 'حذف الملاحظة';

  @override
  String get visitNotesSaved => 'تم حفظ الملاحظة';

  @override
  String get visitNotesDeleted => 'تم حذف الملاحظة';

  @override
  String get visitNotesSaveFailed => 'تعذّر حفظ الملاحظة. حاول مرة أخرى.';

  @override
  String get visitNotesListEmpty =>
      'لا توجد ملاحظات زيارة بعد. افتح وجهة وأضف ملاحظتك الأولى.';

  @override
  String get visitNotesPrivacy =>
      'تبقى الملاحظات على هذا الجهاز فقط ولا يتم رفعها أبدًا.';

  @override
  String get recentlyViewedTitle => 'شوهدت مؤخرًا';

  @override
  String get recentlyViewedClear => 'مسح السجل';

  @override
  String get recentlyViewedEmpty => 'ستظهر هنا الوجهات التي تفتحها.';
}
