// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'PastVoy';

  @override
  String get languageSelectorTooltip => 'Choose language';

  @override
  String get languageSelectorTitle => 'Language';

  @override
  String get systemLanguage => 'Use device language';

  @override
  String get translationCoverageNotice =>
      'Language foundation preview: most interface and historical content remains in English. Translations require human review.';

  @override
  String get aboutOfflineAccessTooltip => 'About offline access';

  @override
  String get brandSemantics => 'PastVoy, Explore the Past. Experience History.';

  @override
  String get featuredDestinations => 'Featured destinations';

  @override
  String get viewAll => 'View all';

  @override
  String get discoverHistoricalDestinations =>
      'Discover historical destinations';

  @override
  String get homeEyebrow => 'EXPLORE AT YOUR PACE · NO SIGN-IN';

  @override
  String get homeTagline => 'Explore the Past. Experience History.';

  @override
  String get homeDescription =>
      'Discover places, understand their context, and preview how PastVoy can bring reviewed stories to life.';

  @override
  String get searchHistoricalDestinationsSemantics =>
      'Search historical destinations';

  @override
  String get homeSearchPrompt => 'Where do you want to explore?';

  @override
  String get offlineByDesign => 'Offline by design';

  @override
  String get offlineCurrentCapabilities =>
      'Destination profiles, interactive synthetic panoramas, narration, captions, transcripts, and provenance details are bundled in this Course MVP. No login, GPS, cloud account, or network request is required.';

  @override
  String get offlineFutureCapabilities =>
      'Maps, downloaded content packs, live AI guidance, and historically reviewed reconstructions are future work and are not available in this build.';

  @override
  String get discoverTitle => 'Discover';

  @override
  String get discoverHeading => 'Find your next story';

  @override
  String get discoverDisclosure =>
      'Browse local demonstration profiles. Historical narratives are not yet approved for release.';

  @override
  String get searchDestinationsLabel => 'Search destinations';

  @override
  String get searchDestinationsHint => 'Name or location';

  @override
  String get clearSearchTooltip => 'Clear search';

  @override
  String get categoryLabel => 'Category';

  @override
  String get categoryAncientCities => 'Ancient cities';

  @override
  String get categoryArchitecture => 'Architecture';

  @override
  String get categoryArchaeology => 'Archaeology';

  @override
  String get allLabel => 'All';

  @override
  String get countryLabel => 'Country';

  @override
  String get allCountries => 'All countries';

  @override
  String destinationResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count destinations',
      one: '1 destination',
      zero: '0 destinations',
    );
    return '$_temp0';
  }

  @override
  String get noDestinationsFound => 'No destinations found';

  @override
  String get emptyDestinationGuidance =>
      'Try a different search or reset the filters.';

  @override
  String get resetFilters => 'Reset filters';

  @override
  String get explore => 'Explore';

  @override
  String get demoContentBadge => 'DEMO CONTENT';

  @override
  String get demoContentSemantics =>
      'Demonstration content, not historically approved';

  @override
  String get illustratedPlaceholder => 'ILLUSTRATED PLACEHOLDER';

  @override
  String illustratedPlaceholderSemantics(String destinationName) {
    return 'Illustrated placeholder for $destinationName';
  }

  @override
  String destinationLocation(String location, String country) {
    return '$location, $country';
  }

  @override
  String get aboutThisProfile => 'About this profile';

  @override
  String get demonstrationProfileDisclosure =>
      'Demonstration profile: the historical text has no claim-level sources or qualified historical review yet. Photos are openly licensed from Wikimedia Commons and credited on this page.';

  @override
  String get availableExperiences => 'Available experiences';

  @override
  String get takeMeBack => 'Take Me Back';

  @override
  String get validatingOfflineContentPack => 'Validating offline content pack…';

  @override
  String get staticFallback => 'Static fallback';

  @override
  String get contentPackFailure =>
      'The verified synthetic content pack could not be loaded. No unvalidated panorama or narration data will be displayed.';

  @override
  String get retryValidation => 'Retry validation';

  @override
  String get syntheticInteractiveFixture =>
      'SYNTHETIC FIXTURE · INTERACTIVE 360°';

  @override
  String openedFromDestinationDisclosure(String destinationName) {
    return 'Opened from $destinationName, but this engineering fixture does not depict $destinationName or any real place.';
  }

  @override
  String get requestedPeriodLoadFailure =>
      'The requested period could not load.';

  @override
  String get narrationPausedForPeriodLoad =>
      'Narration paused while the next fictional period loads.';

  @override
  String get narrationUnavailableForPeriod =>
      'Narration is not available for this fictional period. The visual and disclosure remain available offline.';

  @override
  String get backToSiteDetails => 'Back to site details';

  @override
  String get selectFictionalPeriod => 'Select a fictional period';

  @override
  String get fictionalPeriodDisclosure =>
      'Synthetic UI test values only. They are not archaeological dates or reconstructions.';

  @override
  String get loadingSelectedPeriodSemantics =>
      'Loading selected fictional period panorama';

  @override
  String get loadingSelectedPanorama => 'Loading selected panorama…';

  @override
  String get selectedState => 'Selected';

  @override
  String get loadingState => 'Loading';

  @override
  String get notSelectedState => 'Not selected';

  @override
  String periodSemantics(String periodName, String dateLabel, String namedEra) {
    return '$periodName, $dateLabel, $namedEra';
  }

  @override
  String periodSelectedAnnouncement(String periodName) {
    return '$periodName selected. Panorama ready.';
  }

  @override
  String periodLoadFailedAnnouncement(String periodName) {
    return 'Could not load $periodName. Previous panorama retained.';
  }

  @override
  String get loadingValidatedFictionalPanorama =>
      'Loading validated fictional panorama…';

  @override
  String previousPanoramaRetained(String message) {
    return '$message Previous panorama retained.';
  }

  @override
  String get retry => 'Retry';

  @override
  String get verifiedEvidence => 'Verified evidence';

  @override
  String get expertReviewedInterpretation => 'Expert-reviewed interpretation';

  @override
  String get unreviewedSyntheticDemonstration =>
      'Unreviewed synthetic demonstration';

  @override
  String get aiGeneratedSyntheticFixture => 'AI-generated synthetic fixture';

  @override
  String periodReviewSummary(String confidence, String reviewStatus) {
    return '$confidence · $reviewStatus';
  }

  @override
  String get validatedProvenance => 'Validated provenance';

  @override
  String validatedAssetCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bundled assets passed byte-length and SHA-256 checks.',
      one: '1 bundled asset passed byte-length and SHA-256 checks.',
    );
    return '$_temp0';
  }

  @override
  String packReviewSummary(String packId, String reviewStatus) {
    return 'Pack: $packId · Review status: $reviewStatus';
  }

  @override
  String evidenceConfidenceLabel(String confidence) {
    return 'Evidence confidence: $confidence';
  }

  @override
  String licenseLabel(String licenseName) {
    return 'License: $licenseName';
  }

  @override
  String attributionLabel(String attribution) {
    return 'Attribution: $attribution';
  }

  @override
  String get offlineExperienceDisclosure =>
      'Available offline: panorama, fallback, narration, captions, transcript, and provenance metadata are bundled and integrity-checked before use.';

  @override
  String get staticPanoramaSemantics => 'Static synthetic panorama fallback';

  @override
  String get interactivePanoramaSemantics =>
      'Interactive synthetic 360 degree panorama. Drag to rotate and pinch to zoom.';

  @override
  String get zoomOutTooltip => 'Zoom out';

  @override
  String get resetView => 'Reset view';

  @override
  String get zoomInTooltip => 'Zoom in';

  @override
  String get interactiveView => 'Interactive view';

  @override
  String get staticFallbackActive =>
      'Static fallback is active. The full synthetic fixture remains visible without motion controls.';

  @override
  String panoramaGestureInstructions(String zoom) {
    return 'Drag to look around · Pinch or use zoom controls · $zoom×';
  }

  @override
  String get interactiveImageUnavailable => 'Interactive image unavailable';

  @override
  String get interactiveImageUnavailableGuidance =>
      'Use the accessible transcript and provenance details below.';

  @override
  String get loadingBundledSyntheticFixture =>
      'Loading the bundled synthetic fixture…';

  @override
  String get loadingVerifiedOfflinePanorama =>
      'Loading verified offline panorama…';

  @override
  String get narrationComplete => 'Narration complete.';

  @override
  String get noCaptionAtPosition => 'No caption at this position.';

  @override
  String get hideTranscript => 'Hide transcript';

  @override
  String get fullTranscript => 'Full transcript';

  @override
  String get syntheticNarrationAndCaptions =>
      'Synthetic narration and captions';

  @override
  String get syntheticNarrationDisclosure =>
      'Bundled offline engineering audio. It describes no real place, historical period, or reconstruction.';

  @override
  String get loadingVerifiedNarration => 'Loading verified local narration…';

  @override
  String get narrationUnavailable => 'Narration is unavailable.';

  @override
  String get narrationPositionSemantics => 'Narration position';

  @override
  String narrationPositionValue(String position, String duration) {
    return '$position of $duration';
  }

  @override
  String currentCaptionSemantics(String caption) {
    return 'Current caption: $caption';
  }

  @override
  String get pauseNarration => 'Pause narration';

  @override
  String get replayNarration => 'Replay narration';

  @override
  String get resumeNarration => 'Resume narration';

  @override
  String get playNarration => 'Play narration';

  @override
  String get backFiveSeconds => 'Back 5 seconds';

  @override
  String get forwardFiveSeconds => 'Forward 5 seconds';

  @override
  String get askPastVoy => 'Ask PastVoy';

  @override
  String get offlineDemoNotLiveAi => 'OFFLINE DEMO · NOT LIVE AI';

  @override
  String get askPastVoyDisclosure =>
      'Explore source-linked explanations for this synthetic fixture. Questions stay on this device and are matched to predefined educational answers.';

  @override
  String get openAskPastVoy => 'Open Ask PastVoy';

  @override
  String get guideQuestionSemantics =>
      'Question for the offline PastVoy demonstration';

  @override
  String get guideQuestionLabel => 'Ask about this experience';

  @override
  String get guideQuestionHint => 'Which details are historically verified?';

  @override
  String get suggestedQuestions => 'Suggested questions';

  @override
  String get findOfflineAnswer => 'Find offline answer';

  @override
  String get findingOfflineAnswerSemantics =>
      'Finding a source-linked offline answer';

  @override
  String get noGuideAnswerSelectedSemantics => 'No guide answer selected yet';

  @override
  String get guideEmptyState =>
      'Choose a suggested question or enter your own. Unsupported questions receive a safe explanation instead of a guess.';

  @override
  String get tryAgain => 'Try again';

  @override
  String get offlineGuideAnswerSemantics => 'Offline guide answer';

  @override
  String get unsupportedQuestionResponseSemantics =>
      'Unsupported question response';

  @override
  String get offlineAnswer => 'Offline answer';

  @override
  String get historicalUncertainty => 'Historical uncertainty';

  @override
  String get sources => 'Sources';

  @override
  String sourceMetadataDisclosure(String locator) {
    return '$locator · Engineering metadata, not historical evidence';
  }

  @override
  String get guideGenericFailure =>
      'The offline guide could not answer right now. No historical claim was generated.';

  @override
  String get guideEmptyQuestionError => 'Enter a question first.';

  @override
  String guideQuestionTooLongError(int maxLength) {
    return 'Keep the question under $maxLength characters.';
  }

  @override
  String get guideUnsupportedCharactersError =>
      'The question contains unsupported characters.';

  @override
  String get savedDestinations => 'Saved destinations';

  @override
  String get saveDestination => 'Save destination';

  @override
  String get removeSavedDestination => 'Remove saved destination';

  @override
  String get savedDestinationsEmpty =>
      'No saved destinations yet. Open a destination to save it.';

  @override
  String get savedDestinationsOffline =>
      'Already available local content can be opened offline.';

  @override
  String get savedDestinationsUnavailable =>
      'Saved destinations could not be loaded.';

  @override
  String get savedDestinationWriteFailed =>
      'The change could not be saved. Please try again.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsTooltip => 'Open settings';

  @override
  String get settingsGeneralSection => 'General';

  @override
  String get settingsLanguage => 'App language';

  @override
  String get settingsDisplaySection => 'Display and accessibility';

  @override
  String get settingsTextSize => 'Text size';

  @override
  String get textSizeStandard => 'Standard';

  @override
  String get textSizeLarge => 'Large';

  @override
  String get textSizeExtraLarge => 'Extra large';

  @override
  String get settingsTextSizePreview =>
      'Preview: Explore the past at a size that is comfortable for you.';

  @override
  String get settingsReduceMotion => 'Reduce motion';

  @override
  String get settingsReduceMotionSubtitle =>
      'Turn off page and panel animations';

  @override
  String get settingsAboutSection => 'About';

  @override
  String get settingsAboutBody =>
      'Course MVP, version 1.0.0. Built by Hady Amasha and Reem Abbas for the Smart Mobile App Development course.';

  @override
  String get settingsSaveFailed =>
      'This setting could not be saved. Please try again.';

  @override
  String get quizStart => 'Test your knowledge';

  @override
  String quizTitle(String destination) {
    return '$destination quiz';
  }

  @override
  String quizQuestionProgress(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String get quizCorrect => 'Correct!';

  @override
  String quizIncorrect(String answer) {
    return 'Not quite. The correct answer is: $answer';
  }

  @override
  String get quizNext => 'Next question';

  @override
  String get quizSeeResults => 'See results';

  @override
  String get quizResultTitle => 'Quiz complete';

  @override
  String quizScore(int score, int total) {
    return 'You scored $score out of $total';
  }

  @override
  String get quizNewBest => 'New personal best!';

  @override
  String quizBestScore(int score, int total) {
    return 'Your best: $score out of $total';
  }

  @override
  String get quizTryAgain => 'Try again';

  @override
  String get quizBackToDestination => 'Back to destination';

  @override
  String get quizDisclosure =>
      'Questions are in English and use widely documented general facts. They are a learning aid, not a reviewed historical claim.';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingGetStarted => 'Get started';

  @override
  String get onboardingDiscoverTitle => 'Discover historical places';

  @override
  String get onboardingDiscoverBody =>
      'Browse curated destinations, search by name and filter by category or country. No account is needed.';

  @override
  String get onboardingTakeMeBackTitle => 'Take Me Back';

  @override
  String get onboardingTakeMeBackBody =>
      'Step into an interactive 360° scene, listen to narration and follow captions and a transcript.';

  @override
  String get onboardingRememberTitle => 'Learn, save and remember';

  @override
  String get onboardingRememberBody =>
      'Save places, test yourself with a quiz and keep personal visit notes. Everything works offline.';

  @override
  String onboardingPageIndicator(int current, int total) {
    return 'Page $current of $total';
  }

  @override
  String get settingsShowIntro => 'Show introduction again';

  @override
  String get yourJourneyTitle => 'Your journey';

  @override
  String get visitNotesTitle => 'My visit notes';

  @override
  String visitNotesOpen(int count) {
    return 'My visit notes ($count)';
  }

  @override
  String get visitNotesEmptyForPlace =>
      'You have not written anything about this place yet.';

  @override
  String get visitNotesAdd => 'Add note';

  @override
  String get visitNotesEdit => 'Edit note';

  @override
  String get visitNotesHint => 'What did you see, feel or learn here?';

  @override
  String get visitNotesSave => 'Save';

  @override
  String get visitNotesDelete => 'Delete note';

  @override
  String get visitNotesSaved => 'Note saved';

  @override
  String get visitNotesDeleted => 'Note deleted';

  @override
  String get visitNotesSaveFailed =>
      'The note could not be saved. Please try again.';

  @override
  String get visitNotesListEmpty =>
      'No visit notes yet. Open a destination and add your first note.';

  @override
  String get visitNotesPrivacy =>
      'Notes stay on this device only and are never uploaded.';

  @override
  String get recentlyViewedTitle => 'Recently viewed';

  @override
  String get recentlyViewedClear => 'Clear history';

  @override
  String get recentlyViewedEmpty => 'Destinations you open will appear here.';

  @override
  String get settingsLanguageSection => 'Language';

  @override
  String get settingsLanguageTile => 'App language';

  @override
  String get settingsCaptionsNarrationSection => 'Captions and narration';

  @override
  String get settingsCaptions => 'Show captions';

  @override
  String get settingsCaptionsDescription =>
      'Display the current caption under the narration controls.';

  @override
  String get settingsNarrationAutoplay => 'Start narration automatically';

  @override
  String get settingsNarrationAutoplayDescription =>
      'Play the narration as soon as an experience finishes loading.';

  @override
  String get settingsTranscriptDefault => 'Open the full transcript by default';

  @override
  String get settingsTranscriptDefaultDescription =>
      'Show the complete narration text without an extra tap.';

  @override
  String get settingsMotionSection => 'Motion';

  @override
  String get settingsReducedMotion => 'Reduce motion';

  @override
  String get settingsReducedMotionDescription =>
      'Turn off screen transitions and decorative animation. Your device setting is also respected.';

  @override
  String get settingsAppearanceSection => 'Appearance';

  @override
  String get settingsAppearanceSystem => 'System';

  @override
  String get settingsAppearanceLight => 'Light';

  @override
  String get settingsAppearanceDark => 'Dark';

  @override
  String get settingsAccountSection => 'Account';

  @override
  String settingsSignedInAs(String username) {
    return 'Signed in as $username';
  }

  @override
  String get settingsLogout => 'Log out';

  @override
  String get settingsSavedLocally => 'Preferences are saved on this device.';

  @override
  String get loginTitle => 'Welcome back';

  @override
  String get loginSubtitle =>
      'Sign in to continue your journey through history.';

  @override
  String get loginUsernameLabel => 'Username';

  @override
  String get loginPasswordLabel => 'Password';

  @override
  String get loginUsernameRequired => 'Enter your username.';

  @override
  String get loginPasswordRequired => 'Enter your password.';

  @override
  String get loginShowPassword => 'Show password';

  @override
  String get loginHidePassword => 'Hide password';

  @override
  String get loginSubmit => 'Sign in';

  @override
  String get loginSigningIn => 'Signing in…';

  @override
  String get loginInvalidCredentials =>
      'The username or password is incorrect.';

  @override
  String get loginRateLimited =>
      'Too many attempts. Wait a few minutes and try again.';

  @override
  String get loginServiceUnavailable =>
      'The sign-in service could not be reached. Check your connection and try again.';

  @override
  String get loginNotConfigured =>
      'Sign-in is not configured for this build. Ask the project owner for the launch settings.';

  @override
  String get loginDemoModeNotice =>
      'Demonstration mode: credentials are checked on this device. This is not secure access control.';

  @override
  String get loginDevelopmentServerNotice =>
      'Development server over HTTP: credentials are verified by the server, but the connection is not encrypted.';

  @override
  String get loginSecureServerNotice =>
      'Credentials are verified by the PastVoy sign-in server over HTTPS.';

  @override
  String get loginPrivateAccessNotice =>
      'Private demonstration. Access is limited to the project owner.';

  @override
  String get lockTitle => 'PastVoy Locked';

  @override
  String get lockUnlock => 'Unlock';

  @override
  String get lockPasswordPrompt => 'Enter your password to unlock.';

  @override
  String lockCountdown(int seconds) {
    return 'Locking in $seconds s. Touch the screen to stay.';
  }

  @override
  String get settingsSecuritySection => 'Security';

  @override
  String get settingsAutoLock => 'Auto-lock';

  @override
  String settingsAutoLockDescription(String duration) {
    return 'Lock PastVoy after this much inactivity. Current: $duration.';
  }

  @override
  String get autoLock10Seconds => '10 seconds';

  @override
  String get autoLock30Seconds => '30 seconds';

  @override
  String get autoLock1Minute => '1 minute';

  @override
  String get autoLock5Minutes => '5 minutes';

  @override
  String destinationPhotoSemantics(String destinationName) {
    return 'Photo of $destinationName';
  }

  @override
  String photoCredit(String credit) {
    return 'Photo: $credit';
  }

  @override
  String get video360Badge => '360° VIDEO';

  @override
  String get video360Title => 'Step inside in 360°';

  @override
  String video360Body(String channel) {
    return 'A real 360° film by $channel. Drag the picture or turn your phone to look around.';
  }

  @override
  String get watch360Video => 'Watch 360° video';

  @override
  String video360Unavailable(String url) {
    return 'Couldn\'t open the video. You can find it at $url';
  }

  @override
  String get autoLockOff => 'Off';

  @override
  String get timeTravelTitle => 'Travel back in time';

  @override
  String get timeTravelBody =>
      'A short film with spoken history, then a 360° view where you switch between periods.';

  @override
  String get playTimeTravelFilm => 'Play the film';

  @override
  String get skipToPanorama => 'Skip to 360°';

  @override
  String get replayFilm => 'Replay';

  @override
  String get closeFilm => 'Close';

  @override
  String get aiReconstruction => 'AI reconstruction';

  @override
  String get panoramaNotGenerated =>
      'The 360° image for this period hasn\'t been generated yet.';

  @override
  String get dragToLookAround => 'Drag to look around';

  @override
  String get timeTravelBadge => 'TIME TRAVEL 360°';

  @override
  String get narrationVoice => 'Narration language';

  @override
  String get narrationSoundOff => 'Turn narration off';

  @override
  String get narrationSoundOn => 'Turn narration on';

  @override
  String narrationVoiceMissing(String language) {
    return 'This phone has no $language voice yet.';
  }

  @override
  String get installVoice => 'Install';

  @override
  String get view360 => '360° view';

  @override
  String get settingsNarrationSpeed => 'Narration speed';

  @override
  String get settingsNarrationSpeedDescription =>
      'How fast the film narrator speaks.';

  @override
  String get narrationSpeedSlow => 'Slow';

  @override
  String get narrationSpeedNormal => 'Normal';

  @override
  String get narrationSpeedFast => 'Fast';

  @override
  String get getDirections => 'Get directions';

  @override
  String get directionsUnavailable => 'Couldn\'t open maps on this phone.';

  @override
  String get shareDestination => 'Share';

  @override
  String shareDestinationText(String name, String location, String link) {
    return 'Discover $name in $location with PastVoy. $link';
  }

  @override
  String get shareCopied => 'Copied to share';

  @override
  String get visitedToggle => 'I\'ve been here';

  @override
  String get visitedMarked => 'Visited';

  @override
  String visitedProgress(int count, int total) {
    return 'Visited $count of $total places';
  }

  @override
  String get visitedSaveFailed => 'Couldn\'t save. Try again.';

  @override
  String get quizReviewTitle => 'Review your answers';

  @override
  String quizYourAnswer(String answer) {
    return 'Your answer: $answer';
  }

  @override
  String quizCorrectAnswer(String answer) {
    return 'Correct answer: $answer';
  }

  @override
  String get visitNotesSearchHint => 'Search your notes';

  @override
  String get visitNotesNoMatches => 'No notes match your search.';

  @override
  String get placeGuideIntro =>
      'Ask about this place. Answers come from the history saved in the app. This is not live AI.';

  @override
  String get placeGuideQuestion => 'Your question';

  @override
  String get placeGuidePeriods => 'Or choose a period';

  @override
  String get placeGuideNoMatch =>
      'The app has no saved fact about that. Try other words or choose a period.';

  @override
  String get sitesMapTitle => 'Map of all places';

  @override
  String get sitesMapHint =>
      'Tap a marker to choose a place. Tap a number to zoom in.';

  @override
  String get sitesMapCredit => 'Map data: Natural Earth';

  @override
  String quizPractiseMistakes(int count) {
    return 'Practise your mistakes ($count)';
  }

  @override
  String get quizPracticeRound =>
      'Practice round: does not change your best score';

  @override
  String get toolboxTitle => 'Travel tools';

  @override
  String get toolboxLearn => 'Learn';

  @override
  String get toolboxPlan => 'Plan';

  @override
  String get toolboxMine => 'My progress';

  @override
  String get dailyFactTitle => 'History fact of the day';

  @override
  String get historySearchTitle => 'Search all history';

  @override
  String get historySearchHint => 'A word, name or year';

  @override
  String get historySearchEmpty => 'No facts match your search.';

  @override
  String get sortLabel => 'Sort places';

  @override
  String get sortSuggested => 'Suggested';

  @override
  String get sortName => 'Name';

  @override
  String get sortCountry => 'Country';

  @override
  String get sortOldest => 'Oldest first';

  @override
  String get nearbyTitle => 'Nearest places';

  @override
  String distanceKm(String km) {
    return '$km km';
  }

  @override
  String get compareTitle => 'Compare two places';

  @override
  String get compareFirst => 'First place';

  @override
  String get compareSecond => 'Second place';

  @override
  String get comparePeriod => 'Period';

  @override
  String get compareDistance => 'Distance between them';

  @override
  String get sitesTimelineTitle => 'Timeline of all places';

  @override
  String get flashcardsTitle => 'Flashcards';

  @override
  String get flashcardsShow => 'Show answer';

  @override
  String get flashcardsKnow => 'I knew it';

  @override
  String get flashcardsAgain => 'Show it again later';

  @override
  String flashcardsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cards left',
      one: '1 card left',
    );
    return '$_temp0';
  }

  @override
  String get flashcardsDone => 'You know all the cards!';

  @override
  String get mixedQuizTitle => 'Mixed quiz: 10 questions';

  @override
  String get quizHistoryTitle => 'Quiz history';

  @override
  String get quizHistoryEmpty => 'Finish a quiz to see it here.';

  @override
  String get quizHistoryClear => 'Clear quiz history';

  @override
  String get visitDateAdd => 'Add the date of your visit';

  @override
  String visitDateOn(String date) {
    return 'Visited on $date';
  }

  @override
  String get ratingTitle => 'My rating';

  @override
  String ratingStars(int count) {
    return '$count out of 5 stars';
  }

  @override
  String get badgesTitle => 'Badges';

  @override
  String badgesProgress(int earned, int total) {
    return '$earned of $total earned';
  }

  @override
  String get badgeFirstVisit => 'Visit your first place';

  @override
  String get badgeFiveVisits => 'Visit 5 places';

  @override
  String get badgeAllVisits => 'Visit every place';

  @override
  String get badgeFirstNote => 'Write your first note';

  @override
  String get badgeFirstQuiz => 'Finish your first quiz';

  @override
  String get badgePerfectQuiz => 'Answer a whole quiz correctly';

  @override
  String get badgeAllQuizzes => 'Get a full score in every quiz';

  @override
  String get badgeThreeRatings => 'Rate 3 places';

  @override
  String get tripTitle => 'Trip planner';

  @override
  String get tripEmpty => 'Add places to plan a trip.';

  @override
  String get tripAdd => 'Add a place';

  @override
  String tripTotal(String km) {
    return 'About $km km in a straight line';
  }

  @override
  String get tripShorten => 'Put in a shorter order';

  @override
  String get tripOpenMap => 'Open route in Google Maps';

  @override
  String get moveUp => 'Move up';

  @override
  String get moveDown => 'Move down';

  @override
  String get removeItem => 'Remove';

  @override
  String get packingTitle => 'Packing list';

  @override
  String get packingAdd => 'Add an item';

  @override
  String packingProgress(int done, int total) {
    return '$done of $total packed';
  }

  @override
  String get packingReset => 'Uncheck everything';

  @override
  String get packPassport => 'Passport or ID';

  @override
  String get packWater => 'Water bottle';

  @override
  String get packHat => 'Hat';

  @override
  String get packShoes => 'Walking shoes';

  @override
  String get packSunscreen => 'Sunscreen';

  @override
  String get packCharger => 'Phone charger';

  @override
  String get packMedicine => 'Personal medicine';

  @override
  String get packTickets => 'Tickets and bookings';

  @override
  String get notesExport => 'Share my notes';

  @override
  String get backupTitle => 'Back up my data';

  @override
  String get backupBody =>
      'Your notes, visits, scores and trip stay only on this phone. Copy the backup text and keep it somewhere safe, or paste it on a new phone.';

  @override
  String get backupCopy => 'Copy backup';

  @override
  String get backupCopied =>
      'Backup copied. It includes your notes, so share it with care.';

  @override
  String get backupPaste => 'Paste a backup here';

  @override
  String get backupRestore => 'Restore';

  @override
  String get backupConfirm =>
      'This replaces the notes, visits, scores and trip that are on this phone now. This cannot be undone.';

  @override
  String get backupInvalid =>
      'This is not a valid PastVoy backup. Nothing was changed.';

  @override
  String get backupRestored => 'Your data was restored.';
}
