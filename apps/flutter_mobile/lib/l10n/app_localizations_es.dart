// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'PastVoy';

  @override
  String get languageSelectorTooltip => 'Elegir idioma';

  @override
  String get languageSelectorTitle => 'Idioma';

  @override
  String get systemLanguage => 'Usar el idioma del dispositivo';

  @override
  String get translationCoverageNotice =>
      'Traducción al español: algunos textos históricos pueden seguir en inglés.';

  @override
  String get aboutOfflineAccessTooltip => 'Acerca del acceso sin conexión';

  @override
  String get brandSemantics => 'PastVoy, Explora el pasado. Vive la historia.';

  @override
  String get featuredDestinations => 'Destinos destacados';

  @override
  String get viewAll => 'Ver todo';

  @override
  String get discoverHistoricalDestinations => 'Descubre destinos históricos';

  @override
  String get homeEyebrow => 'EXPLORA A TU RITMO · SIN REGISTRO';

  @override
  String get homeTagline => 'Explora el pasado. Vive la historia.';

  @override
  String get homeDescription =>
      'Descubre lugares, entiende su contexto y mira cómo PastVoy puede dar vida a historias revisadas.';

  @override
  String get searchHistoricalDestinationsSemantics =>
      'Buscar destinos históricos';

  @override
  String get homeSearchPrompt => '¿Qué quieres explorar?';

  @override
  String get offlineByDesign => 'Pensado para funcionar sin conexión';

  @override
  String get offlineCurrentCapabilities =>
      'Los perfiles de destinos, las panorámicas sintéticas interactivas, la narración, los subtítulos, las transcripciones y los detalles de procedencia vienen incluidos en este MVP del curso. No se necesita inicio de sesión, GPS, cuenta en la nube ni conexión a la red.';

  @override
  String get offlineFutureCapabilities =>
      'Los mapas, los paquetes de contenido descargables, la guía con IA en directo y las reconstrucciones revisadas por historiadores son trabajo futuro y no están disponibles en esta versión.';

  @override
  String get discoverTitle => 'Descubrir';

  @override
  String get discoverHeading => 'Encuentra tu próxima historia';

  @override
  String get discoverDisclosure =>
      'Explora perfiles de demostración locales. Los relatos históricos aún no están aprobados para su publicación.';

  @override
  String get searchDestinationsLabel => 'Buscar destinos';

  @override
  String get searchDestinationsHint => 'Nombre o ubicación';

  @override
  String get clearSearchTooltip => 'Borrar búsqueda';

  @override
  String get categoryLabel => 'Categoría';

  @override
  String get categoryAncientCities => 'Ciudades antiguas';

  @override
  String get categoryArchitecture => 'Arquitectura';

  @override
  String get categoryArchaeology => 'Arqueología';

  @override
  String get allLabel => 'Todos';

  @override
  String get countryLabel => 'País';

  @override
  String get allCountries => 'Todos los países';

  @override
  String destinationResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count destinos',
      one: '1 destino',
      zero: '0 destinos',
    );
    return '$_temp0';
  }

  @override
  String get noDestinationsFound => 'No se encontraron destinos';

  @override
  String get emptyDestinationGuidance =>
      'Prueba otra búsqueda o restablece los filtros.';

  @override
  String get resetFilters => 'Restablecer filtros';

  @override
  String get explore => 'Explorar';

  @override
  String get demoContentBadge => 'CONTENIDO DE DEMOSTRACIÓN';

  @override
  String get demoContentSemantics =>
      'Contenido de demostración, no aprobado históricamente';

  @override
  String get illustratedPlaceholder => 'ILUSTRACIÓN PROVISIONAL';

  @override
  String illustratedPlaceholderSemantics(String destinationName) {
    return 'Ilustración provisional de $destinationName';
  }

  @override
  String destinationLocation(String location, String country) {
    return '$location, $country';
  }

  @override
  String get aboutThisProfile => 'Sobre este perfil';

  @override
  String get demonstrationProfileDisclosure =>
      'Perfil de demostración: el texto histórico aún no tiene fuentes por afirmación ni revisión histórica cualificada. Las fotos tienen licencia abierta de Wikimedia Commons y se acreditan en esta página.';

  @override
  String get availableExperiences => 'Experiencias disponibles';

  @override
  String get takeMeBack => 'Llévame atrás';

  @override
  String get validatingOfflineContentPack =>
      'Validando el paquete de contenido sin conexión…';

  @override
  String get staticFallback => 'Vista estática';

  @override
  String get contentPackFailure =>
      'No se pudo cargar el paquete de contenido sintético verificado. No se mostrarán panorámicas ni narraciones sin validar.';

  @override
  String get retryValidation => 'Reintentar la validación';

  @override
  String get syntheticInteractiveFixture =>
      'PRUEBA SINTÉTICA · 360° INTERACTIVO';

  @override
  String openedFromDestinationDisclosure(String destinationName) {
    return 'Abierto desde $destinationName, pero esta prueba técnica no representa $destinationName ni ningún lugar real.';
  }

  @override
  String get requestedPeriodLoadFailure =>
      'No se pudo cargar el período solicitado.';

  @override
  String get narrationPausedForPeriodLoad =>
      'Narración en pausa mientras se carga el siguiente período ficticio.';

  @override
  String get narrationUnavailableForPeriod =>
      'No hay narración para este período ficticio. La imagen y la información siguen disponibles sin conexión.';

  @override
  String get backToSiteDetails => 'Volver a los detalles del lugar';

  @override
  String get selectFictionalPeriod => 'Elige un período ficticio';

  @override
  String get fictionalPeriodDisclosure =>
      'Valores de prueba sintéticos. No son fechas arqueológicas ni reconstrucciones.';

  @override
  String get loadingSelectedPeriodSemantics =>
      'Cargando la panorámica del período ficticio elegido';

  @override
  String get loadingSelectedPanorama => 'Cargando la panorámica elegida…';

  @override
  String get selectedState => 'Seleccionado';

  @override
  String get loadingState => 'Cargando';

  @override
  String get notSelectedState => 'No seleccionado';

  @override
  String periodSemantics(String periodName, String dateLabel, String namedEra) {
    return '$periodName, $dateLabel, $namedEra';
  }

  @override
  String periodSelectedAnnouncement(String periodName) {
    return '$periodName seleccionado. Panorámica lista.';
  }

  @override
  String periodLoadFailedAnnouncement(String periodName) {
    return 'No se pudo cargar $periodName. Se mantiene la panorámica anterior.';
  }

  @override
  String get loadingValidatedFictionalPanorama =>
      'Cargando la panorámica ficticia validada…';

  @override
  String previousPanoramaRetained(String message) {
    return '$message Se mantiene la panorámica anterior.';
  }

  @override
  String get retry => 'Reintentar';

  @override
  String get verifiedEvidence => 'Evidencia verificada';

  @override
  String get expertReviewedInterpretation =>
      'Interpretación revisada por expertos';

  @override
  String get unreviewedSyntheticDemonstration =>
      'Demostración sintética sin revisar';

  @override
  String get aiGeneratedSyntheticFixture => 'Prueba sintética generada por IA';

  @override
  String periodReviewSummary(String confidence, String reviewStatus) {
    return '$confidence · $reviewStatus';
  }

  @override
  String get validatedProvenance => 'Procedencia validada';

  @override
  String validatedAssetCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count recursos incluidos superaron las comprobaciones de tamaño y SHA-256.',
      one: '1 recurso incluido superó las comprobaciones de tamaño y SHA-256.',
    );
    return '$_temp0';
  }

  @override
  String packReviewSummary(String packId, String reviewStatus) {
    return 'Paquete: $packId · Estado de revisión: $reviewStatus';
  }

  @override
  String evidenceConfidenceLabel(String confidence) {
    return 'Confianza de la evidencia: $confidence';
  }

  @override
  String licenseLabel(String licenseName) {
    return 'Licencia: $licenseName';
  }

  @override
  String attributionLabel(String attribution) {
    return 'Atribución: $attribution';
  }

  @override
  String get offlineExperienceDisclosure =>
      'Disponible sin conexión: la panorámica, la vista estática, la narración, los subtítulos, la transcripción y los datos de procedencia están incluidos y se verifican antes de usarse.';

  @override
  String get staticPanoramaSemantics =>
      'Vista estática de la panorámica sintética';

  @override
  String get interactivePanoramaSemantics =>
      'Panorámica sintética interactiva de 360 grados. Arrastra para girar y pellizca para hacer zoom.';

  @override
  String get zoomOutTooltip => 'Alejar';

  @override
  String get resetView => 'Restablecer vista';

  @override
  String get zoomInTooltip => 'Acercar';

  @override
  String get interactiveView => 'Vista interactiva';

  @override
  String get staticFallbackActive =>
      'La vista estática está activa. La prueba sintética completa sigue visible sin controles de movimiento.';

  @override
  String panoramaGestureInstructions(String zoom) {
    return 'Arrastra para mirar alrededor · Pellizca o usa los controles de zoom · $zoom×';
  }

  @override
  String get interactiveImageUnavailable => 'Imagen interactiva no disponible';

  @override
  String get interactiveImageUnavailableGuidance =>
      'Usa la transcripción accesible y los detalles de procedencia de abajo.';

  @override
  String get loadingBundledSyntheticFixture =>
      'Cargando la prueba sintética incluida…';

  @override
  String get loadingVerifiedOfflinePanorama =>
      'Cargando la panorámica verificada sin conexión…';

  @override
  String get narrationComplete => 'Narración terminada.';

  @override
  String get noCaptionAtPosition => 'No hay subtítulo en esta posición.';

  @override
  String get hideTranscript => 'Ocultar transcripción';

  @override
  String get fullTranscript => 'Transcripción completa';

  @override
  String get syntheticNarrationAndCaptions =>
      'Narración y subtítulos sintéticos';

  @override
  String get syntheticNarrationDisclosure =>
      'Audio técnico incluido sin conexión. No describe ningún lugar real, período histórico ni reconstrucción.';

  @override
  String get loadingVerifiedNarration =>
      'Cargando la narración local verificada…';

  @override
  String get narrationUnavailable => 'La narración no está disponible.';

  @override
  String get narrationPositionSemantics => 'Posición de la narración';

  @override
  String narrationPositionValue(String position, String duration) {
    return '$position de $duration';
  }

  @override
  String currentCaptionSemantics(String caption) {
    return 'Subtítulo actual: $caption';
  }

  @override
  String get pauseNarration => 'Pausar narración';

  @override
  String get replayNarration => 'Repetir narración';

  @override
  String get resumeNarration => 'Reanudar narración';

  @override
  String get playNarration => 'Reproducir narración';

  @override
  String get backFiveSeconds => 'Retroceder 5 segundos';

  @override
  String get forwardFiveSeconds => 'Avanzar 5 segundos';

  @override
  String get askPastVoy => 'Pregunta a PastVoy';

  @override
  String get offlineDemoNotLiveAi => 'DEMO SIN CONEXIÓN · NO ES IA EN DIRECTO';

  @override
  String get askPastVoyDisclosure =>
      'Explora explicaciones con fuentes para esta prueba sintética. Las preguntas se quedan en este dispositivo y se comparan con respuestas educativas predefinidas.';

  @override
  String get openAskPastVoy => 'Abrir Pregunta a PastVoy';

  @override
  String get guideQuestionSemantics =>
      'Pregunta para la demostración sin conexión de PastVoy';

  @override
  String get guideQuestionLabel => 'Pregunta sobre esta experiencia';

  @override
  String get guideQuestionHint =>
      '¿Qué detalles están verificados históricamente?';

  @override
  String get suggestedQuestions => 'Preguntas sugeridas';

  @override
  String get findOfflineAnswer => 'Buscar respuesta sin conexión';

  @override
  String get findingOfflineAnswerSemantics =>
      'Buscando una respuesta sin conexión con fuentes';

  @override
  String get noGuideAnswerSelectedSemantics =>
      'Aún no hay respuesta seleccionada';

  @override
  String get guideEmptyState =>
      'Elige una pregunta sugerida o escribe la tuya. Las preguntas no admitidas reciben una explicación segura en lugar de una suposición.';

  @override
  String get tryAgain => 'Intentar de nuevo';

  @override
  String get offlineGuideAnswerSemantics => 'Respuesta de la guía sin conexión';

  @override
  String get unsupportedQuestionResponseSemantics =>
      'Respuesta a una pregunta no admitida';

  @override
  String get offlineAnswer => 'Respuesta sin conexión';

  @override
  String get historicalUncertainty => 'Incertidumbre histórica';

  @override
  String get sources => 'Fuentes';

  @override
  String sourceMetadataDisclosure(String locator) {
    return '$locator · Metadatos técnicos, no evidencia histórica';
  }

  @override
  String get guideGenericFailure =>
      'La guía sin conexión no pudo responder ahora. No se generó ninguna afirmación histórica.';

  @override
  String get guideEmptyQuestionError => 'Escribe primero una pregunta.';

  @override
  String guideQuestionTooLongError(int maxLength) {
    return 'La pregunta debe tener menos de $maxLength caracteres.';
  }

  @override
  String get guideUnsupportedCharactersError =>
      'La pregunta contiene caracteres no admitidos.';

  @override
  String get savedDestinations => 'Destinos guardados';

  @override
  String get saveDestination => 'Guardar destino';

  @override
  String get removeSavedDestination => 'Quitar destino guardado';

  @override
  String get savedDestinationsEmpty =>
      'Aún no hay destinos guardados. Abre un destino para guardarlo.';

  @override
  String get savedDestinationsOffline =>
      'El contenido local disponible se puede abrir sin conexión.';

  @override
  String get savedDestinationsUnavailable =>
      'No se pudieron cargar los destinos guardados.';

  @override
  String get savedDestinationWriteFailed =>
      'No se pudo guardar el cambio. Inténtalo de nuevo.';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsTooltip => 'Abrir ajustes';

  @override
  String get settingsGeneralSection => 'General';

  @override
  String get settingsLanguage => 'Idioma de la app';

  @override
  String get settingsDisplaySection => 'Pantalla y accesibilidad';

  @override
  String get settingsTextSize => 'Tamaño del texto';

  @override
  String get textSizeStandard => 'Normal';

  @override
  String get textSizeLarge => 'Grande';

  @override
  String get textSizeExtraLarge => 'Muy grande';

  @override
  String get settingsTextSizePreview =>
      'Vista previa: explora el pasado con un tamaño cómodo para ti.';

  @override
  String get settingsReduceMotion => 'Reducir movimiento';

  @override
  String get settingsReduceMotionSubtitle =>
      'Desactivar las animaciones de páginas y paneles';

  @override
  String get settingsAboutSection => 'Acerca de';

  @override
  String get settingsAboutBody =>
      'MVP del curso, versión 1.0.0. Creado por Hady Amasha y Reem Abbas para el curso de Desarrollo de Apps Móviles Inteligentes.';

  @override
  String get settingsSaveFailed =>
      'No se pudo guardar este ajuste. Inténtalo de nuevo.';

  @override
  String get quizStart => 'Pon a prueba lo que sabes';

  @override
  String quizTitle(String destination) {
    return 'Cuestionario: $destination';
  }

  @override
  String quizQuestionProgress(int current, int total) {
    return 'Pregunta $current de $total';
  }

  @override
  String get quizCorrect => '¡Correcto!';

  @override
  String quizIncorrect(String answer) {
    return 'No exactamente. La respuesta correcta es: $answer';
  }

  @override
  String get quizNext => 'Siguiente pregunta';

  @override
  String get quizSeeResults => 'Ver resultados';

  @override
  String get quizResultTitle => 'Cuestionario terminado';

  @override
  String quizScore(int score, int total) {
    return 'Has acertado $score de $total';
  }

  @override
  String get quizNewBest => '¡Nuevo récord personal!';

  @override
  String quizBestScore(int score, int total) {
    return 'Tu mejor resultado: $score de $total';
  }

  @override
  String get quizTryAgain => 'Intentar de nuevo';

  @override
  String get quizBackToDestination => 'Volver al destino';

  @override
  String get quizDisclosure =>
      'Las preguntas están en inglés y usan datos generales muy documentados. Son una ayuda para aprender, no una afirmación histórica revisada.';

  @override
  String get onboardingSkip => 'Omitir';

  @override
  String get onboardingNext => 'Siguiente';

  @override
  String get onboardingGetStarted => 'Empezar';

  @override
  String get onboardingDiscoverTitle => 'Descubre lugares históricos';

  @override
  String get onboardingDiscoverBody =>
      'Explora destinos seleccionados, busca por nombre y filtra por categoría o país. No necesitas cuenta.';

  @override
  String get onboardingTakeMeBackTitle => 'Llévame atrás';

  @override
  String get onboardingTakeMeBackBody =>
      'Entra en una escena interactiva de 360°, escucha la narración y sigue los subtítulos y la transcripción.';

  @override
  String get onboardingRememberTitle => 'Aprende, guarda y recuerda';

  @override
  String get onboardingRememberBody =>
      'Guarda lugares, ponte a prueba con un cuestionario y escribe notas personales de tus visitas. Todo funciona sin conexión.';

  @override
  String onboardingPageIndicator(int current, int total) {
    return 'Página $current de $total';
  }

  @override
  String get settingsShowIntro => 'Ver la introducción de nuevo';

  @override
  String get yourJourneyTitle => 'Tu viaje';

  @override
  String get visitNotesTitle => 'Mis notas de visita';

  @override
  String visitNotesOpen(int count) {
    return 'Mis notas de visita ($count)';
  }

  @override
  String get visitNotesEmptyForPlace =>
      'Aún no has escrito nada sobre este lugar.';

  @override
  String get visitNotesAdd => 'Añadir nota';

  @override
  String get visitNotesEdit => 'Editar nota';

  @override
  String get visitNotesHint => '¿Qué viste, sentiste o aprendiste aquí?';

  @override
  String get visitNotesSave => 'Guardar';

  @override
  String get visitNotesDelete => 'Borrar nota';

  @override
  String get visitNotesSaved => 'Nota guardada';

  @override
  String get visitNotesDeleted => 'Nota borrada';

  @override
  String get visitNotesSaveFailed =>
      'No se pudo guardar la nota. Inténtalo de nuevo.';

  @override
  String get visitNotesListEmpty =>
      'Aún no hay notas de visita. Abre un destino y añade tu primera nota.';

  @override
  String get visitNotesPrivacy =>
      'Las notas se quedan solo en este dispositivo y nunca se suben.';

  @override
  String get recentlyViewedTitle => 'Vistos recientemente';

  @override
  String get recentlyViewedClear => 'Borrar historial';

  @override
  String get recentlyViewedEmpty => 'Los destinos que abras aparecerán aquí.';

  @override
  String get settingsLanguageSection => 'Idioma';

  @override
  String get settingsLanguageTile => 'Idioma de la app';

  @override
  String get settingsCaptionsNarrationSection => 'Subtítulos y narración';

  @override
  String get settingsCaptions => 'Mostrar subtítulos';

  @override
  String get settingsCaptionsDescription =>
      'Muestra el subtítulo actual bajo los controles de narración.';

  @override
  String get settingsNarrationAutoplay =>
      'Iniciar la narración automáticamente';

  @override
  String get settingsNarrationAutoplayDescription =>
      'Reproduce la narración en cuanto termina de cargarse una experiencia.';

  @override
  String get settingsTranscriptDefault =>
      'Abrir la transcripción completa por defecto';

  @override
  String get settingsTranscriptDefaultDescription =>
      'Muestra todo el texto de la narración sin tocar de nuevo.';

  @override
  String get settingsMotionSection => 'Movimiento';

  @override
  String get settingsReducedMotion => 'Reducir movimiento';

  @override
  String get settingsReducedMotionDescription =>
      'Desactiva las transiciones y animaciones decorativas. También se respeta el ajuste del dispositivo.';

  @override
  String get settingsAppearanceSection => 'Apariencia';

  @override
  String get settingsAppearanceSystem => 'Sistema';

  @override
  String get settingsAppearanceLight => 'Claro';

  @override
  String get settingsAppearanceDark => 'Oscuro';

  @override
  String get settingsAccountSection => 'Cuenta';

  @override
  String settingsSignedInAs(String username) {
    return 'Sesión iniciada como $username';
  }

  @override
  String get settingsLogout => 'Cerrar sesión';

  @override
  String get settingsSavedLocally =>
      'Las preferencias se guardan en este dispositivo.';

  @override
  String get loginTitle => 'Bienvenido de nuevo';

  @override
  String get loginSubtitle =>
      'Inicia sesión para seguir tu viaje por la historia.';

  @override
  String get loginUsernameLabel => 'Usuario';

  @override
  String get loginPasswordLabel => 'Contraseña';

  @override
  String get loginUsernameRequired => 'Escribe tu usuario.';

  @override
  String get loginPasswordRequired => 'Escribe tu contraseña.';

  @override
  String get loginShowPassword => 'Mostrar contraseña';

  @override
  String get loginHidePassword => 'Ocultar contraseña';

  @override
  String get loginSubmit => 'Iniciar sesión';

  @override
  String get loginSigningIn => 'Iniciando sesión…';

  @override
  String get loginInvalidCredentials =>
      'El usuario o la contraseña no son correctos.';

  @override
  String get loginRateLimited =>
      'Demasiados intentos. Espera unos minutos y vuelve a intentarlo.';

  @override
  String get loginServiceUnavailable =>
      'No se pudo conectar con el servicio de inicio de sesión. Revisa tu conexión y vuelve a intentarlo.';

  @override
  String get loginNotConfigured =>
      'El inicio de sesión no está configurado en esta versión. Pide los ajustes de inicio al responsable del proyecto.';

  @override
  String get loginDemoModeNotice =>
      'Modo de demostración: las credenciales se comprueban en este dispositivo. No es un control de acceso seguro.';

  @override
  String get loginDevelopmentServerNotice =>
      'Servidor de desarrollo por HTTP: el servidor verifica las credenciales, pero la conexión no está cifrada.';

  @override
  String get loginSecureServerNotice =>
      'El servidor de inicio de sesión de PastVoy verifica las credenciales por HTTPS.';

  @override
  String get loginPrivateAccessNotice =>
      'Demostración privada. El acceso está limitado al responsable del proyecto.';

  @override
  String get lockTitle => 'PastVoy bloqueado';

  @override
  String get lockUnlock => 'Desbloquear';

  @override
  String get lockPasswordPrompt => 'Escribe tu contraseña para desbloquear.';

  @override
  String lockCountdown(int seconds) {
    return 'Se bloquea en $seconds s. Toca la pantalla para seguir.';
  }

  @override
  String get settingsSecuritySection => 'Seguridad';

  @override
  String get settingsAutoLock => 'Bloqueo automático';

  @override
  String settingsAutoLockDescription(String duration) {
    return 'Bloquea PastVoy tras este tiempo de inactividad. Actual: $duration.';
  }

  @override
  String get autoLock10Seconds => '10 segundos';

  @override
  String get autoLock30Seconds => '30 segundos';

  @override
  String get autoLock1Minute => '1 minuto';

  @override
  String get autoLock5Minutes => '5 minutos';

  @override
  String destinationPhotoSemantics(String destinationName) {
    return 'Foto de $destinationName';
  }

  @override
  String photoCredit(String credit) {
    return 'Foto: $credit';
  }

  @override
  String get video360Badge => 'VÍDEO 360°';

  @override
  String get video360Title => 'Entra en 360°';

  @override
  String video360Body(String channel) {
    return 'Un vídeo real de 360° de $channel. Arrastra la imagen o gira el teléfono para mirar alrededor.';
  }

  @override
  String get watch360Video => 'Ver vídeo 360°';

  @override
  String video360Unavailable(String url) {
    return 'No se pudo abrir el vídeo. Puedes encontrarlo en $url';
  }

  @override
  String get autoLockOff => 'Desactivado';

  @override
  String get timeTravelTitle => 'Viaja atrás en el tiempo';

  @override
  String get timeTravelBody =>
      'Una película corta narrada y luego una vista 360° donde cambias de época.';

  @override
  String get playTimeTravelFilm => 'Ver la película';

  @override
  String get skipToPanorama => 'Ir a 360°';

  @override
  String get replayFilm => 'Repetir';

  @override
  String get closeFilm => 'Cerrar';

  @override
  String get aiReconstruction => 'Reconstrucción con IA';

  @override
  String get panoramaNotGenerated =>
      'La imagen 360° de esta época aún no se ha generado.';

  @override
  String get dragToLookAround => 'Arrastra para mirar alrededor';

  @override
  String get timeTravelBadge => 'VIAJE EN EL TIEMPO 360°';

  @override
  String get narrationVoice => 'Idioma de la narración';

  @override
  String get narrationSoundOff => 'Desactivar la narración';

  @override
  String get narrationSoundOn => 'Activar la narración';

  @override
  String narrationVoiceMissing(String language) {
    return 'Este teléfono aún no tiene voz en $language.';
  }

  @override
  String get installVoice => 'Instalar';

  @override
  String get view360 => 'Vista 360°';

  @override
  String get settingsNarrationSpeed => 'Velocidad de la narración';

  @override
  String get settingsNarrationSpeedDescription =>
      'Lo rápido que habla el narrador de la película.';

  @override
  String get narrationSpeedSlow => 'Lenta';

  @override
  String get narrationSpeedNormal => 'Normal';

  @override
  String get narrationSpeedFast => 'Rápida';

  @override
  String get getDirections => 'Cómo llegar';

  @override
  String get directionsUnavailable =>
      'No se pudo abrir el mapa en este teléfono.';

  @override
  String get shareDestination => 'Compartir';

  @override
  String shareDestinationText(String name, String location, String link) {
    return 'Descubre $name en $location con PastVoy. $link';
  }

  @override
  String get shareCopied => 'Copiado para compartir';

  @override
  String get visitedToggle => 'He estado aquí';

  @override
  String get visitedMarked => 'Visitado';

  @override
  String visitedProgress(int count, int total) {
    return 'Has visitado $count de $total lugares';
  }

  @override
  String get visitedSaveFailed => 'No se pudo guardar. Inténtalo de nuevo.';

  @override
  String get quizReviewTitle => 'Revisa tus respuestas';

  @override
  String quizYourAnswer(String answer) {
    return 'Tu respuesta: $answer';
  }

  @override
  String quizCorrectAnswer(String answer) {
    return 'Respuesta correcta: $answer';
  }

  @override
  String get visitNotesSearchHint => 'Busca en tus notas';

  @override
  String get visitNotesNoMatches => 'Ninguna nota coincide con tu búsqueda.';

  @override
  String get placeGuideIntro =>
      'Pregunta sobre este lugar. Las respuestas vienen de la historia guardada en la app. No es IA en directo.';

  @override
  String get placeGuideQuestion => 'Tu pregunta';

  @override
  String get placeGuidePeriods => 'O elige un período';

  @override
  String get placeGuideNoMatch =>
      'La app no tiene datos guardados sobre eso. Prueba otras palabras o elige un período.';

  @override
  String get sitesMapTitle => 'Mapa de todos los lugares';

  @override
  String get sitesMapHint =>
      'Toca un marcador para elegir un lugar. Toca un número para acercarte.';

  @override
  String get sitesMapCredit => 'Datos del mapa: Natural Earth';

  @override
  String quizPractiseMistakes(int count) {
    return 'Practica tus errores ($count)';
  }

  @override
  String get quizPracticeRound =>
      'Ronda de práctica: no cambia tu mejor resultado';

  @override
  String get toolboxTitle => 'Herramientas de viaje';

  @override
  String get toolboxLearn => 'Aprender';

  @override
  String get toolboxPlan => 'Planificar';

  @override
  String get toolboxMine => 'Mi progreso';

  @override
  String get dailyFactTitle => 'Dato histórico del día';

  @override
  String get historySearchTitle => 'Buscar en toda la historia';

  @override
  String get historySearchHint => 'Una palabra, un nombre o un año';

  @override
  String get historySearchEmpty => 'Ningún dato coincide con tu búsqueda.';

  @override
  String get sortLabel => 'Ordenar lugares';

  @override
  String get sortSuggested => 'Recomendados';

  @override
  String get sortName => 'Nombre';

  @override
  String get sortCountry => 'País';

  @override
  String get sortOldest => 'Más antiguos primero';

  @override
  String get nearbyTitle => 'Lugares más cercanos';

  @override
  String distanceKm(String km) {
    return '$km km';
  }

  @override
  String get compareTitle => 'Comparar dos lugares';

  @override
  String get compareFirst => 'Primer lugar';

  @override
  String get compareSecond => 'Segundo lugar';

  @override
  String get comparePeriod => 'Período';

  @override
  String get compareDistance => 'Distancia entre ellos';

  @override
  String get sitesTimelineTitle => 'Cronología de todos los lugares';

  @override
  String get flashcardsTitle => 'Tarjetas de estudio';

  @override
  String get flashcardsShow => 'Ver respuesta';

  @override
  String get flashcardsKnow => 'Lo sabía';

  @override
  String get flashcardsAgain => 'Mostrar otra vez luego';

  @override
  String flashcardsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count tarjetas',
      one: 'Queda 1 tarjeta',
    );
    return '$_temp0';
  }

  @override
  String get flashcardsDone => '¡Te sabes todas las tarjetas!';

  @override
  String get mixedQuizTitle => 'Cuestionario mixto: 10 preguntas';

  @override
  String get quizHistoryTitle => 'Historial de cuestionarios';

  @override
  String get quizHistoryEmpty => 'Termina un cuestionario para verlo aquí.';

  @override
  String get quizHistoryClear => 'Borrar historial';

  @override
  String get visitDateAdd => 'Añade la fecha de tu visita';

  @override
  String visitDateOn(String date) {
    return 'Visitado el $date';
  }

  @override
  String get ratingTitle => 'Mi valoración';

  @override
  String ratingStars(int count) {
    return '$count de 5 estrellas';
  }

  @override
  String get badgesTitle => 'Insignias';

  @override
  String badgesProgress(int earned, int total) {
    return '$earned de $total conseguidas';
  }

  @override
  String get badgeFirstVisit => 'Visita tu primer lugar';

  @override
  String get badgeFiveVisits => 'Visita 5 lugares';

  @override
  String get badgeAllVisits => 'Visita todos los lugares';

  @override
  String get badgeFirstNote => 'Escribe tu primera nota';

  @override
  String get badgeFirstQuiz => 'Termina tu primer cuestionario';

  @override
  String get badgePerfectQuiz => 'Acierta un cuestionario completo';

  @override
  String get badgeAllQuizzes =>
      'Consigue la puntuación máxima en todos los cuestionarios';

  @override
  String get badgeThreeRatings => 'Valora 3 lugares';

  @override
  String get tripTitle => 'Planificador de viaje';

  @override
  String get tripEmpty => 'Añade lugares para planificar un viaje.';

  @override
  String get tripAdd => 'Añadir un lugar';

  @override
  String tripTotal(String km) {
    return 'Unos $km km en línea recta';
  }

  @override
  String get tripShorten => 'Ordenar por ruta más corta';

  @override
  String get tripOpenMap => 'Abrir ruta en Google Maps';

  @override
  String get moveUp => 'Subir';

  @override
  String get moveDown => 'Bajar';

  @override
  String get removeItem => 'Quitar';

  @override
  String get packingTitle => 'Lista de equipaje';

  @override
  String get packingAdd => 'Añadir un artículo';

  @override
  String packingProgress(int done, int total) {
    return '$done de $total en la maleta';
  }

  @override
  String get packingReset => 'Desmarcar todo';

  @override
  String get packPassport => 'Pasaporte o documento';

  @override
  String get packWater => 'Botella de agua';

  @override
  String get packHat => 'Gorra';

  @override
  String get packShoes => 'Zapatos cómodos';

  @override
  String get packSunscreen => 'Protector solar';

  @override
  String get packCharger => 'Cargador del móvil';

  @override
  String get packMedicine => 'Medicamentos personales';

  @override
  String get packTickets => 'Entradas y reservas';

  @override
  String get notesExport => 'Compartir mis notas';

  @override
  String get backupTitle => 'Copia de seguridad';

  @override
  String get backupBody =>
      'Tus notas, visitas, puntuaciones y viaje solo están en este teléfono. Copia el texto y guárdalo en un lugar seguro, o pégalo en otro teléfono.';

  @override
  String get backupCopy => 'Copiar la copia';

  @override
  String get backupCopied =>
      'Copia lista. Incluye tus notas, así que compártela con cuidado.';

  @override
  String get backupPaste => 'Pega aquí una copia';

  @override
  String get backupRestore => 'Restaurar';

  @override
  String get backupConfirm =>
      'Esto reemplaza las notas, visitas, puntuaciones y el viaje que hay ahora en este teléfono. No se puede deshacer.';

  @override
  String get backupInvalid =>
      'No es una copia válida de PastVoy. No se cambió nada.';

  @override
  String get backupRestored => 'Tus datos se han restaurado.';
}
