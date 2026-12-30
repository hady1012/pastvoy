// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'PastVoy';

  @override
  String get languageSelectorTooltip => 'Choisir la langue';

  @override
  String get languageSelectorTitle => 'Langue';

  @override
  String get systemLanguage => 'Utiliser la langue de l’appareil';

  @override
  String get translationCoverageNotice =>
      'La traduction française de l’interface est une version provisoire qui nécessite une révision humaine. La majeure partie du contenu historique reste disponible uniquement en anglais.';

  @override
  String get aboutOfflineAccessTooltip => 'À propos de l’accès hors ligne';

  @override
  String get brandSemantics => 'PastVoy, explorez le passé. Vivez l’histoire.';

  @override
  String get featuredDestinations => 'Destinations à la une';

  @override
  String get viewAll => 'Tout afficher';

  @override
  String get discoverHistoricalDestinations =>
      'Découvrir des destinations historiques';

  @override
  String get homeEyebrow => 'EXPLOREZ À VOTRE RYTHME · SANS COMPTE';

  @override
  String get homeTagline => 'Explorez le passé. Vivez l’histoire.';

  @override
  String get homeDescription =>
      'Découvrez des lieux, comprenez leur contexte et voyez comment PastVoy peut donner vie à des récits vérifiés.';

  @override
  String get searchHistoricalDestinationsSemantics =>
      'Rechercher des destinations historiques';

  @override
  String get homeSearchPrompt => 'Quel lieu souhaitez-vous explorer ?';

  @override
  String get offlineByDesign => 'Conçu pour fonctionner hors ligne';

  @override
  String get offlineCurrentCapabilities =>
      'Les fiches de destination, les panoramas synthétiques interactifs, la narration, les sous-titres, les transcriptions et les informations de provenance sont intégrés à cette version minimale du cours. Aucune connexion à un compte, aucun GPS, aucun compte en ligne ni accès réseau ne sont requis.';

  @override
  String get offlineFutureCapabilities =>
      'Les cartes, les contenus téléchargeables, l’accompagnement par IA en direct et les reconstitutions validées par des historiens sont prévus ultérieurement et ne sont pas disponibles dans cette version.';

  @override
  String get discoverTitle => 'Découvrir';

  @override
  String get discoverHeading => 'Trouvez votre prochaine histoire';

  @override
  String get discoverDisclosure =>
      'Parcourez des fiches de démonstration locales. Les récits historiques ne sont pas encore approuvés pour publication.';

  @override
  String get searchDestinationsLabel => 'Rechercher des destinations';

  @override
  String get searchDestinationsHint => 'Nom ou lieu';

  @override
  String get clearSearchTooltip => 'Effacer la recherche';

  @override
  String get categoryLabel => 'Catégorie';

  @override
  String get categoryAncientCities => 'Cités antiques';

  @override
  String get categoryArchitecture => 'Architecture';

  @override
  String get categoryArchaeology => 'Archéologie';

  @override
  String get allLabel => 'Tout';

  @override
  String get countryLabel => 'Pays';

  @override
  String get allCountries => 'Tous les pays';

  @override
  String destinationResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count destinations',
      one: '1 destination',
      zero: 'Aucune destination',
    );
    return '$_temp0';
  }

  @override
  String get noDestinationsFound => 'Aucune destination trouvée';

  @override
  String get emptyDestinationGuidance =>
      'Essayez une autre recherche ou réinitialisez les filtres.';

  @override
  String get resetFilters => 'Réinitialiser les filtres';

  @override
  String get explore => 'Explorer';

  @override
  String get demoContentBadge => 'CONTENU DE DÉMONSTRATION';

  @override
  String get demoContentSemantics =>
      'Contenu de démonstration non approuvé sur le plan historique';

  @override
  String get illustratedPlaceholder => 'ILLUSTRATION TEMPORAIRE';

  @override
  String illustratedPlaceholderSemantics(String destinationName) {
    return 'Illustration temporaire pour $destinationName';
  }

  @override
  String destinationLocation(String location, String country) {
    return '$location, $country';
  }

  @override
  String get aboutThisProfile => 'À propos de cette fiche';

  @override
  String get demonstrationProfileDisclosure =>
      'Fiche de démonstration : le texte historique n’a pas encore de sources détaillées pour chaque affirmation ni de validation par un spécialiste. Les photos sont sous licence libre (Wikimedia Commons) et créditées sur cette page.';

  @override
  String get availableExperiences => 'Expériences disponibles';

  @override
  String get takeMeBack => 'Remonter le temps';

  @override
  String get validatingOfflineContentPack =>
      'Validation du contenu hors ligne…';

  @override
  String get staticFallback => 'Vue statique de secours';

  @override
  String get contentPackFailure =>
      'Le contenu synthétique vérifié n’a pas pu être chargé. Aucun panorama ni contenu narratif non validé ne sera affiché.';

  @override
  String get retryValidation => 'Relancer la validation';

  @override
  String get syntheticInteractiveFixture =>
      'ÉCHANTILLON SYNTHÉTIQUE · 360° INTERACTIF';

  @override
  String openedFromDestinationDisclosure(String destinationName) {
    return 'Ouvert depuis $destinationName, mais cet échantillon technique ne représente ni $destinationName ni aucun lieu réel.';
  }

  @override
  String get requestedPeriodLoadFailure =>
      'La période demandée n’a pas pu être chargée.';

  @override
  String get narrationPausedForPeriodLoad =>
      'La narration est suspendue pendant le chargement de la prochaine période fictive.';

  @override
  String get narrationUnavailableForPeriod =>
      'La narration n’est pas disponible pour cette période fictive. L’image et l’avertissement restent accessibles hors ligne.';

  @override
  String get backToSiteDetails => 'Retour aux détails du site';

  @override
  String get selectFictionalPeriod => 'Sélectionner une période fictive';

  @override
  String get fictionalPeriodDisclosure =>
      'Valeurs synthétiques destinées uniquement aux tests de l’interface. Il ne s’agit ni de dates archéologiques ni de reconstitutions.';

  @override
  String get loadingSelectedPeriodSemantics =>
      'Chargement du panorama de la période fictive sélectionnée';

  @override
  String get loadingSelectedPanorama => 'Chargement du panorama sélectionné…';

  @override
  String get selectedState => 'Sélectionnée';

  @override
  String get loadingState => 'Chargement';

  @override
  String get notSelectedState => 'Non sélectionnée';

  @override
  String periodSemantics(String periodName, String dateLabel, String namedEra) {
    return '$periodName, $dateLabel, $namedEra';
  }

  @override
  String periodSelectedAnnouncement(String periodName) {
    return '$periodName sélectionnée. Le panorama est prêt.';
  }

  @override
  String periodLoadFailedAnnouncement(String periodName) {
    return 'Impossible de charger $periodName. Le panorama précédent est conservé.';
  }

  @override
  String get loadingValidatedFictionalPanorama =>
      'Chargement du panorama fictif validé…';

  @override
  String previousPanoramaRetained(String message) {
    return '$message Le panorama précédent est conservé.';
  }

  @override
  String get retry => 'Réessayer';

  @override
  String get verifiedEvidence => 'Preuve vérifiée';

  @override
  String get expertReviewedInterpretation =>
      'Interprétation examinée par un spécialiste';

  @override
  String get unreviewedSyntheticDemonstration =>
      'Démonstration synthétique non examinée';

  @override
  String get aiGeneratedSyntheticFixture =>
      'Échantillon synthétique généré par IA';

  @override
  String periodReviewSummary(String confidence, String reviewStatus) {
    return '$confidence · $reviewStatus';
  }

  @override
  String get validatedProvenance => 'Provenance validée';

  @override
  String validatedAssetCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ressources intégrées ont réussi les contrôles de taille et SHA-256.',
      one: '1 ressource intégrée a réussi les contrôles de taille et SHA-256.',
      zero: 'Aucune ressource intégrée n’a réussi les contrôles de taille et SHA-256.',
    );
    return '$_temp0';
  }

  @override
  String packReviewSummary(String packId, String reviewStatus) {
    return 'Ensemble : $packId · État de la révision : $reviewStatus';
  }

  @override
  String evidenceConfidenceLabel(String confidence) {
    return 'Niveau de confiance des preuves : $confidence';
  }

  @override
  String licenseLabel(String licenseName) {
    return 'Licence : $licenseName';
  }

  @override
  String attributionLabel(String attribution) {
    return 'Attribution : $attribution';
  }

  @override
  String get offlineExperienceDisclosure =>
      'Disponible hors ligne : le panorama, la solution de secours, la narration, les sous-titres, la transcription et les métadonnées de provenance sont intégrés et leur intégrité est contrôlée avant utilisation.';

  @override
  String get staticPanoramaSemantics =>
      'Panorama synthétique statique de secours';

  @override
  String get interactivePanoramaSemantics =>
      'Panorama synthétique interactif à 360 degrés. Faites glisser pour tourner et pincez pour zoomer.';

  @override
  String get zoomOutTooltip => 'Réduire le zoom';

  @override
  String get resetView => 'Réinitialiser la vue';

  @override
  String get zoomInTooltip => 'Zoomer';

  @override
  String get interactiveView => 'Vue interactive';

  @override
  String get staticFallbackActive =>
      'La solution statique est active. L’échantillon synthétique complet reste visible sans commandes de mouvement.';

  @override
  String panoramaGestureInstructions(String zoom) {
    return 'Faites glisser pour regarder autour de vous · Pincez ou utilisez les commandes de zoom · $zoom×';
  }

  @override
  String get interactiveImageUnavailable => 'Image interactive indisponible';

  @override
  String get interactiveImageUnavailableGuidance =>
      'Consultez la transcription accessible et les informations de provenance ci-dessous.';

  @override
  String get loadingBundledSyntheticFixture =>
      'Chargement de l’échantillon synthétique intégré…';

  @override
  String get loadingVerifiedOfflinePanorama =>
      'Chargement du panorama hors ligne vérifié…';

  @override
  String get narrationComplete => 'Narration terminée.';

  @override
  String get noCaptionAtPosition => 'Aucun sous-titre à cet instant.';

  @override
  String get hideTranscript => 'Masquer la transcription';

  @override
  String get fullTranscript => 'Transcription complète';

  @override
  String get syntheticNarrationAndCaptions =>
      'Narration et sous-titres synthétiques';

  @override
  String get syntheticNarrationDisclosure =>
      'Audio technique intégré et disponible hors ligne. Il ne décrit aucun lieu réel, aucune période historique ni aucune reconstitution.';

  @override
  String get loadingVerifiedNarration =>
      'Chargement de la narration locale vérifiée…';

  @override
  String get narrationUnavailable => 'La narration est indisponible.';

  @override
  String get narrationPositionSemantics => 'Position dans la narration';

  @override
  String narrationPositionValue(String position, String duration) {
    return '$position sur $duration';
  }

  @override
  String currentCaptionSemantics(String caption) {
    return 'Sous-titre actuel : $caption';
  }

  @override
  String get pauseNarration => 'Mettre la narration en pause';

  @override
  String get replayNarration => 'Réécouter la narration';

  @override
  String get resumeNarration => 'Reprendre la narration';

  @override
  String get playNarration => 'Écouter la narration';

  @override
  String get backFiveSeconds => 'Reculer de 5 secondes';

  @override
  String get forwardFiveSeconds => 'Avancer de 5 secondes';

  @override
  String get askPastVoy => 'Demander à PastVoy';

  @override
  String get offlineDemoNotLiveAi => 'DÉMO HORS LIGNE · PAS D’IA EN DIRECT';

  @override
  String get askPastVoyDisclosure =>
      'Consultez des explications liées à leurs sources pour cet échantillon synthétique. Les questions restent sur cet appareil et sont associées à des réponses pédagogiques prédéfinies.';

  @override
  String get openAskPastVoy => 'Poser une question à PastVoy';

  @override
  String get guideQuestionSemantics =>
      'Question pour la démonstration hors ligne de PastVoy';

  @override
  String get guideQuestionLabel => 'Posez une question sur cette expérience';

  @override
  String get guideQuestionHint =>
      'Quels détails sont vérifiés sur le plan historique ?';

  @override
  String get suggestedQuestions => 'Questions suggérées';

  @override
  String get findOfflineAnswer => 'Rechercher une réponse hors ligne';

  @override
  String get findingOfflineAnswerSemantics =>
      'Recherche d’une réponse hors ligne liée à une source';

  @override
  String get noGuideAnswerSelectedSemantics =>
      'Aucune réponse du guide n’est encore sélectionnée';

  @override
  String get guideEmptyState =>
      'Choisissez une question suggérée ou saisissez la vôtre. Les questions non prises en charge reçoivent une explication prudente plutôt qu’une supposition.';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get offlineGuideAnswerSemantics => 'Réponse hors ligne du guide';

  @override
  String get unsupportedQuestionResponseSemantics =>
      'Réponse à une question non prise en charge';

  @override
  String get offlineAnswer => 'Réponse hors ligne';

  @override
  String get historicalUncertainty => 'Incertitude historique';

  @override
  String get sources => 'Sources';

  @override
  String sourceMetadataDisclosure(String locator) {
    return '$locator · Métadonnées techniques, pas une preuve historique';
  }

  @override
  String get guideGenericFailure =>
      'Le guide hors ligne ne peut pas répondre pour le moment. Aucune affirmation historique n’a été générée.';

  @override
  String get guideEmptyQuestionError => 'Saisissez d’abord une question.';

  @override
  String guideQuestionTooLongError(int maxLength) {
    return 'La question doit contenir moins de $maxLength caractères.';
  }

  @override
  String get guideUnsupportedCharactersError =>
      'La question contient des caractères non pris en charge.';

  @override
  String get savedDestinations => 'Destinations enregistrées';

  @override
  String get saveDestination => 'Enregistrer la destination';

  @override
  String get removeSavedDestination => 'Retirer la destination enregistrée';

  @override
  String get savedDestinationsEmpty =>
      'Aucune destination enregistrée. Ouvrez une destination pour l’enregistrer.';

  @override
  String get savedDestinationsOffline =>
      'Le contenu déjà disponible sur l’appareil est accessible hors ligne.';

  @override
  String get savedDestinationsUnavailable =>
      'Impossible de charger les destinations enregistrées.';

  @override
  String get savedDestinationWriteFailed =>
      'La modification n’a pas été enregistrée. Réessayez.';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settingsTooltip => 'Ouvrir les paramètres';

  @override
  String get settingsGeneralSection => 'Général';

  @override
  String get settingsLanguage => 'Langue de l’application';

  @override
  String get settingsDisplaySection => 'Affichage et accessibilité';

  @override
  String get settingsTextSize => 'Taille du texte';

  @override
  String get textSizeStandard => 'Normal';

  @override
  String get textSizeLarge => 'Grand';

  @override
  String get textSizeExtraLarge => 'Très grand';

  @override
  String get settingsTextSizePreview =>
      'Aperçu : explorez le passé dans une taille qui vous convient.';

  @override
  String get settingsReduceMotion => 'Réduire les animations';

  @override
  String get settingsReduceMotionSubtitle =>
      'Désactiver les animations des pages et des panneaux';

  @override
  String get settingsAboutSection => 'À propos';

  @override
  String get settingsAboutBody =>
      'MVP du cours, version 1.0.0. Réalisé par Hady Amasha et Reem Abbas pour le cours de développement d’applications mobiles intelligentes.';

  @override
  String get settingsSaveFailed =>
      'Ce paramètre n’a pas pu être enregistré. Veuillez réessayer.';

  @override
  String get quizStart => 'Testez vos connaissances';

  @override
  String quizTitle(String destination) {
    return 'Quiz : $destination';
  }

  @override
  String quizQuestionProgress(int current, int total) {
    return 'Question $current sur $total';
  }

  @override
  String get quizCorrect => 'Bonne réponse !';

  @override
  String quizIncorrect(String answer) {
    return 'Pas tout à fait. La bonne réponse est : $answer';
  }

  @override
  String get quizNext => 'Question suivante';

  @override
  String get quizSeeResults => 'Voir le résultat';

  @override
  String get quizResultTitle => 'Quiz terminé';

  @override
  String quizScore(int score, int total) {
    return 'Votre score : $score sur $total';
  }

  @override
  String get quizNewBest => 'Nouveau record personnel !';

  @override
  String quizBestScore(int score, int total) {
    return 'Votre record : $score sur $total';
  }

  @override
  String get quizTryAgain => 'Réessayer';

  @override
  String get quizBackToDestination => 'Retour à la destination';

  @override
  String get quizDisclosure =>
      'Les questions sont en anglais et reposent sur des faits généraux largement documentés. C’est une aide à l’apprentissage, pas une affirmation historique validée.';

  @override
  String get onboardingSkip => 'Passer';

  @override
  String get onboardingNext => 'Suivant';

  @override
  String get onboardingGetStarted => 'Commencer';

  @override
  String get onboardingDiscoverTitle => 'Découvrez des lieux historiques';

  @override
  String get onboardingDiscoverBody =>
      'Parcourez des destinations sélectionnées, cherchez par nom et filtrez par catégorie ou par pays. Aucun compte n’est nécessaire.';

  @override
  String get onboardingTakeMeBackTitle => 'Remontez le temps';

  @override
  String get onboardingTakeMeBackBody =>
      'Entrez dans une scène interactive à 360°, écoutez la narration et suivez les sous-titres et la transcription.';

  @override
  String get onboardingRememberTitle => 'Apprendre, enregistrer, se souvenir';

  @override
  String get onboardingRememberBody =>
      'Enregistrez des lieux, testez-vous avec un quiz et gardez des notes de visite personnelles. Tout fonctionne hors ligne.';

  @override
  String onboardingPageIndicator(int current, int total) {
    return 'Page $current sur $total';
  }

  @override
  String get settingsShowIntro => 'Revoir l’introduction';

  @override
  String get yourJourneyTitle => 'Votre parcours';

  @override
  String get visitNotesTitle => 'Mes notes de visite';

  @override
  String visitNotesOpen(int count) {
    return 'Mes notes de visite ($count)';
  }

  @override
  String get visitNotesEmptyForPlace =>
      'Vous n’avez encore rien écrit sur ce lieu.';

  @override
  String get visitNotesAdd => 'Ajouter une note';

  @override
  String get visitNotesEdit => 'Modifier la note';

  @override
  String get visitNotesHint => 'Qu’avez-vous vu, ressenti ou appris ici ?';

  @override
  String get visitNotesSave => 'Enregistrer';

  @override
  String get visitNotesDelete => 'Supprimer la note';

  @override
  String get visitNotesSaved => 'Note enregistrée';

  @override
  String get visitNotesDeleted => 'Note supprimée';

  @override
  String get visitNotesSaveFailed =>
      'La note n’a pas pu être enregistrée. Veuillez réessayer.';

  @override
  String get visitNotesListEmpty =>
      'Aucune note de visite pour l’instant. Ouvrez une destination et ajoutez votre première note.';

  @override
  String get visitNotesPrivacy =>
      'Les notes restent uniquement sur cet appareil et ne sont jamais envoyées.';

  @override
  String get recentlyViewedTitle => 'Consultés récemment';

  @override
  String get recentlyViewedClear => 'Effacer l’historique';

  @override
  String get recentlyViewedEmpty =>
      'Les destinations que vous ouvrez apparaîtront ici.';

  @override
  String get settingsLanguageSection => 'Langue';

  @override
  String get settingsLanguageTile => 'Langue de l’application';

  @override
  String get settingsCaptionsNarrationSection => 'Sous-titres et narration';

  @override
  String get settingsCaptions => 'Afficher les sous-titres';

  @override
  String get settingsCaptionsDescription =>
      'Afficher le sous-titre en cours sous les commandes de narration.';

  @override
  String get settingsNarrationAutoplay => 'Lancer la narration automatiquement';

  @override
  String get settingsNarrationAutoplayDescription =>
      'Lire la narration dès que l’expérience a fini de se charger.';

  @override
  String get settingsTranscriptDefault =>
      'Ouvrir la transcription complète par défaut';

  @override
  String get settingsTranscriptDefaultDescription =>
      'Afficher tout le texte de la narration sans action supplémentaire.';

  @override
  String get settingsMotionSection => 'Mouvement';

  @override
  String get settingsReducedMotion => 'Réduire les animations';

  @override
  String get settingsReducedMotionDescription =>
      'Désactive les transitions d’écran et les animations décoratives. Le réglage de votre appareil est également respecté.';

  @override
  String get settingsAppearanceSection => 'Apparence';

  @override
  String get settingsAppearanceSystem => 'Système';

  @override
  String get settingsAppearanceLight => 'Clair';

  @override
  String get settingsAppearanceDark => 'Sombre';

  @override
  String get settingsAccountSection => 'Compte';

  @override
  String settingsSignedInAs(String username) {
    return 'Connecté en tant que $username';
  }

  @override
  String get settingsLogout => 'Se déconnecter';

  @override
  String get settingsSavedLocally =>
      'Les préférences sont enregistrées sur cet appareil.';

  @override
  String get loginTitle => 'Bon retour';

  @override
  String get loginSubtitle =>
      'Connectez-vous pour poursuivre votre voyage dans l’histoire.';

  @override
  String get loginUsernameLabel => 'Nom d’utilisateur';

  @override
  String get loginPasswordLabel => 'Mot de passe';

  @override
  String get loginUsernameRequired => 'Saisissez votre nom d’utilisateur.';

  @override
  String get loginPasswordRequired => 'Saisissez votre mot de passe.';

  @override
  String get loginShowPassword => 'Afficher le mot de passe';

  @override
  String get loginHidePassword => 'Masquer le mot de passe';

  @override
  String get loginSubmit => 'Se connecter';

  @override
  String get loginSigningIn => 'Connexion…';

  @override
  String get loginInvalidCredentials =>
      'Le nom d’utilisateur ou le mot de passe est incorrect.';

  @override
  String get loginRateLimited =>
      'Trop de tentatives. Patientez quelques minutes puis réessayez.';

  @override
  String get loginServiceUnavailable =>
      'Le service de connexion est injoignable. Vérifiez votre connexion et réessayez.';

  @override
  String get loginNotConfigured =>
      'La connexion n’est pas configurée pour cette version. Demandez les paramètres de lancement au responsable du projet.';

  @override
  String get loginDemoModeNotice =>
      'Mode démonstration : les identifiants sont vérifiés sur cet appareil. Ce n’est pas un contrôle d’accès sécurisé.';

  @override
  String get loginDevelopmentServerNotice =>
      'Serveur de développement en HTTP : les identifiants sont vérifiés par le serveur, mais la connexion n’est pas chiffrée.';

  @override
  String get loginSecureServerNotice =>
      'Les identifiants sont vérifiés par le serveur de connexion PastVoy via HTTPS.';

  @override
  String get loginPrivateAccessNotice =>
      'Démonstration privée. L’accès est réservé au responsable du projet.';

  @override
  String get lockTitle => 'PastVoy verrouillé';

  @override
  String get lockUnlock => 'Déverrouiller';

  @override
  String get lockPasswordPrompt =>
      'Saisissez votre mot de passe pour déverrouiller.';

  @override
  String lockCountdown(int seconds) {
    return 'Verrouillage dans $seconds s. Touchez l’écran pour rester.';
  }

  @override
  String get settingsSecuritySection => 'Sécurité';

  @override
  String get settingsAutoLock => 'Verrouillage automatique';

  @override
  String settingsAutoLockDescription(String duration) {
    return 'Verrouiller PastVoy après cette durée d’inactivité. Actuellement : $duration.';
  }

  @override
  String get autoLock10Seconds => '10 secondes';

  @override
  String get autoLock30Seconds => '30 secondes';

  @override
  String get autoLock1Minute => 'Une minute';

  @override
  String get autoLock5Minutes => 'Cinq minutes';

  @override
  String destinationPhotoSemantics(String destinationName) {
    return 'Photo de $destinationName';
  }

  @override
  String photoCredit(String credit) {
    return 'Photo : $credit';
  }

  @override
  String get video360Badge => 'VIDÉO 360°';

  @override
  String get video360Title => 'Entrez dans le lieu à 360°';

  @override
  String video360Body(String channel) {
    return 'Un vrai film à 360° de $channel. Faites glisser l’image ou tournez votre téléphone pour regarder autour de vous.';
  }

  @override
  String get watch360Video => 'Voir la vidéo 360°';

  @override
  String video360Unavailable(String url) {
    return 'Impossible d’ouvrir la vidéo. Vous la trouverez ici : $url';
  }

  @override
  String get autoLockOff => 'Désactivé';

  @override
  String get timeTravelTitle => 'Voyage dans le temps';

  @override
  String get timeTravelBody =>
      'Un court film raconté, puis une vue à 360° pour passer d’une époque à l’autre.';

  @override
  String get playTimeTravelFilm => 'Lancer le film';

  @override
  String get skipToPanorama => 'Passer à la vue 360°';

  @override
  String get replayFilm => 'Revoir';

  @override
  String get closeFilm => 'Fermer';

  @override
  String get aiReconstruction => 'Reconstitution par IA';

  @override
  String get panoramaNotGenerated =>
      'L’image à 360° de cette époque n’a pas encore été générée.';

  @override
  String get dragToLookAround => 'Faites glisser pour regarder autour';

  @override
  String get timeTravelBadge => 'VOYAGE DANS LE TEMPS 360°';

  @override
  String get narrationVoice => 'Langue de la narration';

  @override
  String get narrationSoundOff => 'Couper la narration';

  @override
  String get narrationSoundOn => 'Activer la narration';

  @override
  String narrationVoiceMissing(String language) {
    return 'Ce téléphone n’a pas encore de voix en $language.';
  }

  @override
  String get installVoice => 'Installer';

  @override
  String get view360 => 'Vue à 360°';

  @override
  String get settingsNarrationSpeed => 'Vitesse de narration';

  @override
  String get settingsNarrationSpeedDescription =>
      'La vitesse à laquelle parle le narrateur du film.';

  @override
  String get narrationSpeedSlow => 'Lente';

  @override
  String get narrationSpeedNormal => 'Normale';

  @override
  String get narrationSpeedFast => 'Rapide';

  @override
  String get getDirections => 'Itinéraire';

  @override
  String get directionsUnavailable =>
      'Impossible d\'ouvrir les cartes sur ce téléphone.';

  @override
  String get shareDestination => 'Partager';

  @override
  String shareDestinationText(String name, String location, String link) {
    return 'Découvrez $name à $location avec PastVoy. $link';
  }

  @override
  String get shareCopied => 'Copié pour partager';

  @override
  String get visitedToggle => 'J\'y suis allé';

  @override
  String get visitedMarked => 'Visité';

  @override
  String visitedProgress(int count, int total) {
    return '$count lieux visités sur $total';
  }

  @override
  String get visitedSaveFailed => 'Échec de l\'enregistrement. Réessayez.';

  @override
  String get quizReviewTitle => 'Revoir vos réponses';

  @override
  String quizYourAnswer(String answer) {
    return 'Votre réponse : $answer';
  }

  @override
  String quizCorrectAnswer(String answer) {
    return 'Bonne réponse : $answer';
  }

  @override
  String get visitNotesSearchHint => 'Rechercher dans vos notes';

  @override
  String get visitNotesNoMatches =>
      'Aucune note ne correspond à votre recherche.';

  @override
  String get placeGuideIntro =>
      'Posez une question sur ce lieu. Les réponses viennent de l\'histoire enregistrée dans l\'application. Ce n\'est pas une IA en direct.';

  @override
  String get placeGuideQuestion => 'Votre question';

  @override
  String get placeGuidePeriods => 'Ou choisissez une période';

  @override
  String get placeGuideNoMatch =>
      'L\'application n\'a pas d\'information à ce sujet. Essayez d\'autres mots ou choisissez une période.';

  @override
  String get sitesMapTitle => 'Carte de tous les lieux';

  @override
  String get sitesMapHint =>
      'Touchez un repère pour choisir un lieu. Touchez un nombre pour zoomer.';

  @override
  String get sitesMapCredit => 'Données cartographiques : Natural Earth';

  @override
  String quizPractiseMistakes(int count) {
    return 'Revoir vos erreurs ($count)';
  }

  @override
  String get quizPracticeRound =>
      'Entraînement : ne change pas votre meilleur score';

  @override
  String get toolboxTitle => 'Outils de voyage';

  @override
  String get toolboxLearn => 'Apprendre';

  @override
  String get toolboxPlan => 'Planifier';

  @override
  String get toolboxMine => 'Ma progression';

  @override
  String get dailyFactTitle => 'Le fait historique du jour';

  @override
  String get historySearchTitle => 'Rechercher dans toute l\'histoire';

  @override
  String get historySearchHint => 'Un mot, un nom ou une année';

  @override
  String get historySearchEmpty =>
      'Aucun fait ne correspond à votre recherche.';

  @override
  String get sortLabel => 'Trier les lieux';

  @override
  String get sortSuggested => 'Suggestions';

  @override
  String get sortName => 'Nom';

  @override
  String get sortCountry => 'Pays';

  @override
  String get sortOldest => 'Du plus ancien';

  @override
  String get nearbyTitle => 'Lieux les plus proches';

  @override
  String distanceKm(String km) {
    return '$km km';
  }

  @override
  String get compareTitle => 'Comparer deux lieux';

  @override
  String get compareFirst => 'Premier lieu';

  @override
  String get compareSecond => 'Deuxième lieu';

  @override
  String get comparePeriod => 'Période';

  @override
  String get compareDistance => 'Distance entre eux';

  @override
  String get sitesTimelineTitle => 'Chronologie de tous les lieux';

  @override
  String get flashcardsTitle => 'Cartes mémoire';

  @override
  String get flashcardsShow => 'Voir la réponse';

  @override
  String get flashcardsKnow => 'Je le savais';

  @override
  String get flashcardsAgain => 'Revoir plus tard';

  @override
  String flashcardsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartes restantes',
      one: '1 carte restante',
    );
    return '$_temp0';
  }

  @override
  String get flashcardsDone => 'Vous connaissez toutes les cartes !';

  @override
  String get mixedQuizTitle => 'Quiz mixte : 10 questions';

  @override
  String get quizHistoryTitle => 'Historique des quiz';

  @override
  String get quizHistoryEmpty => 'Terminez un quiz pour le voir ici.';

  @override
  String get quizHistoryClear => 'Effacer l\'historique des quiz';

  @override
  String get visitDateAdd => 'Ajouter la date de votre visite';

  @override
  String visitDateOn(String date) {
    return 'Visité le $date';
  }

  @override
  String get ratingTitle => 'Ma note';

  @override
  String ratingStars(int count) {
    return '$count étoiles sur 5';
  }

  @override
  String get badgesTitle => 'Insignes';

  @override
  String badgesProgress(int earned, int total) {
    return '$earned obtenus sur $total';
  }

  @override
  String get badgeFirstVisit => 'Visitez votre premier lieu';

  @override
  String get badgeFiveVisits => 'Visitez 5 lieux';

  @override
  String get badgeAllVisits => 'Visitez tous les lieux';

  @override
  String get badgeFirstNote => 'Écrivez votre première note';

  @override
  String get badgeFirstQuiz => 'Terminez votre premier quiz';

  @override
  String get badgePerfectQuiz => 'Réussissez un quiz sans erreur';

  @override
  String get badgeAllQuizzes => 'Obtenez le score maximal à chaque quiz';

  @override
  String get badgeThreeRatings => 'Notez 3 lieux';

  @override
  String get tripTitle => 'Planificateur de voyage';

  @override
  String get tripEmpty => 'Ajoutez des lieux pour planifier un voyage.';

  @override
  String get tripAdd => 'Ajouter un lieu';

  @override
  String tripTotal(String km) {
    return 'Environ $km km à vol d\'oiseau';
  }

  @override
  String get tripShorten => 'Mettre dans un ordre plus court';

  @override
  String get tripOpenMap => 'Ouvrir l\'itinéraire dans Google Maps';

  @override
  String get moveUp => 'Monter';

  @override
  String get moveDown => 'Descendre';

  @override
  String get removeItem => 'Retirer';

  @override
  String get packingTitle => 'Liste de bagages';

  @override
  String get packingAdd => 'Ajouter un objet';

  @override
  String packingProgress(int done, int total) {
    return '$done sur $total dans la valise';
  }

  @override
  String get packingReset => 'Tout décocher';

  @override
  String get packPassport => 'Passeport ou pièce d\'identité';

  @override
  String get packWater => 'Gourde d\'eau';

  @override
  String get packHat => 'Chapeau';

  @override
  String get packShoes => 'Chaussures de marche';

  @override
  String get packSunscreen => 'Crème solaire';

  @override
  String get packCharger => 'Chargeur de téléphone';

  @override
  String get packMedicine => 'Médicaments personnels';

  @override
  String get packTickets => 'Billets et réservations';

  @override
  String get notesExport => 'Partager mes notes';

  @override
  String get backupTitle => 'Sauvegarder mes données';

  @override
  String get backupBody =>
      'Vos notes, visites, scores et voyage restent sur ce téléphone. Copiez le texte de sauvegarde et gardez-le en lieu sûr, ou collez-le sur un nouveau téléphone.';

  @override
  String get backupCopy => 'Copier la sauvegarde';

  @override
  String get backupCopied =>
      'Sauvegarde copiée. Elle contient vos notes : partagez-la avec prudence.';

  @override
  String get backupPaste => 'Collez une sauvegarde ici';

  @override
  String get backupRestore => 'Restaurer';

  @override
  String get backupConfirm =>
      'Cela remplace les notes, visites, scores et le voyage présents sur ce téléphone. Cette action est irréversible.';

  @override
  String get backupInvalid =>
      'Ce n\'est pas une sauvegarde PastVoy valide. Rien n\'a changé.';

  @override
  String get backupRestored => 'Vos données ont été restaurées.';
}
