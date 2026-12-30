// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'PastVoy';

  @override
  String get languageSelectorTooltip => 'Scegli la lingua';

  @override
  String get languageSelectorTitle => 'Lingua';

  @override
  String get systemLanguage => 'Usa la lingua del dispositivo';

  @override
  String get translationCoverageNotice =>
      'Traduzione italiana: alcuni testi storici potrebbero essere ancora in inglese.';

  @override
  String get aboutOfflineAccessTooltip => 'Informazioni sull\'accesso offline';

  @override
  String get brandSemantics => 'PastVoy, Esplora il passato. Vivi la storia.';

  @override
  String get featuredDestinations => 'Destinazioni in evidenza';

  @override
  String get viewAll => 'Vedi tutto';

  @override
  String get discoverHistoricalDestinations => 'Scopri destinazioni storiche';

  @override
  String get homeEyebrow => 'ESPLORA CON CALMA · SENZA REGISTRAZIONE';

  @override
  String get homeTagline => 'Esplora il passato. Vivi la storia.';

  @override
  String get homeDescription =>
      'Scopri luoghi, comprendi il loro contesto e guarda come PastVoy può dare vita a storie verificate.';

  @override
  String get searchHistoricalDestinationsSemantics =>
      'Cerca destinazioni storiche';

  @override
  String get homeSearchPrompt => 'Cosa vuoi esplorare?';

  @override
  String get offlineByDesign => 'Pensata per l\'uso offline';

  @override
  String get offlineCurrentCapabilities =>
      'Profili delle destinazioni, panorami sintetici interattivi, narrazione, sottotitoli, trascrizioni e dettagli di provenienza sono inclusi in questo MVP del corso. Non servono accesso, GPS, account cloud né rete.';

  @override
  String get offlineFutureCapabilities =>
      'Mappe, pacchetti di contenuti scaricabili, guida IA in tempo reale e ricostruzioni verificate dagli storici sono sviluppi futuri e non sono disponibili in questa versione.';

  @override
  String get discoverTitle => 'Scopri';

  @override
  String get discoverHeading => 'Trova la tua prossima storia';

  @override
  String get discoverDisclosure =>
      'Sfoglia i profili dimostrativi locali. I racconti storici non sono ancora approvati per la pubblicazione.';

  @override
  String get searchDestinationsLabel => 'Cerca destinazioni';

  @override
  String get searchDestinationsHint => 'Nome o luogo';

  @override
  String get clearSearchTooltip => 'Cancella ricerca';

  @override
  String get categoryLabel => 'Categoria';

  @override
  String get categoryAncientCities => 'Città antiche';

  @override
  String get categoryArchitecture => 'Architettura';

  @override
  String get categoryArchaeology => 'Archeologia';

  @override
  String get allLabel => 'Tutte';

  @override
  String get countryLabel => 'Paese';

  @override
  String get allCountries => 'Tutti i paesi';

  @override
  String destinationResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count destinazioni',
      one: '1 destinazione',
      zero: '0 destinazioni',
    );
    return '$_temp0';
  }

  @override
  String get noDestinationsFound => 'Nessuna destinazione trovata';

  @override
  String get emptyDestinationGuidance =>
      'Prova un\'altra ricerca o reimposta i filtri.';

  @override
  String get resetFilters => 'Reimposta filtri';

  @override
  String get explore => 'Esplora';

  @override
  String get demoContentBadge => 'CONTENUTO DIMOSTRATIVO';

  @override
  String get demoContentSemantics =>
      'Contenuto dimostrativo, non approvato storicamente';

  @override
  String get illustratedPlaceholder => 'ILLUSTRAZIONE PROVVISORIA';

  @override
  String illustratedPlaceholderSemantics(String destinationName) {
    return 'Illustrazione provvisoria di $destinationName';
  }

  @override
  String destinationLocation(String location, String country) {
    return '$location, $country';
  }

  @override
  String get aboutThisProfile => 'Su questo profilo';

  @override
  String get demonstrationProfileDisclosure =>
      'Profilo dimostrativo: il testo storico non ha ancora fonti per ogni affermazione né una revisione storica qualificata. Le foto hanno licenza libera da Wikimedia Commons e sono citate in questa pagina.';

  @override
  String get availableExperiences => 'Esperienze disponibili';

  @override
  String get takeMeBack => 'Riportami indietro';

  @override
  String get validatingOfflineContentPack =>
      'Verifica del pacchetto offline in corso…';

  @override
  String get staticFallback => 'Vista statica';

  @override
  String get contentPackFailure =>
      'Impossibile caricare il pacchetto di contenuti sintetici verificato. Non verranno mostrati panorami o narrazioni non verificati.';

  @override
  String get retryValidation => 'Riprova la verifica';

  @override
  String get syntheticInteractiveFixture => 'TEST SINTETICO · 360° INTERATTIVO';

  @override
  String openedFromDestinationDisclosure(String destinationName) {
    return 'Aperto da $destinationName, ma questo test tecnico non rappresenta $destinationName né alcun luogo reale.';
  }

  @override
  String get requestedPeriodLoadFailure =>
      'Impossibile caricare il periodo richiesto.';

  @override
  String get narrationPausedForPeriodLoad =>
      'Narrazione in pausa mentre si carica il prossimo periodo immaginario.';

  @override
  String get narrationUnavailableForPeriod =>
      'Nessuna narrazione per questo periodo immaginario. Immagine e informazioni restano disponibili offline.';

  @override
  String get backToSiteDetails => 'Torna ai dettagli del luogo';

  @override
  String get selectFictionalPeriod => 'Scegli un periodo immaginario';

  @override
  String get fictionalPeriodDisclosure =>
      'Solo valori di prova sintetici. Non sono date archeologiche né ricostruzioni.';

  @override
  String get loadingSelectedPeriodSemantics =>
      'Caricamento del panorama del periodo immaginario scelto';

  @override
  String get loadingSelectedPanorama => 'Caricamento del panorama scelto…';

  @override
  String get selectedState => 'Selezionato';

  @override
  String get loadingState => 'Caricamento';

  @override
  String get notSelectedState => 'Non selezionato';

  @override
  String periodSemantics(String periodName, String dateLabel, String namedEra) {
    return '$periodName, $dateLabel, $namedEra';
  }

  @override
  String periodSelectedAnnouncement(String periodName) {
    return '$periodName selezionato. Panorama pronto.';
  }

  @override
  String periodLoadFailedAnnouncement(String periodName) {
    return 'Impossibile caricare $periodName. Resta il panorama precedente.';
  }

  @override
  String get loadingValidatedFictionalPanorama =>
      'Caricamento del panorama immaginario verificato…';

  @override
  String previousPanoramaRetained(String message) {
    return '$message Resta il panorama precedente.';
  }

  @override
  String get retry => 'Riprova';

  @override
  String get verifiedEvidence => 'Prove verificate';

  @override
  String get expertReviewedInterpretation =>
      'Interpretazione verificata da esperti';

  @override
  String get unreviewedSyntheticDemonstration =>
      'Dimostrazione sintetica non verificata';

  @override
  String get aiGeneratedSyntheticFixture => 'Test sintetico generato con IA';

  @override
  String periodReviewSummary(String confidence, String reviewStatus) {
    return '$confidence · $reviewStatus';
  }

  @override
  String get validatedProvenance => 'Provenienza verificata';

  @override
  String validatedAssetCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count risorse incluse hanno superato i controlli di dimensione e SHA-256.',
      one: '1 risorsa inclusa ha superato i controlli di dimensione e SHA-256.',
    );
    return '$_temp0';
  }

  @override
  String packReviewSummary(String packId, String reviewStatus) {
    return 'Pacchetto: $packId · Stato di revisione: $reviewStatus';
  }

  @override
  String evidenceConfidenceLabel(String confidence) {
    return 'Affidabilità delle prove: $confidence';
  }

  @override
  String licenseLabel(String licenseName) {
    return 'Licenza: $licenseName';
  }

  @override
  String attributionLabel(String attribution) {
    return 'Attribuzione: $attribution';
  }

  @override
  String get offlineExperienceDisclosure =>
      'Disponibile offline: panorama, vista statica, narrazione, sottotitoli, trascrizione e dati di provenienza sono inclusi e controllati prima dell\'uso.';

  @override
  String get staticPanoramaSemantics => 'Vista statica del panorama sintetico';

  @override
  String get interactivePanoramaSemantics =>
      'Panorama sintetico interattivo a 360 gradi. Trascina per ruotare e allarga le dita per ingrandire.';

  @override
  String get zoomOutTooltip => 'Rimpicciolisci';

  @override
  String get resetView => 'Ripristina vista';

  @override
  String get zoomInTooltip => 'Ingrandisci';

  @override
  String get interactiveView => 'Vista interattiva';

  @override
  String get staticFallbackActive =>
      'La vista statica è attiva. Il test sintetico completo resta visibile senza controlli di movimento.';

  @override
  String panoramaGestureInstructions(String zoom) {
    return 'Trascina per guardarti intorno · Allarga le dita o usa i tasti zoom · $zoom×';
  }

  @override
  String get interactiveImageUnavailable =>
      'Immagine interattiva non disponibile';

  @override
  String get interactiveImageUnavailableGuidance =>
      'Usa la trascrizione accessibile e i dettagli di provenienza qui sotto.';

  @override
  String get loadingBundledSyntheticFixture =>
      'Caricamento del test sintetico incluso…';

  @override
  String get loadingVerifiedOfflinePanorama =>
      'Caricamento del panorama offline verificato…';

  @override
  String get narrationComplete => 'Narrazione terminata.';

  @override
  String get noCaptionAtPosition => 'Nessun sottotitolo in questo punto.';

  @override
  String get hideTranscript => 'Nascondi trascrizione';

  @override
  String get fullTranscript => 'Trascrizione completa';

  @override
  String get syntheticNarrationAndCaptions =>
      'Narrazione e sottotitoli sintetici';

  @override
  String get syntheticNarrationDisclosure =>
      'Audio tecnico incluso offline. Non descrive alcun luogo reale, periodo storico o ricostruzione.';

  @override
  String get loadingVerifiedNarration =>
      'Caricamento della narrazione locale verificata…';

  @override
  String get narrationUnavailable => 'La narrazione non è disponibile.';

  @override
  String get narrationPositionSemantics => 'Posizione della narrazione';

  @override
  String narrationPositionValue(String position, String duration) {
    return '$position di $duration';
  }

  @override
  String currentCaptionSemantics(String caption) {
    return 'Sottotitolo attuale: $caption';
  }

  @override
  String get pauseNarration => 'Metti in pausa la narrazione';

  @override
  String get replayNarration => 'Riascolta la narrazione';

  @override
  String get resumeNarration => 'Riprendi la narrazione';

  @override
  String get playNarration => 'Avvia la narrazione';

  @override
  String get backFiveSeconds => 'Indietro di 5 secondi';

  @override
  String get forwardFiveSeconds => 'Avanti di 5 secondi';

  @override
  String get askPastVoy => 'Chiedi a PastVoy';

  @override
  String get offlineDemoNotLiveAi => 'DEMO OFFLINE · NON È IA IN TEMPO REALE';

  @override
  String get askPastVoyDisclosure =>
      'Esplora spiegazioni con fonti per questo test sintetico. Le domande restano su questo dispositivo e vengono abbinate a risposte didattiche predefinite.';

  @override
  String get openAskPastVoy => 'Apri Chiedi a PastVoy';

  @override
  String get guideQuestionSemantics => 'Domanda per la demo offline di PastVoy';

  @override
  String get guideQuestionLabel => 'Chiedi di questa esperienza';

  @override
  String get guideQuestionHint =>
      'Quali dettagli sono verificati storicamente?';

  @override
  String get suggestedQuestions => 'Domande suggerite';

  @override
  String get findOfflineAnswer => 'Cerca risposta offline';

  @override
  String get findingOfflineAnswerSemantics =>
      'Ricerca di una risposta offline con fonti';

  @override
  String get noGuideAnswerSelectedSemantics => 'Nessuna risposta selezionata';

  @override
  String get guideEmptyState =>
      'Scegli una domanda suggerita o scrivine una tua. Le domande non supportate ricevono una spiegazione sicura invece di un\'ipotesi.';

  @override
  String get tryAgain => 'Riprova';

  @override
  String get offlineGuideAnswerSemantics => 'Risposta della guida offline';

  @override
  String get unsupportedQuestionResponseSemantics =>
      'Risposta a una domanda non supportata';

  @override
  String get offlineAnswer => 'Risposta offline';

  @override
  String get historicalUncertainty => 'Incertezza storica';

  @override
  String get sources => 'Fonti';

  @override
  String sourceMetadataDisclosure(String locator) {
    return '$locator · Metadati tecnici, non prove storiche';
  }

  @override
  String get guideGenericFailure =>
      'La guida offline non ha potuto rispondere ora. Non è stata generata alcuna affermazione storica.';

  @override
  String get guideEmptyQuestionError => 'Scrivi prima una domanda.';

  @override
  String guideQuestionTooLongError(int maxLength) {
    return 'La domanda deve avere meno di $maxLength caratteri.';
  }

  @override
  String get guideUnsupportedCharactersError =>
      'La domanda contiene caratteri non supportati.';

  @override
  String get savedDestinations => 'Destinazioni salvate';

  @override
  String get saveDestination => 'Salva destinazione';

  @override
  String get removeSavedDestination => 'Rimuovi destinazione salvata';

  @override
  String get savedDestinationsEmpty =>
      'Nessuna destinazione salvata. Apri una destinazione per salvarla.';

  @override
  String get savedDestinationsOffline =>
      'I contenuti locali già disponibili si possono aprire offline.';

  @override
  String get savedDestinationsUnavailable =>
      'Impossibile caricare le destinazioni salvate.';

  @override
  String get savedDestinationWriteFailed =>
      'Impossibile salvare la modifica. Riprova.';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get settingsTooltip => 'Apri impostazioni';

  @override
  String get settingsGeneralSection => 'Generali';

  @override
  String get settingsLanguage => 'Lingua dell\'app';

  @override
  String get settingsDisplaySection => 'Schermo e accessibilità';

  @override
  String get settingsTextSize => 'Dimensione del testo';

  @override
  String get textSizeStandard => 'Normale';

  @override
  String get textSizeLarge => 'Grande';

  @override
  String get textSizeExtraLarge => 'Molto grande';

  @override
  String get settingsTextSizePreview =>
      'Anteprima: esplora il passato con una dimensione comoda per te.';

  @override
  String get settingsReduceMotion => 'Riduci movimento';

  @override
  String get settingsReduceMotionSubtitle =>
      'Disattiva le animazioni di pagine e pannelli';

  @override
  String get settingsAboutSection => 'Informazioni';

  @override
  String get settingsAboutBody =>
      'MVP del corso, versione 1.0.0. Realizzata da Hady Amasha e Reem Abbas per il corso di Sviluppo di App Mobili Intelligenti.';

  @override
  String get settingsSaveFailed =>
      'Impossibile salvare questa impostazione. Riprova.';

  @override
  String get quizStart => 'Metti alla prova le tue conoscenze';

  @override
  String quizTitle(String destination) {
    return 'Quiz: $destination';
  }

  @override
  String quizQuestionProgress(int current, int total) {
    return 'Domanda $current di $total';
  }

  @override
  String get quizCorrect => 'Esatto!';

  @override
  String quizIncorrect(String answer) {
    return 'Non proprio. La risposta giusta è: $answer';
  }

  @override
  String get quizNext => 'Domanda successiva';

  @override
  String get quizSeeResults => 'Vedi i risultati';

  @override
  String get quizResultTitle => 'Quiz completato';

  @override
  String quizScore(int score, int total) {
    return 'Hai risposto bene a $score su $total';
  }

  @override
  String get quizNewBest => 'Nuovo record personale!';

  @override
  String quizBestScore(int score, int total) {
    return 'Il tuo record: $score su $total';
  }

  @override
  String get quizTryAgain => 'Riprova';

  @override
  String get quizBackToDestination => 'Torna alla destinazione';

  @override
  String get quizDisclosure =>
      'Le domande sono in inglese e usano fatti generali ben documentati. Sono un aiuto allo studio, non un\'affermazione storica verificata.';

  @override
  String get onboardingSkip => 'Salta';

  @override
  String get onboardingNext => 'Avanti';

  @override
  String get onboardingGetStarted => 'Inizia';

  @override
  String get onboardingDiscoverTitle => 'Scopri luoghi storici';

  @override
  String get onboardingDiscoverBody =>
      'Sfoglia destinazioni selezionate, cerca per nome e filtra per categoria o paese. Non serve un account.';

  @override
  String get onboardingTakeMeBackTitle => 'Riportami indietro';

  @override
  String get onboardingTakeMeBackBody =>
      'Entra in una scena interattiva a 360°, ascolta la narrazione e segui sottotitoli e trascrizione.';

  @override
  String get onboardingRememberTitle => 'Impara, salva e ricorda';

  @override
  String get onboardingRememberBody =>
      'Salva luoghi, mettiti alla prova con un quiz e scrivi note personali sulle visite. Tutto funziona offline.';

  @override
  String onboardingPageIndicator(int current, int total) {
    return 'Pagina $current di $total';
  }

  @override
  String get settingsShowIntro => 'Mostra di nuovo l\'introduzione';

  @override
  String get yourJourneyTitle => 'Il tuo viaggio';

  @override
  String get visitNotesTitle => 'Le mie note di visita';

  @override
  String visitNotesOpen(int count) {
    return 'Le mie note di visita ($count)';
  }

  @override
  String get visitNotesEmptyForPlace =>
      'Non hai ancora scritto nulla su questo luogo.';

  @override
  String get visitNotesAdd => 'Aggiungi nota';

  @override
  String get visitNotesEdit => 'Modifica nota';

  @override
  String get visitNotesHint => 'Cosa hai visto, provato o imparato qui?';

  @override
  String get visitNotesSave => 'Salva';

  @override
  String get visitNotesDelete => 'Elimina nota';

  @override
  String get visitNotesSaved => 'Nota salvata';

  @override
  String get visitNotesDeleted => 'Nota eliminata';

  @override
  String get visitNotesSaveFailed => 'Impossibile salvare la nota. Riprova.';

  @override
  String get visitNotesListEmpty =>
      'Nessuna nota di visita. Apri una destinazione e aggiungi la tua prima nota.';

  @override
  String get visitNotesPrivacy =>
      'Le note restano solo su questo dispositivo e non vengono mai caricate.';

  @override
  String get recentlyViewedTitle => 'Visti di recente';

  @override
  String get recentlyViewedClear => 'Cancella cronologia';

  @override
  String get recentlyViewedEmpty => 'Le destinazioni che apri appariranno qui.';

  @override
  String get settingsLanguageSection => 'Lingua';

  @override
  String get settingsLanguageTile => 'Lingua dell\'app';

  @override
  String get settingsCaptionsNarrationSection => 'Sottotitoli e narrazione';

  @override
  String get settingsCaptions => 'Mostra sottotitoli';

  @override
  String get settingsCaptionsDescription =>
      'Mostra il sottotitolo attuale sotto i controlli della narrazione.';

  @override
  String get settingsNarrationAutoplay => 'Avvia la narrazione automaticamente';

  @override
  String get settingsNarrationAutoplayDescription =>
      'Riproduce la narrazione appena un\'esperienza ha finito di caricarsi.';

  @override
  String get settingsTranscriptDefault =>
      'Apri la trascrizione completa per impostazione predefinita';

  @override
  String get settingsTranscriptDefaultDescription =>
      'Mostra tutto il testo della narrazione senza tocchi in più.';

  @override
  String get settingsMotionSection => 'Movimento';

  @override
  String get settingsReducedMotion => 'Riduci movimento';

  @override
  String get settingsReducedMotionDescription =>
      'Disattiva transizioni e animazioni decorative. Viene rispettata anche l\'impostazione del dispositivo.';

  @override
  String get settingsAppearanceSection => 'Aspetto';

  @override
  String get settingsAppearanceSystem => 'Sistema';

  @override
  String get settingsAppearanceLight => 'Chiaro';

  @override
  String get settingsAppearanceDark => 'Scuro';

  @override
  String get settingsAccountSection => 'Account';

  @override
  String settingsSignedInAs(String username) {
    return 'Accesso eseguito come $username';
  }

  @override
  String get settingsLogout => 'Esci';

  @override
  String get settingsSavedLocally =>
      'Le preferenze sono salvate su questo dispositivo.';

  @override
  String get loginTitle => 'Bentornato';

  @override
  String get loginSubtitle =>
      'Accedi per continuare il tuo viaggio nella storia.';

  @override
  String get loginUsernameLabel => 'Nome utente';

  @override
  String get loginPasswordLabel => 'Password';

  @override
  String get loginUsernameRequired => 'Inserisci il nome utente.';

  @override
  String get loginPasswordRequired => 'Inserisci la password.';

  @override
  String get loginShowPassword => 'Mostra password';

  @override
  String get loginHidePassword => 'Nascondi password';

  @override
  String get loginSubmit => 'Accedi';

  @override
  String get loginSigningIn => 'Accesso in corso…';

  @override
  String get loginInvalidCredentials => 'Nome utente o password non corretti.';

  @override
  String get loginRateLimited =>
      'Troppi tentativi. Attendi qualche minuto e riprova.';

  @override
  String get loginServiceUnavailable =>
      'Impossibile raggiungere il servizio di accesso. Controlla la connessione e riprova.';

  @override
  String get loginNotConfigured =>
      'L\'accesso non è configurato in questa versione. Chiedi al responsabile del progetto le impostazioni di avvio.';

  @override
  String get loginDemoModeNotice =>
      'Modalità dimostrativa: le credenziali sono controllate su questo dispositivo. Non è un controllo di accesso sicuro.';

  @override
  String get loginDevelopmentServerNotice =>
      'Server di sviluppo via HTTP: il server verifica le credenziali, ma la connessione non è cifrata.';

  @override
  String get loginSecureServerNotice =>
      'Le credenziali sono verificate dal server di accesso di PastVoy via HTTPS.';

  @override
  String get loginPrivateAccessNotice =>
      'Demo privata. L\'accesso è limitato al responsabile del progetto.';

  @override
  String get lockTitle => 'PastVoy bloccata';

  @override
  String get lockUnlock => 'Sblocca';

  @override
  String get lockPasswordPrompt => 'Inserisci la password per sbloccare.';

  @override
  String lockCountdown(int seconds) {
    return 'Blocco tra $seconds s. Tocca lo schermo per restare.';
  }

  @override
  String get settingsSecuritySection => 'Sicurezza';

  @override
  String get settingsAutoLock => 'Blocco automatico';

  @override
  String settingsAutoLockDescription(String duration) {
    return 'Blocca PastVoy dopo questo tempo di inattività. Attuale: $duration.';
  }

  @override
  String get autoLock10Seconds => '10 secondi';

  @override
  String get autoLock30Seconds => '30 secondi';

  @override
  String get autoLock1Minute => '1 minuto';

  @override
  String get autoLock5Minutes => '5 minuti';

  @override
  String destinationPhotoSemantics(String destinationName) {
    return 'Foto di $destinationName';
  }

  @override
  String photoCredit(String credit) {
    return 'Foto: $credit';
  }

  @override
  String get video360Badge => 'VIDEO 360°';

  @override
  String get video360Title => 'Entra in 360°';

  @override
  String video360Body(String channel) {
    return 'Un vero video a 360° di $channel. Trascina l\'immagine o gira il telefono per guardarti intorno.';
  }

  @override
  String get watch360Video => 'Guarda il video 360°';

  @override
  String video360Unavailable(String url) {
    return 'Impossibile aprire il video. Lo trovi su $url';
  }

  @override
  String get autoLockOff => 'Disattivato';

  @override
  String get timeTravelTitle => 'Viaggia indietro nel tempo';

  @override
  String get timeTravelBody =>
      'Un breve film narrato, poi una vista a 360° in cui cambi epoca.';

  @override
  String get playTimeTravelFilm => 'Guarda il film';

  @override
  String get skipToPanorama => 'Vai a 360°';

  @override
  String get replayFilm => 'Rivedi';

  @override
  String get closeFilm => 'Chiudi';

  @override
  String get aiReconstruction => 'Ricostruzione con IA';

  @override
  String get panoramaNotGenerated =>
      'L\'immagine 360° di questa epoca non è ancora stata generata.';

  @override
  String get dragToLookAround => 'Trascina per guardarti intorno';

  @override
  String get timeTravelBadge => 'VIAGGIO NEL TEMPO 360°';

  @override
  String get narrationVoice => 'Lingua della narrazione';

  @override
  String get narrationSoundOff => 'Disattiva la narrazione';

  @override
  String get narrationSoundOn => 'Attiva la narrazione';

  @override
  String narrationVoiceMissing(String language) {
    return 'Questo telefono non ha ancora una voce in $language.';
  }

  @override
  String get installVoice => 'Installa';

  @override
  String get view360 => 'Vista 360°';

  @override
  String get settingsNarrationSpeed => 'Velocità della narrazione';

  @override
  String get settingsNarrationSpeedDescription =>
      'Quanto velocemente parla il narratore del film.';

  @override
  String get narrationSpeedSlow => 'Lenta';

  @override
  String get narrationSpeedNormal => 'Normale';

  @override
  String get narrationSpeedFast => 'Veloce';

  @override
  String get getDirections => 'Indicazioni stradali';

  @override
  String get directionsUnavailable =>
      'Impossibile aprire le mappe su questo telefono.';

  @override
  String get shareDestination => 'Condividi';

  @override
  String shareDestinationText(String name, String location, String link) {
    return 'Scopri $name a $location con PastVoy. $link';
  }

  @override
  String get shareCopied => 'Copiato per la condivisione';

  @override
  String get visitedToggle => 'Ci sono stato';

  @override
  String get visitedMarked => 'Visitato';

  @override
  String visitedProgress(int count, int total) {
    return 'Hai visitato $count luoghi su $total';
  }

  @override
  String get visitedSaveFailed => 'Salvataggio non riuscito. Riprova.';

  @override
  String get quizReviewTitle => 'Rivedi le tue risposte';

  @override
  String quizYourAnswer(String answer) {
    return 'La tua risposta: $answer';
  }

  @override
  String quizCorrectAnswer(String answer) {
    return 'Risposta giusta: $answer';
  }

  @override
  String get visitNotesSearchHint => 'Cerca nelle tue note';

  @override
  String get visitNotesNoMatches => 'Nessuna nota corrisponde alla ricerca.';

  @override
  String get placeGuideIntro =>
      'Fai una domanda su questo luogo. Le risposte vengono dalla storia salvata nell\'app. Non è IA in tempo reale.';

  @override
  String get placeGuideQuestion => 'La tua domanda';

  @override
  String get placeGuidePeriods => 'Oppure scegli un periodo';

  @override
  String get placeGuideNoMatch =>
      'L\'app non ha informazioni salvate su questo. Prova altre parole o scegli un periodo.';

  @override
  String get sitesMapTitle => 'Mappa di tutti i luoghi';

  @override
  String get sitesMapHint =>
      'Tocca un segnaposto per scegliere un luogo. Tocca un numero per ingrandire.';

  @override
  String get sitesMapCredit => 'Dati della mappa: Natural Earth';

  @override
  String quizPractiseMistakes(int count) {
    return 'Ripassa i tuoi errori ($count)';
  }

  @override
  String get quizPracticeRound => 'Allenamento: non cambia il tuo record';

  @override
  String get toolboxTitle => 'Strumenti di viaggio';

  @override
  String get toolboxLearn => 'Impara';

  @override
  String get toolboxPlan => 'Pianifica';

  @override
  String get toolboxMine => 'I miei progressi';

  @override
  String get dailyFactTitle => 'Il fatto storico del giorno';

  @override
  String get historySearchTitle => 'Cerca in tutta la storia';

  @override
  String get historySearchHint => 'Una parola, un nome o un anno';

  @override
  String get historySearchEmpty => 'Nessun fatto corrisponde alla ricerca.';

  @override
  String get sortLabel => 'Ordina i luoghi';

  @override
  String get sortSuggested => 'Consigliati';

  @override
  String get sortName => 'Nome';

  @override
  String get sortCountry => 'Paese';

  @override
  String get sortOldest => 'Dal più antico';

  @override
  String get nearbyTitle => 'Luoghi più vicini';

  @override
  String distanceKm(String km) {
    return '$km km';
  }

  @override
  String get compareTitle => 'Confronta due luoghi';

  @override
  String get compareFirst => 'Primo luogo';

  @override
  String get compareSecond => 'Secondo luogo';

  @override
  String get comparePeriod => 'Periodo';

  @override
  String get compareDistance => 'Distanza tra loro';

  @override
  String get sitesTimelineTitle => 'Cronologia di tutti i luoghi';

  @override
  String get flashcardsTitle => 'Schede di studio';

  @override
  String get flashcardsShow => 'Mostra la risposta';

  @override
  String get flashcardsKnow => 'Lo sapevo';

  @override
  String get flashcardsAgain => 'Mostrala di nuovo dopo';

  @override
  String flashcardsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count schede rimaste',
      one: '1 scheda rimasta',
    );
    return '$_temp0';
  }

  @override
  String get flashcardsDone => 'Conosci tutte le schede!';

  @override
  String get mixedQuizTitle => 'Quiz misto: 10 domande';

  @override
  String get quizHistoryTitle => 'Cronologia dei quiz';

  @override
  String get quizHistoryEmpty => 'Finisci un quiz per vederlo qui.';

  @override
  String get quizHistoryClear => 'Cancella cronologia dei quiz';

  @override
  String get visitDateAdd => 'Aggiungi la data della visita';

  @override
  String visitDateOn(String date) {
    return 'Visitato il $date';
  }

  @override
  String get ratingTitle => 'Il mio voto';

  @override
  String ratingStars(int count) {
    return '$count stelle su 5';
  }

  @override
  String get badgesTitle => 'Distintivi';

  @override
  String badgesProgress(int earned, int total) {
    return '$earned ottenuti su $total';
  }

  @override
  String get badgeFirstVisit => 'Visita il tuo primo luogo';

  @override
  String get badgeFiveVisits => 'Visita 5 luoghi';

  @override
  String get badgeAllVisits => 'Visita tutti i luoghi';

  @override
  String get badgeFirstNote => 'Scrivi la tua prima nota';

  @override
  String get badgeFirstQuiz => 'Finisci il tuo primo quiz';

  @override
  String get badgePerfectQuiz => 'Rispondi bene a un quiz intero';

  @override
  String get badgeAllQuizzes => 'Ottieni il massimo in ogni quiz';

  @override
  String get badgeThreeRatings => 'Vota 3 luoghi';

  @override
  String get tripTitle => 'Pianifica il viaggio';

  @override
  String get tripEmpty => 'Aggiungi luoghi per pianificare un viaggio.';

  @override
  String get tripAdd => 'Aggiungi un luogo';

  @override
  String tripTotal(String km) {
    return 'Circa $km km in linea d\'aria';
  }

  @override
  String get tripShorten => 'Metti in un ordine più breve';

  @override
  String get tripOpenMap => 'Apri il percorso in Google Maps';

  @override
  String get moveUp => 'Sposta su';

  @override
  String get moveDown => 'Sposta giù';

  @override
  String get removeItem => 'Rimuovi';

  @override
  String get packingTitle => 'Lista dei bagagli';

  @override
  String get packingAdd => 'Aggiungi un oggetto';

  @override
  String packingProgress(int done, int total) {
    return '$done su $total in valigia';
  }

  @override
  String get packingReset => 'Deseleziona tutto';

  @override
  String get packPassport => 'Passaporto o documento';

  @override
  String get packWater => 'Borraccia d\'acqua';

  @override
  String get packHat => 'Cappello';

  @override
  String get packShoes => 'Scarpe comode';

  @override
  String get packSunscreen => 'Crema solare';

  @override
  String get packCharger => 'Caricabatterie';

  @override
  String get packMedicine => 'Medicine personali';

  @override
  String get packTickets => 'Biglietti e prenotazioni';

  @override
  String get notesExport => 'Condividi le mie note';

  @override
  String get backupTitle => 'Backup dei miei dati';

  @override
  String get backupBody =>
      'Le tue note, visite, punteggi e viaggio sono solo su questo telefono. Copia il testo del backup e conservalo al sicuro, oppure incollalo su un nuovo telefono.';

  @override
  String get backupCopy => 'Copia il backup';

  @override
  String get backupCopied =>
      'Backup copiato. Contiene le tue note: condividilo con attenzione.';

  @override
  String get backupPaste => 'Incolla qui un backup';

  @override
  String get backupRestore => 'Ripristina';

  @override
  String get backupConfirm =>
      'Questo sostituisce note, visite, punteggi e viaggio presenti ora su questo telefono. Non si può annullare.';

  @override
  String get backupInvalid =>
      'Questo non è un backup PastVoy valido. Non è cambiato nulla.';

  @override
  String get backupRestored => 'I tuoi dati sono stati ripristinati.';
}
