import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_he.dart';
import 'app_localizations_it.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('he'),
    Locale('it'),
    Locale('pt'),
  ];

  /// Product display name.
  ///
  /// In en, this message translates to:
  /// **'PastVoy'**
  String get appTitle;

  /// No description provided for @languageSelectorTooltip.
  ///
  /// In en, this message translates to:
  /// **'Choose language'**
  String get languageSelectorTooltip;

  /// No description provided for @languageSelectorTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSelectorTitle;

  /// No description provided for @systemLanguage.
  ///
  /// In en, this message translates to:
  /// **'Use device language'**
  String get systemLanguage;

  /// No description provided for @translationCoverageNotice.
  ///
  /// In en, this message translates to:
  /// **'Language foundation preview: most interface and historical content remains in English. Translations require human review.'**
  String get translationCoverageNotice;

  /// No description provided for @aboutOfflineAccessTooltip.
  ///
  /// In en, this message translates to:
  /// **'About offline access'**
  String get aboutOfflineAccessTooltip;

  /// No description provided for @brandSemantics.
  ///
  /// In en, this message translates to:
  /// **'PastVoy, Explore the Past. Experience History.'**
  String get brandSemantics;

  /// No description provided for @featuredDestinations.
  ///
  /// In en, this message translates to:
  /// **'Featured destinations'**
  String get featuredDestinations;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @discoverHistoricalDestinations.
  ///
  /// In en, this message translates to:
  /// **'Discover historical destinations'**
  String get discoverHistoricalDestinations;

  /// No description provided for @homeEyebrow.
  ///
  /// In en, this message translates to:
  /// **'EXPLORE AT YOUR PACE · NO SIGN-IN'**
  String get homeEyebrow;

  /// No description provided for @homeTagline.
  ///
  /// In en, this message translates to:
  /// **'Explore the Past. Experience History.'**
  String get homeTagline;

  /// No description provided for @homeDescription.
  ///
  /// In en, this message translates to:
  /// **'Discover places, understand their context, and preview how PastVoy can bring reviewed stories to life.'**
  String get homeDescription;

  /// No description provided for @searchHistoricalDestinationsSemantics.
  ///
  /// In en, this message translates to:
  /// **'Search historical destinations'**
  String get searchHistoricalDestinationsSemantics;

  /// No description provided for @homeSearchPrompt.
  ///
  /// In en, this message translates to:
  /// **'Where do you want to explore?'**
  String get homeSearchPrompt;

  /// No description provided for @offlineByDesign.
  ///
  /// In en, this message translates to:
  /// **'Offline by design'**
  String get offlineByDesign;

  /// No description provided for @offlineCurrentCapabilities.
  ///
  /// In en, this message translates to:
  /// **'Destination profiles, interactive synthetic panoramas, narration, captions, transcripts, and provenance details are bundled in this Course MVP. No login, GPS, cloud account, or network request is required.'**
  String get offlineCurrentCapabilities;

  /// No description provided for @offlineFutureCapabilities.
  ///
  /// In en, this message translates to:
  /// **'Maps, downloaded content packs, live AI guidance, and historically reviewed reconstructions are future work and are not available in this build.'**
  String get offlineFutureCapabilities;

  /// No description provided for @discoverTitle.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get discoverTitle;

  /// No description provided for @discoverHeading.
  ///
  /// In en, this message translates to:
  /// **'Find your next story'**
  String get discoverHeading;

  /// No description provided for @discoverDisclosure.
  ///
  /// In en, this message translates to:
  /// **'Browse local demonstration profiles. Historical narratives are not yet approved for release.'**
  String get discoverDisclosure;

  /// No description provided for @searchDestinationsLabel.
  ///
  /// In en, this message translates to:
  /// **'Search destinations'**
  String get searchDestinationsLabel;

  /// No description provided for @searchDestinationsHint.
  ///
  /// In en, this message translates to:
  /// **'Name or location'**
  String get searchDestinationsHint;

  /// No description provided for @clearSearchTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearchTooltip;

  /// No description provided for @categoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get categoryLabel;

  /// No description provided for @categoryAncientCities.
  ///
  /// In en, this message translates to:
  /// **'Ancient cities'**
  String get categoryAncientCities;

  /// No description provided for @categoryArchitecture.
  ///
  /// In en, this message translates to:
  /// **'Architecture'**
  String get categoryArchitecture;

  /// No description provided for @categoryArchaeology.
  ///
  /// In en, this message translates to:
  /// **'Archaeology'**
  String get categoryArchaeology;

  /// No description provided for @allLabel.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allLabel;

  /// No description provided for @countryLabel.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get countryLabel;

  /// No description provided for @allCountries.
  ///
  /// In en, this message translates to:
  /// **'All countries'**
  String get allCountries;

  /// Number of destination search results.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{0 destinations} =1{1 destination} other{{count} destinations}}'**
  String destinationResultCount(int count);

  /// No description provided for @noDestinationsFound.
  ///
  /// In en, this message translates to:
  /// **'No destinations found'**
  String get noDestinationsFound;

  /// No description provided for @emptyDestinationGuidance.
  ///
  /// In en, this message translates to:
  /// **'Try a different search or reset the filters.'**
  String get emptyDestinationGuidance;

  /// No description provided for @resetFilters.
  ///
  /// In en, this message translates to:
  /// **'Reset filters'**
  String get resetFilters;

  /// No description provided for @explore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get explore;

  /// No description provided for @demoContentBadge.
  ///
  /// In en, this message translates to:
  /// **'DEMO CONTENT'**
  String get demoContentBadge;

  /// No description provided for @demoContentSemantics.
  ///
  /// In en, this message translates to:
  /// **'Demonstration content, not historically approved'**
  String get demoContentSemantics;

  /// No description provided for @illustratedPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'ILLUSTRATED PLACEHOLDER'**
  String get illustratedPlaceholder;

  /// Accessible label for non-historical destination artwork.
  ///
  /// In en, this message translates to:
  /// **'Illustrated placeholder for {destinationName}'**
  String illustratedPlaceholderSemantics(String destinationName);

  /// Destination city or area followed by country.
  ///
  /// In en, this message translates to:
  /// **'{location}, {country}'**
  String destinationLocation(String location, String country);

  /// No description provided for @aboutThisProfile.
  ///
  /// In en, this message translates to:
  /// **'About this profile'**
  String get aboutThisProfile;

  /// No description provided for @demonstrationProfileDisclosure.
  ///
  /// In en, this message translates to:
  /// **'Demonstration profile: the historical text has no claim-level sources or qualified historical review yet. Photos are openly licensed from Wikimedia Commons and credited on this page.'**
  String get demonstrationProfileDisclosure;

  /// No description provided for @availableExperiences.
  ///
  /// In en, this message translates to:
  /// **'Available experiences'**
  String get availableExperiences;

  /// No description provided for @takeMeBack.
  ///
  /// In en, this message translates to:
  /// **'Take Me Back'**
  String get takeMeBack;

  /// No description provided for @validatingOfflineContentPack.
  ///
  /// In en, this message translates to:
  /// **'Validating offline content pack…'**
  String get validatingOfflineContentPack;

  /// No description provided for @staticFallback.
  ///
  /// In en, this message translates to:
  /// **'Static fallback'**
  String get staticFallback;

  /// No description provided for @contentPackFailure.
  ///
  /// In en, this message translates to:
  /// **'The verified synthetic content pack could not be loaded. No unvalidated panorama or narration data will be displayed.'**
  String get contentPackFailure;

  /// No description provided for @retryValidation.
  ///
  /// In en, this message translates to:
  /// **'Retry validation'**
  String get retryValidation;

  /// No description provided for @syntheticInteractiveFixture.
  ///
  /// In en, this message translates to:
  /// **'SYNTHETIC FIXTURE · INTERACTIVE 360°'**
  String get syntheticInteractiveFixture;

  /// Disclosure separating a real destination profile from the synthetic fixture.
  ///
  /// In en, this message translates to:
  /// **'Opened from {destinationName}, but this engineering fixture does not depict {destinationName} or any real place.'**
  String openedFromDestinationDisclosure(String destinationName);

  /// No description provided for @requestedPeriodLoadFailure.
  ///
  /// In en, this message translates to:
  /// **'The requested period could not load.'**
  String get requestedPeriodLoadFailure;

  /// No description provided for @narrationPausedForPeriodLoad.
  ///
  /// In en, this message translates to:
  /// **'Narration paused while the next fictional period loads.'**
  String get narrationPausedForPeriodLoad;

  /// No description provided for @narrationUnavailableForPeriod.
  ///
  /// In en, this message translates to:
  /// **'Narration is not available for this fictional period. The visual and disclosure remain available offline.'**
  String get narrationUnavailableForPeriod;

  /// No description provided for @backToSiteDetails.
  ///
  /// In en, this message translates to:
  /// **'Back to site details'**
  String get backToSiteDetails;

  /// No description provided for @selectFictionalPeriod.
  ///
  /// In en, this message translates to:
  /// **'Select a fictional period'**
  String get selectFictionalPeriod;

  /// No description provided for @fictionalPeriodDisclosure.
  ///
  /// In en, this message translates to:
  /// **'Synthetic UI test values only. They are not archaeological dates or reconstructions.'**
  String get fictionalPeriodDisclosure;

  /// No description provided for @loadingSelectedPeriodSemantics.
  ///
  /// In en, this message translates to:
  /// **'Loading selected fictional period panorama'**
  String get loadingSelectedPeriodSemantics;

  /// No description provided for @loadingSelectedPanorama.
  ///
  /// In en, this message translates to:
  /// **'Loading selected panorama…'**
  String get loadingSelectedPanorama;

  /// No description provided for @selectedState.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get selectedState;

  /// No description provided for @loadingState.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loadingState;

  /// No description provided for @notSelectedState.
  ///
  /// In en, this message translates to:
  /// **'Not selected'**
  String get notSelectedState;

  /// Accessible historical-period selector label.
  ///
  /// In en, this message translates to:
  /// **'{periodName}, {dateLabel}, {namedEra}'**
  String periodSemantics(String periodName, String dateLabel, String namedEra);

  /// No description provided for @periodSelectedAnnouncement.
  ///
  /// In en, this message translates to:
  /// **'{periodName} selected. Panorama ready.'**
  String periodSelectedAnnouncement(String periodName);

  /// No description provided for @periodLoadFailedAnnouncement.
  ///
  /// In en, this message translates to:
  /// **'Could not load {periodName}. Previous panorama retained.'**
  String periodLoadFailedAnnouncement(String periodName);

  /// No description provided for @loadingValidatedFictionalPanorama.
  ///
  /// In en, this message translates to:
  /// **'Loading validated fictional panorama…'**
  String get loadingValidatedFictionalPanorama;

  /// No description provided for @previousPanoramaRetained.
  ///
  /// In en, this message translates to:
  /// **'{message} Previous panorama retained.'**
  String previousPanoramaRetained(String message);

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @verifiedEvidence.
  ///
  /// In en, this message translates to:
  /// **'Verified evidence'**
  String get verifiedEvidence;

  /// No description provided for @expertReviewedInterpretation.
  ///
  /// In en, this message translates to:
  /// **'Expert-reviewed interpretation'**
  String get expertReviewedInterpretation;

  /// No description provided for @unreviewedSyntheticDemonstration.
  ///
  /// In en, this message translates to:
  /// **'Unreviewed synthetic demonstration'**
  String get unreviewedSyntheticDemonstration;

  /// No description provided for @aiGeneratedSyntheticFixture.
  ///
  /// In en, this message translates to:
  /// **'AI-generated synthetic fixture'**
  String get aiGeneratedSyntheticFixture;

  /// No description provided for @periodReviewSummary.
  ///
  /// In en, this message translates to:
  /// **'{confidence} · {reviewStatus}'**
  String periodReviewSummary(String confidence, String reviewStatus);

  /// No description provided for @validatedProvenance.
  ///
  /// In en, this message translates to:
  /// **'Validated provenance'**
  String get validatedProvenance;

  /// No description provided for @validatedAssetCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 bundled asset passed byte-length and SHA-256 checks.} other{{count} bundled assets passed byte-length and SHA-256 checks.}}'**
  String validatedAssetCount(int count);

  /// No description provided for @packReviewSummary.
  ///
  /// In en, this message translates to:
  /// **'Pack: {packId} · Review status: {reviewStatus}'**
  String packReviewSummary(String packId, String reviewStatus);

  /// No description provided for @evidenceConfidenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Evidence confidence: {confidence}'**
  String evidenceConfidenceLabel(String confidence);

  /// No description provided for @licenseLabel.
  ///
  /// In en, this message translates to:
  /// **'License: {licenseName}'**
  String licenseLabel(String licenseName);

  /// No description provided for @attributionLabel.
  ///
  /// In en, this message translates to:
  /// **'Attribution: {attribution}'**
  String attributionLabel(String attribution);

  /// No description provided for @offlineExperienceDisclosure.
  ///
  /// In en, this message translates to:
  /// **'Available offline: panorama, fallback, narration, captions, transcript, and provenance metadata are bundled and integrity-checked before use.'**
  String get offlineExperienceDisclosure;

  /// No description provided for @staticPanoramaSemantics.
  ///
  /// In en, this message translates to:
  /// **'Static synthetic panorama fallback'**
  String get staticPanoramaSemantics;

  /// No description provided for @interactivePanoramaSemantics.
  ///
  /// In en, this message translates to:
  /// **'Interactive synthetic 360 degree panorama. Drag to rotate and pinch to zoom.'**
  String get interactivePanoramaSemantics;

  /// No description provided for @zoomOutTooltip.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get zoomOutTooltip;

  /// No description provided for @resetView.
  ///
  /// In en, this message translates to:
  /// **'Reset view'**
  String get resetView;

  /// No description provided for @zoomInTooltip.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get zoomInTooltip;

  /// No description provided for @interactiveView.
  ///
  /// In en, this message translates to:
  /// **'Interactive view'**
  String get interactiveView;

  /// No description provided for @staticFallbackActive.
  ///
  /// In en, this message translates to:
  /// **'Static fallback is active. The full synthetic fixture remains visible without motion controls.'**
  String get staticFallbackActive;

  /// No description provided for @panoramaGestureInstructions.
  ///
  /// In en, this message translates to:
  /// **'Drag to look around · Pinch or use zoom controls · {zoom}×'**
  String panoramaGestureInstructions(String zoom);

  /// No description provided for @interactiveImageUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Interactive image unavailable'**
  String get interactiveImageUnavailable;

  /// No description provided for @interactiveImageUnavailableGuidance.
  ///
  /// In en, this message translates to:
  /// **'Use the accessible transcript and provenance details below.'**
  String get interactiveImageUnavailableGuidance;

  /// No description provided for @loadingBundledSyntheticFixture.
  ///
  /// In en, this message translates to:
  /// **'Loading the bundled synthetic fixture…'**
  String get loadingBundledSyntheticFixture;

  /// No description provided for @loadingVerifiedOfflinePanorama.
  ///
  /// In en, this message translates to:
  /// **'Loading verified offline panorama…'**
  String get loadingVerifiedOfflinePanorama;

  /// No description provided for @narrationComplete.
  ///
  /// In en, this message translates to:
  /// **'Narration complete.'**
  String get narrationComplete;

  /// No description provided for @noCaptionAtPosition.
  ///
  /// In en, this message translates to:
  /// **'No caption at this position.'**
  String get noCaptionAtPosition;

  /// No description provided for @hideTranscript.
  ///
  /// In en, this message translates to:
  /// **'Hide transcript'**
  String get hideTranscript;

  /// No description provided for @fullTranscript.
  ///
  /// In en, this message translates to:
  /// **'Full transcript'**
  String get fullTranscript;

  /// No description provided for @syntheticNarrationAndCaptions.
  ///
  /// In en, this message translates to:
  /// **'Synthetic narration and captions'**
  String get syntheticNarrationAndCaptions;

  /// No description provided for @syntheticNarrationDisclosure.
  ///
  /// In en, this message translates to:
  /// **'Bundled offline engineering audio. It describes no real place, historical period, or reconstruction.'**
  String get syntheticNarrationDisclosure;

  /// No description provided for @loadingVerifiedNarration.
  ///
  /// In en, this message translates to:
  /// **'Loading verified local narration…'**
  String get loadingVerifiedNarration;

  /// No description provided for @narrationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Narration is unavailable.'**
  String get narrationUnavailable;

  /// No description provided for @narrationPositionSemantics.
  ///
  /// In en, this message translates to:
  /// **'Narration position'**
  String get narrationPositionSemantics;

  /// No description provided for @narrationPositionValue.
  ///
  /// In en, this message translates to:
  /// **'{position} of {duration}'**
  String narrationPositionValue(String position, String duration);

  /// No description provided for @currentCaptionSemantics.
  ///
  /// In en, this message translates to:
  /// **'Current caption: {caption}'**
  String currentCaptionSemantics(String caption);

  /// No description provided for @pauseNarration.
  ///
  /// In en, this message translates to:
  /// **'Pause narration'**
  String get pauseNarration;

  /// No description provided for @replayNarration.
  ///
  /// In en, this message translates to:
  /// **'Replay narration'**
  String get replayNarration;

  /// No description provided for @resumeNarration.
  ///
  /// In en, this message translates to:
  /// **'Resume narration'**
  String get resumeNarration;

  /// No description provided for @playNarration.
  ///
  /// In en, this message translates to:
  /// **'Play narration'**
  String get playNarration;

  /// No description provided for @backFiveSeconds.
  ///
  /// In en, this message translates to:
  /// **'Back 5 seconds'**
  String get backFiveSeconds;

  /// No description provided for @forwardFiveSeconds.
  ///
  /// In en, this message translates to:
  /// **'Forward 5 seconds'**
  String get forwardFiveSeconds;

  /// No description provided for @askPastVoy.
  ///
  /// In en, this message translates to:
  /// **'Ask PastVoy'**
  String get askPastVoy;

  /// No description provided for @offlineDemoNotLiveAi.
  ///
  /// In en, this message translates to:
  /// **'OFFLINE DEMO · NOT LIVE AI'**
  String get offlineDemoNotLiveAi;

  /// No description provided for @askPastVoyDisclosure.
  ///
  /// In en, this message translates to:
  /// **'Explore source-linked explanations for this synthetic fixture. Questions stay on this device and are matched to predefined educational answers.'**
  String get askPastVoyDisclosure;

  /// No description provided for @openAskPastVoy.
  ///
  /// In en, this message translates to:
  /// **'Open Ask PastVoy'**
  String get openAskPastVoy;

  /// No description provided for @guideQuestionSemantics.
  ///
  /// In en, this message translates to:
  /// **'Question for the offline PastVoy demonstration'**
  String get guideQuestionSemantics;

  /// No description provided for @guideQuestionLabel.
  ///
  /// In en, this message translates to:
  /// **'Ask about this experience'**
  String get guideQuestionLabel;

  /// No description provided for @guideQuestionHint.
  ///
  /// In en, this message translates to:
  /// **'Which details are historically verified?'**
  String get guideQuestionHint;

  /// No description provided for @suggestedQuestions.
  ///
  /// In en, this message translates to:
  /// **'Suggested questions'**
  String get suggestedQuestions;

  /// No description provided for @findOfflineAnswer.
  ///
  /// In en, this message translates to:
  /// **'Find offline answer'**
  String get findOfflineAnswer;

  /// No description provided for @findingOfflineAnswerSemantics.
  ///
  /// In en, this message translates to:
  /// **'Finding a source-linked offline answer'**
  String get findingOfflineAnswerSemantics;

  /// No description provided for @noGuideAnswerSelectedSemantics.
  ///
  /// In en, this message translates to:
  /// **'No guide answer selected yet'**
  String get noGuideAnswerSelectedSemantics;

  /// No description provided for @guideEmptyState.
  ///
  /// In en, this message translates to:
  /// **'Choose a suggested question or enter your own. Unsupported questions receive a safe explanation instead of a guess.'**
  String get guideEmptyState;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @offlineGuideAnswerSemantics.
  ///
  /// In en, this message translates to:
  /// **'Offline guide answer'**
  String get offlineGuideAnswerSemantics;

  /// No description provided for @unsupportedQuestionResponseSemantics.
  ///
  /// In en, this message translates to:
  /// **'Unsupported question response'**
  String get unsupportedQuestionResponseSemantics;

  /// No description provided for @offlineAnswer.
  ///
  /// In en, this message translates to:
  /// **'Offline answer'**
  String get offlineAnswer;

  /// No description provided for @historicalUncertainty.
  ///
  /// In en, this message translates to:
  /// **'Historical uncertainty'**
  String get historicalUncertainty;

  /// No description provided for @sources.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get sources;

  /// No description provided for @sourceMetadataDisclosure.
  ///
  /// In en, this message translates to:
  /// **'{locator} · Engineering metadata, not historical evidence'**
  String sourceMetadataDisclosure(String locator);

  /// No description provided for @guideGenericFailure.
  ///
  /// In en, this message translates to:
  /// **'The offline guide could not answer right now. No historical claim was generated.'**
  String get guideGenericFailure;

  /// No description provided for @guideEmptyQuestionError.
  ///
  /// In en, this message translates to:
  /// **'Enter a question first.'**
  String get guideEmptyQuestionError;

  /// No description provided for @guideQuestionTooLongError.
  ///
  /// In en, this message translates to:
  /// **'Keep the question under {maxLength} characters.'**
  String guideQuestionTooLongError(int maxLength);

  /// No description provided for @guideUnsupportedCharactersError.
  ///
  /// In en, this message translates to:
  /// **'The question contains unsupported characters.'**
  String get guideUnsupportedCharactersError;

  /// No description provided for @savedDestinations.
  ///
  /// In en, this message translates to:
  /// **'Saved destinations'**
  String get savedDestinations;

  /// No description provided for @saveDestination.
  ///
  /// In en, this message translates to:
  /// **'Save destination'**
  String get saveDestination;

  /// No description provided for @removeSavedDestination.
  ///
  /// In en, this message translates to:
  /// **'Remove saved destination'**
  String get removeSavedDestination;

  /// No description provided for @savedDestinationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No saved destinations yet. Open a destination to save it.'**
  String get savedDestinationsEmpty;

  /// No description provided for @savedDestinationsOffline.
  ///
  /// In en, this message translates to:
  /// **'Already available local content can be opened offline.'**
  String get savedDestinationsOffline;

  /// No description provided for @savedDestinationsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Saved destinations could not be loaded.'**
  String get savedDestinationsUnavailable;

  /// No description provided for @savedDestinationWriteFailed.
  ///
  /// In en, this message translates to:
  /// **'The change could not be saved. Please try again.'**
  String get savedDestinationWriteFailed;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get settingsTooltip;

  /// No description provided for @settingsGeneralSection.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get settingsGeneralSection;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get settingsLanguage;

  /// No description provided for @settingsDisplaySection.
  ///
  /// In en, this message translates to:
  /// **'Display and accessibility'**
  String get settingsDisplaySection;

  /// No description provided for @settingsTextSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get settingsTextSize;

  /// No description provided for @textSizeStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get textSizeStandard;

  /// No description provided for @textSizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get textSizeLarge;

  /// No description provided for @textSizeExtraLarge.
  ///
  /// In en, this message translates to:
  /// **'Extra large'**
  String get textSizeExtraLarge;

  /// No description provided for @settingsTextSizePreview.
  ///
  /// In en, this message translates to:
  /// **'Preview: Explore the past at a size that is comfortable for you.'**
  String get settingsTextSizePreview;

  /// No description provided for @settingsReduceMotion.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion'**
  String get settingsReduceMotion;

  /// No description provided for @settingsReduceMotionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Turn off page and panel animations'**
  String get settingsReduceMotionSubtitle;

  /// No description provided for @settingsAboutSection.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAboutSection;

  /// No description provided for @settingsAboutBody.
  ///
  /// In en, this message translates to:
  /// **'Course MVP, version 1.0.0. Built by Hady Amasha and Reem Abbas for the Smart Mobile App Development course.'**
  String get settingsAboutBody;

  /// No description provided for @settingsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'This setting could not be saved. Please try again.'**
  String get settingsSaveFailed;

  /// No description provided for @quizStart.
  ///
  /// In en, this message translates to:
  /// **'Test your knowledge'**
  String get quizStart;

  /// Quiz screen title.
  ///
  /// In en, this message translates to:
  /// **'{destination} quiz'**
  String quizTitle(String destination);

  /// Quiz progress label.
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String quizQuestionProgress(int current, int total);

  /// No description provided for @quizCorrect.
  ///
  /// In en, this message translates to:
  /// **'Correct!'**
  String get quizCorrect;

  /// Feedback after a wrong quiz answer.
  ///
  /// In en, this message translates to:
  /// **'Not quite. The correct answer is: {answer}'**
  String quizIncorrect(String answer);

  /// No description provided for @quizNext.
  ///
  /// In en, this message translates to:
  /// **'Next question'**
  String get quizNext;

  /// No description provided for @quizSeeResults.
  ///
  /// In en, this message translates to:
  /// **'See results'**
  String get quizSeeResults;

  /// No description provided for @quizResultTitle.
  ///
  /// In en, this message translates to:
  /// **'Quiz complete'**
  String get quizResultTitle;

  /// Final quiz score.
  ///
  /// In en, this message translates to:
  /// **'You scored {score} out of {total}'**
  String quizScore(int score, int total);

  /// No description provided for @quizNewBest.
  ///
  /// In en, this message translates to:
  /// **'New personal best!'**
  String get quizNewBest;

  /// Best stored quiz score.
  ///
  /// In en, this message translates to:
  /// **'Your best: {score} out of {total}'**
  String quizBestScore(int score, int total);

  /// No description provided for @quizTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get quizTryAgain;

  /// No description provided for @quizBackToDestination.
  ///
  /// In en, this message translates to:
  /// **'Back to destination'**
  String get quizBackToDestination;

  /// No description provided for @quizDisclosure.
  ///
  /// In en, this message translates to:
  /// **'Questions are in English and use widely documented general facts. They are a learning aid, not a reviewed historical claim.'**
  String get quizDisclosure;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onboardingGetStarted;

  /// No description provided for @onboardingDiscoverTitle.
  ///
  /// In en, this message translates to:
  /// **'Discover historical places'**
  String get onboardingDiscoverTitle;

  /// No description provided for @onboardingDiscoverBody.
  ///
  /// In en, this message translates to:
  /// **'Browse curated destinations, search by name and filter by category or country. No account is needed.'**
  String get onboardingDiscoverBody;

  /// No description provided for @onboardingTakeMeBackTitle.
  ///
  /// In en, this message translates to:
  /// **'Take Me Back'**
  String get onboardingTakeMeBackTitle;

  /// No description provided for @onboardingTakeMeBackBody.
  ///
  /// In en, this message translates to:
  /// **'Step into an interactive 360° scene, listen to narration and follow captions and a transcript.'**
  String get onboardingTakeMeBackBody;

  /// No description provided for @onboardingRememberTitle.
  ///
  /// In en, this message translates to:
  /// **'Learn, save and remember'**
  String get onboardingRememberTitle;

  /// No description provided for @onboardingRememberBody.
  ///
  /// In en, this message translates to:
  /// **'Save places, test yourself with a quiz and keep personal visit notes. Everything works offline.'**
  String get onboardingRememberBody;

  /// Onboarding page indicator for screen readers.
  ///
  /// In en, this message translates to:
  /// **'Page {current} of {total}'**
  String onboardingPageIndicator(int current, int total);

  /// No description provided for @settingsShowIntro.
  ///
  /// In en, this message translates to:
  /// **'Show introduction again'**
  String get settingsShowIntro;

  /// No description provided for @yourJourneyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your journey'**
  String get yourJourneyTitle;

  /// No description provided for @visitNotesTitle.
  ///
  /// In en, this message translates to:
  /// **'My visit notes'**
  String get visitNotesTitle;

  /// Button that opens the list of visit notes.
  ///
  /// In en, this message translates to:
  /// **'My visit notes ({count})'**
  String visitNotesOpen(int count);

  /// No description provided for @visitNotesEmptyForPlace.
  ///
  /// In en, this message translates to:
  /// **'You have not written anything about this place yet.'**
  String get visitNotesEmptyForPlace;

  /// No description provided for @visitNotesAdd.
  ///
  /// In en, this message translates to:
  /// **'Add note'**
  String get visitNotesAdd;

  /// No description provided for @visitNotesEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit note'**
  String get visitNotesEdit;

  /// No description provided for @visitNotesHint.
  ///
  /// In en, this message translates to:
  /// **'What did you see, feel or learn here?'**
  String get visitNotesHint;

  /// No description provided for @visitNotesSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get visitNotesSave;

  /// No description provided for @visitNotesDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete note'**
  String get visitNotesDelete;

  /// No description provided for @visitNotesSaved.
  ///
  /// In en, this message translates to:
  /// **'Note saved'**
  String get visitNotesSaved;

  /// No description provided for @visitNotesDeleted.
  ///
  /// In en, this message translates to:
  /// **'Note deleted'**
  String get visitNotesDeleted;

  /// No description provided for @visitNotesSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'The note could not be saved. Please try again.'**
  String get visitNotesSaveFailed;

  /// No description provided for @visitNotesListEmpty.
  ///
  /// In en, this message translates to:
  /// **'No visit notes yet. Open a destination and add your first note.'**
  String get visitNotesListEmpty;

  /// No description provided for @visitNotesPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Notes stay on this device only and are never uploaded.'**
  String get visitNotesPrivacy;

  /// No description provided for @recentlyViewedTitle.
  ///
  /// In en, this message translates to:
  /// **'Recently viewed'**
  String get recentlyViewedTitle;

  /// No description provided for @recentlyViewedClear.
  ///
  /// In en, this message translates to:
  /// **'Clear history'**
  String get recentlyViewedClear;

  /// No description provided for @recentlyViewedEmpty.
  ///
  /// In en, this message translates to:
  /// **'Destinations you open will appear here.'**
  String get recentlyViewedEmpty;

  /// No description provided for @settingsLanguageSection.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguageSection;

  /// No description provided for @settingsLanguageTile.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get settingsLanguageTile;

  /// No description provided for @settingsCaptionsNarrationSection.
  ///
  /// In en, this message translates to:
  /// **'Captions and narration'**
  String get settingsCaptionsNarrationSection;

  /// No description provided for @settingsCaptions.
  ///
  /// In en, this message translates to:
  /// **'Show captions'**
  String get settingsCaptions;

  /// No description provided for @settingsCaptionsDescription.
  ///
  /// In en, this message translates to:
  /// **'Display the current caption under the narration controls.'**
  String get settingsCaptionsDescription;

  /// No description provided for @settingsNarrationAutoplay.
  ///
  /// In en, this message translates to:
  /// **'Start narration automatically'**
  String get settingsNarrationAutoplay;

  /// No description provided for @settingsNarrationAutoplayDescription.
  ///
  /// In en, this message translates to:
  /// **'Play the narration as soon as an experience finishes loading.'**
  String get settingsNarrationAutoplayDescription;

  /// No description provided for @settingsTranscriptDefault.
  ///
  /// In en, this message translates to:
  /// **'Open the full transcript by default'**
  String get settingsTranscriptDefault;

  /// No description provided for @settingsTranscriptDefaultDescription.
  ///
  /// In en, this message translates to:
  /// **'Show the complete narration text without an extra tap.'**
  String get settingsTranscriptDefaultDescription;

  /// No description provided for @settingsMotionSection.
  ///
  /// In en, this message translates to:
  /// **'Motion'**
  String get settingsMotionSection;

  /// No description provided for @settingsReducedMotion.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion'**
  String get settingsReducedMotion;

  /// No description provided for @settingsReducedMotionDescription.
  ///
  /// In en, this message translates to:
  /// **'Turn off screen transitions and decorative animation. Your device setting is also respected.'**
  String get settingsReducedMotionDescription;

  /// No description provided for @settingsAppearanceSection.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearanceSection;

  /// No description provided for @settingsAppearanceSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsAppearanceSystem;

  /// No description provided for @settingsAppearanceLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsAppearanceLight;

  /// No description provided for @settingsAppearanceDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsAppearanceDark;

  /// No description provided for @settingsAccountSection.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get settingsAccountSection;

  /// No description provided for @settingsSignedInAs.
  ///
  /// In en, this message translates to:
  /// **'Signed in as {username}'**
  String settingsSignedInAs(String username);

  /// No description provided for @settingsLogout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get settingsLogout;

  /// No description provided for @settingsSavedLocally.
  ///
  /// In en, this message translates to:
  /// **'Preferences are saved on this device.'**
  String get settingsSavedLocally;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue your journey through history.'**
  String get loginSubtitle;

  /// No description provided for @loginUsernameLabel.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get loginUsernameLabel;

  /// No description provided for @loginPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get loginPasswordLabel;

  /// No description provided for @loginUsernameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your username.'**
  String get loginUsernameRequired;

  /// No description provided for @loginPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your password.'**
  String get loginPasswordRequired;

  /// No description provided for @loginShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get loginShowPassword;

  /// No description provided for @loginHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get loginHidePassword;

  /// No description provided for @loginSubmit.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginSubmit;

  /// No description provided for @loginSigningIn.
  ///
  /// In en, this message translates to:
  /// **'Signing in…'**
  String get loginSigningIn;

  /// No description provided for @loginInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'The username or password is incorrect.'**
  String get loginInvalidCredentials;

  /// No description provided for @loginRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Wait a few minutes and try again.'**
  String get loginRateLimited;

  /// No description provided for @loginServiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The sign-in service could not be reached. Check your connection and try again.'**
  String get loginServiceUnavailable;

  /// No description provided for @loginNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Sign-in is not configured for this build. Ask the project owner for the launch settings.'**
  String get loginNotConfigured;

  /// No description provided for @loginDemoModeNotice.
  ///
  /// In en, this message translates to:
  /// **'Demonstration mode: credentials are checked on this device. This is not secure access control.'**
  String get loginDemoModeNotice;

  /// No description provided for @loginDevelopmentServerNotice.
  ///
  /// In en, this message translates to:
  /// **'Development server over HTTP: credentials are verified by the server, but the connection is not encrypted.'**
  String get loginDevelopmentServerNotice;

  /// No description provided for @loginSecureServerNotice.
  ///
  /// In en, this message translates to:
  /// **'Credentials are verified by the PastVoy sign-in server over HTTPS.'**
  String get loginSecureServerNotice;

  /// No description provided for @loginPrivateAccessNotice.
  ///
  /// In en, this message translates to:
  /// **'Private demonstration. Access is limited to the project owner.'**
  String get loginPrivateAccessNotice;

  /// No description provided for @lockTitle.
  ///
  /// In en, this message translates to:
  /// **'PastVoy Locked'**
  String get lockTitle;

  /// No description provided for @lockUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get lockUnlock;

  /// No description provided for @lockPasswordPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter your password to unlock.'**
  String get lockPasswordPrompt;

  /// No description provided for @lockCountdown.
  ///
  /// In en, this message translates to:
  /// **'Locking in {seconds} s. Touch the screen to stay.'**
  String lockCountdown(int seconds);

  /// No description provided for @settingsSecuritySection.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get settingsSecuritySection;

  /// No description provided for @settingsAutoLock.
  ///
  /// In en, this message translates to:
  /// **'Auto-lock'**
  String get settingsAutoLock;

  /// No description provided for @settingsAutoLockDescription.
  ///
  /// In en, this message translates to:
  /// **'Lock PastVoy after this much inactivity. Current: {duration}.'**
  String settingsAutoLockDescription(String duration);

  /// No description provided for @autoLock10Seconds.
  ///
  /// In en, this message translates to:
  /// **'10 seconds'**
  String get autoLock10Seconds;

  /// No description provided for @autoLock30Seconds.
  ///
  /// In en, this message translates to:
  /// **'30 seconds'**
  String get autoLock30Seconds;

  /// No description provided for @autoLock1Minute.
  ///
  /// In en, this message translates to:
  /// **'1 minute'**
  String get autoLock1Minute;

  /// No description provided for @autoLock5Minutes.
  ///
  /// In en, this message translates to:
  /// **'5 minutes'**
  String get autoLock5Minutes;

  /// Accessible label for a destination photograph.
  ///
  /// In en, this message translates to:
  /// **'Photo of {destinationName}'**
  String destinationPhotoSemantics(String destinationName);

  /// Attribution line for an openly licensed photo.
  ///
  /// In en, this message translates to:
  /// **'Photo: {credit}'**
  String photoCredit(String credit);

  /// Short badge on cards for places with a 360 video.
  ///
  /// In en, this message translates to:
  /// **'360° VIDEO'**
  String get video360Badge;

  /// Heading of the 360 video card on details.
  ///
  /// In en, this message translates to:
  /// **'Step inside in 360°'**
  String get video360Title;

  /// Explains the 360 video and who published it.
  ///
  /// In en, this message translates to:
  /// **'A real 360° film by {channel}. Drag the picture or turn your phone to look around.'**
  String video360Body(String channel);

  /// Button that opens the 360 video.
  ///
  /// In en, this message translates to:
  /// **'Watch 360° video'**
  String get watch360Video;

  /// Shown when no app can open the video link.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the video. You can find it at {url}'**
  String video360Unavailable(String url);

  /// Auto-lock choice that turns the app lock off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get autoLockOff;

  /// Heading of the time-travel card on details.
  ///
  /// In en, this message translates to:
  /// **'Travel back in time'**
  String get timeTravelTitle;

  /// Explains the time-travel film.
  ///
  /// In en, this message translates to:
  /// **'A short film with spoken history, then a 360° view where you switch between periods.'**
  String get timeTravelBody;

  /// Button that starts the time-travel film.
  ///
  /// In en, this message translates to:
  /// **'Play the film'**
  String get playTimeTravelFilm;

  /// Skips the film and opens the 360 view.
  ///
  /// In en, this message translates to:
  /// **'Skip to 360°'**
  String get skipToPanorama;

  /// Replays the time-travel film.
  ///
  /// In en, this message translates to:
  /// **'Replay'**
  String get replayFilm;

  /// Closes the time-travel screen.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeFilm;

  /// Badge on AI-generated period images.
  ///
  /// In en, this message translates to:
  /// **'AI reconstruction'**
  String get aiReconstruction;

  /// Shown when a period has no generated panorama.
  ///
  /// In en, this message translates to:
  /// **'The 360° image for this period hasn\'t been generated yet.'**
  String get panoramaNotGenerated;

  /// Hint over the 360 view.
  ///
  /// In en, this message translates to:
  /// **'Drag to look around'**
  String get dragToLookAround;

  /// Badge on cards of places with a time-travel film.
  ///
  /// In en, this message translates to:
  /// **'TIME TRAVEL 360°'**
  String get timeTravelBadge;

  /// Opens the narration language menu in the film.
  ///
  /// In en, this message translates to:
  /// **'Narration language'**
  String get narrationVoice;

  /// Mutes the spoken narration.
  ///
  /// In en, this message translates to:
  /// **'Turn narration off'**
  String get narrationSoundOff;

  /// Unmutes the spoken narration.
  ///
  /// In en, this message translates to:
  /// **'Turn narration on'**
  String get narrationSoundOn;

  /// Shown when text-to-speech lacks the narration language.
  ///
  /// In en, this message translates to:
  /// **'This phone has no {language} voice yet.'**
  String narrationVoiceMissing(String language);

  /// Opens the phone's voice download screen.
  ///
  /// In en, this message translates to:
  /// **'Install'**
  String get installVoice;

  /// Badge on a full 360 panorama.
  ///
  /// In en, this message translates to:
  /// **'360° view'**
  String get view360;

  /// No description provided for @settingsNarrationSpeed.
  ///
  /// In en, this message translates to:
  /// **'Narration speed'**
  String get settingsNarrationSpeed;

  /// No description provided for @settingsNarrationSpeedDescription.
  ///
  /// In en, this message translates to:
  /// **'How fast the film narrator speaks.'**
  String get settingsNarrationSpeedDescription;

  /// No description provided for @narrationSpeedSlow.
  ///
  /// In en, this message translates to:
  /// **'Slow'**
  String get narrationSpeedSlow;

  /// No description provided for @narrationSpeedNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get narrationSpeedNormal;

  /// No description provided for @narrationSpeedFast.
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get narrationSpeedFast;

  /// No description provided for @getDirections.
  ///
  /// In en, this message translates to:
  /// **'Get directions'**
  String get getDirections;

  /// No description provided for @directionsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open maps on this phone.'**
  String get directionsUnavailable;

  /// No description provided for @shareDestination.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareDestination;

  /// Message sent when sharing a place.
  ///
  /// In en, this message translates to:
  /// **'Discover {name} in {location} with PastVoy. {link}'**
  String shareDestinationText(String name, String location, String link);

  /// No description provided for @shareCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied to share'**
  String get shareCopied;

  /// No description provided for @visitedToggle.
  ///
  /// In en, this message translates to:
  /// **'I\'ve been here'**
  String get visitedToggle;

  /// No description provided for @visitedMarked.
  ///
  /// In en, this message translates to:
  /// **'Visited'**
  String get visitedMarked;

  /// No description provided for @visitedProgress.
  ///
  /// In en, this message translates to:
  /// **'Visited {count} of {total} places'**
  String visitedProgress(int count, int total);

  /// No description provided for @visitedSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save. Try again.'**
  String get visitedSaveFailed;

  /// No description provided for @quizReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review your answers'**
  String get quizReviewTitle;

  /// No description provided for @quizYourAnswer.
  ///
  /// In en, this message translates to:
  /// **'Your answer: {answer}'**
  String quizYourAnswer(String answer);

  /// No description provided for @quizCorrectAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct answer: {answer}'**
  String quizCorrectAnswer(String answer);

  /// No description provided for @visitNotesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search your notes'**
  String get visitNotesSearchHint;

  /// No description provided for @visitNotesNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No notes match your search.'**
  String get visitNotesNoMatches;

  /// No description provided for @placeGuideIntro.
  ///
  /// In en, this message translates to:
  /// **'Ask about this place. Answers come from the history saved in the app. This is not live AI.'**
  String get placeGuideIntro;

  /// No description provided for @placeGuideQuestion.
  ///
  /// In en, this message translates to:
  /// **'Your question'**
  String get placeGuideQuestion;

  /// No description provided for @placeGuidePeriods.
  ///
  /// In en, this message translates to:
  /// **'Or choose a period'**
  String get placeGuidePeriods;

  /// No description provided for @placeGuideNoMatch.
  ///
  /// In en, this message translates to:
  /// **'The app has no saved fact about that. Try other words or choose a period.'**
  String get placeGuideNoMatch;

  /// No description provided for @sitesMapTitle.
  ///
  /// In en, this message translates to:
  /// **'Map of all places'**
  String get sitesMapTitle;

  /// No description provided for @sitesMapHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a marker to choose a place. Tap a number to zoom in.'**
  String get sitesMapHint;

  /// No description provided for @sitesMapCredit.
  ///
  /// In en, this message translates to:
  /// **'Map data: Natural Earth'**
  String get sitesMapCredit;

  /// No description provided for @quizPractiseMistakes.
  ///
  /// In en, this message translates to:
  /// **'Practise your mistakes ({count})'**
  String quizPractiseMistakes(int count);

  /// No description provided for @quizPracticeRound.
  ///
  /// In en, this message translates to:
  /// **'Practice round: does not change your best score'**
  String get quizPracticeRound;

  /// No description provided for @toolboxTitle.
  ///
  /// In en, this message translates to:
  /// **'Travel tools'**
  String get toolboxTitle;

  /// No description provided for @toolboxLearn.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get toolboxLearn;

  /// No description provided for @toolboxPlan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get toolboxPlan;

  /// No description provided for @toolboxMine.
  ///
  /// In en, this message translates to:
  /// **'My progress'**
  String get toolboxMine;

  /// No description provided for @dailyFactTitle.
  ///
  /// In en, this message translates to:
  /// **'History fact of the day'**
  String get dailyFactTitle;

  /// No description provided for @historySearchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search all history'**
  String get historySearchTitle;

  /// No description provided for @historySearchHint.
  ///
  /// In en, this message translates to:
  /// **'A word, name or year'**
  String get historySearchHint;

  /// No description provided for @historySearchEmpty.
  ///
  /// In en, this message translates to:
  /// **'No facts match your search.'**
  String get historySearchEmpty;

  /// No description provided for @sortLabel.
  ///
  /// In en, this message translates to:
  /// **'Sort places'**
  String get sortLabel;

  /// No description provided for @sortSuggested.
  ///
  /// In en, this message translates to:
  /// **'Suggested'**
  String get sortSuggested;

  /// No description provided for @sortName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get sortName;

  /// No description provided for @sortCountry.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get sortCountry;

  /// No description provided for @sortOldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest first'**
  String get sortOldest;

  /// No description provided for @nearbyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nearest places'**
  String get nearbyTitle;

  /// No description provided for @distanceKm.
  ///
  /// In en, this message translates to:
  /// **'{km} km'**
  String distanceKm(String km);

  /// No description provided for @compareTitle.
  ///
  /// In en, this message translates to:
  /// **'Compare two places'**
  String get compareTitle;

  /// No description provided for @compareFirst.
  ///
  /// In en, this message translates to:
  /// **'First place'**
  String get compareFirst;

  /// No description provided for @compareSecond.
  ///
  /// In en, this message translates to:
  /// **'Second place'**
  String get compareSecond;

  /// No description provided for @comparePeriod.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get comparePeriod;

  /// No description provided for @compareDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance between them'**
  String get compareDistance;

  /// No description provided for @sitesTimelineTitle.
  ///
  /// In en, this message translates to:
  /// **'Timeline of all places'**
  String get sitesTimelineTitle;

  /// No description provided for @flashcardsTitle.
  ///
  /// In en, this message translates to:
  /// **'Flashcards'**
  String get flashcardsTitle;

  /// No description provided for @flashcardsShow.
  ///
  /// In en, this message translates to:
  /// **'Show answer'**
  String get flashcardsShow;

  /// No description provided for @flashcardsKnow.
  ///
  /// In en, this message translates to:
  /// **'I knew it'**
  String get flashcardsKnow;

  /// No description provided for @flashcardsAgain.
  ///
  /// In en, this message translates to:
  /// **'Show it again later'**
  String get flashcardsAgain;

  /// No description provided for @flashcardsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 card left} other{{count} cards left}}'**
  String flashcardsLeft(int count);

  /// No description provided for @flashcardsDone.
  ///
  /// In en, this message translates to:
  /// **'You know all the cards!'**
  String get flashcardsDone;

  /// No description provided for @mixedQuizTitle.
  ///
  /// In en, this message translates to:
  /// **'Mixed quiz: 10 questions'**
  String get mixedQuizTitle;

  /// No description provided for @quizHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Quiz history'**
  String get quizHistoryTitle;

  /// No description provided for @quizHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'Finish a quiz to see it here.'**
  String get quizHistoryEmpty;

  /// No description provided for @quizHistoryClear.
  ///
  /// In en, this message translates to:
  /// **'Clear quiz history'**
  String get quizHistoryClear;

  /// No description provided for @visitDateAdd.
  ///
  /// In en, this message translates to:
  /// **'Add the date of your visit'**
  String get visitDateAdd;

  /// No description provided for @visitDateOn.
  ///
  /// In en, this message translates to:
  /// **'Visited on {date}'**
  String visitDateOn(String date);

  /// No description provided for @ratingTitle.
  ///
  /// In en, this message translates to:
  /// **'My rating'**
  String get ratingTitle;

  /// No description provided for @ratingStars.
  ///
  /// In en, this message translates to:
  /// **'{count} out of 5 stars'**
  String ratingStars(int count);

  /// No description provided for @badgesTitle.
  ///
  /// In en, this message translates to:
  /// **'Badges'**
  String get badgesTitle;

  /// No description provided for @badgesProgress.
  ///
  /// In en, this message translates to:
  /// **'{earned} of {total} earned'**
  String badgesProgress(int earned, int total);

  /// No description provided for @badgeFirstVisit.
  ///
  /// In en, this message translates to:
  /// **'Visit your first place'**
  String get badgeFirstVisit;

  /// No description provided for @badgeFiveVisits.
  ///
  /// In en, this message translates to:
  /// **'Visit 5 places'**
  String get badgeFiveVisits;

  /// No description provided for @badgeAllVisits.
  ///
  /// In en, this message translates to:
  /// **'Visit every place'**
  String get badgeAllVisits;

  /// No description provided for @badgeFirstNote.
  ///
  /// In en, this message translates to:
  /// **'Write your first note'**
  String get badgeFirstNote;

  /// No description provided for @badgeFirstQuiz.
  ///
  /// In en, this message translates to:
  /// **'Finish your first quiz'**
  String get badgeFirstQuiz;

  /// No description provided for @badgePerfectQuiz.
  ///
  /// In en, this message translates to:
  /// **'Answer a whole quiz correctly'**
  String get badgePerfectQuiz;

  /// No description provided for @badgeAllQuizzes.
  ///
  /// In en, this message translates to:
  /// **'Get a full score in every quiz'**
  String get badgeAllQuizzes;

  /// No description provided for @badgeThreeRatings.
  ///
  /// In en, this message translates to:
  /// **'Rate 3 places'**
  String get badgeThreeRatings;

  /// No description provided for @tripTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip planner'**
  String get tripTitle;

  /// No description provided for @tripEmpty.
  ///
  /// In en, this message translates to:
  /// **'Add places to plan a trip.'**
  String get tripEmpty;

  /// No description provided for @tripAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a place'**
  String get tripAdd;

  /// No description provided for @tripTotal.
  ///
  /// In en, this message translates to:
  /// **'About {km} km in a straight line'**
  String tripTotal(String km);

  /// No description provided for @tripShorten.
  ///
  /// In en, this message translates to:
  /// **'Put in a shorter order'**
  String get tripShorten;

  /// No description provided for @tripOpenMap.
  ///
  /// In en, this message translates to:
  /// **'Open route in Google Maps'**
  String get tripOpenMap;

  /// No description provided for @moveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get moveUp;

  /// No description provided for @moveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get moveDown;

  /// No description provided for @removeItem.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeItem;

  /// No description provided for @packingTitle.
  ///
  /// In en, this message translates to:
  /// **'Packing list'**
  String get packingTitle;

  /// No description provided for @packingAdd.
  ///
  /// In en, this message translates to:
  /// **'Add an item'**
  String get packingAdd;

  /// No description provided for @packingProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} packed'**
  String packingProgress(int done, int total);

  /// No description provided for @packingReset.
  ///
  /// In en, this message translates to:
  /// **'Uncheck everything'**
  String get packingReset;

  /// No description provided for @packPassport.
  ///
  /// In en, this message translates to:
  /// **'Passport or ID'**
  String get packPassport;

  /// No description provided for @packWater.
  ///
  /// In en, this message translates to:
  /// **'Water bottle'**
  String get packWater;

  /// No description provided for @packHat.
  ///
  /// In en, this message translates to:
  /// **'Hat'**
  String get packHat;

  /// No description provided for @packShoes.
  ///
  /// In en, this message translates to:
  /// **'Walking shoes'**
  String get packShoes;

  /// No description provided for @packSunscreen.
  ///
  /// In en, this message translates to:
  /// **'Sunscreen'**
  String get packSunscreen;

  /// No description provided for @packCharger.
  ///
  /// In en, this message translates to:
  /// **'Phone charger'**
  String get packCharger;

  /// No description provided for @packMedicine.
  ///
  /// In en, this message translates to:
  /// **'Personal medicine'**
  String get packMedicine;

  /// No description provided for @packTickets.
  ///
  /// In en, this message translates to:
  /// **'Tickets and bookings'**
  String get packTickets;

  /// No description provided for @notesExport.
  ///
  /// In en, this message translates to:
  /// **'Share my notes'**
  String get notesExport;

  /// No description provided for @backupTitle.
  ///
  /// In en, this message translates to:
  /// **'Back up my data'**
  String get backupTitle;

  /// No description provided for @backupBody.
  ///
  /// In en, this message translates to:
  /// **'Your notes, visits, scores and trip stay only on this phone. Copy the backup text and keep it somewhere safe, or paste it on a new phone.'**
  String get backupBody;

  /// No description provided for @backupCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy backup'**
  String get backupCopy;

  /// No description provided for @backupCopied.
  ///
  /// In en, this message translates to:
  /// **'Backup copied. It includes your notes, so share it with care.'**
  String get backupCopied;

  /// No description provided for @backupPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste a backup here'**
  String get backupPaste;

  /// No description provided for @backupRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get backupRestore;

  /// No description provided for @backupConfirm.
  ///
  /// In en, this message translates to:
  /// **'This replaces the notes, visits, scores and trip that are on this phone now. This cannot be undone.'**
  String get backupConfirm;

  /// No description provided for @backupInvalid.
  ///
  /// In en, this message translates to:
  /// **'This is not a valid PastVoy backup. Nothing was changed.'**
  String get backupInvalid;

  /// No description provided for @backupRestored.
  ///
  /// In en, this message translates to:
  /// **'Your data was restored.'**
  String get backupRestored;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'he',
    'it',
    'pt',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'he':
      return AppLocalizationsHe();
    case 'it':
      return AppLocalizationsIt();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
