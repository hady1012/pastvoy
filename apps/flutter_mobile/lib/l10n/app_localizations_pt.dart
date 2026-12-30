// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'PastVoy';

  @override
  String get languageSelectorTooltip => 'Escolher idioma';

  @override
  String get languageSelectorTitle => 'Idioma';

  @override
  String get systemLanguage => 'Usar o idioma do dispositivo';

  @override
  String get translationCoverageNotice =>
      'Tradução em português: alguns textos históricos podem ainda estar em inglês.';

  @override
  String get aboutOfflineAccessTooltip => 'Sobre o acesso offline';

  @override
  String get brandSemantics => 'PastVoy, Explore o passado. Viva a história.';

  @override
  String get featuredDestinations => 'Destinos em destaque';

  @override
  String get viewAll => 'Ver tudo';

  @override
  String get discoverHistoricalDestinations => 'Descubra destinos históricos';

  @override
  String get homeEyebrow => 'EXPLORE NO SEU RITMO · SEM CADASTRO';

  @override
  String get homeTagline => 'Explore o passado. Viva a história.';

  @override
  String get homeDescription =>
      'Descubra lugares, entenda o seu contexto e veja como o PastVoy pode dar vida a histórias revistas.';

  @override
  String get searchHistoricalDestinationsSemantics =>
      'Pesquisar destinos históricos';

  @override
  String get homeSearchPrompt => 'O que você quer explorar?';

  @override
  String get offlineByDesign => 'Feito para funcionar offline';

  @override
  String get offlineCurrentCapabilities =>
      'Perfis de destinos, panoramas sintéticos interativos, narração, legendas, transcrições e detalhes de proveniência estão incluídos neste MVP do curso. Não é preciso login, GPS, conta na nuvem nem rede.';

  @override
  String get offlineFutureCapabilities =>
      'Mapas, pacotes de conteúdo para baixar, guia com IA ao vivo e reconstruções revistas por historiadores são trabalho futuro e não estão disponíveis nesta versão.';

  @override
  String get discoverTitle => 'Descobrir';

  @override
  String get discoverHeading => 'Encontre a sua próxima história';

  @override
  String get discoverDisclosure =>
      'Navegue por perfis de demonstração locais. As narrativas históricas ainda não foram aprovadas para publicação.';

  @override
  String get searchDestinationsLabel => 'Pesquisar destinos';

  @override
  String get searchDestinationsHint => 'Nome ou local';

  @override
  String get clearSearchTooltip => 'Limpar pesquisa';

  @override
  String get categoryLabel => 'Categoria';

  @override
  String get categoryAncientCities => 'Cidades antigas';

  @override
  String get categoryArchitecture => 'Arquitetura';

  @override
  String get categoryArchaeology => 'Arqueologia';

  @override
  String get allLabel => 'Todos';

  @override
  String get countryLabel => 'País';

  @override
  String get allCountries => 'Todos os países';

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
  String get noDestinationsFound => 'Nenhum destino encontrado';

  @override
  String get emptyDestinationGuidance =>
      'Tente outra pesquisa ou redefina os filtros.';

  @override
  String get resetFilters => 'Redefinir filtros';

  @override
  String get explore => 'Explorar';

  @override
  String get demoContentBadge => 'CONTEÚDO DE DEMONSTRAÇÃO';

  @override
  String get demoContentSemantics =>
      'Conteúdo de demonstração, não aprovado historicamente';

  @override
  String get illustratedPlaceholder => 'ILUSTRAÇÃO PROVISÓRIA';

  @override
  String illustratedPlaceholderSemantics(String destinationName) {
    return 'Ilustração provisória de $destinationName';
  }

  @override
  String destinationLocation(String location, String country) {
    return '$location, $country';
  }

  @override
  String get aboutThisProfile => 'Sobre este perfil';

  @override
  String get demonstrationProfileDisclosure =>
      'Perfil de demonstração: o texto histórico ainda não tem fontes por afirmação nem revisão histórica qualificada. As fotos têm licença aberta da Wikimedia Commons e são creditadas nesta página.';

  @override
  String get availableExperiences => 'Experiências disponíveis';

  @override
  String get takeMeBack => 'Leve-me de volta';

  @override
  String get validatingOfflineContentPack =>
      'Validando o pacote de conteúdo offline…';

  @override
  String get staticFallback => 'Vista estática';

  @override
  String get contentPackFailure =>
      'Não foi possível carregar o pacote de conteúdo sintético verificado. Nenhum panorama ou narração sem validação será exibido.';

  @override
  String get retryValidation => 'Tentar validar de novo';

  @override
  String get syntheticInteractiveFixture => 'TESTE SINTÉTICO · 360° INTERATIVO';

  @override
  String openedFromDestinationDisclosure(String destinationName) {
    return 'Aberto a partir de $destinationName, mas este teste técnico não mostra $destinationName nem nenhum lugar real.';
  }

  @override
  String get requestedPeriodLoadFailure =>
      'Não foi possível carregar o período pedido.';

  @override
  String get narrationPausedForPeriodLoad =>
      'Narração em pausa enquanto o próximo período fictício carrega.';

  @override
  String get narrationUnavailableForPeriod =>
      'Não há narração para este período fictício. A imagem e as informações continuam disponíveis offline.';

  @override
  String get backToSiteDetails => 'Voltar aos detalhes do local';

  @override
  String get selectFictionalPeriod => 'Escolha um período fictício';

  @override
  String get fictionalPeriodDisclosure =>
      'Apenas valores de teste sintéticos. Não são datas arqueológicas nem reconstruções.';

  @override
  String get loadingSelectedPeriodSemantics =>
      'Carregando o panorama do período fictício escolhido';

  @override
  String get loadingSelectedPanorama => 'Carregando o panorama escolhido…';

  @override
  String get selectedState => 'Selecionado';

  @override
  String get loadingState => 'Carregando';

  @override
  String get notSelectedState => 'Não selecionado';

  @override
  String periodSemantics(String periodName, String dateLabel, String namedEra) {
    return '$periodName, $dateLabel, $namedEra';
  }

  @override
  String periodSelectedAnnouncement(String periodName) {
    return '$periodName selecionado. Panorama pronto.';
  }

  @override
  String periodLoadFailedAnnouncement(String periodName) {
    return 'Não foi possível carregar $periodName. O panorama anterior foi mantido.';
  }

  @override
  String get loadingValidatedFictionalPanorama =>
      'Carregando o panorama fictício validado…';

  @override
  String previousPanoramaRetained(String message) {
    return '$message O panorama anterior foi mantido.';
  }

  @override
  String get retry => 'Tentar de novo';

  @override
  String get verifiedEvidence => 'Evidência verificada';

  @override
  String get expertReviewedInterpretation =>
      'Interpretação revista por especialistas';

  @override
  String get unreviewedSyntheticDemonstration =>
      'Demonstração sintética não revista';

  @override
  String get aiGeneratedSyntheticFixture => 'Teste sintético gerado por IA';

  @override
  String periodReviewSummary(String confidence, String reviewStatus) {
    return '$confidence · $reviewStatus';
  }

  @override
  String get validatedProvenance => 'Proveniência validada';

  @override
  String validatedAssetCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count recursos incluídos passaram nas verificações de tamanho e SHA-256.',
      one: '1 recurso incluído passou nas verificações de tamanho e SHA-256.',
    );
    return '$_temp0';
  }

  @override
  String packReviewSummary(String packId, String reviewStatus) {
    return 'Pacote: $packId · Estado da revisão: $reviewStatus';
  }

  @override
  String evidenceConfidenceLabel(String confidence) {
    return 'Confiança da evidência: $confidence';
  }

  @override
  String licenseLabel(String licenseName) {
    return 'Licença: $licenseName';
  }

  @override
  String attributionLabel(String attribution) {
    return 'Atribuição: $attribution';
  }

  @override
  String get offlineExperienceDisclosure =>
      'Disponível offline: panorama, vista estática, narração, legendas, transcrição e dados de proveniência estão incluídos e são verificados antes do uso.';

  @override
  String get staticPanoramaSemantics => 'Vista estática do panorama sintético';

  @override
  String get interactivePanoramaSemantics =>
      'Panorama sintético interativo de 360 graus. Arraste para girar e afaste os dedos para ampliar.';

  @override
  String get zoomOutTooltip => 'Diminuir zoom';

  @override
  String get resetView => 'Redefinir vista';

  @override
  String get zoomInTooltip => 'Aumentar zoom';

  @override
  String get interactiveView => 'Vista interativa';

  @override
  String get staticFallbackActive =>
      'A vista estática está ativa. O teste sintético completo continua visível sem controles de movimento.';

  @override
  String panoramaGestureInstructions(String zoom) {
    return 'Arraste para olhar ao redor · Use dois dedos ou os botões de zoom · $zoom×';
  }

  @override
  String get interactiveImageUnavailable => 'Imagem interativa indisponível';

  @override
  String get interactiveImageUnavailableGuidance =>
      'Use a transcrição acessível e os detalhes de proveniência abaixo.';

  @override
  String get loadingBundledSyntheticFixture =>
      'Carregando o teste sintético incluído…';

  @override
  String get loadingVerifiedOfflinePanorama =>
      'Carregando o panorama offline verificado…';

  @override
  String get narrationComplete => 'Narração concluída.';

  @override
  String get noCaptionAtPosition => 'Não há legenda nesta posição.';

  @override
  String get hideTranscript => 'Ocultar transcrição';

  @override
  String get fullTranscript => 'Transcrição completa';

  @override
  String get syntheticNarrationAndCaptions => 'Narração e legendas sintéticas';

  @override
  String get syntheticNarrationDisclosure =>
      'Áudio técnico incluído offline. Não descreve nenhum lugar real, período histórico ou reconstrução.';

  @override
  String get loadingVerifiedNarration =>
      'Carregando a narração local verificada…';

  @override
  String get narrationUnavailable => 'A narração não está disponível.';

  @override
  String get narrationPositionSemantics => 'Posição da narração';

  @override
  String narrationPositionValue(String position, String duration) {
    return '$position de $duration';
  }

  @override
  String currentCaptionSemantics(String caption) {
    return 'Legenda atual: $caption';
  }

  @override
  String get pauseNarration => 'Pausar narração';

  @override
  String get replayNarration => 'Repetir narração';

  @override
  String get resumeNarration => 'Retomar narração';

  @override
  String get playNarration => 'Reproduzir narração';

  @override
  String get backFiveSeconds => 'Voltar 5 segundos';

  @override
  String get forwardFiveSeconds => 'Avançar 5 segundos';

  @override
  String get askPastVoy => 'Pergunte ao PastVoy';

  @override
  String get offlineDemoNotLiveAi => 'DEMO OFFLINE · NÃO É IA AO VIVO';

  @override
  String get askPastVoyDisclosure =>
      'Explore explicações com fontes para este teste sintético. As perguntas ficam neste dispositivo e são associadas a respostas educativas predefinidas.';

  @override
  String get openAskPastVoy => 'Abrir Pergunte ao PastVoy';

  @override
  String get guideQuestionSemantics =>
      'Pergunta para a demonstração offline do PastVoy';

  @override
  String get guideQuestionLabel => 'Pergunte sobre esta experiência';

  @override
  String get guideQuestionHint =>
      'Quais detalhes são historicamente verificados?';

  @override
  String get suggestedQuestions => 'Perguntas sugeridas';

  @override
  String get findOfflineAnswer => 'Buscar resposta offline';

  @override
  String get findingOfflineAnswerSemantics =>
      'Buscando uma resposta offline com fontes';

  @override
  String get noGuideAnswerSelectedSemantics =>
      'Nenhuma resposta selecionada ainda';

  @override
  String get guideEmptyState =>
      'Escolha uma pergunta sugerida ou escreva a sua. Perguntas não suportadas recebem uma explicação segura em vez de um palpite.';

  @override
  String get tryAgain => 'Tentar de novo';

  @override
  String get offlineGuideAnswerSemantics => 'Resposta do guia offline';

  @override
  String get unsupportedQuestionResponseSemantics =>
      'Resposta a uma pergunta não suportada';

  @override
  String get offlineAnswer => 'Resposta offline';

  @override
  String get historicalUncertainty => 'Incerteza histórica';

  @override
  String get sources => 'Fontes';

  @override
  String sourceMetadataDisclosure(String locator) {
    return '$locator · Metadados técnicos, não evidência histórica';
  }

  @override
  String get guideGenericFailure =>
      'O guia offline não conseguiu responder agora. Nenhuma afirmação histórica foi gerada.';

  @override
  String get guideEmptyQuestionError => 'Escreva uma pergunta primeiro.';

  @override
  String guideQuestionTooLongError(int maxLength) {
    return 'A pergunta deve ter menos de $maxLength caracteres.';
  }

  @override
  String get guideUnsupportedCharactersError =>
      'A pergunta contém caracteres não suportados.';

  @override
  String get savedDestinations => 'Destinos salvos';

  @override
  String get saveDestination => 'Salvar destino';

  @override
  String get removeSavedDestination => 'Remover destino salvo';

  @override
  String get savedDestinationsEmpty =>
      'Ainda não há destinos salvos. Abra um destino para salvá-lo.';

  @override
  String get savedDestinationsOffline =>
      'O conteúdo local já disponível pode ser aberto offline.';

  @override
  String get savedDestinationsUnavailable =>
      'Não foi possível carregar os destinos salvos.';

  @override
  String get savedDestinationWriteFailed =>
      'Não foi possível salvar a alteração. Tente de novo.';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settingsTooltip => 'Abrir configurações';

  @override
  String get settingsGeneralSection => 'Geral';

  @override
  String get settingsLanguage => 'Idioma do app';

  @override
  String get settingsDisplaySection => 'Tela e acessibilidade';

  @override
  String get settingsTextSize => 'Tamanho do texto';

  @override
  String get textSizeStandard => 'Padrão';

  @override
  String get textSizeLarge => 'Grande';

  @override
  String get textSizeExtraLarge => 'Muito grande';

  @override
  String get settingsTextSizePreview =>
      'Prévia: explore o passado num tamanho confortável para você.';

  @override
  String get settingsReduceMotion => 'Reduzir movimento';

  @override
  String get settingsReduceMotionSubtitle =>
      'Desativar animações de páginas e painéis';

  @override
  String get settingsAboutSection => 'Sobre';

  @override
  String get settingsAboutBody =>
      'MVP do curso, versão 1.0.0. Criado por Hady Amasha e Reem Abbas para o curso de Desenvolvimento de Apps Móveis Inteligentes.';

  @override
  String get settingsSaveFailed =>
      'Não foi possível salvar esta configuração. Tente de novo.';

  @override
  String get quizStart => 'Teste os seus conhecimentos';

  @override
  String quizTitle(String destination) {
    return 'Quiz: $destination';
  }

  @override
  String quizQuestionProgress(int current, int total) {
    return 'Pergunta $current de $total';
  }

  @override
  String get quizCorrect => 'Correto!';

  @override
  String quizIncorrect(String answer) {
    return 'Quase. A resposta certa é: $answer';
  }

  @override
  String get quizNext => 'Próxima pergunta';

  @override
  String get quizSeeResults => 'Ver resultados';

  @override
  String get quizResultTitle => 'Quiz concluído';

  @override
  String quizScore(int score, int total) {
    return 'Você acertou $score de $total';
  }

  @override
  String get quizNewBest => 'Novo recorde pessoal!';

  @override
  String quizBestScore(int score, int total) {
    return 'O seu melhor: $score de $total';
  }

  @override
  String get quizTryAgain => 'Tentar de novo';

  @override
  String get quizBackToDestination => 'Voltar ao destino';

  @override
  String get quizDisclosure =>
      'As perguntas estão em inglês e usam fatos gerais bem documentados. São uma ajuda ao estudo, não uma afirmação histórica revista.';

  @override
  String get onboardingSkip => 'Pular';

  @override
  String get onboardingNext => 'Próximo';

  @override
  String get onboardingGetStarted => 'Começar';

  @override
  String get onboardingDiscoverTitle => 'Descubra lugares históricos';

  @override
  String get onboardingDiscoverBody =>
      'Navegue por destinos selecionados, pesquise pelo nome e filtre por categoria ou país. Não precisa de conta.';

  @override
  String get onboardingTakeMeBackTitle => 'Leve-me de volta';

  @override
  String get onboardingTakeMeBackBody =>
      'Entre numa cena interativa de 360°, ouça a narração e acompanhe as legendas e a transcrição.';

  @override
  String get onboardingRememberTitle => 'Aprenda, salve e lembre';

  @override
  String get onboardingRememberBody =>
      'Salve lugares, teste-se com um quiz e escreva notas pessoais das visitas. Tudo funciona offline.';

  @override
  String onboardingPageIndicator(int current, int total) {
    return 'Página $current de $total';
  }

  @override
  String get settingsShowIntro => 'Ver a introdução de novo';

  @override
  String get yourJourneyTitle => 'A sua jornada';

  @override
  String get visitNotesTitle => 'Minhas notas de visita';

  @override
  String visitNotesOpen(int count) {
    return 'Minhas notas de visita ($count)';
  }

  @override
  String get visitNotesEmptyForPlace =>
      'Você ainda não escreveu nada sobre este lugar.';

  @override
  String get visitNotesAdd => 'Adicionar nota';

  @override
  String get visitNotesEdit => 'Editar nota';

  @override
  String get visitNotesHint => 'O que você viu, sentiu ou aprendeu aqui?';

  @override
  String get visitNotesSave => 'Salvar';

  @override
  String get visitNotesDelete => 'Apagar nota';

  @override
  String get visitNotesSaved => 'Nota salva';

  @override
  String get visitNotesDeleted => 'Nota apagada';

  @override
  String get visitNotesSaveFailed =>
      'Não foi possível salvar a nota. Tente de novo.';

  @override
  String get visitNotesListEmpty =>
      'Ainda não há notas de visita. Abra um destino e adicione a sua primeira nota.';

  @override
  String get visitNotesPrivacy =>
      'As notas ficam só neste dispositivo e nunca são enviadas.';

  @override
  String get recentlyViewedTitle => 'Vistos recentemente';

  @override
  String get recentlyViewedClear => 'Limpar histórico';

  @override
  String get recentlyViewedEmpty =>
      'Os destinos que você abrir aparecerão aqui.';

  @override
  String get settingsLanguageSection => 'Idioma';

  @override
  String get settingsLanguageTile => 'Idioma do app';

  @override
  String get settingsCaptionsNarrationSection => 'Legendas e narração';

  @override
  String get settingsCaptions => 'Mostrar legendas';

  @override
  String get settingsCaptionsDescription =>
      'Mostra a legenda atual abaixo dos controles da narração.';

  @override
  String get settingsNarrationAutoplay => 'Iniciar a narração automaticamente';

  @override
  String get settingsNarrationAutoplayDescription =>
      'Reproduz a narração assim que uma experiência termina de carregar.';

  @override
  String get settingsTranscriptDefault =>
      'Abrir a transcrição completa por padrão';

  @override
  String get settingsTranscriptDefaultDescription =>
      'Mostra todo o texto da narração sem toque extra.';

  @override
  String get settingsMotionSection => 'Movimento';

  @override
  String get settingsReducedMotion => 'Reduzir movimento';

  @override
  String get settingsReducedMotionDescription =>
      'Desativa transições e animações decorativas. A configuração do dispositivo também é respeitada.';

  @override
  String get settingsAppearanceSection => 'Aparência';

  @override
  String get settingsAppearanceSystem => 'Sistema';

  @override
  String get settingsAppearanceLight => 'Claro';

  @override
  String get settingsAppearanceDark => 'Escuro';

  @override
  String get settingsAccountSection => 'Conta';

  @override
  String settingsSignedInAs(String username) {
    return 'Conectado como $username';
  }

  @override
  String get settingsLogout => 'Sair';

  @override
  String get settingsSavedLocally =>
      'As preferências são salvas neste dispositivo.';

  @override
  String get loginTitle => 'Bem-vindo de volta';

  @override
  String get loginSubtitle =>
      'Entre para continuar a sua viagem pela história.';

  @override
  String get loginUsernameLabel => 'Usuário';

  @override
  String get loginPasswordLabel => 'Senha';

  @override
  String get loginUsernameRequired => 'Digite o seu usuário.';

  @override
  String get loginPasswordRequired => 'Digite a sua senha.';

  @override
  String get loginShowPassword => 'Mostrar senha';

  @override
  String get loginHidePassword => 'Ocultar senha';

  @override
  String get loginSubmit => 'Entrar';

  @override
  String get loginSigningIn => 'Entrando…';

  @override
  String get loginInvalidCredentials =>
      'O usuário ou a senha estão incorretos.';

  @override
  String get loginRateLimited =>
      'Tentativas demais. Espere alguns minutos e tente de novo.';

  @override
  String get loginServiceUnavailable =>
      'Não foi possível acessar o serviço de login. Verifique a conexão e tente de novo.';

  @override
  String get loginNotConfigured =>
      'O login não está configurado nesta versão. Peça as configurações de início ao responsável pelo projeto.';

  @override
  String get loginDemoModeNotice =>
      'Modo de demonstração: as credenciais são verificadas neste dispositivo. Não é um controle de acesso seguro.';

  @override
  String get loginDevelopmentServerNotice =>
      'Servidor de desenvolvimento via HTTP: o servidor verifica as credenciais, mas a conexão não é criptografada.';

  @override
  String get loginSecureServerNotice =>
      'As credenciais são verificadas pelo servidor de login do PastVoy via HTTPS.';

  @override
  String get loginPrivateAccessNotice =>
      'Demonstração privada. O acesso é limitado ao responsável pelo projeto.';

  @override
  String get lockTitle => 'PastVoy bloqueado';

  @override
  String get lockUnlock => 'Desbloquear';

  @override
  String get lockPasswordPrompt => 'Digite a sua senha para desbloquear.';

  @override
  String lockCountdown(int seconds) {
    return 'Bloqueio em $seconds s. Toque na tela para continuar.';
  }

  @override
  String get settingsSecuritySection => 'Segurança';

  @override
  String get settingsAutoLock => 'Bloqueio automático';

  @override
  String settingsAutoLockDescription(String duration) {
    return 'Bloquear o PastVoy após este tempo sem uso. Atual: $duration.';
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
  String get video360Title => 'Entre em 360°';

  @override
  String video360Body(String channel) {
    return 'Um vídeo real em 360° de $channel. Arraste a imagem ou gire o telefone para olhar ao redor.';
  }

  @override
  String get watch360Video => 'Ver vídeo 360°';

  @override
  String video360Unavailable(String url) {
    return 'Não foi possível abrir o vídeo. Você pode encontrá-lo em $url';
  }

  @override
  String get autoLockOff => 'Desligado';

  @override
  String get timeTravelTitle => 'Viaje no tempo';

  @override
  String get timeTravelBody =>
      'Um filme curto narrado e depois uma vista 360° em que você troca de época.';

  @override
  String get playTimeTravelFilm => 'Ver o filme';

  @override
  String get skipToPanorama => 'Ir para 360°';

  @override
  String get replayFilm => 'Rever';

  @override
  String get closeFilm => 'Fechar';

  @override
  String get aiReconstruction => 'Reconstrução com IA';

  @override
  String get panoramaNotGenerated =>
      'A imagem 360° desta época ainda não foi gerada.';

  @override
  String get dragToLookAround => 'Arraste para olhar ao redor';

  @override
  String get timeTravelBadge => 'VIAGEM NO TEMPO 360°';

  @override
  String get narrationVoice => 'Idioma da narração';

  @override
  String get narrationSoundOff => 'Desligar a narração';

  @override
  String get narrationSoundOn => 'Ligar a narração';

  @override
  String narrationVoiceMissing(String language) {
    return 'Este telefone ainda não tem voz em $language.';
  }

  @override
  String get installVoice => 'Instalar';

  @override
  String get view360 => 'Vista 360°';

  @override
  String get settingsNarrationSpeed => 'Velocidade da narração';

  @override
  String get settingsNarrationSpeedDescription =>
      'A rapidez com que o narrador do filme fala.';

  @override
  String get narrationSpeedSlow => 'Lenta';

  @override
  String get narrationSpeedNormal => 'Normal';

  @override
  String get narrationSpeedFast => 'Rápida';

  @override
  String get getDirections => 'Como chegar';

  @override
  String get directionsUnavailable =>
      'Não foi possível abrir os mapas neste telefone.';

  @override
  String get shareDestination => 'Compartilhar';

  @override
  String shareDestinationText(String name, String location, String link) {
    return 'Descubra $name em $location com o PastVoy. $link';
  }

  @override
  String get shareCopied => 'Copiado para compartilhar';

  @override
  String get visitedToggle => 'Já estive aqui';

  @override
  String get visitedMarked => 'Visitado';

  @override
  String visitedProgress(int count, int total) {
    return 'Você visitou $count de $total lugares';
  }

  @override
  String get visitedSaveFailed => 'Não foi possível salvar. Tente de novo.';

  @override
  String get quizReviewTitle => 'Reveja as suas respostas';

  @override
  String quizYourAnswer(String answer) {
    return 'A sua resposta: $answer';
  }

  @override
  String quizCorrectAnswer(String answer) {
    return 'Resposta certa: $answer';
  }

  @override
  String get visitNotesSearchHint => 'Pesquise nas suas notas';

  @override
  String get visitNotesNoMatches => 'Nenhuma nota corresponde à sua pesquisa.';

  @override
  String get placeGuideIntro =>
      'Pergunte sobre este lugar. As respostas vêm da história guardada no app. Não é IA ao vivo.';

  @override
  String get placeGuideQuestion => 'A sua pergunta';

  @override
  String get placeGuidePeriods => 'Ou escolha um período';

  @override
  String get placeGuideNoMatch =>
      'O app não tem informações guardadas sobre isso. Tente outras palavras ou escolha um período.';

  @override
  String get sitesMapTitle => 'Mapa de todos os lugares';

  @override
  String get sitesMapHint =>
      'Toque num marcador para escolher um lugar. Toque num número para ampliar.';

  @override
  String get sitesMapCredit => 'Dados do mapa: Natural Earth';

  @override
  String quizPractiseMistakes(int count) {
    return 'Pratique os seus erros ($count)';
  }

  @override
  String get quizPracticeRound => 'Treino: não muda o seu melhor resultado';

  @override
  String get toolboxTitle => 'Ferramentas de viagem';

  @override
  String get toolboxLearn => 'Aprender';

  @override
  String get toolboxPlan => 'Planejar';

  @override
  String get toolboxMine => 'Meu progresso';

  @override
  String get dailyFactTitle => 'Fato histórico do dia';

  @override
  String get historySearchTitle => 'Pesquisar em toda a história';

  @override
  String get historySearchHint => 'Uma palavra, um nome ou um ano';

  @override
  String get historySearchEmpty => 'Nenhum fato corresponde à sua pesquisa.';

  @override
  String get sortLabel => 'Ordenar lugares';

  @override
  String get sortSuggested => 'Sugeridos';

  @override
  String get sortName => 'Nome';

  @override
  String get sortCountry => 'País';

  @override
  String get sortOldest => 'Mais antigos primeiro';

  @override
  String get nearbyTitle => 'Lugares mais próximos';

  @override
  String distanceKm(String km) {
    return '$km km';
  }

  @override
  String get compareTitle => 'Comparar dois lugares';

  @override
  String get compareFirst => 'Primeiro lugar';

  @override
  String get compareSecond => 'Segundo lugar';

  @override
  String get comparePeriod => 'Período';

  @override
  String get compareDistance => 'Distância entre eles';

  @override
  String get sitesTimelineTitle => 'Linha do tempo de todos os lugares';

  @override
  String get flashcardsTitle => 'Cartões de estudo';

  @override
  String get flashcardsShow => 'Mostrar resposta';

  @override
  String get flashcardsKnow => 'Eu sabia';

  @override
  String get flashcardsAgain => 'Mostrar de novo depois';

  @override
  String flashcardsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltam $count cartões',
      one: 'Falta 1 cartão',
    );
    return '$_temp0';
  }

  @override
  String get flashcardsDone => 'Você sabe todos os cartões!';

  @override
  String get mixedQuizTitle => 'Quiz misto: 10 perguntas';

  @override
  String get quizHistoryTitle => 'Histórico de quizzes';

  @override
  String get quizHistoryEmpty => 'Termine um quiz para vê-lo aqui.';

  @override
  String get quizHistoryClear => 'Limpar histórico';

  @override
  String get visitDateAdd => 'Adicione a data da visita';

  @override
  String visitDateOn(String date) {
    return 'Visitado em $date';
  }

  @override
  String get ratingTitle => 'Minha avaliação';

  @override
  String ratingStars(int count) {
    return '$count de 5 estrelas';
  }

  @override
  String get badgesTitle => 'Medalhas';

  @override
  String badgesProgress(int earned, int total) {
    return '$earned de $total conquistadas';
  }

  @override
  String get badgeFirstVisit => 'Visite o seu primeiro lugar';

  @override
  String get badgeFiveVisits => 'Visite 5 lugares';

  @override
  String get badgeAllVisits => 'Visite todos os lugares';

  @override
  String get badgeFirstNote => 'Escreva a sua primeira nota';

  @override
  String get badgeFirstQuiz => 'Termine o seu primeiro quiz';

  @override
  String get badgePerfectQuiz => 'Acerte um quiz inteiro';

  @override
  String get badgeAllQuizzes =>
      'Consiga a pontuação máxima em todos os quizzes';

  @override
  String get badgeThreeRatings => 'Avalie 3 lugares';

  @override
  String get tripTitle => 'Planejador de viagem';

  @override
  String get tripEmpty => 'Adicione lugares para planejar uma viagem.';

  @override
  String get tripAdd => 'Adicionar um lugar';

  @override
  String tripTotal(String km) {
    return 'Cerca de $km km em linha reta';
  }

  @override
  String get tripShorten => 'Colocar em ordem mais curta';

  @override
  String get tripOpenMap => 'Abrir rota no Google Maps';

  @override
  String get moveUp => 'Mover para cima';

  @override
  String get moveDown => 'Mover para baixo';

  @override
  String get removeItem => 'Remover';

  @override
  String get packingTitle => 'Lista de bagagem';

  @override
  String get packingAdd => 'Adicionar um item';

  @override
  String packingProgress(int done, int total) {
    return '$done de $total na mala';
  }

  @override
  String get packingReset => 'Desmarcar tudo';

  @override
  String get packPassport => 'Passaporte ou documento';

  @override
  String get packWater => 'Garrafa de água';

  @override
  String get packHat => 'Chapéu';

  @override
  String get packShoes => 'Sapatos confortáveis';

  @override
  String get packSunscreen => 'Protetor solar';

  @override
  String get packCharger => 'Carregador do celular';

  @override
  String get packMedicine => 'Remédios pessoais';

  @override
  String get packTickets => 'Ingressos e reservas';

  @override
  String get notesExport => 'Compartilhar minhas notas';

  @override
  String get backupTitle => 'Backup dos meus dados';

  @override
  String get backupBody =>
      'As suas notas, visitas, pontuações e viagem ficam só neste telefone. Copie o texto do backup e guarde-o num lugar seguro, ou cole-o num telefone novo.';

  @override
  String get backupCopy => 'Copiar backup';

  @override
  String get backupCopied =>
      'Backup copiado. Inclui as suas notas, por isso compartilhe com cuidado.';

  @override
  String get backupPaste => 'Cole um backup aqui';

  @override
  String get backupRestore => 'Restaurar';

  @override
  String get backupConfirm =>
      'Isto substitui as notas, visitas, pontuações e a viagem que estão agora neste telefone. Não é possível desfazer.';

  @override
  String get backupInvalid =>
      'Este não é um backup válido do PastVoy. Nada foi alterado.';

  @override
  String get backupRestored => 'Os seus dados foram restaurados.';
}
