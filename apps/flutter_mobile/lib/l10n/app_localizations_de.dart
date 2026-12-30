// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'PastVoy';

  @override
  String get languageSelectorTooltip => 'Sprache auswählen';

  @override
  String get languageSelectorTitle => 'Sprache';

  @override
  String get systemLanguage => 'Gerätesprache verwenden';

  @override
  String get translationCoverageNotice =>
      'Deutsche Übersetzung: Einige historische Texte können noch auf Englisch sein.';

  @override
  String get aboutOfflineAccessTooltip => 'Über den Offline-Zugriff';

  @override
  String get brandSemantics =>
      'PastVoy, Entdecke die Vergangenheit. Erlebe Geschichte.';

  @override
  String get featuredDestinations => 'Empfohlene Orte';

  @override
  String get viewAll => 'Alle ansehen';

  @override
  String get discoverHistoricalDestinations => 'Historische Orte entdecken';

  @override
  String get homeEyebrow => 'IN DEINEM TEMPO · OHNE ANMELDUNG';

  @override
  String get homeTagline => 'Entdecke die Vergangenheit. Erlebe Geschichte.';

  @override
  String get homeDescription =>
      'Entdecke Orte, verstehe ihren Hintergrund und sieh, wie PastVoy geprüfte Geschichten lebendig machen kann.';

  @override
  String get searchHistoricalDestinationsSemantics => 'Historische Orte suchen';

  @override
  String get homeSearchPrompt => 'Was möchtest du erkunden?';

  @override
  String get offlineByDesign => 'Offline gedacht';

  @override
  String get offlineCurrentCapabilities =>
      'Ortsprofile, interaktive synthetische Panoramen, Erzählung, Untertitel, Transkripte und Herkunftsangaben sind in diesem Kurs-MVP enthalten. Anmeldung, GPS, Cloud-Konto oder Netzwerk sind nicht nötig.';

  @override
  String get offlineFutureCapabilities =>
      'Karten, herunterladbare Inhaltspakete, Live-KI-Führung und historisch geprüfte Rekonstruktionen sind für später geplant und in dieser Version nicht verfügbar.';

  @override
  String get discoverTitle => 'Entdecken';

  @override
  String get discoverHeading => 'Finde deine nächste Geschichte';

  @override
  String get discoverDisclosure =>
      'Durchsuche lokale Demo-Profile. Die historischen Texte sind noch nicht zur Veröffentlichung freigegeben.';

  @override
  String get searchDestinationsLabel => 'Orte suchen';

  @override
  String get searchDestinationsHint => 'Name oder Ort';

  @override
  String get clearSearchTooltip => 'Suche löschen';

  @override
  String get categoryLabel => 'Kategorie';

  @override
  String get categoryAncientCities => 'Antike Städte';

  @override
  String get categoryArchitecture => 'Architektur';

  @override
  String get categoryArchaeology => 'Archäologie';

  @override
  String get allLabel => 'Alle';

  @override
  String get countryLabel => 'Land';

  @override
  String get allCountries => 'Alle Länder';

  @override
  String destinationResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Orte',
      one: '1 Ort',
      zero: '0 Orte',
    );
    return '$_temp0';
  }

  @override
  String get noDestinationsFound => 'Keine Orte gefunden';

  @override
  String get emptyDestinationGuidance =>
      'Versuche eine andere Suche oder setze die Filter zurück.';

  @override
  String get resetFilters => 'Filter zurücksetzen';

  @override
  String get explore => 'Erkunden';

  @override
  String get demoContentBadge => 'DEMO-INHALT';

  @override
  String get demoContentSemantics =>
      'Demo-Inhalt, nicht historisch freigegeben';

  @override
  String get illustratedPlaceholder => 'ILLUSTRIERTER PLATZHALTER';

  @override
  String illustratedPlaceholderSemantics(String destinationName) {
    return 'Illustrierter Platzhalter für $destinationName';
  }

  @override
  String destinationLocation(String location, String country) {
    return '$location, $country';
  }

  @override
  String get aboutThisProfile => 'Über dieses Profil';

  @override
  String get demonstrationProfileDisclosure =>
      'Demo-Profil: Der historische Text hat noch keine Quellen pro Aussage und keine fachliche historische Prüfung. Die Fotos stehen unter freier Lizenz von Wikimedia Commons und werden auf dieser Seite genannt.';

  @override
  String get availableExperiences => 'Verfügbare Erlebnisse';

  @override
  String get takeMeBack => 'Zurück in die Zeit';

  @override
  String get validatingOfflineContentPack =>
      'Offline-Inhaltspaket wird geprüft…';

  @override
  String get staticFallback => 'Statische Ansicht';

  @override
  String get contentPackFailure =>
      'Das geprüfte synthetische Inhaltspaket konnte nicht geladen werden. Ungeprüfte Panoramen oder Erzählungen werden nicht angezeigt.';

  @override
  String get retryValidation => 'Prüfung wiederholen';

  @override
  String get syntheticInteractiveFixture =>
      'SYNTHETISCHER TEST · INTERAKTIV 360°';

  @override
  String openedFromDestinationDisclosure(String destinationName) {
    return 'Geöffnet von $destinationName, aber dieser technische Test zeigt weder $destinationName noch einen anderen echten Ort.';
  }

  @override
  String get requestedPeriodLoadFailure =>
      'Der gewählte Zeitraum konnte nicht geladen werden.';

  @override
  String get narrationPausedForPeriodLoad =>
      'Erzählung pausiert, während der nächste fiktive Zeitraum lädt.';

  @override
  String get narrationUnavailableForPeriod =>
      'Für diesen fiktiven Zeitraum gibt es keine Erzählung. Bild und Hinweise bleiben offline verfügbar.';

  @override
  String get backToSiteDetails => 'Zurück zu den Ortsdetails';

  @override
  String get selectFictionalPeriod => 'Fiktiven Zeitraum wählen';

  @override
  String get fictionalPeriodDisclosure =>
      'Nur synthetische Testwerte. Es sind keine archäologischen Daten oder Rekonstruktionen.';

  @override
  String get loadingSelectedPeriodSemantics =>
      'Panorama des gewählten fiktiven Zeitraums wird geladen';

  @override
  String get loadingSelectedPanorama => 'Gewähltes Panorama wird geladen…';

  @override
  String get selectedState => 'Ausgewählt';

  @override
  String get loadingState => 'Wird geladen';

  @override
  String get notSelectedState => 'Nicht ausgewählt';

  @override
  String periodSemantics(String periodName, String dateLabel, String namedEra) {
    return '$periodName, $dateLabel, $namedEra';
  }

  @override
  String periodSelectedAnnouncement(String periodName) {
    return '$periodName ausgewählt. Panorama bereit.';
  }

  @override
  String periodLoadFailedAnnouncement(String periodName) {
    return '$periodName konnte nicht geladen werden. Das vorige Panorama bleibt.';
  }

  @override
  String get loadingValidatedFictionalPanorama =>
      'Geprüftes fiktives Panorama wird geladen…';

  @override
  String previousPanoramaRetained(String message) {
    return '$message Das vorige Panorama bleibt.';
  }

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get verifiedEvidence => 'Geprüfte Belege';

  @override
  String get expertReviewedInterpretation => 'Von Fachleuten geprüfte Deutung';

  @override
  String get unreviewedSyntheticDemonstration => 'Ungeprüfte synthetische Demo';

  @override
  String get aiGeneratedSyntheticFixture => 'KI-erzeugter synthetischer Test';

  @override
  String periodReviewSummary(String confidence, String reviewStatus) {
    return '$confidence · $reviewStatus';
  }

  @override
  String get validatedProvenance => 'Geprüfte Herkunft';

  @override
  String validatedAssetCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count enthaltene Dateien haben die Größen- und SHA-256-Prüfung bestanden.',
      one: '1 enthaltene Datei hat die Größen- und SHA-256-Prüfung bestanden.',
    );
    return '$_temp0';
  }

  @override
  String packReviewSummary(String packId, String reviewStatus) {
    return 'Paket: $packId · Prüfstatus: $reviewStatus';
  }

  @override
  String evidenceConfidenceLabel(String confidence) {
    return 'Belegsicherheit: $confidence';
  }

  @override
  String licenseLabel(String licenseName) {
    return 'Lizenz: $licenseName';
  }

  @override
  String attributionLabel(String attribution) {
    return 'Namensnennung: $attribution';
  }

  @override
  String get offlineExperienceDisclosure =>
      'Offline verfügbar: Panorama, statische Ansicht, Erzählung, Untertitel, Transkript und Herkunftsdaten sind enthalten und werden vor der Nutzung geprüft.';

  @override
  String get staticPanoramaSemantics =>
      'Statische Ansicht des synthetischen Panoramas';

  @override
  String get interactivePanoramaSemantics =>
      'Interaktives synthetisches 360-Grad-Panorama. Zum Drehen ziehen, zum Zoomen mit zwei Fingern spreizen.';

  @override
  String get zoomOutTooltip => 'Verkleinern';

  @override
  String get resetView => 'Ansicht zurücksetzen';

  @override
  String get zoomInTooltip => 'Vergrößern';

  @override
  String get interactiveView => 'Interaktive Ansicht';

  @override
  String get staticFallbackActive =>
      'Die statische Ansicht ist aktiv. Der ganze synthetische Test bleibt ohne Bewegungssteuerung sichtbar.';

  @override
  String panoramaGestureInstructions(String zoom) {
    return 'Ziehen zum Umsehen · Zwei Finger oder Zoomtasten · $zoom×';
  }

  @override
  String get interactiveImageUnavailable => 'Interaktives Bild nicht verfügbar';

  @override
  String get interactiveImageUnavailableGuidance =>
      'Nutze das barrierefreie Transkript und die Herkunftsangaben unten.';

  @override
  String get loadingBundledSyntheticFixture =>
      'Enthaltener synthetischer Test wird geladen…';

  @override
  String get loadingVerifiedOfflinePanorama =>
      'Geprüftes Offline-Panorama wird geladen…';

  @override
  String get narrationComplete => 'Erzählung beendet.';

  @override
  String get noCaptionAtPosition =>
      'An dieser Stelle gibt es keinen Untertitel.';

  @override
  String get hideTranscript => 'Transkript ausblenden';

  @override
  String get fullTranscript => 'Ganzes Transkript';

  @override
  String get syntheticNarrationAndCaptions =>
      'Synthetische Erzählung und Untertitel';

  @override
  String get syntheticNarrationDisclosure =>
      'Enthaltenes technisches Offline-Audio. Es beschreibt keinen echten Ort, keine historische Epoche und keine Rekonstruktion.';

  @override
  String get loadingVerifiedNarration =>
      'Geprüfte lokale Erzählung wird geladen…';

  @override
  String get narrationUnavailable => 'Die Erzählung ist nicht verfügbar.';

  @override
  String get narrationPositionSemantics => 'Position der Erzählung';

  @override
  String narrationPositionValue(String position, String duration) {
    return '$position von $duration';
  }

  @override
  String currentCaptionSemantics(String caption) {
    return 'Aktueller Untertitel: $caption';
  }

  @override
  String get pauseNarration => 'Erzählung pausieren';

  @override
  String get replayNarration => 'Erzählung wiederholen';

  @override
  String get resumeNarration => 'Erzählung fortsetzen';

  @override
  String get playNarration => 'Erzählung abspielen';

  @override
  String get backFiveSeconds => '5 Sekunden zurück';

  @override
  String get forwardFiveSeconds => '5 Sekunden vor';

  @override
  String get askPastVoy => 'Frag PastVoy';

  @override
  String get offlineDemoNotLiveAi => 'OFFLINE-DEMO · KEINE LIVE-KI';

  @override
  String get askPastVoyDisclosure =>
      'Entdecke Erklärungen mit Quellen zu diesem synthetischen Test. Fragen bleiben auf diesem Gerät und werden vordefinierten Lernantworten zugeordnet.';

  @override
  String get openAskPastVoy => 'Frag PastVoy öffnen';

  @override
  String get guideQuestionSemantics => 'Frage an die Offline-Demo von PastVoy';

  @override
  String get guideQuestionLabel => 'Frage zu diesem Erlebnis';

  @override
  String get guideQuestionHint => 'Welche Details sind historisch belegt?';

  @override
  String get suggestedQuestions => 'Vorgeschlagene Fragen';

  @override
  String get findOfflineAnswer => 'Offline-Antwort suchen';

  @override
  String get findingOfflineAnswerSemantics =>
      'Offline-Antwort mit Quellen wird gesucht';

  @override
  String get noGuideAnswerSelectedSemantics => 'Noch keine Antwort ausgewählt';

  @override
  String get guideEmptyState =>
      'Wähle eine vorgeschlagene Frage oder gib eine eigene ein. Nicht unterstützte Fragen bekommen eine sichere Erklärung statt einer Vermutung.';

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String get offlineGuideAnswerSemantics => 'Antwort des Offline-Guides';

  @override
  String get unsupportedQuestionResponseSemantics =>
      'Antwort auf eine nicht unterstützte Frage';

  @override
  String get offlineAnswer => 'Offline-Antwort';

  @override
  String get historicalUncertainty => 'Historische Unsicherheit';

  @override
  String get sources => 'Quellen';

  @override
  String sourceMetadataDisclosure(String locator) {
    return '$locator · Technische Metadaten, kein historischer Beleg';
  }

  @override
  String get guideGenericFailure =>
      'Der Offline-Guide konnte gerade nicht antworten. Es wurde keine historische Aussage erzeugt.';

  @override
  String get guideEmptyQuestionError => 'Gib zuerst eine Frage ein.';

  @override
  String guideQuestionTooLongError(int maxLength) {
    return 'Die Frage muss kürzer als $maxLength Zeichen sein.';
  }

  @override
  String get guideUnsupportedCharactersError =>
      'Die Frage enthält nicht unterstützte Zeichen.';

  @override
  String get savedDestinations => 'Gespeicherte Orte';

  @override
  String get saveDestination => 'Ort speichern';

  @override
  String get removeSavedDestination => 'Gespeicherten Ort entfernen';

  @override
  String get savedDestinationsEmpty =>
      'Noch keine gespeicherten Orte. Öffne einen Ort, um ihn zu speichern.';

  @override
  String get savedDestinationsOffline =>
      'Bereits vorhandene lokale Inhalte lassen sich offline öffnen.';

  @override
  String get savedDestinationsUnavailable =>
      'Gespeicherte Orte konnten nicht geladen werden.';

  @override
  String get savedDestinationWriteFailed =>
      'Die Änderung konnte nicht gespeichert werden. Bitte versuche es erneut.';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsTooltip => 'Einstellungen öffnen';

  @override
  String get settingsGeneralSection => 'Allgemein';

  @override
  String get settingsLanguage => 'App-Sprache';

  @override
  String get settingsDisplaySection => 'Anzeige und Barrierefreiheit';

  @override
  String get settingsTextSize => 'Textgröße';

  @override
  String get textSizeStandard => 'Standard';

  @override
  String get textSizeLarge => 'Groß';

  @override
  String get textSizeExtraLarge => 'Sehr groß';

  @override
  String get settingsTextSizePreview =>
      'Vorschau: Entdecke die Vergangenheit in einer Größe, die für dich angenehm ist.';

  @override
  String get settingsReduceMotion => 'Bewegung reduzieren';

  @override
  String get settingsReduceMotionSubtitle =>
      'Seiten- und Panel-Animationen ausschalten';

  @override
  String get settingsAboutSection => 'Über';

  @override
  String get settingsAboutBody =>
      'Kurs-MVP, Version 1.0.0. Erstellt von Hady Amasha und Reem Abbas für den Kurs Entwicklung smarter mobiler Apps.';

  @override
  String get settingsSaveFailed =>
      'Diese Einstellung konnte nicht gespeichert werden. Bitte versuche es erneut.';

  @override
  String get quizStart => 'Teste dein Wissen';

  @override
  String quizTitle(String destination) {
    return 'Quiz: $destination';
  }

  @override
  String quizQuestionProgress(int current, int total) {
    return 'Frage $current von $total';
  }

  @override
  String get quizCorrect => 'Richtig!';

  @override
  String quizIncorrect(String answer) {
    return 'Nicht ganz. Die richtige Antwort ist: $answer';
  }

  @override
  String get quizNext => 'Nächste Frage';

  @override
  String get quizSeeResults => 'Ergebnis ansehen';

  @override
  String get quizResultTitle => 'Quiz beendet';

  @override
  String quizScore(int score, int total) {
    return 'Du hast $score von $total richtig';
  }

  @override
  String get quizNewBest => 'Neuer persönlicher Rekord!';

  @override
  String quizBestScore(int score, int total) {
    return 'Dein Bestwert: $score von $total';
  }

  @override
  String get quizTryAgain => 'Nochmal versuchen';

  @override
  String get quizBackToDestination => 'Zurück zum Ort';

  @override
  String get quizDisclosure =>
      'Die Fragen sind auf Englisch und nutzen gut belegte allgemeine Fakten. Sie sind eine Lernhilfe, keine geprüfte historische Aussage.';

  @override
  String get onboardingSkip => 'Überspringen';

  @override
  String get onboardingNext => 'Weiter';

  @override
  String get onboardingGetStarted => 'Los geht\'s';

  @override
  String get onboardingDiscoverTitle => 'Historische Orte entdecken';

  @override
  String get onboardingDiscoverBody =>
      'Durchstöbere ausgewählte Orte, suche nach Namen und filtere nach Kategorie oder Land. Kein Konto nötig.';

  @override
  String get onboardingTakeMeBackTitle => 'Zurück in die Zeit';

  @override
  String get onboardingTakeMeBackBody =>
      'Tauche in eine interaktive 360°-Szene ein, höre die Erzählung und folge Untertiteln und Transkript.';

  @override
  String get onboardingRememberTitle => 'Lernen, speichern, erinnern';

  @override
  String get onboardingRememberBody =>
      'Speichere Orte, teste dich mit einem Quiz und schreibe eigene Besuchsnotizen. Alles funktioniert offline.';

  @override
  String onboardingPageIndicator(int current, int total) {
    return 'Seite $current von $total';
  }

  @override
  String get settingsShowIntro => 'Einführung erneut zeigen';

  @override
  String get yourJourneyTitle => 'Deine Reise';

  @override
  String get visitNotesTitle => 'Meine Besuchsnotizen';

  @override
  String visitNotesOpen(int count) {
    return 'Meine Besuchsnotizen ($count)';
  }

  @override
  String get visitNotesEmptyForPlace =>
      'Du hast noch nichts über diesen Ort geschrieben.';

  @override
  String get visitNotesAdd => 'Notiz hinzufügen';

  @override
  String get visitNotesEdit => 'Notiz bearbeiten';

  @override
  String get visitNotesHint =>
      'Was hast du hier gesehen, gefühlt oder gelernt?';

  @override
  String get visitNotesSave => 'Speichern';

  @override
  String get visitNotesDelete => 'Notiz löschen';

  @override
  String get visitNotesSaved => 'Notiz gespeichert';

  @override
  String get visitNotesDeleted => 'Notiz gelöscht';

  @override
  String get visitNotesSaveFailed =>
      'Die Notiz konnte nicht gespeichert werden. Bitte versuche es erneut.';

  @override
  String get visitNotesListEmpty =>
      'Noch keine Besuchsnotizen. Öffne einen Ort und schreibe deine erste Notiz.';

  @override
  String get visitNotesPrivacy =>
      'Notizen bleiben nur auf diesem Gerät und werden nie hochgeladen.';

  @override
  String get recentlyViewedTitle => 'Zuletzt angesehen';

  @override
  String get recentlyViewedClear => 'Verlauf löschen';

  @override
  String get recentlyViewedEmpty => 'Orte, die du öffnest, erscheinen hier.';

  @override
  String get settingsLanguageSection => 'Sprache';

  @override
  String get settingsLanguageTile => 'App-Sprache';

  @override
  String get settingsCaptionsNarrationSection => 'Untertitel und Erzählung';

  @override
  String get settingsCaptions => 'Untertitel anzeigen';

  @override
  String get settingsCaptionsDescription =>
      'Zeigt den aktuellen Untertitel unter den Erzählsteuerungen.';

  @override
  String get settingsNarrationAutoplay => 'Erzählung automatisch starten';

  @override
  String get settingsNarrationAutoplayDescription =>
      'Spielt die Erzählung ab, sobald ein Erlebnis geladen ist.';

  @override
  String get settingsTranscriptDefault =>
      'Ganzes Transkript standardmäßig öffnen';

  @override
  String get settingsTranscriptDefaultDescription =>
      'Zeigt den kompletten Erzähltext ohne zusätzliches Tippen.';

  @override
  String get settingsMotionSection => 'Bewegung';

  @override
  String get settingsReducedMotion => 'Bewegung reduzieren';

  @override
  String get settingsReducedMotionDescription =>
      'Schaltet Übergänge und dekorative Animationen aus. Die Geräteeinstellung wird ebenfalls beachtet.';

  @override
  String get settingsAppearanceSection => 'Erscheinungsbild';

  @override
  String get settingsAppearanceSystem => 'System';

  @override
  String get settingsAppearanceLight => 'Hell';

  @override
  String get settingsAppearanceDark => 'Dunkel';

  @override
  String get settingsAccountSection => 'Konto';

  @override
  String settingsSignedInAs(String username) {
    return 'Angemeldet als $username';
  }

  @override
  String get settingsLogout => 'Abmelden';

  @override
  String get settingsSavedLocally =>
      'Einstellungen werden auf diesem Gerät gespeichert.';

  @override
  String get loginTitle => 'Willkommen zurück';

  @override
  String get loginSubtitle =>
      'Melde dich an, um deine Reise durch die Geschichte fortzusetzen.';

  @override
  String get loginUsernameLabel => 'Benutzername';

  @override
  String get loginPasswordLabel => 'Passwort';

  @override
  String get loginUsernameRequired => 'Gib deinen Benutzernamen ein.';

  @override
  String get loginPasswordRequired => 'Gib dein Passwort ein.';

  @override
  String get loginShowPassword => 'Passwort anzeigen';

  @override
  String get loginHidePassword => 'Passwort verbergen';

  @override
  String get loginSubmit => 'Anmelden';

  @override
  String get loginSigningIn => 'Anmeldung läuft…';

  @override
  String get loginInvalidCredentials =>
      'Benutzername oder Passwort ist falsch.';

  @override
  String get loginRateLimited =>
      'Zu viele Versuche. Warte ein paar Minuten und versuche es erneut.';

  @override
  String get loginServiceUnavailable =>
      'Der Anmeldedienst ist nicht erreichbar. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get loginNotConfigured =>
      'Die Anmeldung ist in dieser Version nicht eingerichtet. Frag den Projektverantwortlichen nach den Starteinstellungen.';

  @override
  String get loginDemoModeNotice =>
      'Demo-Modus: Die Zugangsdaten werden auf diesem Gerät geprüft. Das ist keine sichere Zugangskontrolle.';

  @override
  String get loginDevelopmentServerNotice =>
      'Entwicklungsserver über HTTP: Der Server prüft die Zugangsdaten, aber die Verbindung ist nicht verschlüsselt.';

  @override
  String get loginSecureServerNotice =>
      'Die Zugangsdaten werden vom PastVoy-Anmeldeserver über HTTPS geprüft.';

  @override
  String get loginPrivateAccessNotice =>
      'Private Demo. Der Zugang ist auf den Projektverantwortlichen beschränkt.';

  @override
  String get lockTitle => 'PastVoy gesperrt';

  @override
  String get lockUnlock => 'Entsperren';

  @override
  String get lockPasswordPrompt => 'Gib dein Passwort zum Entsperren ein.';

  @override
  String lockCountdown(int seconds) {
    return 'Sperre in $seconds s. Tippe auf den Bildschirm, um zu bleiben.';
  }

  @override
  String get settingsSecuritySection => 'Sicherheit';

  @override
  String get settingsAutoLock => 'Automatische Sperre';

  @override
  String settingsAutoLockDescription(String duration) {
    return 'PastVoy nach so langer Inaktivität sperren. Aktuell: $duration.';
  }

  @override
  String get autoLock10Seconds => '10 Sekunden';

  @override
  String get autoLock30Seconds => '30 Sekunden';

  @override
  String get autoLock1Minute => '1 Minute';

  @override
  String get autoLock5Minutes => '5 Minuten';

  @override
  String destinationPhotoSemantics(String destinationName) {
    return 'Foto von $destinationName';
  }

  @override
  String photoCredit(String credit) {
    return 'Foto: $credit';
  }

  @override
  String get video360Badge => '360°-VIDEO';

  @override
  String get video360Title => 'Tritt in 360° ein';

  @override
  String video360Body(String channel) {
    return 'Ein echtes 360°-Video von $channel. Ziehe das Bild oder drehe dein Handy, um dich umzusehen.';
  }

  @override
  String get watch360Video => '360°-Video ansehen';

  @override
  String video360Unavailable(String url) {
    return 'Das Video konnte nicht geöffnet werden. Du findest es unter $url';
  }

  @override
  String get autoLockOff => 'Aus';

  @override
  String get timeTravelTitle => 'Reise in die Vergangenheit';

  @override
  String get timeTravelBody =>
      'Ein kurzer Film mit erzählter Geschichte, danach eine 360°-Ansicht, in der du die Epochen wechselst.';

  @override
  String get playTimeTravelFilm => 'Film abspielen';

  @override
  String get skipToPanorama => 'Zu 360° springen';

  @override
  String get replayFilm => 'Wiederholen';

  @override
  String get closeFilm => 'Schließen';

  @override
  String get aiReconstruction => 'KI-Rekonstruktion';

  @override
  String get panoramaNotGenerated =>
      'Das 360°-Bild für diese Epoche wurde noch nicht erstellt.';

  @override
  String get dragToLookAround => 'Ziehen zum Umsehen';

  @override
  String get timeTravelBadge => 'ZEITREISE 360°';

  @override
  String get narrationVoice => 'Sprache der Erzählung';

  @override
  String get narrationSoundOff => 'Erzählung ausschalten';

  @override
  String get narrationSoundOn => 'Erzählung einschalten';

  @override
  String narrationVoiceMissing(String language) {
    return 'Dieses Handy hat noch keine Stimme für $language.';
  }

  @override
  String get installVoice => 'Installieren';

  @override
  String get view360 => '360°-Ansicht';

  @override
  String get settingsNarrationSpeed => 'Erzähltempo';

  @override
  String get settingsNarrationSpeedDescription =>
      'Wie schnell der Erzähler im Film spricht.';

  @override
  String get narrationSpeedSlow => 'Langsam';

  @override
  String get narrationSpeedNormal => 'Normal';

  @override
  String get narrationSpeedFast => 'Schnell';

  @override
  String get getDirections => 'Route planen';

  @override
  String get directionsUnavailable =>
      'Karten konnten auf diesem Handy nicht geöffnet werden.';

  @override
  String get shareDestination => 'Teilen';

  @override
  String shareDestinationText(String name, String location, String link) {
    return 'Entdecke $name in $location mit PastVoy. $link';
  }

  @override
  String get shareCopied => 'Zum Teilen kopiert';

  @override
  String get visitedToggle => 'Ich war hier';

  @override
  String get visitedMarked => 'Besucht';

  @override
  String visitedProgress(int count, int total) {
    return '$count von $total Orten besucht';
  }

  @override
  String get visitedSaveFailed =>
      'Speichern fehlgeschlagen. Versuche es erneut.';

  @override
  String get quizReviewTitle => 'Deine Antworten ansehen';

  @override
  String quizYourAnswer(String answer) {
    return 'Deine Antwort: $answer';
  }

  @override
  String quizCorrectAnswer(String answer) {
    return 'Richtige Antwort: $answer';
  }

  @override
  String get visitNotesSearchHint => 'Notizen durchsuchen';

  @override
  String get visitNotesNoMatches => 'Keine Notiz passt zu deiner Suche.';

  @override
  String get placeGuideIntro =>
      'Stell eine Frage zu diesem Ort. Die Antworten stammen aus der in der App gespeicherten Geschichte. Das ist keine Live-KI.';

  @override
  String get placeGuideQuestion => 'Deine Frage';

  @override
  String get placeGuidePeriods => 'Oder wähle eine Epoche';

  @override
  String get placeGuideNoMatch =>
      'Dazu ist in der App nichts gespeichert. Versuche andere Wörter oder wähle eine Epoche.';

  @override
  String get sitesMapTitle => 'Karte aller Orte';

  @override
  String get sitesMapHint =>
      'Tippe auf eine Markierung, um einen Ort zu wählen. Tippe auf eine Zahl, um heranzuzoomen.';

  @override
  String get sitesMapCredit => 'Kartendaten: Natural Earth';

  @override
  String quizPractiseMistakes(int count) {
    return 'Fehler üben ($count)';
  }

  @override
  String get quizPracticeRound => 'Übungsrunde: ändert deinen Bestwert nicht';

  @override
  String get toolboxTitle => 'Reisewerkzeuge';

  @override
  String get toolboxLearn => 'Lernen';

  @override
  String get toolboxPlan => 'Planen';

  @override
  String get toolboxMine => 'Mein Fortschritt';

  @override
  String get dailyFactTitle => 'Geschichtsfakt des Tages';

  @override
  String get historySearchTitle => 'Ganze Geschichte durchsuchen';

  @override
  String get historySearchHint => 'Ein Wort, Name oder Jahr';

  @override
  String get historySearchEmpty => 'Kein Fakt passt zu deiner Suche.';

  @override
  String get sortLabel => 'Orte sortieren';

  @override
  String get sortSuggested => 'Empfohlen';

  @override
  String get sortName => 'Nach Name';

  @override
  String get sortCountry => 'Land';

  @override
  String get sortOldest => 'Älteste zuerst';

  @override
  String get nearbyTitle => 'Nächste Orte';

  @override
  String distanceKm(String km) {
    return '$km km';
  }

  @override
  String get compareTitle => 'Zwei Orte vergleichen';

  @override
  String get compareFirst => 'Erster Ort';

  @override
  String get compareSecond => 'Zweiter Ort';

  @override
  String get comparePeriod => 'Epoche';

  @override
  String get compareDistance => 'Entfernung zueinander';

  @override
  String get sitesTimelineTitle => 'Zeitleiste aller Orte';

  @override
  String get flashcardsTitle => 'Lernkarten';

  @override
  String get flashcardsShow => 'Antwort zeigen';

  @override
  String get flashcardsKnow => 'Gewusst';

  @override
  String get flashcardsAgain => 'Später noch einmal';

  @override
  String flashcardsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Karten',
      one: 'Noch 1 Karte',
    );
    return '$_temp0';
  }

  @override
  String get flashcardsDone => 'Du kennst alle Karten!';

  @override
  String get mixedQuizTitle => 'Gemischtes Quiz: 10 Fragen';

  @override
  String get quizHistoryTitle => 'Quizverlauf';

  @override
  String get quizHistoryEmpty => 'Beende ein Quiz, um es hier zu sehen.';

  @override
  String get quizHistoryClear => 'Quizverlauf löschen';

  @override
  String get visitDateAdd => 'Besuchsdatum hinzufügen';

  @override
  String visitDateOn(String date) {
    return 'Besucht am $date';
  }

  @override
  String get ratingTitle => 'Meine Bewertung';

  @override
  String ratingStars(int count) {
    return '$count von 5 Sternen';
  }

  @override
  String get badgesTitle => 'Abzeichen';

  @override
  String badgesProgress(int earned, int total) {
    return '$earned von $total erreicht';
  }

  @override
  String get badgeFirstVisit => 'Besuche deinen ersten Ort';

  @override
  String get badgeFiveVisits => 'Besuche 5 Orte';

  @override
  String get badgeAllVisits => 'Besuche alle Orte';

  @override
  String get badgeFirstNote => 'Schreibe deine erste Notiz';

  @override
  String get badgeFirstQuiz => 'Beende dein erstes Quiz';

  @override
  String get badgePerfectQuiz => 'Löse ein ganzes Quiz fehlerfrei';

  @override
  String get badgeAllQuizzes => 'Erreiche in jedem Quiz die volle Punktzahl';

  @override
  String get badgeThreeRatings => 'Bewerte 3 Orte';

  @override
  String get tripTitle => 'Reiseplaner';

  @override
  String get tripEmpty => 'Füge Orte hinzu, um eine Reise zu planen.';

  @override
  String get tripAdd => 'Ort hinzufügen';

  @override
  String tripTotal(String km) {
    return 'Etwa $km km Luftlinie';
  }

  @override
  String get tripShorten => 'Kürzer anordnen';

  @override
  String get tripOpenMap => 'Route in Google Maps öffnen';

  @override
  String get moveUp => 'Nach oben';

  @override
  String get moveDown => 'Nach unten';

  @override
  String get removeItem => 'Entfernen';

  @override
  String get packingTitle => 'Packliste';

  @override
  String get packingAdd => 'Gegenstand hinzufügen';

  @override
  String packingProgress(int done, int total) {
    return '$done von $total eingepackt';
  }

  @override
  String get packingReset => 'Alle Häkchen entfernen';

  @override
  String get packPassport => 'Reisepass oder Ausweis';

  @override
  String get packWater => 'Wasserflasche';

  @override
  String get packHat => 'Hut';

  @override
  String get packShoes => 'Wanderschuhe';

  @override
  String get packSunscreen => 'Sonnencreme';

  @override
  String get packCharger => 'Handyladegerät';

  @override
  String get packMedicine => 'Persönliche Medikamente';

  @override
  String get packTickets => 'Tickets und Buchungen';

  @override
  String get notesExport => 'Meine Notizen teilen';

  @override
  String get backupTitle => 'Meine Daten sichern';

  @override
  String get backupBody =>
      'Deine Notizen, Besuche, Punkte und Reise sind nur auf diesem Handy. Kopiere den Sicherungstext und bewahre ihn sicher auf oder füge ihn auf einem neuen Handy ein.';

  @override
  String get backupCopy => 'Sicherung kopieren';

  @override
  String get backupCopied =>
      'Sicherung kopiert. Sie enthält deine Notizen, teile sie also vorsichtig.';

  @override
  String get backupPaste => 'Sicherung hier einfügen';

  @override
  String get backupRestore => 'Wiederherstellen';

  @override
  String get backupConfirm =>
      'Das ersetzt die Notizen, Besuche, Punkte und die Reise, die jetzt auf diesem Handy sind. Das lässt sich nicht rückgängig machen.';

  @override
  String get backupInvalid =>
      'Das ist keine gültige PastVoy-Sicherung. Es wurde nichts geändert.';

  @override
  String get backupRestored => 'Deine Daten wurden wiederhergestellt.';
}
