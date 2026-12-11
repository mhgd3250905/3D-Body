// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get premiumPreviewBadge => 'FLARE PRO';

  @override
  String get premiumPreviewSubscribe => 'Desbloquear Flare Pro';

  @override
  String get premiumPreviewFooter =>
      'Treinos, histórico e planos personalizados, tudo desbloqueado.';

  @override
  String get premiumPreviewBenefitStreak => 'Dias seguidos';

  @override
  String get premiumPreviewBenefitMilestones => 'Conquistas';

  @override
  String get premiumPreviewBenefitDuration => 'Duração do treino';

  @override
  String get premiumPreviewBenefitActions => 'Escolha de exercícios';

  @override
  String get premiumPreviewBenefitSets => 'Séries flexíveis';

  @override
  String get premiumPreviewBenefitSaves => 'Planos ilimitados';

  @override
  String get premiumPreviewBenefitVoice => 'Timer por voz';

  @override
  String get premiumPreviewBenefitDemos => 'Demos de exercícios';

  @override
  String get premiumPreviewBenefitLogging => 'Registro automático';

  @override
  String get premiumPreviewRecordsTitle => 'Registre cada treino';

  @override
  String get premiumPreviewRecordsHighlight => 'cada';

  @override
  String get premiumPreviewRecordsDescription =>
      'Duração, dias seguidos e conquistas são salvos automaticamente para você acompanhar o progresso.';

  @override
  String get premiumPreviewPlanEditorTitle => 'Monte seu próprio plano';

  @override
  String get premiumPreviewPlanEditorHighlight => 'próprio';

  @override
  String get premiumPreviewPlanEditorDescription =>
      'Escolha exercícios, ajuste as séries e salve seu plano personalizado.';

  @override
  String get premiumPreviewTrainingTitle =>
      'Siga a orientação, cada série conta';

  @override
  String get premiumPreviewTrainingHighlight => 'cada série';

  @override
  String get premiumPreviewTrainingDescription =>
      'Acompanhe o tempo com a guia de voz e veja as demonstrações. O treino é registrado automaticamente ao terminar.';

  @override
  String premiumConditionalTrial(int days) {
    return 'Teste grátis por $days dias se elegível';
  }

  @override
  String premiumSubscribeAt(String price) {
    return 'Assinar por $price';
  }

  @override
  String premiumTrialOffer(int days) {
    return 'Teste grátis por $days dias';
  }

  @override
  String premiumPlanSummary(int count) {
    return '$count planos para cada fase do Flare';
  }

  @override
  String get premiumAngleCount => 'Ângulos principais';

  @override
  String get premiumMuscleCount => 'Grupos musculares';

  @override
  String get premiumLevelCount => 'Níveis';

  @override
  String get premiumVoiceTitle => 'Orientação por voz e demonstrações 3D';

  @override
  String get premiumVoiceDescription =>
      'Avisos de repetições, troca de lado e descanso';

  @override
  String get premiumCustomDescription =>
      'Monte um plano com seus exercícios de sempre';

  @override
  String get premiumPerYear => '/ano';

  @override
  String get premiumPerMonth => '/mês';

  @override
  String premiumStoreOffline(String store) {
    return 'Não foi possível conectar à $store. Valem os preços da loja.';
  }

  @override
  String premiumStoreRetryFailed(String store) {
    return 'Ainda não foi possível conectar à $store. Tente de novo mais tarde.';
  }

  @override
  String premiumTrialRenewal(String price, String store) {
    return 'Após o teste, a assinatura é renovada por $price. Cancele quando quiser na $store.';
  }

  @override
  String premiumPaidRenewal(String price, String store) {
    return 'A assinatura é renovada por $price. Cancele quando quiser na $store.';
  }

  @override
  String premiumStoreRenewal(String store) {
    return 'A assinatura é renovada automaticamente. Cancele na $store.';
  }

  @override
  String get premiumTitle => 'Desbloqueie o Flare Premium';

  @override
  String get premiumSubtitle => 'Monte um treino do seu jeito';

  @override
  String get premiumAiCoach => 'Comece qualquer plano de treino quando quiser';

  @override
  String get premiumAiPlans =>
      'Planos por ângulo e grupo muscular em três níveis';

  @override
  String get premiumCustomWorkouts => 'Treinos personalizados ilimitados';

  @override
  String get premiumMonthly => 'Mensal';

  @override
  String get premiumYearly => 'Anual';

  @override
  String premiumMonthlyEstimate(String price) {
    return 'Cerca de $price/mês';
  }

  @override
  String premiumSavings(int percent) {
    return 'Economize $percent%';
  }

  @override
  String premiumTrial(int days) {
    return 'Teste grátis por $days dias';
  }

  @override
  String get premiumSubscribe => 'Assinar';

  @override
  String get premiumDisclosure =>
      'A assinatura é renovada automaticamente. Cancele quando quiser no Google Play. Se cancelar antes do fim do teste, você não será cobrado.';

  @override
  String get premiumRestore => 'Restaurar compras';

  @override
  String get premiumTerms => 'Termos de serviço';

  @override
  String get premiumPrivacy => 'Política de privacidade';

  @override
  String get premiumStatus => 'Flare Premium';

  @override
  String get premiumActive => 'Assinatura ativa';

  @override
  String get premiumInactive => 'Nenhuma assinatura ativa';

  @override
  String get premiumManage => 'Gerenciar assinatura';

  @override
  String get premiumUnavailable => 'A loja está indisponível. Tente novamente.';

  @override
  String get premiumInviteEntry => 'Insira um código de convite';

  @override
  String get premiumInviteRedeem => 'Resgatar';

  @override
  String premiumInviteActive(String date) {
    return 'Teste por convite · Expira em $date';
  }

  @override
  String get premiumInviteFree =>
      'O acesso gratuito termina automaticamente e não é renovado.';

  @override
  String get premiumInviteInvalid =>
      'Não foi possível usar este código de convite.';

  @override
  String get premiumInviteAlreadyUsed =>
      'Você já resgatou este código de convite.';

  @override
  String get premiumInvitePending =>
      'Seu convite está sendo processado. Em instantes, tente novamente com o mesmo código.';

  @override
  String get premiumInviteRateLimited =>
      'Muitas tentativas. Tente novamente mais tarde.';

  @override
  String get premiumInviteUnavailable =>
      'O resgate de códigos de convite está indisponível no momento. Tente novamente mais tarde.';

  @override
  String get premiumRestoreEmpty => 'Nenhuma assinatura ativa foi encontrada.';

  @override
  String premiumQuota(int limit) {
    return 'Você usou todas as $limit solicitações de IA de hoje. Volte amanhã.';
  }

  @override
  String get premiumRateLimit =>
      'Muitas solicitações. Tente novamente em instantes.';

  @override
  String get premiumAiDisclaimer =>
      'As sugestões da IA servem apenas como referência e não são aconselhamento médico.';

  @override
  String get actorBodyLabel => 'Personagem do Thomas';

  @override
  String get actorBodyOriginal => 'Treinador';

  @override
  String get actorBodyTraining => 'Manequim';

  @override
  String get actorBodyShadow => 'Sombra';

  @override
  String get actorBodyChrome => 'Asa prateada';

  @override
  String get actorBodyStreet => 'Street';

  @override
  String get actorBodyRobot => 'Mecha';

  @override
  String get actorBodyCyber => 'Prata cyber';

  @override
  String get appName => 'Flare Thomas';

  @override
  String get flareStraightLegs => 'Flare (pernas estendidas)';

  @override
  String get tagline => 'Entenda o movimento. Treine cada etapa.';

  @override
  String get watch => 'Movimento';

  @override
  String get library => 'Treino';

  @override
  String get path => 'Percurso';

  @override
  String get progress => 'Registros';

  @override
  String get settings => 'Configurações';

  @override
  String get motionBrand => 'Flare · Assistente do Thomas';

  @override
  String get more => 'Mais';

  @override
  String get timeline => 'Linha do tempo';

  @override
  String get phaseLabel => 'Fase do movimento';

  @override
  String get viewLabel => 'Vista';

  @override
  String get switchToMuscles => 'Ver o modelo muscular em pé';

  @override
  String get switchToMotion => 'Ver Thomas em movimento';

  @override
  String get fullLoop => 'Ciclo completo · 8 fases';

  @override
  String get practiceLoop => 'Repetir esta fase';

  @override
  String get restoreLoop => 'Restaurar ciclo completo';

  @override
  String get play => 'Reproduzir';

  @override
  String get pause => 'Pausar';

  @override
  String get resume => 'Continuar';

  @override
  String get resetView => 'Redefinir vista';

  @override
  String get front => 'Frente';

  @override
  String get back => 'Costas';

  @override
  String get goBack => 'Voltar';

  @override
  String get side => 'Lado';

  @override
  String get homeGoToTraining => 'Ir para o treino';

  @override
  String get loadingScene => 'Preparando o movimento 3D…';

  @override
  String get sceneFailed =>
      'A visualização 3D está temporariamente indisponível. Reabra a página do movimento.';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get muscles => 'Músculos desta fase';

  @override
  String get primary => 'Função principal';

  @override
  String get secondary => 'Função de apoio';

  @override
  String get teachingNote =>
      'As áreas coloridas indicam locais didáticos. Não representam atividade EMG, força muscular ou limites exatos dos músculos.';

  @override
  String get deepNote =>
      'O hachurado indica a localização dos músculos profundos.';

  @override
  String get deepMotionNote =>
      'O destaque indica a localização de um músculo profundo.';

  @override
  String get bothSides => 'Ambos os lados';

  @override
  String get leftSide => 'Lado esquerdo';

  @override
  String get rightSide => 'Lado direito';

  @override
  String get whyHere => 'Função nesta fase';

  @override
  String get relatedDrills => 'Exercícios direcionados';

  @override
  String get sourceNote => 'Notas sobre o modelo e os locais didáticos';

  @override
  String get returnToMotion => 'Voltar ao mesmo instante';

  @override
  String get addToday => 'Adicionar ao treino de hoje';

  @override
  String get addedToday => 'Adicionado ao treino de hoje';

  @override
  String get tierA => 'A Peso corporal';

  @override
  String get tierB => 'B Equipamento para casa';

  @override
  String get tierC => 'C Academia';

  @override
  String get all => 'Todos';

  @override
  String get supportSection => 'Apoio de ombros e braços';

  @override
  String get coreSection => 'Coordenação do core';

  @override
  String get legsSection => 'Balanço de quadril e pernas';

  @override
  String get searchDrills => 'Buscar exercícios ou músculos';

  @override
  String get libraryCount => '51 exercícios · 17 grupos musculares';

  @override
  String get noResults => 'Nenhum exercício encontrado. Tente outra busca.';

  @override
  String get illustration => 'Demonstração do exercício';

  @override
  String get dose => 'Séries e tempo';

  @override
  String get equipment => 'Equipamento';

  @override
  String get cues => 'Dicas de execução';

  @override
  String get mistake => 'Erros comuns';

  @override
  String get drillWhy => 'Por que fazer este exercício';

  @override
  String get safety => 'Segurança';

  @override
  String get startTimer => 'Começar treino';

  @override
  String get today => 'Treino de hoje';

  @override
  String get todayEmpty =>
      'Adicione exercícios pelos detalhes dos músculos ou pela biblioteca para montar o treino de hoje';

  @override
  String get remove => 'Remover do treino de hoje';

  @override
  String get clearMuscleFilter => 'Limpar filtro de músculos';

  @override
  String get countdown => 'Prepare-se';

  @override
  String get work => 'Treinando';

  @override
  String get rest => 'Descanso entre séries';

  @override
  String get switchSide => 'Trocar de lado';

  @override
  String get finished => 'Treino concluído';

  @override
  String get abandoned => 'Sessão encerrada';

  @override
  String get paused => 'Pausado';

  @override
  String get start => 'Começar';

  @override
  String get completeSet => 'Concluir série';

  @override
  String get skipRest => 'Encerrar descanso';

  @override
  String get addRest => '+15 s de descanso';

  @override
  String get saved => 'Salvo neste dispositivo';

  @override
  String get saving => 'Salvando…';

  @override
  String get saveFailed =>
      'Não foi possível concluir o salvamento. A sessão continua disponível; tente novamente.';

  @override
  String get storageReadFailed =>
      'Os registros locais estão temporariamente indisponíveis. Os dados originais foram mantidos.';

  @override
  String get done => 'Concluído';

  @override
  String get manualMode =>
      'Siga as instruções do exercício e confirme cada série manualmente';

  @override
  String get backgroundPause =>
      'O treino pausa quando o app fica em segundo plano. Toque em Continuar ao voltar.';

  @override
  String setsLabel(int current, int total) {
    return 'Série $current de $total';
  }

  @override
  String countLabel(int count) {
    return '$count repetições';
  }

  @override
  String secondsLabel(int seconds) {
    return '$seconds s';
  }

  @override
  String stageLabel(int stage) {
    return 'Etapa $stage';
  }

  @override
  String get courseDraft =>
      'Rascunho do percurso de aprendizagem · 18 aulas. Um treinador ainda precisa revisar as aulas e os critérios de autoavaliação; concluir não significa automaticamente que você domina o movimento.';

  @override
  String get locked =>
      'Desbloqueia após concluir as aulas e a autoavaliação da etapa anterior';

  @override
  String get current => 'Etapa atual';

  @override
  String get passed => 'Concluída';

  @override
  String get lessons => 'Aulas';

  @override
  String get gate => 'Autoavaliação da etapa';

  @override
  String get selfReport => 'Autodeclarado; não é uma avaliação de IA';

  @override
  String get confirmGate => 'Concluí sem dor';

  @override
  String get markLesson => 'Marcar aula como praticada';

  @override
  String get lessonCompleted => 'Prática registrada';

  @override
  String get watchPhases => 'Ver movimento relacionado';

  @override
  String get suggestedDrills => 'Exercícios desta aula';

  @override
  String get assessment => 'Autoavaliação inicial';

  @override
  String get assessmentNote =>
      'Escolha com base no seu desempenho real mais recente. Isso serve apenas para escolher um ponto de partida. Se o punho incomodar, comece na etapa 1. Não é uma avaliação de capacidade ou médica.';

  @override
  String get wristTest => 'Extensão do punho';

  @override
  String get compressionTest => 'Elevação da perna estendida';

  @override
  String get supportTest => 'L-sit';

  @override
  String get dipsTest => 'Mergulhos controlados';

  @override
  String get hipTest => 'Abertura de quadril em straddle';

  @override
  String get dipsGrade1 => '0–3 repetições · Iniciante';

  @override
  String get dipsGrade2 => '4–7 repetições · Básico';

  @override
  String get dipsGrade3 => '8–12 repetições · Bom';

  @override
  String get dipsGrade4 => '13 ou mais · Excelente';

  @override
  String get grade1 => 'Não concluído / desconforto';

  @override
  String get grade2 => 'Consegue fazer exercícios básicos';

  @override
  String get grade3 => 'Execução estável; precisa praticar mais';

  @override
  String get grade4 => 'Execução confortável; pronto para avançar';

  @override
  String get gradeShort1 => 'Ainda não';

  @override
  String get gradeShort2 => 'Consegue';

  @override
  String get gradeShort3 => 'Estável';

  @override
  String get gradeShort4 => 'Fácil';

  @override
  String get dipsShort1 => '0–3';

  @override
  String get dipsShort2 => '4–7';

  @override
  String get dipsShort3 => '8–12';

  @override
  String get dipsShort4 => '13+';

  @override
  String get saveAssessment => 'Salvar ponto de partida da autoavaliação';

  @override
  String get skipAssessment => 'Começar pelo básico';

  @override
  String get assessmentSaved => 'Autoavaliação salva neste dispositivo';

  @override
  String get welcomeTitle => 'Divida uma volta completa em etapas claras';

  @override
  String get welcomeBody =>
      'Gire um modelo 3D real, pause para selecionar músculos e abra um exercício relacionado. Movimento, ilustrações e registros ficam neste dispositivo e funcionam offline.';

  @override
  String get welcomeStep1 => 'Observe · Câmera lenta e oito fases';

  @override
  String get welcomeStep2 => 'Entenda · Função muscular em cada postura';

  @override
  String get welcomeStep3 => 'Treine · Séries, cronômetros e registros locais';

  @override
  String get safetyBody =>
      'Aqueça os punhos e os ombros primeiro. Treine dentro da sua capacidade e pare se sentir dor ou tontura. Na primeira volta completa, escolha um local adequado e peça a companhia de alguém experiente. Este conteúdo ensina movimentos; não oferece diagnóstico.';

  @override
  String get ackSafety => 'Entendi as orientações de segurança';

  @override
  String get enterApp => 'Abrir movimento 3D';

  @override
  String get history => 'Registros';

  @override
  String get historyEmpty => 'Conclua uma sessão cronometrada para vê-la aqui';

  @override
  String get sessionCount => 'Sessões';

  @override
  String get activeMinutes => 'Minutos de treino';

  @override
  String get lessonCount => 'Aulas praticadas';

  @override
  String get incomplete => 'Incompleta';

  @override
  String get painFlag => 'Desconforto registrado';

  @override
  String get aboutTitle => 'Sobre o Flare';

  @override
  String get aboutBody =>
      'Versão local de desenvolvimento 1.0.0. Assista a um Thomas flare, conheça a função dos músculos em cada fase, escolha exercícios adequados e registre sua prática. Movimento, mídia e registros funcionam offline.';

  @override
  String get privacyTitle => 'Dados locais e privacidade';

  @override
  String get privacyBody =>
      'Configurações, seus planos, autoavaliações e registros ficam somente neste dispositivo. Modelos e mídia vêm com o app; nada é enviado a um servidor. Os dados da prévia no navegador pertencem àquele navegador. Exporte um backup antes de trocar de dispositivo ou reinstalar.';

  @override
  String get creditsTitle => 'Fontes de modelos e mídia';

  @override
  String get creditsBody =>
      'Snow Rig © Blender Foundation · CC BY 4.0; roupas, materiais e animação modificados. Human Base Meshes · Blender Studio e colaboradores da comunidade · CC0. Three.js · MIT. As áreas coloridas do manequim são painéis didáticos e não substituem malhas anatômicas ausentes do BodyParts3D. As imagens de exercícios e da marca foram fornecidas pelo usuário; as licenças ainda precisam ser verificadas antes da publicação.';

  @override
  String get speedLabel => 'Velocidade padrão';

  @override
  String get qualityLabel => 'Qualidade de imagem';

  @override
  String get balanced => 'Equilibrada';

  @override
  String get battery => 'Economia de bateria';

  @override
  String get high => 'Alta';

  @override
  String get exportBackup => 'Copiar backup local';

  @override
  String get backupCopied =>
      'Backup copiado. Salve-o em um arquivo de sua escolha.';

  @override
  String get contentDraftNote =>
      'Os exercícios são sugestões didáticas. As ilustrações não substituem as instruções de cada exercício.';

  @override
  String get close => 'Fechar';

  @override
  String pausedAt(String time) {
    return 'Pausado em $time s';
  }

  @override
  String phaseHeading(String source, String name) {
    return '$source · $name';
  }

  @override
  String get primaryShort => 'Principal';

  @override
  String get secondaryShort => 'Apoio';

  @override
  String get together => 'Atuam em conjunto';

  @override
  String get assistMuscles => 'Músculos de apoio';

  @override
  String get sceneNone => 'Sem equipamento';

  @override
  String get sceneHome => 'Em casa';

  @override
  String get sceneGym => 'Academia';

  @override
  String get sceneNoneHint => 'Peso corporal, em qualquer lugar';

  @override
  String get sceneHomeHint =>
      'Elásticos, halteres e outros equipamentos para casa';

  @override
  String get sceneGymHint => 'Máquinas e pesos livres';

  @override
  String get chooseScene => 'Escolha um ambiente de treino';

  @override
  String trainGroup(String name) {
    return 'Treine $name';
  }

  @override
  String moreCount(int count) {
    return '+$count';
  }

  @override
  String get deepMotionHint =>
      'Músculo profundo · a cor indica sua localização';

  @override
  String get deepMusclesHint =>
      'Músculo profundo · o hachurado indica sua localização';

  @override
  String get noDrillForTier =>
      'Não há exercícios para este músculo neste nível de equipamento';

  @override
  String get brandEyebrow => 'FLARE';

  @override
  String get welcomeHeadline => 'Thomas flare';

  @override
  String get welcomeLine =>
      'Acompanhe o movimento e veja quais músculos trabalham a cada instante.';

  @override
  String get startApp => 'Começar';

  @override
  String get welcomeFootPrefix => 'Ao continuar, você confirma que leu';

  @override
  String get safetySheetEyebrow => 'Antes de treinar';

  @override
  String get safetySheetTitle => 'Três pontos importantes';

  @override
  String get safetyRule1 => 'Aqueça os punhos primeiro';

  @override
  String get safetyRule1Note =>
      'Movimente os punhos e as escápulas antes de treinar.';

  @override
  String get safetyRule2 => 'Pare em caso de dor aguda, dormência ou tontura';

  @override
  String get safetyRule2Note => 'Esforço muscular tudo bem; dor, não';

  @override
  String get safetyRule3 => 'Este conteúdo ensina movimentos';

  @override
  String get safetyRule3Note =>
      'Não substitui treinador, médico ou tratamento de reabilitação. Peça companhia na sua primeira volta completa.';

  @override
  String get gotIt => 'Entendi';

  @override
  String get startWithAssessment => 'Começar com uma autoavaliação';

  @override
  String get libraryHint => 'Encontrar exercícios por grupo muscular';

  @override
  String moreProgressHint(int count) {
    return '$count dias nesta semana';
  }

  @override
  String get playbackSpeed => 'Velocidade de reprodução';

  @override
  String phaseMoment(String source) {
    return '$source · músculos principais neste instante';
  }

  @override
  String othersInvolved(String names) {
    return 'Também participam · $names';
  }

  @override
  String groupCount(int count) {
    return 'e mais $count grupos';
  }

  @override
  String get allSections => 'Todas as áreas';

  @override
  String get search => 'Buscar';

  @override
  String get closeSearch => 'Fechar busca';

  @override
  String get clearSearch => 'Limpar busca';

  @override
  String get spec => 'Dose';

  @override
  String get moreCuesAndSafety => 'Mais dicas, erros comuns e segurança';

  @override
  String get addTodayShort => 'Adicionar hoje';

  @override
  String get secondsUnit => 's';

  @override
  String get painStopShort => 'Pare se sentir desconforto';

  @override
  String get pathTitle => 'Percurso de aprendizagem';

  @override
  String continueLesson(String title) {
    return 'Continuar · $title';
  }

  @override
  String get allDone => 'Tudo concluído';

  @override
  String get confirmStageGates => 'A confirmar · requisitos da etapa';

  @override
  String get stageGates => 'Autoavaliação da etapa · autodeclarada';

  @override
  String get weekDays => 'Dias de treino nesta semana';

  @override
  String get streak => 'Dias seguidos';

  @override
  String get recent => 'Recentes';

  @override
  String get weekdayLabels => 'seg,ter,qua,qui,sex,sáb,dom';

  @override
  String get todayLabel => 'Hoje';

  @override
  String get completed => 'Concluído';

  @override
  String get playbackGroup => 'Reprodução';

  @override
  String get otherGroup => 'Outros';

  @override
  String get aboutFlare => 'Sobre o Flare';

  @override
  String get aboutHint => 'Versão, fontes e licenças, dados locais';

  @override
  String get safetyHint => 'Três pontos antes de treinar';

  @override
  String get teachingTitle => 'Notas didáticas';

  @override
  String get licenses => 'Licenças de código aberto';

  @override
  String minutesShort(int count) {
    return '$count min';
  }

  @override
  String get lessonPhases => 'Fases relacionadas do movimento';

  @override
  String phasesShort(String list) {
    return 'Fases $list';
  }

  @override
  String get appearanceGroup => 'Aparência';

  @override
  String get appearanceLabel => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeDark => 'Escuro';

  @override
  String get themeLight => 'Claro';

  @override
  String get sceneLoading => 'Carregando movimento 3D';

  @override
  String get endSessionTitle => 'Encerrar esta sessão?';

  @override
  String get endSessionBody =>
      'A parte concluída será salva como um registro incompleto.';

  @override
  String get endSessionConfirm => 'Encerrar e salvar';

  @override
  String get keepTraining => 'Continuar treinando';

  @override
  String get removedFromToday => 'Removido do treino de hoje';

  @override
  String get undo => 'Desfazer';

  @override
  String get addedTodayToast => 'Adicionado ao treino de hoje';

  @override
  String trainedOn(String day) {
    return 'Treinou · $day';
  }

  @override
  String notTrainedOn(String day) {
    return 'Não treinou · $day';
  }

  @override
  String get drillDemo => 'Assistir à demonstração do exercício';

  @override
  String get demoReplay => 'Repetir';

  @override
  String get demoSeek => 'Posição de reprodução';

  @override
  String get demoSpeed => 'Velocidade da demonstração';

  @override
  String get demoFailed =>
      'O vídeo está temporariamente indisponível. Tente novamente.';

  @override
  String get demoPaused => 'Treino pausado; demonstração também pausada';

  @override
  String get languageLabel => 'Idioma';

  @override
  String get languageSystem => 'Seguir o sistema';

  @override
  String get languageTitle => 'Idioma do app';

  @override
  String get sceneAccessibleTitle => 'Movimento 3D de Thomas flare do Flare';

  @override
  String weekDayLabel(String day) {
    return 'Dia $day';
  }

  @override
  String get syncEffort => 'Mapa muscular';

  @override
  String get muscleMap => 'Mapa muscular';

  @override
  String get phaseMapAccessibility =>
      'Mapas musculares frontal e posterior sincronizados com a fase do movimento';

  @override
  String viewGroup(String group) {
    return 'Ver $group';
  }

  @override
  String get reviewFirstPhases =>
      'Revise por conta própria as fases 09–11: o apoio posterior, as transferências de peso e o apoio lateral estão fluidos?';

  @override
  String get reviewFullLoop =>
      'Revise por conta própria o ciclo completo: as trocas de mão, a abertura das pernas e o ritmo estão fluidos?';

  @override
  String get wristFlexion => 'Flexão do punho';

  @override
  String get wristExtension => 'Extensão do punho';

  @override
  String get plansByAngle => 'Por ângulo';

  @override
  String get plansByMuscle => 'Por grupo muscular';

  @override
  String get anglePlanLabel => 'Plano por ângulo';

  @override
  String get musclePlanLabel => 'Plano muscular';

  @override
  String get angleSupportPlanIntro =>
      'Apoie uma mão e abra as pernas em V alto. Fortaleça esse apoio.';

  @override
  String get deltoidsPlanIntro =>
      'Sustente o corpo sobre uma mão. Os deltoides movem cada flare.';

  @override
  String get planTrainingContent => 'Treino';

  @override
  String get planMuscleLinkHint => 'Toque no músculo para ver o plano';

  @override
  String get planSpecialized => 'Plano específico';

  @override
  String planRestSeconds(int seconds) {
    return 'Descanse $seconds s';
  }

  @override
  String get planBodyweightSubstitution => 'Alternativa sem equipamento';

  @override
  String get planBodyweightScene => 'Sem equipamento';

  @override
  String get hubAngle => 'Ângulo';

  @override
  String get hubMuscle => 'Músculos';

  @override
  String hubMinutesFrom(int count) {
    return 'A partir de $count min';
  }

  @override
  String get hubThreeTiers => 'Três níveis';

  @override
  String get hubPrimaryMuscles => 'Principais músculos desta fase';

  @override
  String get hubSpecializedPlan => 'Plano direcionado';

  @override
  String get hubSupportTab => 'Apoio';

  @override
  String get hubCoreTab => 'Tronco';

  @override
  String get hubLegsTab => 'Pernas';

  @override
  String get hubStillPlanning => 'Em preparação';

  @override
  String get hubPlanComingSoon => 'Plano direcionado em preparação';

  @override
  String hubViewNamedPlan(String name) {
    return 'Ver o plano “$name”';
  }

  @override
  String get hubPhase09Caption =>
      'Apoie-se nas duas mãos e eleve as pernas abertas à frente.';

  @override
  String get hubPhase10Caption => 'Transfira o peso das duas mãos para uma só.';

  @override
  String get hubPhase11Caption =>
      'Sustente o corpo de lado em uma mão. O ombro de apoio faz mais força.';

  @override
  String get hubPhase12Caption =>
      'Gire para a frente e troque a posição das pernas em tesoura à frente do corpo.';

  @override
  String get hubPhase13Caption =>
      'Apoie as mãos atrás do corpo e varra para trás com as pernas abertas.';

  @override
  String get hubPhase14Caption =>
      'Troque a mão de apoio e varra para trás com as pernas estendidas.';

  @override
  String get hubPhase15Caption => 'Apoie-se na outra mão e mantenha o V alto.';

  @override
  String get hubPhase16Caption =>
      'Vire-se para baixo e passe as pernas por trás.';

  @override
  String get planTierBeginner => 'Iniciante';

  @override
  String get planTierIntermediate => 'Intermediário';

  @override
  String get planTierAdvanced => 'Avançado';

  @override
  String get planVariantBeginner => 'Iniciante';

  @override
  String get planVariantPro => 'Pro';

  @override
  String get planActiveMuscles => 'Músculos trabalhados';

  @override
  String get planExercises => 'Exercícios';

  @override
  String planDosePerSide(String dose) {
    return '$dose · por lado';
  }

  @override
  String get planTierSummary => 'Iniciante · Intermediário · Avançado';

  @override
  String get plans => 'Planos';

  @override
  String get plansHint => 'Treinos direcionados e seus planos';

  @override
  String get plansLastSession => 'Última sessão';

  @override
  String get plansContinue => 'Continuar';

  @override
  String get plansToday => 'Hoje';

  @override
  String get plansYesterday => 'Ontem';

  @override
  String plansFinishedCount(int completed, int total) {
    return '$completed/$total exercícios';
  }

  @override
  String get plansNewCompactHint => 'Combine seus exercícios habituais';

  @override
  String get plansNewEmptyHint => 'Agrupe os exercícios que mais pratica';

  @override
  String get plansAnglesTitle => 'Ângulos difíceis do flare';

  @override
  String get plansAnglesDescription =>
      'Ganhe estabilidade nas fases mais exigentes da volta.';

  @override
  String get plansMusclesTitle => 'Grupos musculares a fortalecer';

  @override
  String get plansMusclesDescription =>
      'Áreas que recebem mais carga durante o flare.';

  @override
  String plansSeeAll(int count) {
    return 'Ver os $count';
  }

  @override
  String get plansOneHandSupport => 'Apoio com uma mão';

  @override
  String get plansTwoHandSupport => 'Apoio com duas mãos';

  @override
  String get plansThreeLevels => '3 níveis';

  @override
  String get plansAiTitle => 'Plano com IA';

  @override
  String get plansAiHint => 'Escolha local, duração e grupo muscular.';

  @override
  String get plansAiUnavailable => 'A IA está indisponível';

  @override
  String get plansReady => 'Séries prontas';

  @override
  String get plansMine => 'Meus planos';

  @override
  String get planNew => 'Novo plano';

  @override
  String get planNewHint =>
      'Agrupe os exercícios que repete e comece com um toque';

  @override
  String planMeta(int count, int minutes) {
    return '$count exercícios · cerca de $minutes min';
  }

  @override
  String get planStart => 'Começar';

  @override
  String get planSaveAsMine => 'Salvar como meu plano';

  @override
  String get premiumCopyRoutine => 'Copiar plano';

  @override
  String get planSaved => 'Salvo em Meus planos';

  @override
  String get planEdit => 'Editar';

  @override
  String get planDelete => 'Excluir plano';

  @override
  String get planDeleted => 'Plano excluído';

  @override
  String get planNameHint => 'Nome do plano';

  @override
  String get planDefaultName => 'Minha sessão';

  @override
  String get planAddDrills => 'Adicionar exercícios';

  @override
  String get planEmptyDrills => 'Ainda não há exercícios. Adicione alguns';

  @override
  String get planSave => 'Salvar';

  @override
  String get planAddTo => 'Adicionar a um plano';

  @override
  String planAddedTo(String name) {
    return 'Adicionado a “$name”';
  }

  @override
  String get planNewWith => 'Novo plano com este exercício';

  @override
  String get planNext => 'Próximo';

  @override
  String get planSkip => 'Pular';

  @override
  String get planAllDone => 'Série concluída';

  @override
  String get pickerSearchHint => 'Pesquisar exercícios';

  @override
  String pickerResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exercícios no total',
      one: '1 exercício no total',
    );
    return '$_temp0';
  }

  @override
  String get pickerNoResults => 'Nenhum exercício correspondente';

  @override
  String pickerPrimaryMuscles(String muscles) {
    return 'Músculos principais: $muscles';
  }

  @override
  String get pickerTitle => 'Escolher exercícios';

  @override
  String pickerSelected(int count) {
    return '$count selecionados';
  }

  @override
  String get planReorderHint => 'Arraste a alça para reordenar';

  @override
  String get planRemoveDrill => 'Remover do plano';

  @override
  String get presetWarmup => 'Aquecimento';

  @override
  String get presetWarmupLine =>
      'Acorde punhos e escápulas antes de cada sessão';

  @override
  String get presetSupport => 'Apoio de braços';

  @override
  String get presetSupportLine => 'Sustente o chão com estabilidade';

  @override
  String get presetCore => 'Compressão do core';

  @override
  String get presetCoreLine => 'Suba o quadril, recolha as pernas';

  @override
  String get presetLegs => 'Círculos de pernas';

  @override
  String get presetLegsLine => 'Abra as pernas e gire amplo';

  @override
  String get presetSide => 'Apoio lateral';

  @override
  String get presetSideLine =>
      'Prancha lateral firme, sem afundar o ombro na troca';

  @override
  String get presetFlare => 'Cadeia completa do flare';

  @override
  String get presetFlareLine =>
      'Todos os grupos principais do flare numa série';

  @override
  String get planUpNext => 'A seguir';

  @override
  String planDrillCount(int count) {
    return '$count exercícios';
  }

  @override
  String get settingsHint => 'Aparência, reprodução, qualidade';

  @override
  String get planRunEnded => 'Sessão encerrada';

  @override
  String get trainerSoundOn => 'Ativar voz e sons';

  @override
  String get trainerSoundOff => 'Desativar voz e sons';

  @override
  String get filterAction => 'Filtrar';

  @override
  String get filterReset => 'Redefinir';

  @override
  String filterShowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ver $count exercícios',
      one: 'Ver 1 exercício',
    );
    return '$_temp0';
  }

  @override
  String get filterScene => 'Ambiente';

  @override
  String get filterSection => 'Área';

  @override
  String get pickerAdded => 'Adicionado';

  @override
  String get recordsStreakUnit => 'dias seguidos';

  @override
  String get recordsSessions => 'Sessões';

  @override
  String get recordsMinutes => 'Minutos';

  @override
  String get recordsDays => 'Dias treinados';

  @override
  String get recordsThisWeek => 'Esta semana';

  @override
  String get recordsHeatmap => 'Últimas 16 semanas';

  @override
  String get recordsMilestones => 'Conquistas';

  @override
  String milestoneDays(int count) {
    return '$count dias seguidos';
  }

  @override
  String milestoneLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltam $count dias',
      one: 'Falta 1 dia',
    );
    return '$_temp0';
  }

  @override
  String milestoneEarned(String date) {
    return 'Alcançado em $date';
  }

  @override
  String get milestoneLocked => 'Bloqueado';

  @override
  String milestoneUnlocked(int count) {
    return 'Conquista desbloqueada: $count dias seguidos';
  }

  @override
  String get recordsEmptyTitle => 'Nenhuma sessão ainda';

  @override
  String get recordsEmptyAction => 'Faça o primeiro exercício';

  @override
  String get heatLess => 'Menos';

  @override
  String get heatMore => 'Mais';

  @override
  String pickerAddCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Adicionar $count exercícios',
      one: 'Adicionar 1 exercício',
    );
    return '$_temp0';
  }

  @override
  String libraryDose(int sets, String amount) {
    return '$sets séries × $amount';
  }

  @override
  String get planEquipmentNeeded => 'Precisas de:';

  @override
  String planEquipmentNameForId(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'mat': 'Tapete de treino',
      'chair': 'Cadeira',
      'band': 'Faixa elástica',
      'dumbbell': 'Haltere',
      'wall': 'Parede',
      'cable': 'Máquina de cabos',
      'block': 'Bloco de ioga',
      'pullup_bar': 'Barra de elevações',
      'parallettes': 'Paralelas baixas',
      'dip_bars': 'Barras para fundos',
      'slider': 'Discos deslizantes',
      'rings': 'Argolas de ginástica',
      'landmine': 'Suporte de barra landmine',
      'swiss_ball': 'Bola de exercício',
      'roman_chair': 'Banco romano',
      'kettlebell': 'Kettlebell',
      'reverse_hyper': 'Máquina de hiperextensão inversa',
      'ghd': 'Banco para glúteos e isquiotibiais',
      'hip_abductor_machine': 'Máquina abdutora',
      'leg_extension_machine': 'Máquina de extensão de pernas',
      'foam_roller': 'Rolo de espuma',
      'towel': 'Toalha',
      'doorframe': 'Batente da porta',
      'bench': 'Banco de musculação',
      'barbell': 'Barra de musculação',
      'clamp_pad': 'Almofada pequena',
      'door_anchor': 'Ancoragem de porta',
      'ankle_strap': 'Tira para tornozelo',
      'countertop': 'Bancada firme',
      'ab_wheel': 'Roda abdominal',
      'stable_table': 'Mesa firme',
      'sofa_bed_anchor': 'Ponto de ancoragem em sofá ou cama firme',
      'stairs': 'Escadas',
      'table': 'Mesa ou bancada',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get warmupCooldownHeading => 'Antes e depois';

  @override
  String get preWorkoutWarmup => 'Aquecimento';

  @override
  String get warmupStretch => 'Alongamento pré-treino';

  @override
  String get warmupActivation => 'Ativação muscular';

  @override
  String get noWarmupDrills =>
      'Ainda não há exercícios de aquecimento disponíveis';

  @override
  String get postWorkoutStretch => 'Pós-treino';

  @override
  String preWorkoutWarmupPrompt(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return 'Ainda não aqueceu? Faça $minutesString min de ';
  }

  @override
  String planCirclesInBothDirections(int count) {
    return '$count círculos por sentido e por lado';
  }

  @override
  String get planCircleClockwise => 'Sentido horário';

  @override
  String get planCircleCounterclockwise => 'Sentido anti-horário';

  @override
  String planPeakHold(int seconds) {
    return 'Segure no alto por $seconds s';
  }

  @override
  String get continuePostWorkoutStretch => 'Continuar com a rotina pós-treino';

  @override
  String get cooldownPlanCardSubtitle => '3 níveis · Peso corporal';

  @override
  String get cooldownStrengtheningHeading => 'A Fortalecimento específico';

  @override
  String get cooldownStretchHeading => 'B Alongamento de corpo inteiro';

  @override
  String get skipCooldownStrengthening =>
      'Pular o fortalecimento e ir direto ao alongamento';

  @override
  String get cooldownStrengtheningAdvice =>
      'Faça 2–3 vezes por semana em dias alternados. Pule o fortalecimento se já treinou os membros superiores hoje ou se seus pulsos estiverem doloridos.';

  @override
  String cooldownStrengtheningRounds(int rounds) {
    return '$rounds voltas';
  }

  @override
  String cooldownStrengtheningRest(int seconds, int roundSeconds) {
    return '$seconds s entre exercícios · $roundSeconds s entre voltas';
  }

  @override
  String cooldownSecondsRange(int min, int max) {
    return '$min–$max s';
  }

  @override
  String cooldownRepsRange(int min, int max) {
    return '$min–$max repetições';
  }

  @override
  String cooldownRepsPerPosition(int reps) {
    return '$reps repetições por posição';
  }

  @override
  String cooldownPnfSeconds(int seconds) {
    return '$seconds s de FNP';
  }

  @override
  String bodyweightPlanMinutes(int minutes) {
    return '$minutes min · Peso corporal';
  }

  @override
  String get temporaryPlanDemo => 'Demonstração temporária';
}
