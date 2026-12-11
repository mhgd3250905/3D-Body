// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get premiumPreviewBadge => 'FLARE PRO';

  @override
  String get premiumPreviewSubscribe => 'Flare Pro freischalten';

  @override
  String get premiumPreviewFooter =>
      'Training, Verlauf und eigene Pläne freischalten.';

  @override
  String get premiumPreviewBenefitStreak => 'Trainingsserie';

  @override
  String get premiumPreviewBenefitMilestones => 'Meilensteine';

  @override
  String get premiumPreviewBenefitDuration => 'Trainingsdauer';

  @override
  String get premiumPreviewBenefitActions => 'Übungsauswahl';

  @override
  String get premiumPreviewBenefitSets => 'Flexible Sätze';

  @override
  String get premiumPreviewBenefitSaves => 'Unbegrenzt speichern';

  @override
  String get premiumPreviewBenefitVoice => 'Audio-Timer';

  @override
  String get premiumPreviewBenefitDemos => 'Übungsdemos';

  @override
  String get premiumPreviewBenefitLogging => 'Automatisch erfassen';

  @override
  String get premiumPreviewRecordsTitle => 'Zeichne jedes Training auf';

  @override
  String get premiumPreviewRecordsHighlight => 'jedes';

  @override
  String get premiumPreviewRecordsDescription =>
      'Trainingsdauer, Serien und Meilensteine werden automatisch gespeichert. So siehst du deine Fortschritte auf einen Blick.';

  @override
  String get premiumPreviewPlanEditorTitle =>
      'Stell deinen eigenen Plan zusammen';

  @override
  String get premiumPreviewPlanEditorHighlight => 'eigenen';

  @override
  String get premiumPreviewPlanEditorDescription =>
      'Wähle Übungen, passe die Sätze an und speichere deinen persönlichen Trainingsplan.';

  @override
  String get premiumPreviewTrainingTitle => 'Trainiere mit, jeder Satz zählt';

  @override
  String get premiumPreviewTrainingHighlight => 'jeder Satz';

  @override
  String get premiumPreviewTrainingDescription =>
      'Trainiere mit Audio-Timing und Übungsvideos. Dein Training wird am Ende automatisch gespeichert.';

  @override
  String premiumConditionalTrial(int days) {
    return 'Bei Berechtigung $days Tage gratis testen';
  }

  @override
  String premiumSubscribeAt(String price) {
    return 'Abonnieren für $price';
  }

  @override
  String premiumTrialOffer(int days) {
    return '$days Tage gratis testen';
  }

  @override
  String premiumPlanSummary(int count) {
    return '$count Pläne für jede Phase des Flare';
  }

  @override
  String get premiumAngleCount => 'Wichtige Winkel';

  @override
  String get premiumMuscleCount => 'Muskelgruppen';

  @override
  String get premiumLevelCount => 'Stufen';

  @override
  String get premiumVoiceTitle => 'Sprachführung und 3D-Demos';

  @override
  String get premiumVoiceDescription =>
      'Hinweise zu Wiederholungen, Seitenwechsel und Pausen';

  @override
  String get premiumCustomDescription =>
      'Erstelle einen Plan aus deinen Lieblingsübungen';

  @override
  String get premiumPerYear => '/Jahr';

  @override
  String get premiumPerMonth => '/Monat';

  @override
  String premiumStoreOffline(String store) {
    return '$store ist nicht erreichbar. Es gelten die Preise im Store.';
  }

  @override
  String premiumStoreRetryFailed(String store) {
    return '$store ist weiterhin nicht erreichbar. Versuche es später erneut.';
  }

  @override
  String premiumTrialRenewal(String price, String store) {
    return 'Nach der Testphase verlängert sich das Abo für $price. Jederzeit in $store kündbar.';
  }

  @override
  String premiumPaidRenewal(String price, String store) {
    return 'Das Abo verlängert sich für $price. Jederzeit in $store kündbar.';
  }

  @override
  String premiumStoreRenewal(String store) {
    return 'Das Abo verlängert sich automatisch. Kündigung in $store.';
  }

  @override
  String get premiumTitle => 'Flare Premium freischalten';

  @override
  String get premiumSubtitle => 'Gestalte dein eigenes Training';

  @override
  String get premiumAiCoach => 'Jeden Trainingsplan jederzeit starten';

  @override
  String get premiumAiPlans =>
      'Pläne nach Winkel und Muskelgruppe in drei Schwierigkeitsstufen';

  @override
  String get premiumCustomWorkouts => 'Unbegrenzt eigene Workouts';

  @override
  String get premiumMonthly => 'Monatlich';

  @override
  String get premiumYearly => 'Jährlich';

  @override
  String premiumMonthlyEstimate(String price) {
    return 'Ca. $price/Monat';
  }

  @override
  String premiumSavings(int percent) {
    return '$percent % sparen';
  }

  @override
  String premiumTrial(int days) {
    return '$days Tage kostenlos testen';
  }

  @override
  String get premiumSubscribe => 'Abonnieren';

  @override
  String get premiumDisclosure =>
      'Das Abo verlängert sich automatisch. Du kannst es jederzeit in Google Play kündigen. Kündigst du vor Ende der Testphase, entstehen keine Kosten.';

  @override
  String get premiumRestore => 'Käufe wiederherstellen';

  @override
  String get premiumTerms => 'Nutzungsbedingungen';

  @override
  String get premiumPrivacy => 'Datenschutzerklärung';

  @override
  String get premiumStatus => 'Flare Premium';

  @override
  String get premiumActive => 'Mitgliedschaft aktiv';

  @override
  String get premiumInactive => 'Keine aktive Mitgliedschaft';

  @override
  String get premiumManage => 'Abo verwalten';

  @override
  String get premiumUnavailable =>
      'Der Store ist nicht erreichbar. Versuche es erneut.';

  @override
  String get premiumInviteEntry => 'Einladungscode eingeben';

  @override
  String get premiumInviteRedeem => 'Einlösen';

  @override
  String premiumInviteActive(String date) {
    return 'Testzugang per Einladung · Läuft am $date ab';
  }

  @override
  String get premiumInviteFree =>
      'Der kostenlose Zugang endet automatisch und verlängert sich nicht.';

  @override
  String get premiumInviteInvalid =>
      'Dieser Einladungscode konnte nicht eingelöst werden.';

  @override
  String get premiumInviteAlreadyUsed =>
      'Du hast diesen Einladungscode bereits eingelöst.';

  @override
  String get premiumInvitePending =>
      'Deine Einladung wird verarbeitet. Versuche es in Kürze mit demselben Code erneut.';

  @override
  String get premiumInviteRateLimited =>
      'Zu viele Versuche. Versuche es später erneut.';

  @override
  String get premiumInviteUnavailable =>
      'Einladungscodes können derzeit nicht eingelöst werden. Versuche es später erneut.';

  @override
  String get premiumRestoreEmpty => 'Kein aktives Abo gefunden.';

  @override
  String premiumQuota(int limit) {
    return 'Du hast heute alle $limit KI-Anfragen verbraucht. Versuche es morgen erneut.';
  }

  @override
  String get premiumRateLimit =>
      'Zu viele Anfragen. Versuche es gleich noch einmal.';

  @override
  String get premiumAiDisclaimer =>
      'KI-Vorschläge dienen nur zur Orientierung und sind kein ärztlicher Rat.';

  @override
  String get actorBodyLabel => 'Thomas-Figur';

  @override
  String get actorBodyOriginal => 'Comic-Trainer';

  @override
  String get actorBodyTraining => 'Trainingsfigur';

  @override
  String get actorBodyShadow => 'Schatten';

  @override
  String get actorBodyChrome => 'Silberflügel';

  @override
  String get actorBodyStreet => 'Street';

  @override
  String get actorBodyRobot => 'Mecha';

  @override
  String get actorBodyCyber => 'Cyber-Silber';

  @override
  String get appName => 'Flare Thomas';

  @override
  String get flareStraightLegs => 'Flare (gestreckte Beine)';

  @override
  String get tagline => 'Verstehe die Bewegung. Trainiere jeden Schritt.';

  @override
  String get watch => 'Bewegung';

  @override
  String get library => 'Training';

  @override
  String get path => 'Lernpfad';

  @override
  String get progress => 'Verlauf';

  @override
  String get settings => 'Einstellungen';

  @override
  String get motionBrand => 'Flare · Thomas-Assistent';

  @override
  String get more => 'Mehr';

  @override
  String get timeline => 'Bewegungsablauf';

  @override
  String get phaseLabel => 'Bewegungsphase';

  @override
  String get viewLabel => 'Ansicht';

  @override
  String get switchToMuscles => 'Stehendes Muskelmodell anzeigen';

  @override
  String get switchToMotion => 'Thomas in Bewegung anzeigen';

  @override
  String get fullLoop => 'Vollständiger Ablauf · 8 Phasen';

  @override
  String get practiceLoop => 'Diese Phase wiederholen';

  @override
  String get restoreLoop => 'Vollständigen Ablauf wiederherstellen';

  @override
  String get play => 'Abspielen';

  @override
  String get pause => 'Pausieren';

  @override
  String get resume => 'Fortsetzen';

  @override
  String get resetView => 'Ansicht zurücksetzen';

  @override
  String get front => 'Vorne';

  @override
  String get back => 'Hinten';

  @override
  String get goBack => 'Zurück';

  @override
  String get side => 'Seite';

  @override
  String get homeGoToTraining => 'Zum Training';

  @override
  String get loadingScene => '3D-Bewegung wird vorbereitet…';

  @override
  String get sceneFailed =>
      'Die 3D-Ansicht ist vorübergehend nicht verfügbar. Öffne die Bewegungsseite erneut.';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get muscles => 'Muskeln in dieser Phase';

  @override
  String get primary => 'Hauptfunktion';

  @override
  String get secondary => 'Unterstützende Funktion';

  @override
  String get teachingNote =>
      'Farbige Bereiche zeigen didaktische Positionen. Sie stellen weder EMG-Aktivität noch Muskelkraft oder exakte Muskelgrenzen dar.';

  @override
  String get deepNote => 'Schraffuren markieren die Position tiefer Muskeln.';

  @override
  String get deepMotionNote =>
      'Die Hervorhebung markiert die Position eines tiefer liegenden Muskels.';

  @override
  String get bothSides => 'Beide Seiten';

  @override
  String get leftSide => 'Linke Seite';

  @override
  String get rightSide => 'Rechte Seite';

  @override
  String get whyHere => 'Funktion in dieser Phase';

  @override
  String get relatedDrills => 'Gezielte Übungen';

  @override
  String get sourceNote => 'Hinweise zu Modell und didaktischen Positionen';

  @override
  String get returnToMotion => 'Zum selben Zeitpunkt zurückkehren';

  @override
  String get addToday => 'Zum heutigen Training hinzufügen';

  @override
  String get addedToday => 'Zum heutigen Training hinzugefügt';

  @override
  String get tierA => 'A Eigengewicht';

  @override
  String get tierB => 'B Heimtrainingsgeräte';

  @override
  String get tierC => 'C Fitnessstudio';

  @override
  String get all => 'Alle';

  @override
  String get supportSection => 'Schulter- und Armstütz';

  @override
  String get coreSection => 'Rumpfkoordination';

  @override
  String get legsSection => 'Hüft- und Beinschwung';

  @override
  String get searchDrills => 'Übungen oder Muskeln suchen';

  @override
  String get libraryCount => '51 Übungen · 17 Muskelgruppen';

  @override
  String get noResults =>
      'Keine passenden Übungen gefunden. Suche nach etwas anderem.';

  @override
  String get illustration => 'Übungsdemonstration';

  @override
  String get dose => 'Sätze und Zeit';

  @override
  String get equipment => 'Ausrüstung';

  @override
  String get cues => 'Technikhinweise';

  @override
  String get mistake => 'Häufige Fehler';

  @override
  String get drillWhy => 'Warum diese Übung?';

  @override
  String get safety => 'Sicherheit';

  @override
  String get startTimer => 'Training starten';

  @override
  String get today => 'Heutiges Training';

  @override
  String get todayEmpty =>
      'Füge über die Muskeldetails oder die Bibliothek Übungen für das heutige Training hinzu';

  @override
  String get remove => 'Aus dem heutigen Training entfernen';

  @override
  String get clearMuscleFilter => 'Muskelfilter löschen';

  @override
  String get countdown => 'Mach dich bereit';

  @override
  String get work => 'Training';

  @override
  String get rest => 'Pause zwischen den Sätzen';

  @override
  String get switchSide => 'Seite wechseln';

  @override
  String get finished => 'Training abgeschlossen';

  @override
  String get abandoned => 'Training beendet';

  @override
  String get paused => 'Pausiert';

  @override
  String get start => 'Starten';

  @override
  String get completeSet => 'Satz abschließen';

  @override
  String get skipRest => 'Pause beenden';

  @override
  String get addRest => '+15 Sek. Pause';

  @override
  String get saved => 'Auf diesem Gerät gespeichert';

  @override
  String get saving => 'Wird gespeichert…';

  @override
  String get saveFailed =>
      'Speichern nicht abgeschlossen. Diese Einheit ist noch verfügbar. Versuche es erneut.';

  @override
  String get storageReadFailed =>
      'Lokale Einträge sind vorübergehend nicht verfügbar. Deine ursprünglichen Daten bleiben erhalten.';

  @override
  String get done => 'Fertig';

  @override
  String get manualMode =>
      'Folge der Übungsanleitung und bestätige jeden Satz manuell';

  @override
  String get backgroundPause =>
      'Das Training pausiert, wenn die App im Hintergrund ist. Tippe nach deiner Rückkehr auf Fortsetzen.';

  @override
  String setsLabel(int current, int total) {
    return 'Satz $current von $total';
  }

  @override
  String countLabel(int count) {
    return '$count Wiederholungen';
  }

  @override
  String secondsLabel(int seconds) {
    return '$seconds Sek.';
  }

  @override
  String stageLabel(int stage) {
    return 'Stufe $stage';
  }

  @override
  String get courseDraft =>
      'Entwurf des Lernpfads · 18 Lektionen. Lektionen und Selbsteinschätzungskriterien müssen noch von einem Trainer geprüft werden. Der Abschluss bedeutet nicht automatisch, dass du die Bewegung beherrschst.';

  @override
  String get locked =>
      'Wird nach den Lektionen und der Selbsteinschätzung der vorherigen Stufe freigeschaltet';

  @override
  String get current => 'Aktuelle Stufe';

  @override
  String get passed => 'Abgeschlossen';

  @override
  String get lessons => 'Lektionen';

  @override
  String get gate => 'Selbsteinschätzung der Stufe';

  @override
  String get selfReport => 'Selbstauskunft; keine KI-Bewertung';

  @override
  String get confirmGate => 'Ich habe die Übung schmerzfrei abgeschlossen';

  @override
  String get markLesson => 'Lektion als geübt markieren';

  @override
  String get lessonCompleted => 'Übung erfasst';

  @override
  String get watchPhases => 'Zugehörige Bewegung ansehen';

  @override
  String get suggestedDrills => 'Übungen zu dieser Lektion';

  @override
  String get assessment => 'Einstiegs-Selbsteinschätzung';

  @override
  String get assessmentNote =>
      'Wähle anhand deiner letzten tatsächlichen Leistung. Das dient nur zur Wahl eines Startpunkts. Bei Beschwerden am Handgelenk beginne mit Stufe 1. Dies ist keine Leistungs- oder medizinische Beurteilung.';

  @override
  String get wristTest => 'Handgelenkstreckung';

  @override
  String get compressionTest => 'Gestrecktes Beinheben';

  @override
  String get supportTest => 'L-Sitz';

  @override
  String get dipsTest => 'Kontrollierte Dips';

  @override
  String get hipTest => 'Hüftöffnung im Grätschsitz';

  @override
  String get dipsGrade1 => '0–3 Wiederholungen · Einstieg';

  @override
  String get dipsGrade2 => '4–7 Wiederholungen · Grundstufe';

  @override
  String get dipsGrade3 => '8–12 Wiederholungen · Gut';

  @override
  String get dipsGrade4 => '13 oder mehr · Sehr gut';

  @override
  String get grade1 => 'Nicht abgeschlossen / Beschwerden';

  @override
  String get grade2 => 'Grundübungen sind möglich';

  @override
  String get grade3 => 'Stabile Ausführung; weiter üben';

  @override
  String get grade4 => 'Leicht ausgeführt; bereit für den nächsten Schritt';

  @override
  String get gradeShort1 => 'Noch nicht';

  @override
  String get gradeShort2 => 'Möglich';

  @override
  String get gradeShort3 => 'Stabil';

  @override
  String get gradeShort4 => 'Leicht';

  @override
  String get dipsShort1 => '0–3';

  @override
  String get dipsShort2 => '4–7';

  @override
  String get dipsShort3 => '8–12';

  @override
  String get dipsShort4 => '13+';

  @override
  String get saveAssessment => 'Selbsteingeschätzten Startpunkt speichern';

  @override
  String get skipAssessment => 'Mit den Grundlagen beginnen';

  @override
  String get assessmentSaved =>
      'Selbsteinschätzung auf diesem Gerät gespeichert';

  @override
  String get welcomeTitle => 'Teile eine ganze Drehung in klare Schritte';

  @override
  String get welcomeBody =>
      'Drehe ein echtes 3D-Modell, pausiere zur Auswahl von Muskeln und öffne eine passende Übung. Bewegungen, Abbildungen und Einträge bleiben auf diesem Gerät und funktionieren offline.';

  @override
  String get welcomeStep1 => 'Ansehen · Zeitlupe und acht Phasen';

  @override
  String get welcomeStep2 => 'Verstehen · Muskelrollen in jeder Haltung';

  @override
  String get welcomeStep3 => 'Trainieren · Sätze, Timer und lokale Einträge';

  @override
  String get safetyBody =>
      'Wärme zuerst Handgelenke und Schultern auf. Trainiere innerhalb deiner Fähigkeiten und pausiere bei Schmerzen oder Schwindel. Wähle für deine erste vollständige Drehung einen geeigneten Ort und bitte eine erfahrene Person, dich zu begleiten. Diese Inhalte erklären Bewegungen und stellen keine Diagnose.';

  @override
  String get ackSafety => 'Ich habe die Sicherheitshinweise verstanden';

  @override
  String get enterApp => '3D-Bewegung öffnen';

  @override
  String get history => 'Verlauf';

  @override
  String get historyEmpty =>
      'Schließe eine zeitgesteuerte Trainingseinheit ab, damit sie hier erscheint';

  @override
  String get sessionCount => 'Trainingseinheiten';

  @override
  String get activeMinutes => 'Trainingsminuten';

  @override
  String get lessonCount => 'Geübte Lektionen';

  @override
  String get incomplete => 'Unvollständig';

  @override
  String get painFlag => 'Beschwerden erfasst';

  @override
  String get aboutTitle => 'Über Flare';

  @override
  String get aboutBody =>
      'Lokale Entwicklungsversion 1.0.0. Sieh dir einen Thomas-Flare an, lerne die Muskelrollen in den einzelnen Phasen kennen, wähle passende Übungen und erfasse dein Training. Bewegung, Medien und Trainingseinträge sind offline verfügbar.';

  @override
  String get privacyTitle => 'Lokale Daten und Datenschutz';

  @override
  String get privacyBody =>
      'Einstellungen, deine Pläne, Selbsteinschätzungen und Trainingseinträge werden nur auf diesem Gerät gespeichert. Modelle und Medien sind Teil der App; es werden keine Daten an einen Server übertragen. Daten in der Browser-Vorschau gehören zu diesem Browser. Exportiere vor einem Gerätewechsel oder einer Neuinstallation eine Sicherung.';

  @override
  String get creditsTitle => 'Quellen für Modelle und Medien';

  @override
  String get creditsBody =>
      'Snow Rig © Blender Foundation · CC BY 4.0; Kleidung, Materialien und Animation geändert. Human Base Meshes · Blender Studio und Community-Beitragende · CC0. Three.js · MIT. Farbige Bereiche am Modell sind didaktische Felder und ersetzen keine fehlenden BodyParts3D-Anatomiemeshes. Übungs- und Markenbilder stammen vom Nutzer; die Lizenzen müssen vor einer Veröffentlichung noch geprüft werden.';

  @override
  String get speedLabel => 'Standardtempo';

  @override
  String get qualityLabel => 'Bildqualität';

  @override
  String get balanced => 'Ausgewogen';

  @override
  String get battery => 'Energiesparen';

  @override
  String get high => 'Hoch';

  @override
  String get exportBackup => 'Lokale Sicherung kopieren';

  @override
  String get backupCopied =>
      'Sicherung kopiert. Speichere sie in einer Datei deiner Wahl.';

  @override
  String get contentDraftNote =>
      'Übungen sind didaktische Vorschläge. Abbildungen ersetzen nicht die jeweilige Übungsanleitung.';

  @override
  String get close => 'Schließen';

  @override
  String pausedAt(String time) {
    return 'Pausiert bei $time Sek.';
  }

  @override
  String phaseHeading(String source, String name) {
    return '$source · $name';
  }

  @override
  String get primaryShort => 'Hauptmuskel';

  @override
  String get secondaryShort => 'Unterstützend';

  @override
  String get together => 'Gemeinsam aktiv';

  @override
  String get assistMuscles => 'Unterstützende Muskeln';

  @override
  String get sceneNone => 'Ohne Geräte';

  @override
  String get sceneHome => 'Zu Hause';

  @override
  String get sceneGym => 'Fitnessstudio';

  @override
  String get sceneNoneHint => 'Eigengewicht, überall';

  @override
  String get sceneHomeHint =>
      'Widerstandsbänder, Kurzhanteln und weitere Heimtrainingsgeräte';

  @override
  String get sceneGymHint => 'Maschinen und freie Gewichte';

  @override
  String get chooseScene => 'Wähle eine Trainingsumgebung';

  @override
  String trainGroup(String name) {
    return 'Trainiere $name';
  }

  @override
  String moreCount(int count) {
    return '+$count';
  }

  @override
  String get deepMotionHint => 'Tiefer Muskel · Farbe markiert seine Position';

  @override
  String get deepMusclesHint =>
      'Tiefer Muskel · Schraffur markiert seine Position';

  @override
  String get noDrillForTier =>
      'Für diesen Muskel sind auf dieser Ausstattungsstufe keine Übungen verfügbar';

  @override
  String get brandEyebrow => 'FLARE';

  @override
  String get welcomeHeadline => 'Thomas-Flare';

  @override
  String get welcomeLine =>
      'Verfolge die Bewegung und sieh, welche Muskeln in jedem Moment arbeiten.';

  @override
  String get startApp => 'Los geht’s';

  @override
  String get welcomeFootPrefix =>
      'Wenn du fortfährst, bestätigst du, dass du Folgendes gelesen hast:';

  @override
  String get safetySheetEyebrow => 'Vor dem Training';

  @override
  String get safetySheetTitle => 'Drei wichtige Hinweise';

  @override
  String get safetyRule1 => 'Wärme zuerst deine Handgelenke auf';

  @override
  String get safetyRule1Note =>
      'Bewege vor dem Training deine Handgelenke und Schulterblätter.';

  @override
  String get safetyRule2 =>
      'Bei stechendem Schmerz, Taubheit oder Schwindel aufhören';

  @override
  String get safetyRule2Note =>
      'Muskelanstrengung ist in Ordnung; Schmerzen nicht';

  @override
  String get safetyRule3 => 'Hier werden Bewegungen vermittelt';

  @override
  String get safetyRule3Note =>
      'Dies ersetzt weder Trainer noch Arzt oder Rehabilitation. Lass dich bei deiner ersten vollständigen Drehung begleiten.';

  @override
  String get gotIt => 'Verstanden';

  @override
  String get startWithAssessment => 'Mit einer Selbsteinschätzung beginnen';

  @override
  String get libraryHint => 'Übungen nach Muskelgruppe finden';

  @override
  String moreProgressHint(int count) {
    return '$count Tage diese Woche';
  }

  @override
  String get playbackSpeed => 'Wiedergabegeschwindigkeit';

  @override
  String phaseMoment(String source) {
    return '$source · Hauptmuskeln in diesem Moment';
  }

  @override
  String othersInvolved(String names) {
    return 'Ebenfalls beteiligt · $names';
  }

  @override
  String groupCount(int count) {
    return 'und $count Gruppen';
  }

  @override
  String get allSections => 'Alle Bereiche';

  @override
  String get search => 'Suchen';

  @override
  String get closeSearch => 'Suche schließen';

  @override
  String get clearSearch => 'Suche löschen';

  @override
  String get spec => 'Dosierung';

  @override
  String get moreCuesAndSafety =>
      'Weitere Hinweise, häufige Fehler und Sicherheit';

  @override
  String get addTodayShort => 'Heute hinzufügen';

  @override
  String get secondsUnit => 'Sek.';

  @override
  String get painStopShort => 'Bei Beschwerden Training beenden';

  @override
  String get pathTitle => 'Lernpfad';

  @override
  String continueLesson(String title) {
    return 'Weiter · $title';
  }

  @override
  String get allDone => 'Alles abgeschlossen';

  @override
  String get confirmStageGates => 'Noch zu bestätigen · Stufenanforderungen';

  @override
  String get stageGates => 'Selbsteinschätzung der Stufe · Selbstauskunft';

  @override
  String get weekDays => 'Trainingstage diese Woche';

  @override
  String get streak => 'Tage in Folge';

  @override
  String get recent => 'Zuletzt';

  @override
  String get weekdayLabels => 'Mo,Di,Mi,Do,Fr,Sa,So';

  @override
  String get todayLabel => 'Heute';

  @override
  String get completed => 'Abgeschlossen';

  @override
  String get playbackGroup => 'Wiedergabe';

  @override
  String get otherGroup => 'Sonstiges';

  @override
  String get aboutFlare => 'Über Flare';

  @override
  String get aboutHint => 'Version, Quellen und Lizenzen, lokale Daten';

  @override
  String get safetyHint => 'Drei Hinweise vor dem Training';

  @override
  String get teachingTitle => 'Didaktische Hinweise';

  @override
  String get licenses => 'Open-Source-Lizenzen';

  @override
  String minutesShort(int count) {
    return '$count Min.';
  }

  @override
  String get lessonPhases => 'Zugehörige Bewegungsphasen';

  @override
  String phasesShort(String list) {
    return 'Phasen $list';
  }

  @override
  String get appearanceGroup => 'Darstellung';

  @override
  String get appearanceLabel => 'Design';

  @override
  String get themeSystem => 'System';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeLight => 'Hell';

  @override
  String get sceneLoading => '3D-Bewegung wird geladen';

  @override
  String get endSessionTitle => 'Diese Einheit beenden?';

  @override
  String get endSessionBody =>
      'Der abgeschlossene Teil wird als unvollständiger Eintrag gespeichert.';

  @override
  String get endSessionConfirm => 'Beenden und speichern';

  @override
  String get keepTraining => 'Weiter trainieren';

  @override
  String get removedFromToday => 'Aus dem heutigen Training entfernt';

  @override
  String get undo => 'Rückgängig';

  @override
  String get addedTodayToast => 'Zum heutigen Training hinzugefügt';

  @override
  String trainedOn(String day) {
    return 'Trainiert · $day';
  }

  @override
  String notTrainedOn(String day) {
    return 'Nicht trainiert · $day';
  }

  @override
  String get drillDemo => 'Übungsdemo ansehen';

  @override
  String get demoReplay => 'Erneut abspielen';

  @override
  String get demoSeek => 'Wiedergabeposition';

  @override
  String get demoSpeed => 'Demogeschwindigkeit';

  @override
  String get demoFailed =>
      'Das Video ist vorübergehend nicht verfügbar. Versuche es erneut.';

  @override
  String get demoPaused => 'Training pausiert; Demo ebenfalls pausiert';

  @override
  String get languageLabel => 'Sprache';

  @override
  String get languageSystem => 'Systemeinstellung';

  @override
  String get languageTitle => 'App-Sprache';

  @override
  String get sceneAccessibleTitle => '3D-Bewegung: Thomas-Flare von Flare';

  @override
  String weekDayLabel(String day) {
    return 'Wochentag $day';
  }

  @override
  String get syncEffort => 'Muskelkarte';

  @override
  String get muscleMap => 'Muskelkarte';

  @override
  String get phaseMapAccessibility =>
      'Mit der Bewegungsphase synchronisierte Muskelkarten von vorn und hinten';

  @override
  String viewGroup(String group) {
    return '$group ansehen';
  }

  @override
  String get reviewFirstPhases =>
      'Phasen 09–11 selbst durchgehen: Sind hinterer Stütz, Gewichtsverlagerung und Seitstütz flüssig?';

  @override
  String get reviewFullLoop =>
      'Den ganzen Ablauf selbst durchgehen: Sind Handwechsel, Beinöffnung und Rhythmus flüssig?';

  @override
  String get wristFlexion => 'Handgelenkbeugung';

  @override
  String get wristExtension => 'Handgelenkstreckung';

  @override
  String get plansByAngle => 'Nach Winkel';

  @override
  String get plansByMuscle => 'Nach Muskelgruppe';

  @override
  String get anglePlanLabel => 'Plan nach Winkel';

  @override
  String get musclePlanLabel => 'Muskelplan';

  @override
  String get angleSupportPlanIntro =>
      'Eine Hand am Boden, Beine im hohen V. Stärke diesen Stütz.';

  @override
  String get deltoidsPlanIntro =>
      'Halte den Körper über einer Hand. Deine Schultern tragen jede Flare-Runde.';

  @override
  String get planTrainingContent => 'Trainingsablauf';

  @override
  String get planMuscleLinkHint => 'Tippe einen Muskel für seinen Plan an';

  @override
  String get planSpecialized => 'Gezielter Plan';

  @override
  String planRestSeconds(int seconds) {
    return '$seconds Sek. Pause';
  }

  @override
  String get planBodyweightSubstitution => 'Variante ohne Geräte';

  @override
  String get planBodyweightScene => 'Ohne Geräte';

  @override
  String get hubAngle => 'Winkel';

  @override
  String get hubMuscle => 'Muskeln';

  @override
  String hubMinutesFrom(int count) {
    return 'Ab $count Min.';
  }

  @override
  String get hubThreeTiers => 'Drei Stufen';

  @override
  String get hubPrimaryMuscles => 'Hauptmuskeln dieser Phase';

  @override
  String get hubSpecializedPlan => 'Gezielter Trainingsplan';

  @override
  String get hubSupportTab => 'Stütz';

  @override
  String get hubCoreTab => 'Rumpf';

  @override
  String get hubLegsTab => 'Beine';

  @override
  String get hubStillPlanning => 'In Vorbereitung';

  @override
  String get hubPlanComingSoon => 'Gezielter Plan in Vorbereitung';

  @override
  String hubViewNamedPlan(String name) {
    return 'Plan „$name“ ansehen';
  }

  @override
  String get hubPhase09Caption =>
      'Stütze dich auf beide Hände und hebe die gespreizten Beine nach vorn.';

  @override
  String get hubPhase10Caption =>
      'Verlagere dein Gewicht von beiden Händen auf eine.';

  @override
  String get hubPhase11Caption =>
      'Stütze den ganzen Körper seitlich auf einer Hand. Die Stützschulter arbeitet am meisten.';

  @override
  String get hubPhase12Caption =>
      'Dreh dich nach vorn und führe die Beine im Scherenwechsel nach vorn.';

  @override
  String get hubPhase13Caption =>
      'Stütze dich hinter dem Körper ab und schwinge die gespreizten Beine zurück.';

  @override
  String get hubPhase14Caption =>
      'Wechsle die Stützhand und schwinge die gestreckten Beine zurück.';

  @override
  String get hubPhase15Caption =>
      'Stütze dich auf die andere Hand und halte das hohe V.';

  @override
  String get hubPhase16Caption =>
      'Dreh dich mit dem Gesicht nach unten und schwinge die Beine nach hinten.';

  @override
  String get planTierBeginner => 'Einsteiger';

  @override
  String get planTierIntermediate => 'Mittelstufe';

  @override
  String get planTierAdvanced => 'Fortgeschritten';

  @override
  String get planVariantBeginner => 'Einsteiger';

  @override
  String get planVariantPro => 'Profi';

  @override
  String get planActiveMuscles => 'Beanspruchte Muskeln';

  @override
  String get planExercises => 'Übungen';

  @override
  String planDosePerSide(String dose) {
    return '$dose · pro Seite';
  }

  @override
  String get planTierSummary => 'Einsteiger · Mittelstufe · Fortgeschritten';

  @override
  String get plans => 'Pläne';

  @override
  String get plansHint => 'Gezieltes Training und eigene Pläne';

  @override
  String get plansLastSession => 'Letztes Training';

  @override
  String get plansContinue => 'Weiter';

  @override
  String get plansToday => 'Heute';

  @override
  String get plansYesterday => 'Gestern';

  @override
  String plansFinishedCount(int completed, int total) {
    return '$completed/$total Übungen';
  }

  @override
  String get plansNewCompactHint => 'Häufige Übungen kombinieren';

  @override
  String get plansNewEmptyHint => 'Kombiniere deine häufigsten Übungen';

  @override
  String get plansAnglesTitle => 'Anspruchsvolle Flare-Positionen';

  @override
  String get plansAnglesDescription =>
      'Trainiere Stabilität in den schwierigsten Phasen.';

  @override
  String get plansMusclesTitle => 'Zu stärkende Muskelgruppen';

  @override
  String get plansMusclesDescription =>
      'Beim Flare besonders belastete Bereiche.';

  @override
  String plansSeeAll(int count) {
    return 'Alle $count';
  }

  @override
  String get plansOneHandSupport => 'Einarmstütz';

  @override
  String get plansTwoHandSupport => 'Zweiarmstütz';

  @override
  String get plansThreeLevels => '3 Stufen';

  @override
  String get plansAiTitle => 'KI-Trainingsplan';

  @override
  String get plansAiHint =>
      'Wähle Umgebung, Dauer und Muskelgruppe für einen gezielten Plan.';

  @override
  String get plansAiUnavailable => 'KI ist nicht verfügbar';

  @override
  String get plansReady => 'Fertige Einheiten';

  @override
  String get plansMine => 'Meine Pläne';

  @override
  String get planNew => 'Neuer Plan';

  @override
  String get planNewHint =>
      'Fasse wiederkehrende Übungen zusammen und starte sie mit einem Tipp';

  @override
  String planMeta(int count, int minutes) {
    return '$count Übungen · ca. $minutes Min.';
  }

  @override
  String get planStart => 'Starten';

  @override
  String get planSaveAsMine => 'Als meinen Plan speichern';

  @override
  String get premiumCopyRoutine => 'Plan kopieren';

  @override
  String get planSaved => 'In Meine Pläne gespeichert';

  @override
  String get planEdit => 'Bearbeiten';

  @override
  String get planDelete => 'Plan löschen';

  @override
  String get planDeleted => 'Plan gelöscht';

  @override
  String get planNameHint => 'Planname';

  @override
  String get planDefaultName => 'Meine Einheit';

  @override
  String get planAddDrills => 'Übungen hinzufügen';

  @override
  String get planEmptyDrills => 'Noch keine Übungen. Füge ein paar hinzu';

  @override
  String get planSave => 'Speichern';

  @override
  String get planAddTo => 'Zu Plan hinzufügen';

  @override
  String planAddedTo(String name) {
    return 'Zu „$name“ hinzugefügt';
  }

  @override
  String get planNewWith => 'Neuer Plan mit dieser Übung';

  @override
  String get planNext => 'Weiter';

  @override
  String get planSkip => 'Überspringen';

  @override
  String get planAllDone => 'Einheit geschafft';

  @override
  String get pickerSearchHint => 'Übungen suchen';

  @override
  String pickerResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Übungen insgesamt',
      one: '1 Übung insgesamt',
    );
    return '$_temp0';
  }

  @override
  String get pickerNoResults => 'Keine passenden Übungen gefunden';

  @override
  String pickerPrimaryMuscles(String muscles) {
    return 'Hauptmuskeln: $muscles';
  }

  @override
  String get pickerTitle => 'Übungen wählen';

  @override
  String pickerSelected(int count) {
    return '$count ausgewählt';
  }

  @override
  String get planReorderHint => 'Zum Sortieren am Griff ziehen';

  @override
  String get planRemoveDrill => 'Aus Plan entfernen';

  @override
  String get presetWarmup => 'Aufwärmen';

  @override
  String get presetWarmupLine =>
      'Handgelenke und Schulterblätter vor jeder Einheit aktivieren';

  @override
  String get presetSupport => 'Armstütz';

  @override
  String get presetSupportLine => 'Den Boden halten, stabil bleiben';

  @override
  String get presetCore => 'Rumpf-Kompression';

  @override
  String get presetCoreLine => 'Hüfte heben, Beine einziehen';

  @override
  String get presetLegs => 'Beinkreise';

  @override
  String get presetLegsLine => 'Beine öffnen, weit kreisen';

  @override
  String get presetSide => 'Seitstütz';

  @override
  String get presetSideLine =>
      'Stabiler Seitstütz, Schulter beim Wechsel halten';

  @override
  String get presetFlare => 'Ganze Flare-Kette';

  @override
  String get presetFlareLine =>
      'Alle Hauptmuskelgruppen des Flares in einer Einheit';

  @override
  String get planUpNext => 'Als Nächstes';

  @override
  String planDrillCount(int count) {
    return '$count Übungen';
  }

  @override
  String get settingsHint => 'Darstellung, Wiedergabe, Qualität';

  @override
  String get planRunEnded => 'Einheit beendet';

  @override
  String get trainerSoundOn => 'Sprache und Töne einschalten';

  @override
  String get trainerSoundOff => 'Sprache und Töne ausschalten';

  @override
  String get filterAction => 'Filter';

  @override
  String get filterReset => 'Zurücksetzen';

  @override
  String filterShowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Übungen anzeigen',
      one: '1 Übung anzeigen',
    );
    return '$_temp0';
  }

  @override
  String get filterScene => 'Umgebung';

  @override
  String get filterSection => 'Bereich';

  @override
  String get pickerAdded => 'Hinzugefügt';

  @override
  String get recordsStreakUnit => 'Tage in Folge';

  @override
  String get recordsSessions => 'Einheiten';

  @override
  String get recordsMinutes => 'Minuten';

  @override
  String get recordsDays => 'Trainingstage';

  @override
  String get recordsThisWeek => 'Diese Woche';

  @override
  String get recordsHeatmap => 'Letzte 16 Wochen';

  @override
  String get recordsMilestones => 'Meilensteine';

  @override
  String milestoneDays(int count) {
    return '$count Tage in Folge';
  }

  @override
  String milestoneLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Tage',
      one: 'Noch 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String milestoneEarned(String date) {
    return 'Erreicht am $date';
  }

  @override
  String get milestoneLocked => 'Gesperrt';

  @override
  String milestoneUnlocked(int count) {
    return 'Meilenstein erreicht: $count Tage in Folge';
  }

  @override
  String get recordsEmptyTitle => 'Noch keine Einheiten';

  @override
  String get recordsEmptyAction => 'Erste Übung starten';

  @override
  String get heatLess => 'Weniger';

  @override
  String get heatMore => 'Mehr';

  @override
  String pickerAddCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Übungen hinzufügen',
      one: '1 Übung hinzufügen',
    );
    return '$_temp0';
  }

  @override
  String libraryDose(int sets, String amount) {
    return '$sets Sätze × $amount';
  }

  @override
  String get planEquipmentNeeded => 'Du brauchst:';

  @override
  String planEquipmentNameForId(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'mat': 'Trainingsmatte',
      'chair': 'Stuhl',
      'band': 'Widerstandsband',
      'dumbbell': 'Kurzhantel',
      'wall': 'Wand',
      'cable': 'Kabelzug',
      'block': 'Yogablock',
      'pullup_bar': 'Klimmzugstange',
      'parallettes': 'Parallettes',
      'dip_bars': 'Dip-Barren',
      'slider': 'Gleitscheiben',
      'rings': 'Turnringe',
      'landmine': 'Landmine-Halterung',
      'swiss_ball': 'Gymnastikball',
      'roman_chair': 'Römischer Stuhl',
      'kettlebell': 'Kettlebell',
      'reverse_hyper': 'Reverse-Hyper-Maschine',
      'ghd': 'Glute-Ham-Bank',
      'hip_abductor_machine': 'Hüftabduktionsmaschine',
      'leg_extension_machine': 'Beinstrecker',
      'foam_roller': 'Faszienrolle',
      'towel': 'Handtuch',
      'doorframe': 'Türrahmen',
      'bench': 'Hantelbank',
      'barbell': 'Langhantel',
      'clamp_pad': 'Kleines Polster',
      'door_anchor': 'Türanker',
      'ankle_strap': 'Fußschlaufe',
      'countertop': 'Stabile Arbeitsplatte',
      'ab_wheel': 'Bauchroller',
      'stable_table': 'Stabiler Tisch',
      'sofa_bed_anchor': 'Befestigungspunkt an stabilem Sofa oder Bett',
      'stairs': 'Treppe',
      'table': 'Tisch oder Arbeitsplatte',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get warmupCooldownHeading => 'Vor und nach dem Training';

  @override
  String get preWorkoutWarmup => 'Aufwärmen';

  @override
  String get warmupStretch => 'Dehnen vor dem Training';

  @override
  String get warmupActivation => 'Muskelaktivierung';

  @override
  String get noWarmupDrills => 'Derzeit sind keine Aufwärmübungen verfügbar';

  @override
  String get postWorkoutStretch => 'Nach dem Training';

  @override
  String preWorkoutWarmupPrompt(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return 'Noch nicht aufgewärmt? $minutesString Minuten ';
  }

  @override
  String planCirclesInBothDirections(int count) {
    return 'Je Seite $count Kreise pro Richtung';
  }

  @override
  String get planCircleClockwise => 'Im Uhrzeigersinn';

  @override
  String get planCircleCounterclockwise => 'Gegen den Uhrzeigersinn';

  @override
  String planPeakHold(int seconds) {
    return 'Oben $seconds Sek. halten';
  }

  @override
  String get continuePostWorkoutStretch =>
      'Mit der Routine nach dem Training fortfahren';

  @override
  String get cooldownPlanCardSubtitle => '3 Stufen · Eigengewicht';

  @override
  String get cooldownStrengtheningHeading => 'A Gezielte Kräftigung';

  @override
  String get cooldownStretchHeading => 'B Ganzkörperdehnung';

  @override
  String get skipCooldownStrengthening =>
      'Kräftigung überspringen und direkt dehnen';

  @override
  String get cooldownStrengtheningAdvice =>
      'Führe den Block 2–3 Mal pro Woche an abwechselnden Tagen aus. Überspringe ihn, wenn du heute schon den Oberkörper trainiert hast oder deine Handgelenke schmerzen.';

  @override
  String cooldownStrengtheningRounds(int rounds) {
    return '$rounds Runden';
  }

  @override
  String cooldownStrengtheningRest(int seconds, int roundSeconds) {
    return '$seconds s zwischen Übungen · $roundSeconds s zwischen Runden';
  }

  @override
  String cooldownSecondsRange(int min, int max) {
    return '$min–$max Sek.';
  }

  @override
  String cooldownRepsRange(int min, int max) {
    return '$min–$max Wdh.';
  }

  @override
  String cooldownRepsPerPosition(int reps) {
    return 'Je $reps Wdh.';
  }

  @override
  String cooldownPnfSeconds(int seconds) {
    return '$seconds Sek. PNF';
  }

  @override
  String bodyweightPlanMinutes(int minutes) {
    return '$minutes Min. · Eigengewicht';
  }

  @override
  String get temporaryPlanDemo => 'Vorläufige Demo';
}
