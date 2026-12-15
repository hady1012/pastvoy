// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get appTitle => 'PastVoy';

  @override
  String get languageSelectorTooltip => 'בחירת שפה';

  @override
  String get languageSelectorTitle => 'שפה';

  @override
  String get systemLanguage => 'שימוש בשפת המכשיר';

  @override
  String get translationCoverageNotice =>
      'תרגום הממשק לעברית הוא טיוטה הדורשת בדיקה אנושית. רוב התוכן ההיסטורי עדיין זמין באנגלית בלבד.';

  @override
  String get aboutOfflineAccessTooltip => 'מידע על גישה ללא חיבור לאינטרנט';

  @override
  String get brandSemantics => 'PastVoy, חוקרים את העבר. חווים את ההיסטוריה.';

  @override
  String get featuredDestinations => 'יעדים נבחרים';

  @override
  String get viewAll => 'הצגת הכול';

  @override
  String get discoverHistoricalDestinations => 'גילוי יעדים היסטוריים';

  @override
  String get homeEyebrow => 'בקצב שלך · עובד גם במצב לא מקוון';

  @override
  String get homeTagline => 'חוקרים את העבר. חווים את ההיסטוריה.';

  @override
  String get homeDescription =>
      'גלו מקומות, הכירו את ההקשר שלהם וצפו בהדגמה לאופן שבו PastVoy יכולה להמחיש סיפורים שנבדקו.';

  @override
  String get searchHistoricalDestinationsSemantics => 'חיפוש יעדים היסטוריים';

  @override
  String get homeSearchPrompt => 'לאן תרצו לצאת למסע?';

  @override
  String get offlineByDesign => 'תוכנן לפעול ללא חיבור לאינטרנט';

  @override
  String get offlineCurrentCapabilities =>
      'פרופילי יעדים, פנורמות סינתטיות ואינטראקטיביות, קריינות, כתוביות, תמלילים ופרטי מקור כלולים בגרסת הקורס הראשונית. אין צורך בכניסה לחשבון, ב־GPS, בחשבון ענן או בחיבור לרשת.';

  @override
  String get offlineFutureCapabilities =>
      'מפות, חבילות תוכן להורדה, הדרכת בינה מלאכותית בזמן אמת ושחזורים שעברו בדיקה היסטורית מתוכננים לעתיד ואינם זמינים בגרסה זו.';

  @override
  String get discoverTitle => 'גילוי';

  @override
  String get discoverHeading => 'מצאו את הסיפור הבא שלכם';

  @override
  String get discoverDisclosure =>
      'עיינו בפרופילי הדגמה מקומיים. הסיפורים ההיסטוריים עדיין לא אושרו לפרסום.';

  @override
  String get searchDestinationsLabel => 'חיפוש יעדים';

  @override
  String get searchDestinationsHint => 'שם או מיקום';

  @override
  String get clearSearchTooltip => 'ניקוי החיפוש';

  @override
  String get categoryLabel => 'קטגוריה';

  @override
  String get categoryAncientCities => 'ערים עתיקות';

  @override
  String get categoryArchitecture => 'אדריכלות';

  @override
  String get categoryArchaeology => 'ארכאולוגיה';

  @override
  String get allLabel => 'הכול';

  @override
  String get countryLabel => 'מדינה';

  @override
  String get allCountries => 'כל המדינות';

  @override
  String destinationResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count יעדים',
      one: 'יעד אחד',
      zero: 'לא נמצאו יעדים',
    );
    return '$_temp0';
  }

  @override
  String get noDestinationsFound => 'לא נמצאו יעדים';

  @override
  String get emptyDestinationGuidance => 'נסו חיפוש אחר או אפסו את המסננים.';

  @override
  String get resetFilters => 'איפוס המסננים';

  @override
  String get explore => 'לגלות';

  @override
  String get demoContentBadge => 'תוכן להדגמה';

  @override
  String get demoContentSemantics => 'תוכן להדגמה שלא קיבל אישור היסטורי';

  @override
  String get illustratedPlaceholder => 'איור זמני';

  @override
  String illustratedPlaceholderSemantics(String destinationName) {
    return 'איור זמני עבור $destinationName';
  }

  @override
  String destinationLocation(String location, String country) {
    return '$location, $country';
  }

  @override
  String get aboutThisProfile => 'מידע על הפרופיל';

  @override
  String get demonstrationProfileDisclosure =>
      'פרופיל להדגמה: גרסת הקורס הראשונית אינה כוללת מקורות לכל טענה, בדיקה מקצועית של היסטוריון או תמונות מורשות של האתר האמיתי הזה.';

  @override
  String get availableExperiences => 'חוויות זמינות';

  @override
  String get takeMeBack => 'קחו אותי לעבר';

  @override
  String get validatingOfflineContentPack =>
      'חבילת התוכן לשימוש ללא אינטרנט נבדקת…';

  @override
  String get staticFallback => 'תצוגה סטטית חלופית';

  @override
  String get contentPackFailure =>
      'לא ניתן לטעון את חבילת התוכן הסינתטי המאומתת. לא יוצגו פנורמה או נתוני קריינות שלא אומתו.';

  @override
  String get retryValidation => 'בדיקה מחדש';

  @override
  String get syntheticInteractiveFixture => 'הדגמה סינתטית · 360° אינטראקטיבי';

  @override
  String openedFromDestinationDisclosure(String destinationName) {
    return 'החוויה נפתחה מתוך $destinationName, אך ההדגמה ההנדסית אינה מציגה את $destinationName או מקום אמיתי אחר.';
  }

  @override
  String get requestedPeriodLoadFailure => 'לא ניתן לטעון את התקופה המבוקשת.';

  @override
  String get narrationPausedForPeriodLoad =>
      'הקריינות הושהתה בזמן טעינת התקופה הבדיונית הבאה.';

  @override
  String get narrationUnavailableForPeriod =>
      'קריינות אינה זמינה לתקופה הבדיונית הזאת. התצוגה וההבהרה נשארות זמינות ללא חיבור לאינטרנט.';

  @override
  String get backToSiteDetails => 'חזרה לפרטי האתר';

  @override
  String get selectFictionalPeriod => 'בחירת תקופה בדיונית';

  @override
  String get fictionalPeriodDisclosure =>
      'ערכים סינתטיים לבדיקת הממשק בלבד. אלה אינם תאריכים ארכאולוגיים או שחזורים.';

  @override
  String get loadingSelectedPeriodSemantics =>
      'הפנורמה של התקופה הבדיונית שנבחרה נטענת';

  @override
  String get loadingSelectedPanorama => 'הפנורמה שנבחרה נטענת…';

  @override
  String get selectedState => 'נבחר';

  @override
  String get loadingState => 'בטעינה';

  @override
  String get notSelectedState => 'לא נבחר';

  @override
  String periodSemantics(String periodName, String dateLabel, String namedEra) {
    return '$periodName, $dateLabel, $namedEra';
  }

  @override
  String periodSelectedAnnouncement(String periodName) {
    return 'התקופה $periodName נבחרה. הפנורמה מוכנה.';
  }

  @override
  String periodLoadFailedAnnouncement(String periodName) {
    return 'לא ניתן לטעון את $periodName. הפנורמה הקודמת נשמרה.';
  }

  @override
  String get loadingValidatedFictionalPanorama =>
      'הפנורמה הבדיונית המאומתת נטענת…';

  @override
  String previousPanoramaRetained(String message) {
    return '$message הפנורמה הקודמת נשמרה.';
  }

  @override
  String get retry => 'ניסיון נוסף';

  @override
  String get verifiedEvidence => 'ראיות מאומתות';

  @override
  String get expertReviewedInterpretation => 'פרשנות שנבדקה בידי מומחה';

  @override
  String get unreviewedSyntheticDemonstration => 'הדגמה סינתטית שלא נבדקה';

  @override
  String get aiGeneratedSyntheticFixture =>
      'הדגמה סינתטית שנוצרה באמצעות בינה מלאכותית';

  @override
  String periodReviewSummary(String confidence, String reviewStatus) {
    return '$confidence · $reviewStatus';
  }

  @override
  String get validatedProvenance => 'מקור התוכן אומת';

  @override
  String validatedAssetCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count נכסים מובנים עברו את בדיקות גודל הקובץ ו־SHA-256.',
      one: 'נכס מובנה אחד עבר את בדיקות גודל הקובץ ו־SHA-256.',
    );
    return '$_temp0';
  }

  @override
  String packReviewSummary(String packId, String reviewStatus) {
    return 'חבילה: $packId · מצב הבדיקה: $reviewStatus';
  }

  @override
  String evidenceConfidenceLabel(String confidence) {
    return 'רמת הביטחון בראיות: $confidence';
  }

  @override
  String licenseLabel(String licenseName) {
    return 'רישיון: $licenseName';
  }

  @override
  String attributionLabel(String attribution) {
    return 'ייחוס: $attribution';
  }

  @override
  String get offlineExperienceDisclosure =>
      'זמין ללא חיבור לאינטרנט: הפנורמה, התצוגה החלופית, הקריינות, הכתוביות, התמליל ונתוני המקור כלולים בחבילה ונבדקים לפני השימוש.';

  @override
  String get staticPanoramaSemantics => 'תצוגה סטטית חלופית של פנורמה סינתטית';

  @override
  String get interactivePanoramaSemantics =>
      'פנורמה סינתטית ואינטראקטיבית ב־360 מעלות. יש לגרור כדי לסובב ולצבוט כדי לשנות את גודל התצוגה.';

  @override
  String get zoomOutTooltip => 'הקטנת התצוגה';

  @override
  String get resetView => 'איפוס התצוגה';

  @override
  String get zoomInTooltip => 'הגדלת התצוגה';

  @override
  String get interactiveView => 'תצוגה אינטראקטיבית';

  @override
  String get staticFallbackActive =>
      'התצוגה הסטטית החלופית פעילה. ההדגמה הסינתטית המלאה נשארת גלויה ללא פקדי תנועה.';

  @override
  String panoramaGestureInstructions(String zoom) {
    return 'גררו כדי להביט סביב · צבטו או השתמשו בפקדי שינוי הגודל · ‎$zoom×';
  }

  @override
  String get interactiveImageUnavailable => 'התמונה האינטראקטיבית אינה זמינה';

  @override
  String get interactiveImageUnavailableGuidance =>
      'אפשר להיעזר בתמליל הנגיש ובפרטי המקור שבהמשך.';

  @override
  String get loadingBundledSyntheticFixture => 'ההדגמה הסינתטית המובנית נטענת…';

  @override
  String get loadingVerifiedOfflinePanorama =>
      'הפנורמה המאומתת לשימוש ללא אינטרנט נטענת…';

  @override
  String get narrationComplete => 'הקריינות הסתיימה.';

  @override
  String get noCaptionAtPosition => 'אין כתובית בנקודה זו.';

  @override
  String get hideTranscript => 'הסתרת התמליל';

  @override
  String get fullTranscript => 'התמליל המלא';

  @override
  String get syntheticNarrationAndCaptions => 'קריינות וכתוביות סינתטיות';

  @override
  String get syntheticNarrationDisclosure =>
      'שמע הנדסי מובנה לשימוש ללא אינטרנט. הוא אינו מתאר מקום אמיתי, תקופה היסטורית או שחזור.';

  @override
  String get loadingVerifiedNarration => 'הקריינות המקומית המאומתת נטענת…';

  @override
  String get narrationUnavailable => 'הקריינות אינה זמינה.';

  @override
  String get narrationPositionSemantics => 'מיקום בקריינות';

  @override
  String narrationPositionValue(String position, String duration) {
    return '$position מתוך $duration';
  }

  @override
  String currentCaptionSemantics(String caption) {
    return 'הכתובית הנוכחית: $caption';
  }

  @override
  String get pauseNarration => 'השהיית הקריינות';

  @override
  String get replayNarration => 'השמעת הקריינות מחדש';

  @override
  String get resumeNarration => 'המשך הקריינות';

  @override
  String get playNarration => 'השמעת הקריינות';

  @override
  String get backFiveSeconds => 'חזרה 5 שניות';

  @override
  String get forwardFiveSeconds => 'דילוג 5 שניות קדימה';

  @override
  String get askPastVoy => 'שאלו את PastVoy';

  @override
  String get offlineDemoNotLiveAi =>
      'הדגמה ללא אינטרנט · לא בינה מלאכותית בזמן אמת';

  @override
  String get askPastVoyDisclosure =>
      'גלו הסברים המקושרים למקורות עבור ההדגמה הסינתטית. השאלות נשארות במכשיר ומותאמות לתשובות לימודיות שהוגדרו מראש.';

  @override
  String get openAskPastVoy => 'פתיחת שאלו את PastVoy';

  @override
  String get guideQuestionSemantics =>
      'שאלה עבור ההדגמה של PastVoy ללא חיבור לאינטרנט';

  @override
  String get guideQuestionLabel => 'שאלה על החוויה הזאת';

  @override
  String get guideQuestionHint => 'אילו פרטים אומתו מבחינה היסטורית?';

  @override
  String get suggestedQuestions => 'שאלות מוצעות';

  @override
  String get findOfflineAnswer => 'מציאת תשובה ללא חיבור לאינטרנט';

  @override
  String get findingOfflineAnswerSemantics =>
      'מתבצע חיפוש אחר תשובה המקושרת למקור וללא חיבור לאינטרנט';

  @override
  String get noGuideAnswerSelectedSemantics => 'עדיין לא נבחרה תשובה של המדריך';

  @override
  String get guideEmptyState =>
      'בחרו שאלה מוצעת או הזינו שאלה משלכם. לשאלות שאינן נתמכות יוצג הסבר זהיר במקום ניחוש.';

  @override
  String get tryAgain => 'ניסיון נוסף';

  @override
  String get offlineGuideAnswerSemantics => 'תשובת המדריך ללא חיבור לאינטרנט';

  @override
  String get unsupportedQuestionResponseSemantics => 'מענה לשאלה שאינה נתמכת';

  @override
  String get offlineAnswer => 'תשובה ללא חיבור לאינטרנט';

  @override
  String get historicalUncertainty => 'אי־ודאות היסטורית';

  @override
  String get sources => 'מקורות';

  @override
  String sourceMetadataDisclosure(String locator) {
    return '$locator · נתונים הנדסיים, לא ראיה היסטורית';
  }

  @override
  String get guideGenericFailure =>
      'המדריך ללא חיבור לאינטרנט אינו יכול להשיב כעת. לא נוצרה טענה היסטורית.';

  @override
  String get guideEmptyQuestionError => 'יש להזין תחילה שאלה.';

  @override
  String guideQuestionTooLongError(int maxLength) {
    return 'יש להגביל את השאלה ל־$maxLength תווים.';
  }

  @override
  String get guideUnsupportedCharactersError =>
      'השאלה מכילה תווים שאינם נתמכים.';

  @override
  String get settingsTitle => 'הגדרות';

  @override
  String get settingsTooltip => 'פתיחת ההגדרות';

  @override
  String get settingsLanguageSection => 'שפה';

  @override
  String get settingsLanguageTile => 'שפת האפליקציה';

  @override
  String get settingsCaptionsNarrationSection => 'כתוביות והקראה';

  @override
  String get settingsCaptions => 'הצגת כתוביות';

  @override
  String get settingsCaptionsDescription =>
      'הצגת הכתובית הנוכחית מתחת לפקדי ההקראה.';

  @override
  String get settingsNarrationAutoplay => 'הפעלת ההקראה באופן אוטומטי';

  @override
  String get settingsNarrationAutoplayDescription =>
      'ההקראה תתחיל מיד כשהחוויה מסיימת להיטען.';

  @override
  String get settingsTranscriptDefault => 'פתיחת התמליל המלא כברירת מחדל';

  @override
  String get settingsTranscriptDefaultDescription =>
      'הצגת טקסט ההקראה המלא ללא הקשה נוספת.';

  @override
  String get settingsMotionSection => 'תנועה';

  @override
  String get settingsReducedMotion => 'הפחתת תנועה';

  @override
  String get settingsReducedMotionDescription =>
      'ביטול מעברי מסך ואנימציות דקורטיביות. גם הגדרת המכשיר שלך מכובדת.';

  @override
  String get settingsAppearanceSection => 'מראה';

  @override
  String get settingsAppearanceSystem => 'מערכת';

  @override
  String get settingsAppearanceLight => 'בהיר';

  @override
  String get settingsAppearanceDark => 'כהה';

  @override
  String get settingsAccountSection => 'חשבון';

  @override
  String settingsSignedInAs(String username) {
    return 'מחובר בתור $username';
  }

  @override
  String get settingsLogout => 'התנתקות';

  @override
  String get settingsSavedLocally => 'ההעדפות נשמרות במכשיר זה.';

  @override
  String get loginTitle => 'ברוך שובך';

  @override
  String get loginSubtitle => 'התחבר כדי להמשיך את המסע שלך בהיסטוריה.';

  @override
  String get loginUsernameLabel => 'שם משתמש';

  @override
  String get loginPasswordLabel => 'סיסמה';

  @override
  String get loginUsernameRequired => 'הזן את שם המשתמש שלך.';

  @override
  String get loginPasswordRequired => 'הזן את הסיסמה שלך.';

  @override
  String get loginShowPassword => 'הצגת הסיסמה';

  @override
  String get loginHidePassword => 'הסתרת הסיסמה';

  @override
  String get loginSubmit => 'התחברות';

  @override
  String get loginSigningIn => 'מתחבר…';

  @override
  String get loginInvalidCredentials => 'שם המשתמש או הסיסמה שגויים.';

  @override
  String get loginRateLimited => 'יותר מדי ניסיונות. המתן כמה דקות ונסה שוב.';

  @override
  String get loginServiceUnavailable =>
      'לא ניתן להגיע לשירות ההתחברות. בדוק את החיבור ונסה שוב.';

  @override
  String get loginNotConfigured =>
      'ההתחברות אינה מוגדרת בגרסה זו. בקש מבעל הפרויקט את הגדרות ההפעלה.';

  @override
  String get loginDemoModeNotice =>
      'מצב הדגמה: פרטי ההתחברות נבדקים במכשיר זה. זו אינה בקרת גישה מאובטחת.';

  @override
  String get loginDevelopmentServerNotice =>
      'שרת פיתוח ב־HTTP: פרטי ההתחברות מאומתים בשרת, אך החיבור אינו מוצפן.';

  @override
  String get loginSecureServerNotice =>
      'פרטי ההתחברות מאומתים בשרת ההתחברות של PastVoy דרך HTTPS.';

  @override
  String get loginPrivateAccessNotice =>
      'הדגמה פרטית. הגישה מוגבלת לבעל הפרויקט.';

  @override
  String get lockTitle => 'PastVoy נעול';

  @override
  String get lockUnlock => 'ביטול נעילה';

  @override
  String get lockPasswordPrompt => 'הזן את הסיסמה שלך כדי לבטל את הנעילה.';

  @override
  String lockCountdown(int seconds) {
    return 'ננעל בעוד $seconds שניות. גע במסך כדי להישאר.';
  }

  @override
  String get settingsSecuritySection => 'אבטחה';

  @override
  String get settingsAutoLock => 'נעילה אוטומטית';

  @override
  String settingsAutoLockDescription(String duration) {
    return 'נעילת PastVoy לאחר זמן זה ללא פעילות. כעת: $duration.';
  }

  @override
  String get autoLock10Seconds => '10 שניות';

  @override
  String get autoLock30Seconds => '30 שניות';

  @override
  String get autoLock1Minute => 'דקה אחת';

  @override
  String get autoLock5Minutes => '5 דקות';
}
