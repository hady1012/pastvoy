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
      'ملف تجريبي: لا يتضمن النص التاريخي بعد مصادر على مستوى الادعاءات أو مراجعة تاريخية متخصصة. الصور مرخصة ترخيصًا حرًا من ويكيميديا كومنز ويُذكر مصدرها في هذه الصفحة.';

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

  @override
  String get settingsLanguageSection => 'اللغة';

  @override
  String get settingsLanguageTile => 'لغة التطبيق';

  @override
  String get settingsCaptionsNarrationSection => 'الترجمة النصية والسرد';

  @override
  String get settingsCaptions => 'عرض الترجمة النصية';

  @override
  String get settingsCaptionsDescription =>
      'عرض الترجمة النصية الحالية أسفل عناصر التحكم في السرد.';

  @override
  String get settingsNarrationAutoplay => 'بدء السرد تلقائيًا';

  @override
  String get settingsNarrationAutoplayDescription =>
      'تشغيل السرد فور انتهاء تحميل التجربة.';

  @override
  String get settingsTranscriptDefault => 'فتح النص الكامل افتراضيًا';

  @override
  String get settingsTranscriptDefaultDescription =>
      'عرض نص السرد الكامل دون نقرة إضافية.';

  @override
  String get settingsMotionSection => 'الحركة';

  @override
  String get settingsReducedMotion => 'تقليل الحركة';

  @override
  String get settingsReducedMotionDescription =>
      'إيقاف انتقالات الشاشة والرسوم المتحركة الزخرفية. يتم احترام إعداد جهازك أيضًا.';

  @override
  String get settingsAppearanceSection => 'المظهر';

  @override
  String get settingsAppearanceSystem => 'النظام';

  @override
  String get settingsAppearanceLight => 'فاتح';

  @override
  String get settingsAppearanceDark => 'داكن';

  @override
  String get settingsAccountSection => 'الحساب';

  @override
  String settingsSignedInAs(String username) {
    return 'تم تسجيل الدخول باسم $username';
  }

  @override
  String get settingsLogout => 'تسجيل الخروج';

  @override
  String get settingsSavedLocally => 'تُحفظ التفضيلات على هذا الجهاز.';

  @override
  String get loginTitle => 'مرحبًا بعودتك';

  @override
  String get loginSubtitle => 'سجّل الدخول لمواصلة رحلتك عبر التاريخ.';

  @override
  String get loginUsernameLabel => 'اسم المستخدم';

  @override
  String get loginPasswordLabel => 'كلمة المرور';

  @override
  String get loginUsernameRequired => 'أدخل اسم المستخدم.';

  @override
  String get loginPasswordRequired => 'أدخل كلمة المرور.';

  @override
  String get loginShowPassword => 'إظهار كلمة المرور';

  @override
  String get loginHidePassword => 'إخفاء كلمة المرور';

  @override
  String get loginSubmit => 'دخول';

  @override
  String get loginSigningIn => 'جارٍ تسجيل الدخول…';

  @override
  String get loginInvalidCredentials =>
      'اسم المستخدم أو كلمة المرور غير صحيحة.';

  @override
  String get loginRateLimited =>
      'محاولات كثيرة جدًا. انتظر بضع دقائق ثم حاول مرة أخرى.';

  @override
  String get loginServiceUnavailable =>
      'تعذّر الوصول إلى خدمة تسجيل الدخول. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get loginNotConfigured =>
      'تسجيل الدخول غير مُعدّ في هذا الإصدار. اطلب إعدادات التشغيل من مالك المشروع.';

  @override
  String get loginDemoModeNotice =>
      'وضع العرض التوضيحي: يتم التحقق من بيانات الدخول على هذا الجهاز. هذا ليس تحكمًا آمنًا في الوصول.';

  @override
  String get loginDevelopmentServerNotice =>
      'خادم تطوير عبر HTTP: يتحقق الخادم من بيانات الدخول، لكن الاتصال غير مشفّر.';

  @override
  String get loginSecureServerNotice =>
      'يتحقق خادم تسجيل الدخول في PastVoy من بيانات الدخول عبر HTTPS.';

  @override
  String get loginPrivateAccessNotice =>
      'عرض توضيحي خاص. الوصول مقصور على مالك المشروع.';

  @override
  String get lockTitle => 'PastVoy مقفل';

  @override
  String get lockUnlock => 'إلغاء القفل';

  @override
  String get lockPasswordPrompt => 'أدخل كلمة المرور لإلغاء القفل.';

  @override
  String lockCountdown(int seconds) {
    return 'سيُقفل خلال $seconds ث. المس الشاشة للبقاء.';
  }

  @override
  String get settingsSecuritySection => 'الأمان';

  @override
  String get settingsAutoLock => 'القفل التلقائي';

  @override
  String settingsAutoLockDescription(String duration) {
    return 'قفل PastVoy بعد هذه المدة من عدم النشاط. الحالية: $duration.';
  }

  @override
  String get autoLock10Seconds => '10 ثوانٍ';

  @override
  String get autoLock30Seconds => '30 ثانية';

  @override
  String get autoLock1Minute => 'دقيقة واحدة';

  @override
  String get autoLock5Minutes => '5 دقائق';

  @override
  String destinationPhotoSemantics(String destinationName) {
    return 'صورة $destinationName';
  }

  @override
  String photoCredit(String credit) {
    return 'تصوير: $credit';
  }

  @override
  String get video360Badge => 'فيديو 360°';

  @override
  String get video360Title => 'ادخل المكان بزاوية 360°';

  @override
  String video360Body(String channel) {
    return 'فيلم حقيقي بزاوية 360° من $channel. اسحب الصورة أو حرّك هاتفك للنظر حولك.';
  }

  @override
  String get watch360Video => 'شاهد فيديو 360°';

  @override
  String video360Unavailable(String url) {
    return 'تعذّر فتح الفيديو. يمكنك العثور عليه على $url';
  }

  @override
  String get autoLockOff => 'متوقف';

  @override
  String get timeTravelTitle => 'سافر عبر الزمن';

  @override
  String get timeTravelBody =>
      'فيلم قصير مع سرد تاريخي، ثم مشهد بزاوية 360° تتنقل فيه بين الحقب.';

  @override
  String get playTimeTravelFilm => 'شغّل الفيلم';

  @override
  String get skipToPanorama => 'انتقل إلى 360°';

  @override
  String get replayFilm => 'إعادة التشغيل';

  @override
  String get closeFilm => 'إغلاق';

  @override
  String get aiReconstruction => 'إعادة بناء بالذكاء الاصطناعي';

  @override
  String get panoramaNotGenerated => 'لم يتم إنشاء صورة 360° لهذه الحقبة بعد.';

  @override
  String get dragToLookAround => 'اسحب للنظر حولك';

  @override
  String get timeTravelBadge => 'سفر عبر الزمن 360°';

  @override
  String get narrationVoice => 'لغة السرد';

  @override
  String get narrationSoundOff => 'إيقاف صوت السرد';

  @override
  String get narrationSoundOn => 'تشغيل صوت السرد';

  @override
  String narrationVoiceMissing(String language) {
    return 'لا يوجد في هذا الهاتف صوت باللغة $language بعد.';
  }

  @override
  String get installVoice => 'تثبيت';

  @override
  String get view360 => 'مشهد 360°';

  @override
  String get settingsNarrationSpeed => 'سرعة السرد';

  @override
  String get settingsNarrationSpeedDescription =>
      'مدى سرعة كلام الراوي في الفيلم.';

  @override
  String get narrationSpeedSlow => 'بطيء';

  @override
  String get narrationSpeedNormal => 'عادي';

  @override
  String get narrationSpeedFast => 'سريع';

  @override
  String get getDirections => 'الاتجاهات';

  @override
  String get directionsUnavailable => 'تعذّر فتح الخرائط على هذا الهاتف.';

  @override
  String get shareDestination => 'مشاركة';

  @override
  String shareDestinationText(String name, String location, String link) {
    return 'اكتشف $name في $location مع PastVoy. $link';
  }

  @override
  String get shareCopied => 'تم النسخ للمشاركة';

  @override
  String get visitedToggle => 'زرت هذا المكان';

  @override
  String get visitedMarked => 'تمت الزيارة';

  @override
  String visitedProgress(int count, int total) {
    return 'زرت $count من $total أماكن';
  }

  @override
  String get visitedSaveFailed => 'تعذّر الحفظ. حاول مرة أخرى.';

  @override
  String get quizReviewTitle => 'راجع إجاباتك';

  @override
  String quizYourAnswer(String answer) {
    return 'إجابتك: $answer';
  }

  @override
  String quizCorrectAnswer(String answer) {
    return 'الإجابة الصحيحة: $answer';
  }

  @override
  String get visitNotesSearchHint => 'ابحث في ملاحظاتك';

  @override
  String get visitNotesNoMatches => 'لا توجد ملاحظات تطابق بحثك.';

  @override
  String get placeGuideIntro =>
      'اسأل عن هذا المكان. تأتي الإجابات من التاريخ المحفوظ في التطبيق. هذا ليس ذكاءً اصطناعيًا مباشرًا.';

  @override
  String get placeGuideQuestion => 'سؤالك';

  @override
  String get placeGuidePeriods => 'أو اختر فترة';

  @override
  String get placeGuideNoMatch =>
      'لا توجد في التطبيق معلومة محفوظة عن ذلك. جرّب كلمات أخرى أو اختر فترة.';

  @override
  String get sitesMapTitle => 'خريطة كل الأماكن';

  @override
  String get sitesMapHint =>
      'انقر على علامة لاختيار مكان. انقر على رقم للتكبير.';

  @override
  String get sitesMapCredit => 'بيانات الخريطة: Natural Earth';

  @override
  String quizPractiseMistakes(int count) {
    return 'تدرّب على أخطائك ($count)';
  }

  @override
  String get quizPracticeRound => 'جولة تدريب: لا تغيّر أفضل نتيجة لك';

  @override
  String get toolboxTitle => 'أدوات السفر';

  @override
  String get toolboxLearn => 'تعلّم';

  @override
  String get toolboxPlan => 'خطّط';

  @override
  String get toolboxMine => 'تقدّمي';

  @override
  String get dailyFactTitle => 'معلومة اليوم التاريخية';

  @override
  String get historySearchTitle => 'البحث في كل التاريخ';

  @override
  String get historySearchHint => 'كلمة أو اسم أو سنة';

  @override
  String get historySearchEmpty => 'لا توجد معلومات تطابق بحثك.';

  @override
  String get sortLabel => 'ترتيب الأماكن';

  @override
  String get sortSuggested => 'مقترح';

  @override
  String get sortName => 'الاسم';

  @override
  String get sortCountry => 'البلد';

  @override
  String get sortOldest => 'الأقدم أولًا';

  @override
  String get nearbyTitle => 'أقرب الأماكن';

  @override
  String distanceKm(String km) {
    return '$km كم';
  }

  @override
  String get compareTitle => 'قارن بين مكانين';

  @override
  String get compareFirst => 'المكان الأول';

  @override
  String get compareSecond => 'المكان الثاني';

  @override
  String get comparePeriod => 'الفترة';

  @override
  String get compareDistance => 'المسافة بينهما';

  @override
  String get sitesTimelineTitle => 'الخط الزمني لكل الأماكن';

  @override
  String get flashcardsTitle => 'بطاقات تعليمية';

  @override
  String get flashcardsShow => 'أظهر الإجابة';

  @override
  String get flashcardsKnow => 'كنت أعرفها';

  @override
  String get flashcardsAgain => 'أظهرها لاحقًا';

  @override
  String flashcardsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $count بطاقة',
      many: 'بقيت $count بطاقة',
      few: 'بقيت $count بطاقات',
      two: 'بقيت بطاقتان',
      one: 'بقيت بطاقة واحدة',
      zero: 'لم تبقَ بطاقات',
    );
    return '$_temp0';
  }

  @override
  String get flashcardsDone => 'أنت تعرف كل البطاقات!';

  @override
  String get mixedQuizTitle => 'اختبار متنوع: 10 أسئلة';

  @override
  String get quizHistoryTitle => 'سجل الاختبارات';

  @override
  String get quizHistoryEmpty => 'أكمل اختبارًا لتراه هنا.';

  @override
  String get quizHistoryClear => 'مسح سجل الاختبارات';

  @override
  String get visitDateAdd => 'أضف تاريخ زيارتك';

  @override
  String visitDateOn(String date) {
    return 'زيارة بتاريخ $date';
  }

  @override
  String get ratingTitle => 'تقييمي';

  @override
  String ratingStars(int count) {
    return '$count من 5 نجوم';
  }

  @override
  String get badgesTitle => 'الشارات';

  @override
  String badgesProgress(int earned, int total) {
    return 'حصلت على $earned من $total';
  }

  @override
  String get badgeFirstVisit => 'زر أول مكان';

  @override
  String get badgeFiveVisits => 'زر 5 أماكن';

  @override
  String get badgeAllVisits => 'زر كل الأماكن';

  @override
  String get badgeFirstNote => 'اكتب أول ملاحظة';

  @override
  String get badgeFirstQuiz => 'أكمل أول اختبار';

  @override
  String get badgePerfectQuiz => 'أجب عن اختبار كامل بشكل صحيح';

  @override
  String get badgeAllQuizzes => 'احصل على العلامة الكاملة في كل اختبار';

  @override
  String get badgeThreeRatings => 'قيّم 3 أماكن';

  @override
  String get tripTitle => 'مخطط الرحلة';

  @override
  String get tripEmpty => 'أضف أماكن لتخطيط رحلة.';

  @override
  String get tripAdd => 'أضف مكانًا';

  @override
  String tripTotal(String km) {
    return 'حوالي $km كم في خط مستقيم';
  }

  @override
  String get tripShorten => 'ترتيب بمسار أقصر';

  @override
  String get tripOpenMap => 'افتح المسار في Google Maps';

  @override
  String get moveUp => 'تحريك لأعلى';

  @override
  String get moveDown => 'تحريك لأسفل';

  @override
  String get removeItem => 'إزالة';

  @override
  String get packingTitle => 'قائمة الأمتعة';

  @override
  String get packingAdd => 'أضف غرضًا';

  @override
  String packingProgress(int done, int total) {
    return 'تم حزم $done من $total';
  }

  @override
  String get packingReset => 'إلغاء كل العلامات';

  @override
  String get packPassport => 'جواز السفر أو الهوية';

  @override
  String get packWater => 'زجاجة ماء';

  @override
  String get packHat => 'قبعة';

  @override
  String get packShoes => 'حذاء للمشي';

  @override
  String get packSunscreen => 'واقي الشمس';

  @override
  String get packCharger => 'شاحن الهاتف';

  @override
  String get packMedicine => 'الأدوية الشخصية';

  @override
  String get packTickets => 'التذاكر والحجوزات';

  @override
  String get notesExport => 'مشاركة ملاحظاتي';

  @override
  String get backupTitle => 'نسخ بياناتي احتياطيًا';

  @override
  String get backupBody =>
      'ملاحظاتك وزياراتك ونتائجك ورحلتك محفوظة على هذا الهاتف فقط. انسخ نص النسخة الاحتياطية واحفظه في مكان آمن، أو الصقه على هاتف جديد.';

  @override
  String get backupCopy => 'نسخ النص الاحتياطي';

  @override
  String get backupCopied => 'تم النسخ. يتضمن ملاحظاتك، فشاركه بحذر.';

  @override
  String get backupPaste => 'الصق نسخة احتياطية هنا';

  @override
  String get backupRestore => 'استعادة';

  @override
  String get backupConfirm =>
      'سيستبدل هذا الملاحظات والزيارات والنتائج والرحلة الموجودة على هذا الهاتف الآن. لا يمكن التراجع عن ذلك.';

  @override
  String get backupInvalid =>
      'هذه ليست نسخة احتياطية صالحة من PastVoy. لم يتغير شيء.';

  @override
  String get backupRestored => 'تمت استعادة بياناتك.';
}
