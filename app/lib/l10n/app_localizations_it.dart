// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get premiumPreviewBadge => 'FLARE PRO';

  @override
  String get premiumPreviewSubscribe => 'Sblocca Flare Pro';

  @override
  String get premiumPreviewFooter =>
      'Allenamenti, cronologia e piani personalizzati, tutto sbloccato.';

  @override
  String get premiumPreviewBenefitStreak => 'Giorni consecutivi';

  @override
  String get premiumPreviewBenefitMilestones => 'Traguardi';

  @override
  String get premiumPreviewBenefitDuration => 'Durata allenamento';

  @override
  String get premiumPreviewBenefitActions => 'Esercizi a scelta';

  @override
  String get premiumPreviewBenefitSets => 'Serie flessibili';

  @override
  String get premiumPreviewBenefitSaves => 'Piani illimitati';

  @override
  String get premiumPreviewBenefitVoice => 'Timer vocale';

  @override
  String get premiumPreviewBenefitDemos => 'Video dimostrativi';

  @override
  String get premiumPreviewBenefitLogging => 'Registro automatico';

  @override
  String get premiumPreviewRecordsTitle => 'Registra ogni allenamento';

  @override
  String get premiumPreviewRecordsHighlight => 'ogni';

  @override
  String get premiumPreviewRecordsDescription =>
      'Durata, giorni consecutivi e traguardi si salvano in automatico per mostrarti subito i progressi.';

  @override
  String get premiumPreviewPlanEditorTitle => 'Crea il tuo piano personale';

  @override
  String get premiumPreviewPlanEditorHighlight => 'personale';

  @override
  String get premiumPreviewPlanEditorDescription =>
      'Scegli gli esercizi, regola le serie e salva il tuo piano di allenamento.';

  @override
  String get premiumPreviewTrainingTitle => 'Segui la guida, ogni serie conta';

  @override
  String get premiumPreviewTrainingHighlight => 'ogni serie';

  @override
  String get premiumPreviewTrainingDescription =>
      'Segui i tempi con la guida vocale e guarda le dimostrazioni. La sessione si registra automaticamente alla fine.';

  @override
  String premiumConditionalTrial(int days) {
    return 'Prova gratuita di $days giorni se idoneo';
  }

  @override
  String premiumSubscribeAt(String price) {
    return 'Abbonati a $price';
  }

  @override
  String premiumTrialOffer(int days) {
    return 'Prova gratuita di $days giorni';
  }

  @override
  String premiumPlanSummary(int count) {
    return '$count piani per ogni fase del Flare';
  }

  @override
  String get premiumAngleCount => 'Angoli chiave';

  @override
  String get premiumMuscleCount => 'Gruppi muscolari';

  @override
  String get premiumLevelCount => 'Livelli';

  @override
  String get premiumVoiceTitle => 'Guida vocale e demo in 3D';

  @override
  String get premiumVoiceDescription =>
      'Indicazioni per ripetizioni, cambi di lato e pause';

  @override
  String get premiumCustomDescription =>
      'Crea un piano con gli esercizi che fai di solito';

  @override
  String get premiumPerYear => '/anno';

  @override
  String get premiumPerMonth => '/mese';

  @override
  String premiumStoreOffline(String store) {
    return 'Connessione a $store non riuscita. Si applicano i prezzi dello store.';
  }

  @override
  String premiumStoreRetryFailed(String store) {
    return 'La connessione a $store non è ancora disponibile. Riprova più tardi.';
  }

  @override
  String premiumTrialRenewal(String price, String store) {
    return 'Dopo la prova, rinnovo a $price. Annulla in qualsiasi momento su $store.';
  }

  @override
  String premiumPaidRenewal(String price, String store) {
    return 'Rinnovo a $price. Annulla in qualsiasi momento su $store.';
  }

  @override
  String premiumStoreRenewal(String store) {
    return 'Rinnovo automatico. Annulla su $store.';
  }

  @override
  String get premiumTitle => 'Sblocca Flare Premium';

  @override
  String get premiumSubtitle => 'Crea il tuo allenamento';

  @override
  String get premiumAiCoach =>
      'Inizia qualsiasi piano di allenamento quando vuoi';

  @override
  String get premiumAiPlans =>
      'Piani per angolo e gruppo muscolare su tre livelli';

  @override
  String get premiumCustomWorkouts => 'Allenamenti personalizzati illimitati';

  @override
  String get premiumMonthly => 'Mensile';

  @override
  String get premiumYearly => 'Annuale';

  @override
  String premiumMonthlyEstimate(String price) {
    return 'Circa $price/mese';
  }

  @override
  String premiumSavings(int percent) {
    return 'Risparmia il $percent%';
  }

  @override
  String premiumTrial(int days) {
    return 'Prova gratis per $days giorni';
  }

  @override
  String get premiumSubscribe => 'Abbonati';

  @override
  String get premiumDisclosure =>
      'L’abbonamento si rinnova automaticamente. Puoi annullarlo in qualsiasi momento su Google Play. Annulla prima della fine della prova per evitare l’addebito.';

  @override
  String get premiumRestore => 'Ripristina gli acquisti';

  @override
  String get premiumTerms => 'Termini di servizio';

  @override
  String get premiumPrivacy => 'Informativa sulla privacy';

  @override
  String get premiumStatus => 'Flare Premium';

  @override
  String get premiumActive => 'Abbonamento attivo';

  @override
  String get premiumInactive => 'Nessun abbonamento attivo';

  @override
  String get premiumManage => 'Gestisci abbonamento';

  @override
  String get premiumUnavailable => 'Lo store non è disponibile. Riprova.';

  @override
  String get premiumInviteEntry => 'Inserisci un codice di invito';

  @override
  String get premiumInviteRedeem => 'Riscatta';

  @override
  String premiumInviteActive(String date) {
    return 'Prova su invito · Scade il $date';
  }

  @override
  String get premiumInviteFree =>
      'L’accesso gratuito termina automaticamente e non si rinnova.';

  @override
  String get premiumInviteInvalid =>
      'Non è stato possibile usare questo codice di invito.';

  @override
  String get premiumInviteAlreadyUsed =>
      'Hai già riscattato questo codice di invito.';

  @override
  String get premiumInvitePending =>
      'Il tuo invito è in fase di elaborazione. Riprova tra poco con lo stesso codice.';

  @override
  String get premiumInviteRateLimited => 'Troppi tentativi. Riprova più tardi.';

  @override
  String get premiumInviteUnavailable =>
      'Al momento non è possibile riscattare i codici di invito. Riprova più tardi.';

  @override
  String get premiumRestoreEmpty =>
      'Non è stato trovato un abbonamento attivo.';

  @override
  String premiumQuota(int limit) {
    return 'Hai usato tutte le $limit richieste IA di oggi. Torna domani.';
  }

  @override
  String get premiumRateLimit => 'Troppe richieste. Riprova tra poco.';

  @override
  String get premiumAiDisclaimer =>
      'I suggerimenti dell’IA sono solo indicativi e non costituiscono un parere medico.';

  @override
  String get actorBodyLabel => 'Personaggio Thomas';

  @override
  String get actorBodyOriginal => 'Allenatore';

  @override
  String get actorBodyTraining => 'Manichino';

  @override
  String get actorBodyShadow => 'Ombra';

  @override
  String get actorBodyChrome => 'Ala d’argento';

  @override
  String get actorBodyStreet => 'Street';

  @override
  String get actorBodyRobot => 'Mecha';

  @override
  String get actorBodyCyber => 'Argento cyber';

  @override
  String get appName => 'Flare Thomas';

  @override
  String get flareStraightLegs => 'Flare (gambe tese)';

  @override
  String get tagline => 'Comprendi il movimento. Allenati passo dopo passo.';

  @override
  String get watch => 'Movimento';

  @override
  String get library => 'Allenamento';

  @override
  String get path => 'Percorso';

  @override
  String get progress => 'Registro';

  @override
  String get settings => 'Impostazioni';

  @override
  String get motionBrand => 'Flare · Assistente di Thomas';

  @override
  String get more => 'Altro';

  @override
  String get timeline => 'Sequenza del movimento';

  @override
  String get phaseLabel => 'Fase del movimento';

  @override
  String get viewLabel => 'Vista';

  @override
  String get switchToMuscles => 'Mostra il modello muscolare in piedi';

  @override
  String get switchToMotion => 'Mostra Thomas in movimento';

  @override
  String get fullLoop => 'Ciclo completo · 8 fasi';

  @override
  String get practiceLoop => 'Ripeti questa fase';

  @override
  String get restoreLoop => 'Ripristina il ciclo completo';

  @override
  String get play => 'Riproduci';

  @override
  String get pause => 'Pausa';

  @override
  String get resume => 'Riprendi';

  @override
  String get resetView => 'Reimposta vista';

  @override
  String get front => 'Davanti';

  @override
  String get back => 'Dietro';

  @override
  String get goBack => 'Indietro';

  @override
  String get side => 'Lato';

  @override
  String get homeGoToTraining => 'Allenati';

  @override
  String get loadingScene => 'Preparazione del movimento 3D…';

  @override
  String get sceneFailed =>
      'La vista 3D è temporaneamente non disponibile. Riapri la pagina del movimento.';

  @override
  String get retry => 'Riprova';

  @override
  String get muscles => 'Muscoli in questa fase';

  @override
  String get primary => 'Ruolo principale';

  @override
  String get secondary => 'Ruolo di supporto';

  @override
  String get teachingNote =>
      'Le aree colorate indicano posizioni didattiche. Non rappresentano attività EMG, forza muscolare o confini esatti dei muscoli.';

  @override
  String get deepNote =>
      'Il tratteggio indica la posizione dei muscoli profondi.';

  @override
  String get deepMotionNote =>
      'L’evidenziazione indica la posizione di un muscolo profondo.';

  @override
  String get bothSides => 'Entrambi i lati';

  @override
  String get leftSide => 'Lato sinistro';

  @override
  String get rightSide => 'Lato destro';

  @override
  String get whyHere => 'Ruolo in questa fase';

  @override
  String get relatedDrills => 'Esercizi mirati';

  @override
  String get sourceNote => 'Note sul modello e sulle posizioni didattiche';

  @override
  String get returnToMotion => 'Torna allo stesso fotogramma';

  @override
  String get addToday => 'Aggiungi all’allenamento di oggi';

  @override
  String get addedToday => 'Aggiunto all’allenamento di oggi';

  @override
  String get tierA => 'A A corpo libero';

  @override
  String get tierB => 'B Attrezzi per casa';

  @override
  String get tierC => 'C Palestra';

  @override
  String get all => 'Tutti';

  @override
  String get supportSection => 'Supporto di spalle e braccia';

  @override
  String get coreSection => 'Coordinazione del core';

  @override
  String get legsSection => 'Oscillazione di anche e gambe';

  @override
  String get searchDrills => 'Cerca esercizi o muscoli';

  @override
  String get libraryCount => '51 esercizi · 17 gruppi muscolari';

  @override
  String get noResults =>
      'Nessun esercizio corrispondente. Prova un’altra ricerca.';

  @override
  String get illustration => 'Dimostrazione dell’esercizio';

  @override
  String get dose => 'Serie e tempo';

  @override
  String get equipment => 'Attrezzatura';

  @override
  String get cues => 'Indicazioni tecniche';

  @override
  String get mistake => 'Errori comuni';

  @override
  String get drillWhy => 'Perché fare questo esercizio';

  @override
  String get safety => 'Sicurezza';

  @override
  String get startTimer => 'Inizia allenamento';

  @override
  String get today => 'Allenamento di oggi';

  @override
  String get todayEmpty =>
      'Aggiungi esercizi dai dettagli dei muscoli o dalla libreria per preparare la sessione di oggi';

  @override
  String get remove => 'Rimuovi dall’allenamento di oggi';

  @override
  String get clearMuscleFilter => 'Cancella il filtro muscolare';

  @override
  String get countdown => 'Preparati';

  @override
  String get work => 'Allenamento';

  @override
  String get rest => 'Recupero tra le serie';

  @override
  String get switchSide => 'Cambia lato';

  @override
  String get finished => 'Allenamento completato';

  @override
  String get abandoned => 'Sessione terminata';

  @override
  String get paused => 'In pausa';

  @override
  String get start => 'Inizia';

  @override
  String get completeSet => 'Completa la serie';

  @override
  String get skipRest => 'Termina il recupero';

  @override
  String get addRest => '+15 s di recupero';

  @override
  String get saved => 'Salvato su questo dispositivo';

  @override
  String get saving => 'Salvataggio…';

  @override
  String get saveFailed =>
      'Salvataggio non completato. La sessione è ancora disponibile; riprova.';

  @override
  String get storageReadFailed =>
      'I dati locali non sono temporaneamente disponibili. I dati originali sono stati conservati.';

  @override
  String get done => 'Fatto';

  @override
  String get manualMode =>
      'Segui le istruzioni dell’esercizio e conferma manualmente ogni serie';

  @override
  String get backgroundPause =>
      'L’allenamento si mette in pausa quando l’app passa in background. Tocca Riprendi al ritorno.';

  @override
  String setsLabel(int current, int total) {
    return 'Serie $current di $total';
  }

  @override
  String countLabel(int count) {
    return '$count ripetizioni';
  }

  @override
  String secondsLabel(int seconds) {
    return '$seconds s';
  }

  @override
  String stageLabel(int stage) {
    return 'Fase $stage';
  }

  @override
  String get courseDraft =>
      'Bozza del percorso di apprendimento · 18 lezioni. Un allenatore deve ancora rivedere le lezioni e le soglie di autovalutazione; completarle non significa automaticamente padroneggiare il movimento.';

  @override
  String get locked =>
      'Si sblocca dopo aver completato le lezioni e l’autovalutazione della fase precedente';

  @override
  String get current => 'Fase attuale';

  @override
  String get passed => 'Completato';

  @override
  String get lessons => 'Lezioni';

  @override
  String get gate => 'Autovalutazione della fase';

  @override
  String get selfReport => 'Dichiarazione personale; non è una valutazione AI';

  @override
  String get confirmGate => 'Ho completato senza dolore';

  @override
  String get markLesson => 'Segna la lezione come praticata';

  @override
  String get lessonCompleted => 'Pratica registrata';

  @override
  String get watchPhases => 'Guarda il movimento correlato';

  @override
  String get suggestedDrills => 'Esercizi per questa lezione';

  @override
  String get assessment => 'Autovalutazione iniziale';

  @override
  String get assessmentNote =>
      'Scegli in base alla tua prestazione reale più recente. Serve solo a individuare un punto di partenza. Se il polso dà fastidio, inizia dalla fase 1. Non è una valutazione delle capacità né medica.';

  @override
  String get wristTest => 'Estensione del polso';

  @override
  String get compressionTest => 'Sollevamento della gamba tesa';

  @override
  String get supportTest => 'L-sit';

  @override
  String get dipsTest => 'Dip controllati';

  @override
  String get hipTest => 'Apertura dell’anca in straddle';

  @override
  String get dipsGrade1 => '0–3 ripetizioni · Principiante';

  @override
  String get dipsGrade2 => '4–7 ripetizioni · Base';

  @override
  String get dipsGrade3 => '8–12 ripetizioni · Buono';

  @override
  String get dipsGrade4 => '13 o più · Ottimo';

  @override
  String get grade1 => 'Non completato / fastidio';

  @override
  String get grade2 => 'Riesce a completare gli esercizi base';

  @override
  String get grade3 => 'Esecuzione stabile; serve consolidare';

  @override
  String get grade4 => 'Esecuzione agevole; pronto per progredire';

  @override
  String get gradeShort1 => 'Non ancora';

  @override
  String get gradeShort2 => 'Ci riesce';

  @override
  String get gradeShort3 => 'Stabile';

  @override
  String get gradeShort4 => 'Facile';

  @override
  String get dipsShort1 => '0–3';

  @override
  String get dipsShort2 => '4–7';

  @override
  String get dipsShort3 => '8–12';

  @override
  String get dipsShort4 => '13+';

  @override
  String get saveAssessment => 'Salva il punto di partenza autodichiarato';

  @override
  String get skipAssessment => 'Inizia dalle basi';

  @override
  String get assessmentSaved => 'Autovalutazione salvata su questo dispositivo';

  @override
  String get welcomeTitle => 'Dividi un giro completo in passaggi chiari';

  @override
  String get welcomeBody =>
      'Ruota un vero modello 3D, metti in pausa per selezionare i muscoli e apri un esercizio adatto. Movimento, illustrazioni e registri restano su questo dispositivo e funzionano offline.';

  @override
  String get welcomeStep1 => 'Guarda · Rallentatore e otto fasi';

  @override
  String get welcomeStep2 => 'Comprendi · Ruolo dei muscoli in ogni posizione';

  @override
  String get welcomeStep3 => 'Allenati · Serie, timer e registri locali';

  @override
  String get safetyBody =>
      'Riscalda prima polsi e spalle. Allenati secondo le tue capacità e fermati se avverti dolore o capogiri. Per il primo giro completo, scegli un luogo adatto e fatti accompagnare da una persona esperta. Questi contenuti insegnano i movimenti; non forniscono diagnosi.';

  @override
  String get ackSafety => 'Ho compreso le indicazioni di sicurezza';

  @override
  String get enterApp => 'Apri il movimento 3D';

  @override
  String get history => 'Registro';

  @override
  String get historyEmpty => 'Completa una sessione a tempo per vederla qui';

  @override
  String get sessionCount => 'Sessioni';

  @override
  String get activeMinutes => 'Minuti di allenamento';

  @override
  String get lessonCount => 'Lezioni praticate';

  @override
  String get incomplete => 'Incompleto';

  @override
  String get painFlag => 'Fastidio segnalato';

  @override
  String get aboutTitle => 'Informazioni su Flare';

  @override
  String get aboutBody =>
      'Versione locale di sviluppo 1.0.0. Guarda un Thomas flare, scopri il ruolo dei muscoli in ogni fase, scegli esercizi adatti e registra l’allenamento. Movimento, contenuti multimediali e registri funzionano offline.';

  @override
  String get privacyTitle => 'Dati locali e privacy';

  @override
  String get privacyBody =>
      'Impostazioni, i tuoi piani, autovalutazioni e registri vengono salvati solo su questo dispositivo. Modelli e contenuti multimediali sono inclusi nell’app; non viene caricato nulla su un server. I dati dell’anteprima nel browser appartengono a quel browser. Esporta un backup prima di cambiare dispositivo o reinstallare.';

  @override
  String get creditsTitle => 'Fonti di modelli e contenuti multimediali';

  @override
  String get creditsBody =>
      'Snow Rig © Blender Foundation · CC BY 4.0; abiti, materiali e animazione modificati. Human Base Meshes · Blender Studio e collaboratori della community · CC0. Three.js · MIT. Le aree colorate del modello sono pannelli didattici e non sostituiscono le mesh anatomiche mancanti di BodyParts3D. Le immagini degli esercizi e del marchio sono state fornite dall’utente; le licenze devono ancora essere verificate prima della pubblicazione.';

  @override
  String get speedLabel => 'Velocità predefinita';

  @override
  String get qualityLabel => 'Qualità dell’immagine';

  @override
  String get balanced => 'Bilanciata';

  @override
  String get battery => 'Risparmio batteria';

  @override
  String get high => 'Alta';

  @override
  String get exportBackup => 'Copia backup locale';

  @override
  String get backupCopied => 'Backup copiato. Salvalo in un file a tua scelta.';

  @override
  String get contentDraftNote =>
      'Gli esercizi sono suggerimenti didattici. Le illustrazioni non sostituiscono le istruzioni specifiche di ogni esercizio.';

  @override
  String get close => 'Chiudi';

  @override
  String pausedAt(String time) {
    return 'In pausa a $time s';
  }

  @override
  String phaseHeading(String source, String name) {
    return '$source · $name';
  }

  @override
  String get primaryShort => 'Principale';

  @override
  String get secondaryShort => 'Supporto';

  @override
  String get together => 'Lavorano insieme';

  @override
  String get assistMuscles => 'Muscoli di supporto';

  @override
  String get sceneNone => 'Senza attrezzi';

  @override
  String get sceneHome => 'A casa';

  @override
  String get sceneGym => 'Palestra';

  @override
  String get sceneNoneHint => 'A corpo libero, ovunque';

  @override
  String get sceneHomeHint => 'Elastici, manubri e altri attrezzi per casa';

  @override
  String get sceneGymHint => 'Macchine e pesi liberi';

  @override
  String get chooseScene => 'Scegli l’ambiente di allenamento';

  @override
  String trainGroup(String name) {
    return 'Allena $name';
  }

  @override
  String moreCount(int count) {
    return '+$count';
  }

  @override
  String get deepMotionHint =>
      'Muscolo profondo · il colore ne indica la posizione';

  @override
  String get deepMusclesHint =>
      'Muscolo profondo · il tratteggio ne indica la posizione';

  @override
  String get noDrillForTier =>
      'Nessun esercizio disponibile per questo muscolo con questo livello di attrezzatura';

  @override
  String get brandEyebrow => 'FLARE';

  @override
  String get welcomeHeadline => 'Thomas flare';

  @override
  String get welcomeLine =>
      'Segui il movimento e scopri quali muscoli lavorano in ogni istante.';

  @override
  String get startApp => 'Inizia';

  @override
  String get welcomeFootPrefix => 'Continuando, confermi di aver letto';

  @override
  String get safetySheetEyebrow => 'Prima di allenarti';

  @override
  String get safetySheetTitle => 'Tre cose da sapere';

  @override
  String get safetyRule1 => 'Riscalda prima i polsi';

  @override
  String get safetyRule1Note =>
      'Mobilizza i polsi e le scapole prima di iniziare.';

  @override
  String get safetyRule2 =>
      'Fermati in caso di dolore acuto, intorpidimento o capogiri';

  @override
  String get safetyRule2Note => 'Lo sforzo muscolare va bene; il dolore no';

  @override
  String get safetyRule3 => 'Qui si imparano i movimenti';

  @override
  String get safetyRule3Note =>
      'Non sostituisce un allenatore, un medico o un trattamento riabilitativo. Fatti accompagnare al primo giro completo.';

  @override
  String get gotIt => 'Ho capito';

  @override
  String get startWithAssessment => 'Inizia con un’autovalutazione';

  @override
  String get libraryHint => 'Trova esercizi per gruppo muscolare';

  @override
  String moreProgressHint(int count) {
    return '$count giorni questa settimana';
  }

  @override
  String get playbackSpeed => 'Velocità di riproduzione';

  @override
  String phaseMoment(String source) {
    return '$source · muscoli principali in questo momento';
  }

  @override
  String othersInvolved(String names) {
    return 'Altri muscoli coinvolti · $names';
  }

  @override
  String groupCount(int count) {
    return 'e $count gruppi';
  }

  @override
  String get allSections => 'Tutte le aree';

  @override
  String get search => 'Cerca';

  @override
  String get closeSearch => 'Chiudi ricerca';

  @override
  String get clearSearch => 'Cancella ricerca';

  @override
  String get spec => 'Dose';

  @override
  String get moreCuesAndSafety =>
      'Altre indicazioni, errori comuni e sicurezza';

  @override
  String get addTodayShort => 'Aggiungi oggi';

  @override
  String get secondsUnit => 's';

  @override
  String get painStopShort => 'Fermati se avverti fastidio';

  @override
  String get pathTitle => 'Percorso di apprendimento';

  @override
  String continueLesson(String title) {
    return 'Continua · $title';
  }

  @override
  String get allDone => 'Tutto completato';

  @override
  String get confirmStageGates => 'Da confermare · requisiti della fase';

  @override
  String get stageGates => 'Autovalutazione della fase · autodichiarata';

  @override
  String get weekDays => 'Giorni di allenamento questa settimana';

  @override
  String get streak => 'Giorni consecutivi';

  @override
  String get recent => 'Recenti';

  @override
  String get weekdayLabels => 'lun,mar,mer,gio,ven,sab,dom';

  @override
  String get todayLabel => 'Oggi';

  @override
  String get completed => 'Completato';

  @override
  String get playbackGroup => 'Riproduzione';

  @override
  String get otherGroup => 'Altro';

  @override
  String get aboutFlare => 'Informazioni su Flare';

  @override
  String get aboutHint => 'Versione, fonti e licenze, dati locali';

  @override
  String get safetyHint => 'Tre cose da sapere prima di allenarti';

  @override
  String get teachingTitle => 'Note didattiche';

  @override
  String get licenses => 'Licenze open source';

  @override
  String minutesShort(int count) {
    return '$count min';
  }

  @override
  String get lessonPhases => 'Fasi del movimento correlate';

  @override
  String phasesShort(String list) {
    return 'Fasi $list';
  }

  @override
  String get appearanceGroup => 'Aspetto';

  @override
  String get appearanceLabel => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeDark => 'Scuro';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get sceneLoading => 'Caricamento del movimento 3D';

  @override
  String get endSessionTitle => 'Terminare questa sessione?';

  @override
  String get endSessionBody =>
      'La parte completata verrà salvata come registrazione incompleta.';

  @override
  String get endSessionConfirm => 'Termina e salva';

  @override
  String get keepTraining => 'Continua ad allenarti';

  @override
  String get removedFromToday => 'Rimosso dall’allenamento di oggi';

  @override
  String get undo => 'Annulla';

  @override
  String get addedTodayToast => 'Aggiunto all’allenamento di oggi';

  @override
  String trainedOn(String day) {
    return 'Allenamento svolto · $day';
  }

  @override
  String notTrainedOn(String day) {
    return 'Nessun allenamento · $day';
  }

  @override
  String get drillDemo => 'Guarda la dimostrazione dell’esercizio';

  @override
  String get demoReplay => 'Ripeti';

  @override
  String get demoSeek => 'Posizione di riproduzione';

  @override
  String get demoSpeed => 'Velocità della dimostrazione';

  @override
  String get demoFailed =>
      'Il video è temporaneamente non disponibile. Riprova.';

  @override
  String get demoPaused =>
      'Allenamento in pausa; anche la dimostrazione è in pausa';

  @override
  String get languageLabel => 'Lingua';

  @override
  String get languageSystem => 'Segui il sistema';

  @override
  String get languageTitle => 'Lingua dell’app';

  @override
  String get sceneAccessibleTitle => 'Movimento 3D Thomas flare di Flare';

  @override
  String weekDayLabel(String day) {
    return 'Giorno $day';
  }

  @override
  String get syncEffort => 'Mappa muscolare';

  @override
  String get muscleMap => 'Mappa muscolare';

  @override
  String get phaseMapAccessibility =>
      'Mappe muscolari frontale e posteriore sincronizzate con la fase del movimento';

  @override
  String viewGroup(String group) {
    return 'Visualizza $group';
  }

  @override
  String get reviewFirstPhases =>
      'Rivedi da solo le fasi 09–11: appoggio posteriore, trasferimenti di peso e appoggio laterale sono fluidi?';

  @override
  String get reviewFullLoop =>
      'Rivedi da solo il ciclo completo: cambi di mano, apertura delle gambe e ritmo sono fluidi?';

  @override
  String get wristFlexion => 'Flessione del polso';

  @override
  String get wristExtension => 'Estensione del polso';

  @override
  String get plansByAngle => 'Per angolo';

  @override
  String get plansByMuscle => 'Per gruppo muscolare';

  @override
  String get anglePlanLabel => 'Piano per angolo';

  @override
  String get musclePlanLabel => 'Piano muscolare';

  @override
  String get angleSupportPlanIntro =>
      'Una mano a terra, gambe aperte a V alta. Rinforza l’appoggio.';

  @override
  String get deltoidsPlanIntro =>
      'Sostieni il corpo su una mano. I deltoidi reggono ogni giro del flare.';

  @override
  String get planTrainingContent => 'Allenamento';

  @override
  String get planMuscleLinkHint => 'Tocca un muscolo per il suo piano';

  @override
  String get planSpecialized => 'Piano mirato';

  @override
  String planRestSeconds(int seconds) {
    return 'Riposa $seconds s';
  }

  @override
  String get planBodyweightSubstitution => 'Alternativa a corpo libero';

  @override
  String get planBodyweightScene => 'Corpo libero';

  @override
  String get hubAngle => 'Angolo';

  @override
  String get hubMuscle => 'Muscoli';

  @override
  String hubMinutesFrom(int count) {
    return 'Da $count min';
  }

  @override
  String get hubThreeTiers => 'Tre livelli';

  @override
  String get hubPrimaryMuscles => 'Muscoli principali di questa fase';

  @override
  String get hubSpecializedPlan => 'Piano mirato';

  @override
  String get hubSupportTab => 'Appoggio';

  @override
  String get hubCoreTab => 'Tronco';

  @override
  String get hubLegsTab => 'Gambe';

  @override
  String get hubStillPlanning => 'In preparazione';

  @override
  String get hubPlanComingSoon => 'Piano mirato in preparazione';

  @override
  String hubViewNamedPlan(String name) {
    return 'Vedi il piano «$name»';
  }

  @override
  String get hubPhase09Caption =>
      'Appoggia entrambe le mani e solleva in avanti le gambe divaricate.';

  @override
  String get hubPhase10Caption =>
      'Sposta il peso da entrambe le mani a una sola.';

  @override
  String get hubPhase11Caption =>
      'Sostieni tutto il corpo di lato su una mano. La spalla d’appoggio lavora di più.';

  @override
  String get hubPhase12Caption =>
      'Ruota in avanti e scambia la posizione delle gambe a forbice davanti a te.';

  @override
  String get hubPhase13Caption =>
      'Appoggia entrambe le mani dietro di te e porta indietro le gambe divaricate.';

  @override
  String get hubPhase14Caption =>
      'Cambia mano d’appoggio e slancia indietro le gambe distese.';

  @override
  String get hubPhase15Caption =>
      'Appoggiati sull’altra mano e mantieni la V alta.';

  @override
  String get hubPhase16Caption =>
      'Ruota con il busto verso il pavimento e porta indietro le gambe.';

  @override
  String get planTierBeginner => 'Principiante';

  @override
  String get planTierIntermediate => 'Intermedio';

  @override
  String get planTierAdvanced => 'Avanzato';

  @override
  String get planVariantBeginner => 'Principiante';

  @override
  String get planVariantPro => 'Pro';

  @override
  String get planActiveMuscles => 'Muscoli coinvolti';

  @override
  String get planExercises => 'Esercizi';

  @override
  String planDosePerSide(String dose) {
    return '$dose · per lato';
  }

  @override
  String get planTierSummary => 'Principiante · Intermedio · Avanzato';

  @override
  String get plans => 'Piani';

  @override
  String get plansHint => 'Allenamenti mirati e i tuoi programmi';

  @override
  String get plansLastSession => 'Ultima sessione';

  @override
  String get plansContinue => 'Continua';

  @override
  String get plansToday => 'Oggi';

  @override
  String get plansYesterday => 'Ieri';

  @override
  String plansFinishedCount(int completed, int total) {
    return '$completed/$total esercizi';
  }

  @override
  String get plansNewCompactHint => 'Combina gli esercizi abituali';

  @override
  String get plansNewEmptyHint => 'Raggruppa gli esercizi che fai più spesso';

  @override
  String get plansAnglesTitle => 'Angoli difficili del flare';

  @override
  String get plansAnglesDescription =>
      'Migliora la stabilità nelle fasi più impegnative.';

  @override
  String get plansMusclesTitle => 'Gruppi muscolari da rinforzare';

  @override
  String get plansMusclesDescription =>
      'Zone sottoposte al carico maggiore nel flare.';

  @override
  String plansSeeAll(int count) {
    return 'Tutti e $count';
  }

  @override
  String get plansOneHandSupport => 'Appoggio su una mano';

  @override
  String get plansTwoHandSupport => 'Appoggio su due mani';

  @override
  String get plansThreeLevels => '3 livelli';

  @override
  String get plansAiTitle => 'Programma con IA';

  @override
  String get plansAiHint => 'Scegli luogo, durata e gruppo muscolare.';

  @override
  String get plansAiUnavailable => 'IA non disponibile';

  @override
  String get plansReady => 'Serie pronte';

  @override
  String get plansMine => 'I miei piani';

  @override
  String get planNew => 'Nuovo piano';

  @override
  String get planNewHint =>
      'Raggruppa gli esercizi che ripeti e avviali con un tocco';

  @override
  String planMeta(int count, int minutes) {
    return '$count esercizi · circa $minutes min';
  }

  @override
  String get planStart => 'Inizia';

  @override
  String get planSaveAsMine => 'Salva come mio piano';

  @override
  String get premiumCopyRoutine => 'Copia piano';

  @override
  String get planSaved => 'Salvato in I miei piani';

  @override
  String get planEdit => 'Modifica';

  @override
  String get planDelete => 'Elimina piano';

  @override
  String get planDeleted => 'Piano eliminato';

  @override
  String get planNameHint => 'Nome del piano';

  @override
  String get planDefaultName => 'La mia sessione';

  @override
  String get planAddDrills => 'Aggiungi esercizi';

  @override
  String get planEmptyDrills => 'Ancora nessun esercizio. Aggiungine qualcuno';

  @override
  String get planSave => 'Salva';

  @override
  String get planAddTo => 'Aggiungi a un piano';

  @override
  String planAddedTo(String name) {
    return 'Aggiunto a «$name»';
  }

  @override
  String get planNewWith => 'Nuovo piano con questo esercizio';

  @override
  String get planNext => 'Avanti';

  @override
  String get planSkip => 'Salta';

  @override
  String get planAllDone => 'Serie completata';

  @override
  String get pickerSearchHint => 'Cerca esercizi';

  @override
  String pickerResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count esercizi in totale',
      one: '1 esercizio in totale',
    );
    return '$_temp0';
  }

  @override
  String get pickerNoResults => 'Nessun esercizio corrispondente';

  @override
  String pickerPrimaryMuscles(String muscles) {
    return 'Muscoli principali: $muscles';
  }

  @override
  String get pickerTitle => 'Scegli esercizi';

  @override
  String pickerSelected(int count) {
    return '$count selezionati';
  }

  @override
  String get planReorderHint => 'Trascina la maniglia per riordinare';

  @override
  String get planRemoveDrill => 'Togli dal piano';

  @override
  String get presetWarmup => 'Riscaldamento';

  @override
  String get presetWarmupLine =>
      'Sveglia polsi e scapole prima di ogni sessione';

  @override
  String get presetSupport => 'Appoggio sulle braccia';

  @override
  String get presetSupportLine => 'Tieni il pavimento, resta stabile';

  @override
  String get presetCore => 'Compressione del core';

  @override
  String get presetCoreLine => 'Alza il bacino, raccogli le gambe';

  @override
  String get presetLegs => 'Cerchi di gambe';

  @override
  String get presetLegsLine => 'Apri le gambe e ruotale ampie';

  @override
  String get presetSide => 'Appoggio laterale';

  @override
  String get presetSideLine => 'Plank laterale stabile, spalla ferma al cambio';

  @override
  String get presetFlare => 'Catena completa del flare';

  @override
  String get presetFlareLine => 'Tutti i gruppi chiave del flare in una serie';

  @override
  String get planUpNext => 'Prossimo';

  @override
  String planDrillCount(int count) {
    return '$count esercizi';
  }

  @override
  String get settingsHint => 'Aspetto, riproduzione, qualità';

  @override
  String get planRunEnded => 'Sessione terminata';

  @override
  String get trainerSoundOn => 'Attiva voce e suoni';

  @override
  String get trainerSoundOff => 'Disattiva voce e suoni';

  @override
  String get filterAction => 'Filtra';

  @override
  String get filterReset => 'Reimposta';

  @override
  String filterShowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mostra $count esercizi',
      one: 'Mostra 1 esercizio',
    );
    return '$_temp0';
  }

  @override
  String get filterScene => 'Ambiente';

  @override
  String get filterSection => 'Area';

  @override
  String get pickerAdded => 'Aggiunto';

  @override
  String get recordsStreakUnit => 'giorni di fila';

  @override
  String get recordsSessions => 'Sessioni';

  @override
  String get recordsMinutes => 'Minuti';

  @override
  String get recordsDays => 'Giorni di allenamento';

  @override
  String get recordsThisWeek => 'Questa settimana';

  @override
  String get recordsHeatmap => 'Ultime 16 settimane';

  @override
  String get recordsMilestones => 'Traguardi';

  @override
  String milestoneDays(int count) {
    return '$count giorni di fila';
  }

  @override
  String milestoneLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mancano $count giorni',
      one: 'Manca 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String milestoneEarned(String date) {
    return 'Raggiunto il $date';
  }

  @override
  String get milestoneLocked => 'Bloccato';

  @override
  String milestoneUnlocked(int count) {
    return 'Traguardo sbloccato: $count giorni di fila';
  }

  @override
  String get recordsEmptyTitle => 'Ancora nessuna sessione';

  @override
  String get recordsEmptyAction => 'Prova il primo esercizio';

  @override
  String get heatLess => 'Meno';

  @override
  String get heatMore => 'Più';

  @override
  String pickerAddCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aggiungi $count esercizi',
      one: 'Aggiungi 1 esercizio',
    );
    return '$_temp0';
  }

  @override
  String libraryDose(int sets, String amount) {
    return '$sets serie × $amount';
  }

  @override
  String get planEquipmentNeeded => 'Serve:';

  @override
  String planEquipmentNameForId(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'mat': 'Tappetino',
      'chair': 'Sedia',
      'band': 'Elastico di resistenza',
      'dumbbell': 'Manubrio',
      'wall': 'Parete',
      'cable': 'Macchina ai cavi',
      'block': 'Blocco da yoga',
      'pullup_bar': 'Sbarra per trazioni',
      'parallettes': 'Parallele basse',
      'dip_bars': 'Parallele per dip',
      'slider': 'Dischi scorrevoli',
      'rings': 'Anelli da ginnastica',
      'landmine': 'Supporto landmine',
      'swiss_ball': 'Palla da ginnastica',
      'roman_chair': 'Panca romana',
      'kettlebell': 'Kettlebell',
      'reverse_hyper': 'Macchina per iperestensioni inverse',
      'ghd': 'Panca per glutei e femorali',
      'hip_abductor_machine': 'Macchina per abduttori',
      'leg_extension_machine': 'Macchina per estensione delle gambe',
      'foam_roller': 'Rullo in schiuma',
      'towel': 'Asciugamano',
      'doorframe': 'Stipite della porta',
      'bench': 'Panca da allenamento',
      'barbell': 'Bilanciere',
      'clamp_pad': 'Cuscinetto piccolo',
      'door_anchor': 'Ancoraggio per porta',
      'ankle_strap': 'Cavigliera',
      'countertop': 'Piano di lavoro stabile',
      'ab_wheel': 'Ruota per addominali',
      'stable_table': 'Tavolo stabile',
      'sofa_bed_anchor': 'Punto di ancoraggio su un divano o letto stabile',
      'stairs': 'Scale',
      'table': 'Tavolo o piano di lavoro',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get warmupCooldownHeading => 'Prima e dopo';

  @override
  String get preWorkoutWarmup => 'Riscaldamento';

  @override
  String get warmupStretch => 'Stretching pre-allenamento';

  @override
  String get warmupActivation => 'Attivazione muscolare';

  @override
  String get noWarmupDrills =>
      'Nessun esercizio di riscaldamento disponibile al momento';

  @override
  String get postWorkoutStretch => 'Dopo l’allenamento';

  @override
  String preWorkoutWarmupPrompt(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return 'Non hai fatto il riscaldamento? $minutesString min di ';
  }

  @override
  String planCirclesInBothDirections(int count) {
    return '$count cerchi per direzione e lato';
  }

  @override
  String get planCircleClockwise => 'Senso orario';

  @override
  String get planCircleCounterclockwise => 'Senso antiorario';

  @override
  String planPeakHold(int seconds) {
    return 'Tieni in alto per $seconds s';
  }

  @override
  String get continuePostWorkoutStretch =>
      'Continua con la routine dopo l’allenamento';

  @override
  String get cooldownPlanCardSubtitle => '3 livelli · Corpo libero';

  @override
  String get cooldownStrengtheningHeading => 'A Potenziamento mirato';

  @override
  String get cooldownStretchHeading => 'B Stretching di tutto il corpo';

  @override
  String get skipCooldownStrengthening =>
      'Salta il potenziamento e passa allo stretching';

  @override
  String get cooldownStrengtheningAdvice =>
      'Fallo 2–3 volte alla settimana a giorni alterni. Salta il potenziamento se oggi hai già allenato la parte superiore del corpo o se senti dolore ai polsi.';

  @override
  String cooldownStrengtheningRounds(int rounds) {
    return '$rounds giri';
  }

  @override
  String cooldownStrengtheningRest(int seconds, int roundSeconds) {
    return '$seconds s tra gli esercizi · $roundSeconds s tra i giri';
  }

  @override
  String cooldownSecondsRange(int min, int max) {
    return '$min–$max sec';
  }

  @override
  String cooldownRepsRange(int min, int max) {
    return '$min–$max ripetizioni';
  }

  @override
  String cooldownRepsPerPosition(int reps) {
    return '$reps ripetizioni per posizione';
  }

  @override
  String cooldownPnfSeconds(int seconds) {
    return '$seconds s di PNF';
  }

  @override
  String bodyweightPlanMinutes(int minutes) {
    return '$minutes min · Corpo libero';
  }

  @override
  String get temporaryPlanDemo => 'Demo temporanea';
}
