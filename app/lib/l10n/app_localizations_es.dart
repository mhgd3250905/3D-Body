// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get premiumPreviewBadge => 'FLARE PRO';

  @override
  String get premiumPreviewSubscribe => 'Desbloquear Flare Pro';

  @override
  String get premiumPreviewFooter =>
      'Entrenamiento, historial y planes personalizados, todo desbloqueado.';

  @override
  String get premiumPreviewBenefitStreak => 'Rachas';

  @override
  String get premiumPreviewBenefitMilestones => 'Hitos';

  @override
  String get premiumPreviewBenefitDuration => 'Tiempo de entrenamiento';

  @override
  String get premiumPreviewBenefitActions => 'Elige ejercicios';

  @override
  String get premiumPreviewBenefitSets => 'Series flexibles';

  @override
  String get premiumPreviewBenefitSaves => 'Planes ilimitados';

  @override
  String get premiumPreviewBenefitVoice => 'Cronómetro por voz';

  @override
  String get premiumPreviewBenefitDemos => 'Demostraciones';

  @override
  String get premiumPreviewBenefitLogging => 'Registro automático';

  @override
  String get premiumPreviewRecordsTitle => 'Registra cada entrenamiento';

  @override
  String get premiumPreviewRecordsHighlight => 'cada';

  @override
  String get premiumPreviewRecordsDescription =>
      'Guarda automáticamente la duración, las rachas y los hitos para ver tu progreso de un vistazo.';

  @override
  String get premiumPreviewPlanEditorTitle => 'Crea tu propio plan';

  @override
  String get premiumPreviewPlanEditorHighlight => 'propio';

  @override
  String get premiumPreviewPlanEditorDescription =>
      'Elige ejercicios, ajusta las series y guarda tu plan personalizado.';

  @override
  String get premiumPreviewTrainingTitle =>
      'Entrena con la guía, cada serie cuenta';

  @override
  String get premiumPreviewTrainingHighlight => 'cada serie';

  @override
  String get premiumPreviewTrainingDescription =>
      'Sigue el cronómetro por voz y las demostraciones. Tu sesión se registra automáticamente al terminar.';

  @override
  String premiumConditionalTrial(int days) {
    return 'Si cumples los requisitos, $days días gratis';
  }

  @override
  String premiumSubscribeAt(String price) {
    return 'Suscribirse por $price';
  }

  @override
  String premiumTrialOffer(int days) {
    return 'Prueba gratuita de $days días';
  }

  @override
  String premiumPlanSummary(int count) {
    return '$count planes para cada fase del Flare';
  }

  @override
  String get premiumAngleCount => 'Ángulos clave';

  @override
  String get premiumMuscleCount => 'Grupos musculares';

  @override
  String get premiumLevelCount => 'Niveles';

  @override
  String get premiumVoiceTitle => 'Guía por voz y demostraciones en 3D';

  @override
  String get premiumVoiceDescription =>
      'Avisos de repeticiones, cambios de lado y descansos';

  @override
  String get premiumCustomDescription =>
      'Crea un plan con tus ejercicios habituales';

  @override
  String get premiumPerYear => '/año';

  @override
  String get premiumPerMonth => '/mes';

  @override
  String premiumStoreOffline(String store) {
    return 'No se puede conectar con $store. Se aplican los precios de la tienda.';
  }

  @override
  String premiumStoreRetryFailed(String store) {
    return 'Sigue sin haber conexión con $store. Inténtalo más tarde.';
  }

  @override
  String premiumTrialRenewal(String price, String store) {
    return 'Tras la prueba, el plan se renueva por $price. Cancélalo cuando quieras en $store.';
  }

  @override
  String premiumPaidRenewal(String price, String store) {
    return 'El plan se renueva por $price. Cancélalo cuando quieras en $store.';
  }

  @override
  String premiumStoreRenewal(String store) {
    return 'El plan se renueva automáticamente. Puedes cancelarlo en $store.';
  }

  @override
  String get premiumTitle => 'Desbloquea Flare Premium';

  @override
  String get premiumSubtitle => 'Crea un entrenamiento a tu medida';

  @override
  String get premiumAiCoach =>
      'Empieza cualquier plan de entrenamiento cuando quieras';

  @override
  String get premiumAiPlans =>
      'Planes por ángulo y grupo muscular con tres niveles';

  @override
  String get premiumCustomWorkouts =>
      'Entrenamientos personalizados ilimitados';

  @override
  String get premiumMonthly => 'Mensual';

  @override
  String get premiumYearly => 'Anual';

  @override
  String premiumMonthlyEstimate(String price) {
    return 'Aprox. $price/mes';
  }

  @override
  String premiumSavings(int percent) {
    return 'Ahorra un $percent %';
  }

  @override
  String premiumTrial(int days) {
    return 'Prueba gratis durante $days días';
  }

  @override
  String get premiumSubscribe => 'Suscribirse';

  @override
  String get premiumDisclosure =>
      'La suscripción se renueva automáticamente. Puedes cancelarla en cualquier momento en Google Play. Si cancelas antes de que termine la prueba, no se te cobrará.';

  @override
  String get premiumRestore => 'Restaurar compras';

  @override
  String get premiumTerms => 'Condiciones del servicio';

  @override
  String get premiumPrivacy => 'Política de privacidad';

  @override
  String get premiumStatus => 'Flare Premium';

  @override
  String get premiumActive => 'Membresía activa';

  @override
  String get premiumInactive => 'Sin membresía activa';

  @override
  String get premiumManage => 'Gestionar suscripción';

  @override
  String get premiumUnavailable =>
      'La tienda no está disponible. Inténtalo de nuevo.';

  @override
  String get premiumInviteEntry => 'Introduce un código de invitación';

  @override
  String get premiumInviteRedeem => 'Canjear';

  @override
  String premiumInviteActive(String date) {
    return 'Prueba por invitación · Vence el $date';
  }

  @override
  String get premiumInviteFree =>
      'El acceso gratuito termina automáticamente y no se renueva.';

  @override
  String get premiumInviteInvalid =>
      'No se pudo usar este código de invitación.';

  @override
  String get premiumInviteAlreadyUsed =>
      'Ya has canjeado este código de invitación.';

  @override
  String get premiumInvitePending =>
      'Tu invitación se está procesando. Vuelve a intentarlo en breve con el mismo código.';

  @override
  String get premiumInviteRateLimited =>
      'Demasiados intentos. Inténtalo más tarde.';

  @override
  String get premiumInviteUnavailable =>
      'El canje de códigos de invitación no está disponible en este momento. Inténtalo más tarde.';

  @override
  String get premiumRestoreEmpty =>
      'No se ha encontrado ninguna suscripción activa.';

  @override
  String premiumQuota(int limit) {
    return 'Has usado las $limit solicitudes de IA de hoy. Vuelve mañana.';
  }

  @override
  String get premiumRateLimit =>
      'Demasiadas solicitudes. Inténtalo de nuevo en unos instantes.';

  @override
  String get premiumAiDisclaimer =>
      'Las sugerencias de la IA son solo orientativas y no constituyen asesoramiento médico.';

  @override
  String get actorBodyLabel => 'Personaje de Thomas';

  @override
  String get actorBodyOriginal => 'Entrenador';

  @override
  String get actorBodyTraining => 'Maniquí';

  @override
  String get actorBodyShadow => 'Sombra';

  @override
  String get actorBodyChrome => 'Ala plateada';

  @override
  String get actorBodyStreet => 'Urbano';

  @override
  String get actorBodyRobot => 'Mecha';

  @override
  String get actorBodyCyber => 'Plata cibernética';

  @override
  String get appName => 'Flare Tomás';

  @override
  String get flareStraightLegs => 'Flare (piernas rectas)';

  @override
  String get tagline => 'Entiende el movimiento. Entrena cada paso.';

  @override
  String get watch => 'Movimiento';

  @override
  String get library => 'Entrenamiento';

  @override
  String get path => 'Ruta';

  @override
  String get progress => 'Registro';

  @override
  String get settings => 'Ajustes';

  @override
  String get motionBrand => 'Flare · Asistente de Thomas';

  @override
  String get more => 'Más';

  @override
  String get timeline => 'Línea de tiempo';

  @override
  String get phaseLabel => 'Fase del movimiento';

  @override
  String get viewLabel => 'Vista';

  @override
  String get switchToMuscles => 'Ver el modelo muscular de pie';

  @override
  String get switchToMotion => 'Ver a Thomas en movimiento';

  @override
  String get fullLoop => 'Ciclo completo · 8 fases';

  @override
  String get practiceLoop => 'Repetir esta fase';

  @override
  String get restoreLoop => 'Restaurar el ciclo completo';

  @override
  String get play => 'Reproducir';

  @override
  String get pause => 'Pausar';

  @override
  String get resume => 'Continuar';

  @override
  String get resetView => 'Restablecer vista';

  @override
  String get front => 'Frente';

  @override
  String get back => 'Espalda';

  @override
  String get goBack => 'Volver';

  @override
  String get side => 'Lado';

  @override
  String get homeGoToTraining => 'Ir al entrenamiento';

  @override
  String get loadingScene => 'Preparando el movimiento 3D…';

  @override
  String get sceneFailed =>
      'La vista 3D no está disponible temporalmente. Vuelve a abrir la página del movimiento.';

  @override
  String get retry => 'Reintentar';

  @override
  String get muscles => 'Músculos de esta fase';

  @override
  String get primary => 'Función principal';

  @override
  String get secondary => 'Función de apoyo';

  @override
  String get teachingNote =>
      'Las zonas de color indican ubicaciones didácticas. No representan actividad EMG, fuerza muscular ni límites musculares exactos.';

  @override
  String get deepNote =>
      'El rayado indica la ubicación de los músculos profundos.';

  @override
  String get deepMotionNote =>
      'El resaltado indica la ubicación de un músculo profundo.';

  @override
  String get bothSides => 'Ambos lados';

  @override
  String get leftSide => 'Lado izquierdo';

  @override
  String get rightSide => 'Lado derecho';

  @override
  String get whyHere => 'Función en esta fase';

  @override
  String get relatedDrills => 'Ejercicios específicos';

  @override
  String get sourceNote => 'Notas sobre el modelo y las ubicaciones didácticas';

  @override
  String get returnToMotion => 'Volver al mismo instante';

  @override
  String get addToday => 'Añadir al entrenamiento de hoy';

  @override
  String get addedToday => 'Añadido al entrenamiento de hoy';

  @override
  String get tierA => 'A Peso corporal';

  @override
  String get tierB => 'B Equipo para casa';

  @override
  String get tierC => 'C Gimnasio';

  @override
  String get all => 'Todo';

  @override
  String get supportSection => 'Apoyo de hombros y brazos';

  @override
  String get coreSection => 'Coordinación del core';

  @override
  String get legsSection => 'Impulso de cadera y piernas';

  @override
  String get searchDrills => 'Buscar ejercicios o músculos';

  @override
  String get libraryCount => '51 ejercicios · 17 grupos musculares';

  @override
  String get noResults =>
      'No hay ejercicios que coincidan. Prueba otra búsqueda.';

  @override
  String get illustration => 'Demostración del ejercicio';

  @override
  String get dose => 'Series y tiempo';

  @override
  String get equipment => 'Material';

  @override
  String get cues => 'Indicaciones de técnica';

  @override
  String get mistake => 'Errores frecuentes';

  @override
  String get drillWhy => 'Por qué hacer este ejercicio';

  @override
  String get safety => 'Seguridad';

  @override
  String get startTimer => 'Empezar a entrenar';

  @override
  String get today => 'Entrenamiento de hoy';

  @override
  String get todayEmpty =>
      'Añade ejercicios desde los detalles de un músculo o la biblioteca para preparar la sesión de hoy';

  @override
  String get remove => 'Quitar del entrenamiento de hoy';

  @override
  String get clearMuscleFilter => 'Quitar el filtro muscular';

  @override
  String get countdown => 'Prepárate';

  @override
  String get work => 'Entrenando';

  @override
  String get rest => 'Descanso entre series';

  @override
  String get switchSide => 'Cambiar de lado';

  @override
  String get finished => 'Entrenamiento completado';

  @override
  String get abandoned => 'Sesión finalizada';

  @override
  String get paused => 'En pausa';

  @override
  String get start => 'Empezar';

  @override
  String get completeSet => 'Completar serie';

  @override
  String get skipRest => 'Terminar descanso';

  @override
  String get addRest => '+15 s de descanso';

  @override
  String get saved => 'Guardado en este dispositivo';

  @override
  String get saving => 'Guardando…';

  @override
  String get saveFailed =>
      'No se pudo completar el guardado. La sesión sigue disponible; inténtalo de nuevo.';

  @override
  String get storageReadFailed =>
      'Los registros locales no están disponibles temporalmente. Se han conservado los datos originales.';

  @override
  String get done => 'Listo';

  @override
  String get manualMode =>
      'Sigue las indicaciones del ejercicio y confirma cada serie manualmente';

  @override
  String get backgroundPause =>
      'El entrenamiento se pausa al dejar la app en segundo plano. Pulsa Continuar al volver.';

  @override
  String setsLabel(int current, int total) {
    return 'Serie $current de $total';
  }

  @override
  String countLabel(int count) {
    return '$count repeticiones';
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
      'Borrador de la ruta de aprendizaje · 18 lecciones. Un entrenador aún debe revisar las lecciones y los criterios de autoevaluación; completarlas no significa automáticamente que domines el movimiento.';

  @override
  String get locked =>
      'Se desbloquea al completar las lecciones y la autoevaluación de la etapa anterior';

  @override
  String get current => 'Etapa actual';

  @override
  String get passed => 'Completada';

  @override
  String get lessons => 'Lecciones';

  @override
  String get gate => 'Autoevaluación de etapa';

  @override
  String get selfReport => 'Declaración personal; no es una evaluación de IA';

  @override
  String get confirmGate => 'Lo completé sin dolor';

  @override
  String get markLesson => 'Marcar la lección como practicada';

  @override
  String get lessonCompleted => 'Práctica registrada';

  @override
  String get watchPhases => 'Ver el movimiento relacionado';

  @override
  String get suggestedDrills => 'Ejercicios de esta lección';

  @override
  String get assessment => 'Autoevaluación inicial';

  @override
  String get assessmentNote =>
      'Elige según tu desempeño real más reciente. Solo sirve para elegir un punto de partida. Si te molesta la muñeca, empieza en la etapa 1. No es una evaluación de capacidad ni médica.';

  @override
  String get wristTest => 'Extensión de muñeca';

  @override
  String get compressionTest => 'Elevación de pierna recta';

  @override
  String get supportTest => 'L-sit';

  @override
  String get dipsTest => 'Fondos controlados';

  @override
  String get hipTest => 'Apertura de cadera en straddle';

  @override
  String get dipsGrade1 => '0–3 repeticiones · Inicial';

  @override
  String get dipsGrade2 => '4–7 repeticiones · Básico';

  @override
  String get dipsGrade3 => '8–12 repeticiones · Bueno';

  @override
  String get dipsGrade4 => '13 o más · Excelente';

  @override
  String get grade1 => 'No completado / con molestias';

  @override
  String get grade2 => 'Puede completar ejercicios básicos';

  @override
  String get grade3 => 'Lo completa con estabilidad; necesita más práctica';

  @override
  String get grade4 => 'Lo completa con facilidad; listo para avanzar';

  @override
  String get gradeShort1 => 'Aún no';

  @override
  String get gradeShort2 => 'Puede hacerlo';

  @override
  String get gradeShort3 => 'Estable';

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
  String get saveAssessment => 'Guardar punto de partida de la autoevaluación';

  @override
  String get skipAssessment => 'Empezar por lo básico';

  @override
  String get assessmentSaved => 'Autoevaluación guardada en este dispositivo';

  @override
  String get welcomeTitle => 'Divide una vuelta completa en pasos claros';

  @override
  String get welcomeBody =>
      'Gira un modelo 3D real, pausa para seleccionar músculos y abre un ejercicio relacionado. El movimiento, las ilustraciones y los registros se guardan en este dispositivo y funcionan sin conexión.';

  @override
  String get welcomeStep1 => 'Observa · Cámara lenta y ocho fases';

  @override
  String get welcomeStep2 => 'Comprende · Función muscular en cada postura';

  @override
  String get welcomeStep3 =>
      'Entrena · Series, temporizadores y registros locales';

  @override
  String get safetyBody =>
      'Calienta primero las muñecas y los hombros. Entrena según tu capacidad y detente si sientes dolor o mareo. Para tu primera vuelta completa, elige un lugar adecuado y pide que te acompañe alguien con experiencia. Este contenido enseña movimientos; no ofrece diagnósticos.';

  @override
  String get ackSafety => 'Entiendo las indicaciones de seguridad';

  @override
  String get enterApp => 'Abrir movimiento 3D';

  @override
  String get history => 'Registros';

  @override
  String get historyEmpty => 'Completa una sesión cronometrada para verla aquí';

  @override
  String get sessionCount => 'Sesiones';

  @override
  String get activeMinutes => 'Minutos de práctica';

  @override
  String get lessonCount => 'Lecciones practicadas';

  @override
  String get incomplete => 'Incompleta';

  @override
  String get painFlag => 'Se registraron molestias';

  @override
  String get aboutTitle => 'Acerca de Flare';

  @override
  String get aboutBody =>
      'Versión local de desarrollo 1.0.0. Observa un Thomas flare, aprende la función muscular de cada fase, elige ejercicios adecuados y registra tu práctica. El movimiento, el contenido multimedia y los registros funcionan sin conexión.';

  @override
  String get privacyTitle => 'Datos locales y privacidad';

  @override
  String get privacyBody =>
      'Los ajustes, tus planes, las autoevaluaciones y los registros se guardan solo en este dispositivo. Los modelos y archivos multimedia vienen con la app; no se sube nada a un servidor. Los datos de la vista previa web pertenecen a ese navegador. Exporta una copia de seguridad antes de cambiar de dispositivo o reinstalar.';

  @override
  String get creditsTitle => 'Fuentes de modelos y contenido multimedia';

  @override
  String get creditsBody =>
      'Snow Rig © Blender Foundation · CC BY 4.0; ropa, materiales y animación modificados. Human Base Meshes · Blender Studio y colaboradores de la comunidad · CC0. Three.js · MIT. Las zonas coloreadas del maniquí son paneles didácticos y no sustituyen las mallas anatómicas de BodyParts3D que faltan. El usuario proporcionó las imágenes de ejercicios y marca; aún hay que comprobar las licencias antes de publicar.';

  @override
  String get speedLabel => 'Velocidad predeterminada';

  @override
  String get qualityLabel => 'Calidad de imagen';

  @override
  String get balanced => 'Equilibrada';

  @override
  String get battery => 'Ahorro de batería';

  @override
  String get high => 'Alta';

  @override
  String get exportBackup => 'Copiar copia de seguridad local';

  @override
  String get backupCopied =>
      'Copia de seguridad copiada. Guárdala en un archivo de tu elección.';

  @override
  String get contentDraftNote =>
      'Los ejercicios son sugerencias didácticas. Las ilustraciones no sustituyen las instrucciones de cada ejercicio.';

  @override
  String get close => 'Cerrar';

  @override
  String pausedAt(String time) {
    return 'En pausa en $time s';
  }

  @override
  String phaseHeading(String source, String name) {
    return '$source · $name';
  }

  @override
  String get primaryShort => 'Principal';

  @override
  String get secondaryShort => 'Apoyo';

  @override
  String get together => 'Trabajo conjunto';

  @override
  String get assistMuscles => 'Músculos de apoyo';

  @override
  String get sceneNone => 'Sin equipo';

  @override
  String get sceneHome => 'En casa';

  @override
  String get sceneGym => 'Gimnasio';

  @override
  String get sceneNoneHint => 'Peso corporal, en cualquier lugar';

  @override
  String get sceneHomeHint =>
      'Bandas elásticas, mancuernas y otros equipos para casa';

  @override
  String get sceneGymHint => 'Máquinas y pesas libres';

  @override
  String get chooseScene => 'Elige un entorno de entrenamiento';

  @override
  String trainGroup(String name) {
    return 'Entrena $name';
  }

  @override
  String moreCount(int count) {
    return '+$count';
  }

  @override
  String get deepMotionHint =>
      'Músculo profundo · el color indica su ubicación';

  @override
  String get deepMusclesHint =>
      'Músculo profundo · el rayado indica su ubicación';

  @override
  String get noDrillForTier =>
      'No hay ejercicios para este músculo con este nivel de equipo';

  @override
  String get brandEyebrow => 'FLARE';

  @override
  String get welcomeHeadline => 'Thomas flare';

  @override
  String get welcomeLine =>
      'Sigue el movimiento y descubre qué músculos trabajan en cada instante.';

  @override
  String get startApp => 'Empezar';

  @override
  String get welcomeFootPrefix => 'Al continuar, confirmas que has leído';

  @override
  String get safetySheetEyebrow => 'Antes de entrenar';

  @override
  String get safetySheetTitle => 'Tres cosas que debes saber';

  @override
  String get safetyRule1 => 'Calienta primero las muñecas';

  @override
  String get safetyRule1Note =>
      'Moviliza las muñecas y los omóplatos antes de entrenar.';

  @override
  String get safetyRule2 =>
      'Detente si sientes dolor agudo, entumecimiento o mareo';

  @override
  String get safetyRule2Note => 'El esfuerzo muscular está bien; el dolor, no';

  @override
  String get safetyRule3 => 'Esto enseña movimientos';

  @override
  String get safetyRule3Note =>
      'No sustituye a un entrenador, médico ni tratamiento de rehabilitación. Pide que te acompañen para tu primera vuelta completa.';

  @override
  String get gotIt => 'Entendido';

  @override
  String get startWithAssessment => 'Empezar con una autoevaluación';

  @override
  String get libraryHint => 'Buscar ejercicios por grupo muscular';

  @override
  String moreProgressHint(int count) {
    return '$count días esta semana';
  }

  @override
  String get playbackSpeed => 'Velocidad de reproducción';

  @override
  String phaseMoment(String source) {
    return '$source · músculos principales en este instante';
  }

  @override
  String othersInvolved(String names) {
    return 'También participan · $names';
  }

  @override
  String groupCount(int count) {
    return 'y $count grupos';
  }

  @override
  String get allSections => 'Todas las zonas';

  @override
  String get search => 'Buscar';

  @override
  String get closeSearch => 'Cerrar búsqueda';

  @override
  String get clearSearch => 'Borrar búsqueda';

  @override
  String get spec => 'Dosis';

  @override
  String get moreCuesAndSafety =>
      'Más indicaciones, errores frecuentes y seguridad';

  @override
  String get addTodayShort => 'Añadir hoy';

  @override
  String get secondsUnit => 's';

  @override
  String get painStopShort => 'Si sientes molestias, detente';

  @override
  String get pathTitle => 'Ruta de aprendizaje';

  @override
  String continueLesson(String title) {
    return 'Continuar · $title';
  }

  @override
  String get allDone => 'Todo completado';

  @override
  String get confirmStageGates => 'Por confirmar · requisitos de etapa';

  @override
  String get stageGates => 'Autoevaluación de etapa · autodeclarada';

  @override
  String get weekDays => 'Días de entrenamiento esta semana';

  @override
  String get streak => 'Días consecutivos';

  @override
  String get recent => 'Reciente';

  @override
  String get weekdayLabels => 'lun,mar,mié,jue,vie,sáb,dom';

  @override
  String get todayLabel => 'Hoy';

  @override
  String get completed => 'Completado';

  @override
  String get playbackGroup => 'Reproducción';

  @override
  String get otherGroup => 'Otros';

  @override
  String get aboutFlare => 'Acerca de Flare';

  @override
  String get aboutHint => 'Versión, fuentes y licencias, datos locales';

  @override
  String get safetyHint => 'Tres cosas antes de entrenar';

  @override
  String get teachingTitle => 'Notas didácticas';

  @override
  String get licenses => 'Licencias de código abierto';

  @override
  String minutesShort(int count) {
    return '$count min';
  }

  @override
  String get lessonPhases => 'Fases relacionadas del movimiento';

  @override
  String phasesShort(String list) {
    return 'Fases $list';
  }

  @override
  String get appearanceGroup => 'Apariencia';

  @override
  String get appearanceLabel => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeLight => 'Claro';

  @override
  String get sceneLoading => 'Cargando movimiento 3D';

  @override
  String get endSessionTitle => '¿Terminar esta sesión?';

  @override
  String get endSessionBody =>
      'La parte completada se guardará como un registro incompleto.';

  @override
  String get endSessionConfirm => 'Terminar y guardar';

  @override
  String get keepTraining => 'Seguir entrenando';

  @override
  String get removedFromToday => 'Quitado del entrenamiento de hoy';

  @override
  String get undo => 'Deshacer';

  @override
  String get addedTodayToast => 'Añadido al entrenamiento de hoy';

  @override
  String trainedOn(String day) {
    return 'Entrenado · $day';
  }

  @override
  String notTrainedOn(String day) {
    return 'Sin entrenamiento · $day';
  }

  @override
  String get drillDemo => 'Ver demostración del ejercicio';

  @override
  String get demoReplay => 'Repetir';

  @override
  String get demoSeek => 'Posición de reproducción';

  @override
  String get demoSpeed => 'Velocidad de la demostración';

  @override
  String get demoFailed =>
      'El video no está disponible temporalmente. Inténtalo de nuevo.';

  @override
  String get demoPaused =>
      'El entrenamiento está en pausa; la demostración también';

  @override
  String get languageLabel => 'Idioma';

  @override
  String get languageSystem => 'Seguir el sistema';

  @override
  String get languageTitle => 'Idioma de la app';

  @override
  String get sceneAccessibleTitle => 'Movimiento 3D de Thomas flare de Flare';

  @override
  String weekDayLabel(String day) {
    return 'Día $day';
  }

  @override
  String get syncEffort => 'Mapa muscular';

  @override
  String get muscleMap => 'Mapa muscular';

  @override
  String get phaseMapAccessibility =>
      'Mapas musculares frontal y posterior sincronizados con la fase del movimiento';

  @override
  String viewGroup(String group) {
    return 'Ver $group';
  }

  @override
  String get reviewFirstPhases =>
      'Revisa por tu cuenta las fases 09–11: ¿fluyen el apoyo posterior, los cambios de peso y el apoyo lateral?';

  @override
  String get reviewFullLoop =>
      'Revisa por tu cuenta el ciclo completo: ¿fluyen los cambios de mano, la apertura de piernas y el ritmo?';

  @override
  String get wristFlexion => 'Flexión de muñeca';

  @override
  String get wristExtension => 'Extensión de muñeca';

  @override
  String get plansByAngle => 'Por ángulo';

  @override
  String get plansByMuscle => 'Por grupo muscular';

  @override
  String get anglePlanLabel => 'Plan por ángulo';

  @override
  String get musclePlanLabel => 'Plan muscular';

  @override
  String get angleSupportPlanIntro =>
      'Apoya una mano y abre las piernas en V alta. Refuerza el apoyo.';

  @override
  String get deltoidsPlanIntro =>
      'Sostén el cuerpo sobre una mano. Los deltoides impulsan cada flare.';

  @override
  String get planTrainingContent => 'Entrenamiento';

  @override
  String get planMuscleLinkHint => 'Toca un músculo para ver su plan';

  @override
  String get planSpecialized => 'Plan específico';

  @override
  String planRestSeconds(int seconds) {
    return 'Descansa $seconds s';
  }

  @override
  String get planBodyweightSubstitution => 'Alternativa sin equipo';

  @override
  String get planBodyweightScene => 'Sin equipo';

  @override
  String get hubAngle => 'Ángulo';

  @override
  String get hubMuscle => 'Músculos';

  @override
  String hubMinutesFrom(int count) {
    return 'Desde $count min';
  }

  @override
  String get hubThreeTiers => 'Tres niveles';

  @override
  String get hubPrimaryMuscles => 'Músculos principales de esta fase';

  @override
  String get hubSpecializedPlan => 'Plan específico';

  @override
  String get hubSupportTab => 'Apoyo';

  @override
  String get hubCoreTab => 'Zona media';

  @override
  String get hubLegsTab => 'Piernas';

  @override
  String get hubStillPlanning => 'En preparación';

  @override
  String get hubPlanComingSoon => 'Plan específico en preparación';

  @override
  String hubViewNamedPlan(String name) {
    return 'Ver el plan «$name»';
  }

  @override
  String get hubPhase09Caption =>
      'Apoya ambas manos y eleva las piernas abiertas hacia delante.';

  @override
  String get hubPhase10Caption => 'Pasa el peso de las dos manos a una sola.';

  @override
  String get hubPhase11Caption =>
      'Sostén el cuerpo de lado con una mano. El hombro de apoyo trabaja más.';

  @override
  String get hubPhase12Caption =>
      'Gira hacia delante y cambia las piernas en tijera por delante.';

  @override
  String get hubPhase13Caption =>
      'Apoya las manos detrás y lleva las piernas abiertas hacia atrás.';

  @override
  String get hubPhase14Caption =>
      'Cambia de mano y lleva las piernas extendidas hacia atrás.';

  @override
  String get hubPhase15Caption => 'Apóyate en la otra mano y mantén la V alta.';

  @override
  String get hubPhase16Caption =>
      'Gira boca abajo y barre con las piernas hacia atrás.';

  @override
  String get planTierBeginner => 'Principiante';

  @override
  String get planTierIntermediate => 'Intermedio';

  @override
  String get planTierAdvanced => 'Avanzado';

  @override
  String get planVariantBeginner => 'Principiante';

  @override
  String get planVariantPro => 'Pro';

  @override
  String get planActiveMuscles => 'Músculos implicados';

  @override
  String get planExercises => 'Ejercicios';

  @override
  String planDosePerSide(String dose) {
    return '$dose · por lado';
  }

  @override
  String get planTierSummary => 'Principiante · Intermedio · Avanzado';

  @override
  String get plans => 'Planes';

  @override
  String get plansHint => 'Entrenamiento específico y tus planes';

  @override
  String get plansLastSession => 'Última sesión';

  @override
  String get plansContinue => 'Continuar';

  @override
  String get plansToday => 'Hoy';

  @override
  String get plansYesterday => 'Ayer';

  @override
  String plansFinishedCount(int completed, int total) {
    return '$completed/$total ejercicios';
  }

  @override
  String get plansNewCompactHint => 'Combina tus ejercicios habituales';

  @override
  String get plansNewEmptyHint => 'Agrupa los ejercicios que más practicas';

  @override
  String get plansAnglesTitle => 'Ángulos difíciles del flare';

  @override
  String get plansAnglesDescription =>
      'Gana estabilidad en los momentos más exigentes del giro.';

  @override
  String get plansMusclesTitle => 'Grupos musculares que reforzar';

  @override
  String get plansMusclesDescription =>
      'Zonas sometidas a mayor esfuerzo durante el flare.';

  @override
  String plansSeeAll(int count) {
    return 'Ver los $count';
  }

  @override
  String get plansOneHandSupport => 'Apoyo a una mano';

  @override
  String get plansTwoHandSupport => 'Apoyo a dos manos';

  @override
  String get plansThreeLevels => '3 niveles';

  @override
  String get plansAiTitle => 'Plan con IA';

  @override
  String get plansAiHint => 'Elige el lugar, la duración y el grupo muscular.';

  @override
  String get plansAiUnavailable => 'La IA no está disponible';

  @override
  String get plansReady => 'Series listas';

  @override
  String get plansMine => 'Mis planes';

  @override
  String get planNew => 'Nuevo plan';

  @override
  String get planNewHint =>
      'Agrupa los ejercicios que repites y empiézalos con un toque';

  @override
  String planMeta(int count, int minutes) {
    return '$count ejercicios · unos $minutes min';
  }

  @override
  String get planStart => 'Empezar';

  @override
  String get planSaveAsMine => 'Guardar como mi plan';

  @override
  String get premiumCopyRoutine => 'Copiar plan';

  @override
  String get planSaved => 'Guardado en Mis planes';

  @override
  String get planEdit => 'Editar';

  @override
  String get planDelete => 'Eliminar plan';

  @override
  String get planDeleted => 'Plan eliminado';

  @override
  String get planNameHint => 'Nombre del plan';

  @override
  String get planDefaultName => 'Mi sesión';

  @override
  String get planAddDrills => 'Añadir ejercicios';

  @override
  String get planEmptyDrills => 'Aún no hay ejercicios. Añade algunos';

  @override
  String get planSave => 'Guardar';

  @override
  String get planAddTo => 'Añadir a un plan';

  @override
  String planAddedTo(String name) {
    return 'Añadido a «$name»';
  }

  @override
  String get planNewWith => 'Nuevo plan con este ejercicio';

  @override
  String get planNext => 'Siguiente';

  @override
  String get planSkip => 'Saltar';

  @override
  String get planAllDone => 'Serie completada';

  @override
  String get pickerSearchHint => 'Buscar ejercicios';

  @override
  String pickerResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ejercicios en total',
      one: '1 ejercicio en total',
    );
    return '$_temp0';
  }

  @override
  String get pickerNoResults => 'No se encontraron ejercicios que coincidan';

  @override
  String pickerPrimaryMuscles(String muscles) {
    return 'Músculos principales: $muscles';
  }

  @override
  String get pickerTitle => 'Elegir ejercicios';

  @override
  String pickerSelected(int count) {
    return '$count elegidos';
  }

  @override
  String get planReorderHint => 'Arrastra el asa para reordenar';

  @override
  String get planRemoveDrill => 'Quitar del plan';

  @override
  String get presetWarmup => 'Calentamiento';

  @override
  String get presetWarmupLine =>
      'Despierta muñecas y escápulas antes de cada sesión';

  @override
  String get presetSupport => 'Apoyo de brazos';

  @override
  String get presetSupportLine => 'Sostén el suelo con estabilidad';

  @override
  String get presetCore => 'Compresión de core';

  @override
  String get presetCoreLine => 'Sube la cadera, recoge las piernas';

  @override
  String get presetLegs => 'Círculos de piernas';

  @override
  String get presetLegsLine => 'Abre las piernas y gíralas amplio';

  @override
  String get presetSide => 'Apoyo lateral';

  @override
  String get presetSideLine =>
      'Plancha lateral firme, sin hundir el hombro al cambiar';

  @override
  String get presetFlare => 'Cadena completa del flare';

  @override
  String get presetFlareLine => 'Todos los grupos clave del flare en una serie';

  @override
  String get planUpNext => 'A continuación';

  @override
  String planDrillCount(int count) {
    return '$count ejercicios';
  }

  @override
  String get settingsHint => 'Apariencia, reproducción, calidad';

  @override
  String get planRunEnded => 'Sesión terminada';

  @override
  String get trainerSoundOn => 'Activar voz y sonidos';

  @override
  String get trainerSoundOff => 'Desactivar voz y sonidos';

  @override
  String get filterAction => 'Filtrar';

  @override
  String get filterReset => 'Restablecer';

  @override
  String filterShowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ver $count ejercicios',
      one: 'Ver 1 ejercicio',
    );
    return '$_temp0';
  }

  @override
  String get filterScene => 'Entorno';

  @override
  String get filterSection => 'Zona';

  @override
  String get pickerAdded => 'Añadido';

  @override
  String get recordsStreakUnit => 'días seguidos';

  @override
  String get recordsSessions => 'Sesiones';

  @override
  String get recordsMinutes => 'Minutos';

  @override
  String get recordsDays => 'Días entrenados';

  @override
  String get recordsThisWeek => 'Esta semana';

  @override
  String get recordsHeatmap => 'Últimas 16 semanas';

  @override
  String get recordsMilestones => 'Logros';

  @override
  String milestoneDays(int count) {
    return '$count días seguidos';
  }

  @override
  String milestoneLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltan $count días',
      one: 'Falta 1 día',
    );
    return '$_temp0';
  }

  @override
  String milestoneEarned(String date) {
    return 'Logrado el $date';
  }

  @override
  String get milestoneLocked => 'Bloqueado';

  @override
  String milestoneUnlocked(int count) {
    return 'Logro desbloqueado: $count días seguidos';
  }

  @override
  String get recordsEmptyTitle => 'Aún no hay sesiones';

  @override
  String get recordsEmptyAction => 'Haz tu primer ejercicio';

  @override
  String get heatLess => 'Menos';

  @override
  String get heatMore => 'Más';

  @override
  String pickerAddCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Añadir $count ejercicios',
      one: 'Añadir 1 ejercicio',
    );
    return '$_temp0';
  }

  @override
  String libraryDose(int sets, String amount) {
    return '$sets series × $amount';
  }

  @override
  String get planEquipmentNeeded => 'Necesitas:';

  @override
  String planEquipmentNameForId(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'mat': 'Esterilla',
      'chair': 'Silla',
      'band': 'Banda elástica',
      'dumbbell': 'Mancuerna',
      'wall': 'Pared',
      'cable': 'Máquina de poleas',
      'block': 'Bloque de yoga',
      'pullup_bar': 'Barra de dominadas',
      'parallettes': 'Paralelas bajas',
      'dip_bars': 'Barras de fondos',
      'slider': 'Discos deslizantes',
      'rings': 'Anillas de gimnasia',
      'landmine': 'Soporte para barra landmine',
      'swiss_ball': 'Pelota de ejercicio',
      'roman_chair': 'Silla romana',
      'kettlebell': 'Pesa rusa',
      'reverse_hyper': 'Máquina de hiperextensión inversa',
      'ghd': 'Banco para glúteos e isquiotibiales',
      'hip_abductor_machine': 'Máquina de abducción de cadera',
      'leg_extension_machine': 'Máquina de extensión de piernas',
      'foam_roller': 'Rodillo de espuma',
      'towel': 'Toalla',
      'doorframe': 'Marco de la puerta',
      'bench': 'Banco de pesas',
      'barbell': 'Barra de pesas',
      'clamp_pad': 'Almohadilla pequeña',
      'door_anchor': 'Anclaje para puerta',
      'ankle_strap': 'Correa de tobillo',
      'countertop': 'Encimera firme',
      'ab_wheel': 'Rueda abdominal',
      'stable_table': 'Mesa firme',
      'sofa_bed_anchor': 'Punto de anclaje en un sofá o una cama firme',
      'stairs': 'Escaleras',
      'table': 'Mesa o encimera',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get warmupCooldownHeading => 'Antes y después';

  @override
  String get preWorkoutWarmup => 'Calentamiento previo';

  @override
  String get warmupStretch => 'Estiramientos previos';

  @override
  String get warmupActivation => 'Activación muscular';

  @override
  String get noWarmupDrills =>
      'Aún no hay ejercicios de calentamiento disponibles';

  @override
  String get postWorkoutStretch => 'Después de entrenar';

  @override
  String preWorkoutWarmupPrompt(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '¿Aún sin calentar? Dedica $minutesString min al ';
  }

  @override
  String planCirclesInBothDirections(int count) {
    return '$count círculos por sentido y por lado';
  }

  @override
  String get planCircleClockwise => 'Sentido horario';

  @override
  String get planCircleCounterclockwise => 'Sentido antihorario';

  @override
  String planPeakHold(int seconds) {
    return 'Mantén arriba $seconds s';
  }

  @override
  String get continuePostWorkoutStretch =>
      'Continuar con la rutina después de entrenar';

  @override
  String get cooldownPlanCardSubtitle => '3 niveles · Peso corporal';

  @override
  String get cooldownStrengtheningHeading => 'A Refuerzo específico';

  @override
  String get cooldownStretchHeading => 'B Estiramientos de todo el cuerpo';

  @override
  String get skipCooldownStrengthening =>
      'Saltar el refuerzo e ir a los estiramientos';

  @override
  String get cooldownStrengtheningAdvice =>
      'Hazlo 2–3 veces por semana en días alternos. Sáltate el refuerzo si hoy ya entrenaste la parte superior del cuerpo o te duelen las muñecas.';

  @override
  String cooldownStrengtheningRounds(int rounds) {
    return '$rounds rondas';
  }

  @override
  String cooldownStrengtheningRest(int seconds, int roundSeconds) {
    return '$seconds s entre ejercicios · $roundSeconds s entre rondas';
  }

  @override
  String cooldownSecondsRange(int min, int max) {
    return '$min–$max s';
  }

  @override
  String cooldownRepsRange(int min, int max) {
    return '$min–$max repeticiones';
  }

  @override
  String cooldownRepsPerPosition(int reps) {
    return '$reps repeticiones por posición';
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
  String get temporaryPlanDemo => 'Demostración temporal';
}
