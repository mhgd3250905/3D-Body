// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get premiumPreviewBadge => 'FLARE PRO';

  @override
  String get premiumPreviewSubscribe => 'Débloquer Flare Pro';

  @override
  String get premiumPreviewFooter =>
      'Entraînements, historique et programmes personnalisés, tout est débloqué.';

  @override
  String get premiumPreviewBenefitStreak => 'Jours consécutifs';

  @override
  String get premiumPreviewBenefitMilestones => 'Étapes franchies';

  @override
  String get premiumPreviewBenefitDuration => 'Durée des séances';

  @override
  String get premiumPreviewBenefitActions => 'Exercices au choix';

  @override
  String get premiumPreviewBenefitSets => 'Séries modulables';

  @override
  String get premiumPreviewBenefitSaves => 'Plans illimités';

  @override
  String get premiumPreviewBenefitVoice => 'Minuteur vocal';

  @override
  String get premiumPreviewBenefitDemos => 'Démos d’exercices';

  @override
  String get premiumPreviewBenefitLogging => 'Suivi automatique';

  @override
  String get premiumPreviewRecordsTitle => 'Consignez chaque séance';

  @override
  String get premiumPreviewRecordsHighlight => 'chaque';

  @override
  String get premiumPreviewRecordsDescription =>
      'La durée des séances, les séries de jours et les étapes sont enregistrées automatiquement pour suivre vos progrès.';

  @override
  String get premiumPreviewPlanEditorTitle => 'Composez votre propre programme';

  @override
  String get premiumPreviewPlanEditorHighlight => 'propre';

  @override
  String get premiumPreviewPlanEditorDescription =>
      'Choisissez vos exercices, ajustez les séries et enregistrez votre programme personnalisé.';

  @override
  String get premiumPreviewTrainingTitle =>
      'Suivez le rythme, chaque série compte';

  @override
  String get premiumPreviewTrainingHighlight => 'chaque série';

  @override
  String get premiumPreviewTrainingDescription =>
      'Suivez les indications vocales et les démonstrations. Votre séance est enregistrée à la fin.';

  @override
  String premiumConditionalTrial(int days) {
    return '$days jours d’essai gratuit si vous êtes éligible';
  }

  @override
  String premiumSubscribeAt(String price) {
    return 'S’abonner pour $price';
  }

  @override
  String premiumTrialOffer(int days) {
    return 'Essai gratuit de $days jours';
  }

  @override
  String premiumPlanSummary(int count) {
    return '$count programmes pour chaque phase du Flare';
  }

  @override
  String get premiumAngleCount => 'Angles clés';

  @override
  String get premiumMuscleCount => 'Groupes musculaires';

  @override
  String get premiumLevelCount => 'Niveaux';

  @override
  String get premiumVoiceTitle => 'Guidage vocal et démos 3D';

  @override
  String get premiumVoiceDescription =>
      'Indications pour les répétitions, les changements de côté et les pauses';

  @override
  String get premiumCustomDescription =>
      'Créez votre programme avec vos exercices habituels';

  @override
  String get premiumPerYear => '/an';

  @override
  String get premiumPerMonth => '/mois';

  @override
  String premiumStoreOffline(String store) {
    return 'Connexion à $store impossible. Les tarifs du magasin s’appliquent.';
  }

  @override
  String premiumStoreRetryFailed(String store) {
    return 'La connexion à $store a de nouveau échoué. Réessayez plus tard.';
  }

  @override
  String premiumTrialRenewal(String price, String store) {
    return 'Après l’essai, renouvellement à $price. Annulez à tout moment dans $store.';
  }

  @override
  String premiumPaidRenewal(String price, String store) {
    return 'Renouvellement à $price. Annulez à tout moment dans $store.';
  }

  @override
  String premiumStoreRenewal(String store) {
    return 'Renouvellement automatique. Résiliez dans $store.';
  }

  @override
  String get premiumTitle => 'Débloquez Flare Premium';

  @override
  String get premiumSubtitle => 'Créez un entraînement qui vous ressemble';

  @override
  String get premiumAiCoach =>
      'Commencez n’importe quel plan d’entraînement à tout moment';

  @override
  String get premiumAiPlans =>
      'Plans par angle et groupe musculaire sur trois niveaux';

  @override
  String get premiumCustomWorkouts => 'Entraînements personnalisés illimités';

  @override
  String get premiumMonthly => 'Mensuel';

  @override
  String get premiumYearly => 'Annuel';

  @override
  String premiumMonthlyEstimate(String price) {
    return 'Environ $price/mois';
  }

  @override
  String premiumSavings(int percent) {
    return 'Économisez $percent %';
  }

  @override
  String premiumTrial(int days) {
    return 'Essai gratuit de $days jours';
  }

  @override
  String get premiumSubscribe => 'S’abonner';

  @override
  String get premiumDisclosure =>
      'L’abonnement se renouvelle automatiquement. Vous pouvez le résilier à tout moment dans Google Play. Résiliez avant la fin de l’essai pour éviter la facturation.';

  @override
  String get premiumRestore => 'Restaurer les achats';

  @override
  String get premiumTerms => 'Conditions d’utilisation';

  @override
  String get premiumPrivacy => 'Politique de confidentialité';

  @override
  String get premiumStatus => 'Flare Premium';

  @override
  String get premiumActive => 'Abonnement actif';

  @override
  String get premiumInactive => 'Aucun abonnement actif';

  @override
  String get premiumManage => 'Gérer l’abonnement';

  @override
  String get premiumUnavailable => 'La boutique est indisponible. Réessayez.';

  @override
  String get premiumInviteEntry => 'Saisir un code d’invitation';

  @override
  String get premiumInviteRedeem => 'Utiliser le code';

  @override
  String premiumInviteActive(String date) {
    return 'Essai sur invitation · Expire le $date';
  }

  @override
  String get premiumInviteFree =>
      'L’accès gratuit prend fin automatiquement et ne se renouvelle pas.';

  @override
  String get premiumInviteInvalid =>
      'Ce code d’invitation n’a pas pu être utilisé.';

  @override
  String get premiumInviteAlreadyUsed =>
      'Vous avez déjà utilisé ce code d’invitation.';

  @override
  String get premiumInvitePending =>
      'Votre invitation est en cours de traitement. Réessayez dans un instant avec le même code.';

  @override
  String get premiumInviteRateLimited =>
      'Trop de tentatives. Réessayez plus tard.';

  @override
  String get premiumInviteUnavailable =>
      'L’utilisation des codes d’invitation est temporairement indisponible. Réessayez plus tard.';

  @override
  String get premiumRestoreEmpty => 'Aucun abonnement actif n’a été trouvé.';

  @override
  String premiumQuota(int limit) {
    return 'Vous avez utilisé les $limit requêtes IA du jour. Revenez demain.';
  }

  @override
  String get premiumRateLimit => 'Trop de requêtes. Réessayez dans un instant.';

  @override
  String get premiumAiDisclaimer =>
      'Les suggestions de l’IA sont données à titre indicatif et ne constituent pas un avis médical.';

  @override
  String get actorBodyLabel => 'Personnage de Thomas';

  @override
  String get actorBodyOriginal => 'Coach';

  @override
  String get actorBodyTraining => 'Mannequin';

  @override
  String get actorBodyShadow => 'Ombre';

  @override
  String get actorBodyChrome => 'Aile argentée';

  @override
  String get actorBodyStreet => 'Street';

  @override
  String get actorBodyRobot => 'Mécha';

  @override
  String get actorBodyCyber => 'Argent cyber';

  @override
  String get appName => 'Flare Thomas';

  @override
  String get flareStraightLegs => 'Flare (jambes tendues)';

  @override
  String get tagline => 'Comprenez le mouvement. Entraînez chaque étape.';

  @override
  String get watch => 'Mouvement';

  @override
  String get library => 'Entraînement';

  @override
  String get path => 'Parcours';

  @override
  String get progress => 'Suivi';

  @override
  String get settings => 'Réglages';

  @override
  String get motionBrand => 'Flare · Assistant de Thomas';

  @override
  String get more => 'Plus';

  @override
  String get timeline => 'Chronologie du mouvement';

  @override
  String get phaseLabel => 'Phase du mouvement';

  @override
  String get viewLabel => 'Vue';

  @override
  String get switchToMuscles => 'Afficher le modèle musculaire debout';

  @override
  String get switchToMotion => 'Afficher Thomas en mouvement';

  @override
  String get fullLoop => 'Cycle complet · 8 phases';

  @override
  String get practiceLoop => 'Répéter cette phase';

  @override
  String get restoreLoop => 'Rétablir le cycle complet';

  @override
  String get play => 'Lire';

  @override
  String get pause => 'Mettre en pause';

  @override
  String get resume => 'Reprendre';

  @override
  String get resetView => 'Réinitialiser la vue';

  @override
  String get front => 'Avant';

  @override
  String get back => 'Arrière';

  @override
  String get goBack => 'Retour';

  @override
  String get side => 'Côté';

  @override
  String get homeGoToTraining => 'Vers l’entraînement';

  @override
  String get loadingScene => 'Préparation du mouvement 3D…';

  @override
  String get sceneFailed =>
      'La vue 3D est temporairement indisponible. Rouvrez la page du mouvement.';

  @override
  String get retry => 'Réessayer';

  @override
  String get muscles => 'Muscles de cette phase';

  @override
  String get primary => 'Rôle principal';

  @override
  String get secondary => 'Rôle de soutien';

  @override
  String get teachingNote =>
      'Les zones colorées indiquent des emplacements pédagogiques. Elles ne représentent ni l’activité EMG, ni la force musculaire, ni les limites exactes des muscles.';

  @override
  String get deepNote =>
      'Les hachures indiquent l’emplacement des muscles profonds.';

  @override
  String get deepMotionNote =>
      'La mise en évidence indique l’emplacement d’un muscle profond.';

  @override
  String get bothSides => 'Les deux côtés';

  @override
  String get leftSide => 'Côté gauche';

  @override
  String get rightSide => 'Côté droit';

  @override
  String get whyHere => 'Rôle dans cette phase';

  @override
  String get relatedDrills => 'Exercices ciblés';

  @override
  String get sourceNote =>
      'Notes sur le modèle et les emplacements pédagogiques';

  @override
  String get returnToMotion => 'Revenir à la même image';

  @override
  String get addToday => 'Ajouter à l’entraînement du jour';

  @override
  String get addedToday => 'Ajouté à l’entraînement du jour';

  @override
  String get tierA => 'A Poids du corps';

  @override
  String get tierB => 'B Matériel à domicile';

  @override
  String get tierC => 'C Salle de sport';

  @override
  String get all => 'Tout';

  @override
  String get supportSection => 'Appui des épaules et des bras';

  @override
  String get coreSection => 'Coordination du tronc';

  @override
  String get legsSection => 'Balancement des hanches et des jambes';

  @override
  String get searchDrills => 'Exercices ou muscles';

  @override
  String get libraryCount => '51 exercices · 17 groupes musculaires';

  @override
  String get noResults =>
      'Aucun exercice correspondant. Essayez une autre recherche.';

  @override
  String get illustration => 'Démonstration de l’exercice';

  @override
  String get dose => 'Séries et durée';

  @override
  String get equipment => 'Matériel';

  @override
  String get cues => 'Conseils de mouvement';

  @override
  String get mistake => 'Erreurs fréquentes';

  @override
  String get drillWhy => 'Pourquoi faire cet exercice';

  @override
  String get safety => 'Sécurité';

  @override
  String get startTimer => 'Commencer l’entraînement';

  @override
  String get today => 'Entraînement du jour';

  @override
  String get todayEmpty =>
      'Ajoutez des exercices depuis les détails d’un muscle ou la bibliothèque pour préparer la séance du jour';

  @override
  String get remove => 'Retirer de l’entraînement du jour';

  @override
  String get clearMuscleFilter => 'Effacer le filtre musculaire';

  @override
  String get countdown => 'Préparez-vous';

  @override
  String get work => 'Entraînement';

  @override
  String get rest => 'Repos entre les séries';

  @override
  String get switchSide => 'Changer de côté';

  @override
  String get finished => 'Entraînement terminé';

  @override
  String get abandoned => 'Séance terminée';

  @override
  String get paused => 'En pause';

  @override
  String get start => 'Commencer';

  @override
  String get completeSet => 'Terminer la série';

  @override
  String get skipRest => 'Terminer le repos';

  @override
  String get addRest => '+15 s de repos';

  @override
  String get saved => 'Enregistré sur cet appareil';

  @override
  String get saving => 'Enregistrement…';

  @override
  String get saveFailed =>
      'L’enregistrement n’a pas abouti. Cette séance est toujours disponible ; réessayez.';

  @override
  String get storageReadFailed =>
      'Les données locales sont temporairement indisponibles. Les données d’origine ont été conservées.';

  @override
  String get done => 'Terminé';

  @override
  String get manualMode =>
      'Suivez les consignes de l’exercice, puis confirmez chaque série manuellement';

  @override
  String get backgroundPause =>
      'L’entraînement se met en pause lorsque l’app passe en arrière-plan. Touchez Reprendre à votre retour.';

  @override
  String setsLabel(int current, int total) {
    return 'Série $current sur $total';
  }

  @override
  String countLabel(int count) {
    return '$count répétitions';
  }

  @override
  String secondsLabel(int seconds) {
    return '$seconds s';
  }

  @override
  String stageLabel(int stage) {
    return 'Étape $stage';
  }

  @override
  String get courseDraft =>
      'Ébauche du parcours d’apprentissage · 18 leçons. Un entraîneur doit encore vérifier les leçons et les seuils d’autoévaluation ; leur achèvement ne signifie pas automatiquement que vous maîtrisez le mouvement.';

  @override
  String get locked =>
      'Se débloque après les leçons et l’autoévaluation de l’étape précédente';

  @override
  String get current => 'Étape actuelle';

  @override
  String get passed => 'Terminé';

  @override
  String get lessons => 'Leçons';

  @override
  String get gate => 'Autoévaluation de l’étape';

  @override
  String get selfReport => 'Déclaratif ; ce n’est pas une évaluation par IA';

  @override
  String get confirmGate => 'J’ai terminé sans douleur';

  @override
  String get markLesson => 'Marquer la leçon comme pratiquée';

  @override
  String get lessonCompleted => 'Entraînement enregistré';

  @override
  String get watchPhases => 'Voir le mouvement associé';

  @override
  String get suggestedDrills => 'Exercices de cette leçon';

  @override
  String get assessment => 'Autoévaluation de départ';

  @override
  String get assessmentNote =>
      'Choisissez selon votre performance réelle la plus récente. Cela sert uniquement à choisir un point de départ. En cas de gêne au poignet, commencez à l’étape 1. Ce n’est pas une évaluation de vos capacités ni un avis médical.';

  @override
  String get wristTest => 'Extension du poignet';

  @override
  String get compressionTest => 'Relevé de jambe tendue';

  @override
  String get supportTest => 'L-sit';

  @override
  String get dipsTest => 'Dips contrôlés';

  @override
  String get hipTest => 'Ouverture des hanches en écart';

  @override
  String get dipsGrade1 => '0–3 répétitions · Débutant';

  @override
  String get dipsGrade2 => '4–7 répétitions · De base';

  @override
  String get dipsGrade3 => '8–12 répétitions · Bien';

  @override
  String get dipsGrade4 => '13 répétitions ou plus · Excellent';

  @override
  String get grade1 => 'Non effectué / gêne';

  @override
  String get grade2 => 'Peut faire les exercices de base';

  @override
  String get grade3 => 'Exécution stable ; à consolider';

  @override
  String get grade4 => 'Exécution facile ; prêt à progresser';

  @override
  String get gradeShort1 => 'Pas encore';

  @override
  String get gradeShort2 => 'Possible';

  @override
  String get gradeShort3 => 'Stable';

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
  String get saveAssessment => 'Enregistrer le point de départ autodéclaré';

  @override
  String get skipAssessment => 'Commencer par les bases';

  @override
  String get assessmentSaved => 'Autoévaluation enregistrée sur cet appareil';

  @override
  String get welcomeTitle => 'Découpez un tour complet en étapes claires';

  @override
  String get welcomeBody =>
      'Faites pivoter un vrai modèle 3D, mettez-le en pause pour sélectionner des muscles, puis ouvrez un exercice adapté. Les mouvements, illustrations et données restent sur cet appareil et fonctionnent hors ligne.';

  @override
  String get welcomeStep1 => 'Observer · Ralenti et huit phases';

  @override
  String get welcomeStep2 =>
      'Comprendre · Rôle des muscles dans chaque posture';

  @override
  String get welcomeStep3 =>
      'S’entraîner · Séries, minuteurs et données locales';

  @override
  String get safetyBody =>
      'Échauffez d’abord les poignets et les épaules. Entraînez-vous selon vos capacités et arrêtez en cas de douleur ou de vertige. Pour votre premier tour complet, choisissez un lieu adapté et faites-vous accompagner par une personne expérimentée. Ce contenu explique des mouvements ; il ne fournit pas de diagnostic.';

  @override
  String get ackSafety => 'J’ai compris les consignes de sécurité';

  @override
  String get enterApp => 'Ouvrir le mouvement 3D';

  @override
  String get history => 'Historique';

  @override
  String get historyEmpty =>
      'Effectuez une séance chronométrée pour la retrouver ici';

  @override
  String get sessionCount => 'Séances';

  @override
  String get activeMinutes => 'Minutes d’entraînement';

  @override
  String get lessonCount => 'Leçons pratiquées';

  @override
  String get incomplete => 'Incomplet';

  @override
  String get painFlag => 'Gêne signalée';

  @override
  String get aboutTitle => 'À propos de Flare';

  @override
  String get aboutBody =>
      'Version locale de développement 1.0.0. Observez un Thomas flare, découvrez le rôle des muscles à chaque phase, choisissez des exercices adaptés et consignez votre entraînement. Les mouvements, médias et données fonctionnent hors ligne.';

  @override
  String get privacyTitle => 'Données locales et confidentialité';

  @override
  String get privacyBody =>
      'Les réglages, vos plans, les autoévaluations et l’historique restent sur cet appareil. Les modèles et médias sont fournis avec l’app ; rien n’est envoyé à un serveur. Les données de l’aperçu navigateur appartiennent à ce navigateur. Exportez une sauvegarde avant de changer d’appareil ou de réinstaller l’app.';

  @override
  String get creditsTitle => 'Sources des modèles et des médias';

  @override
  String get creditsBody =>
      'Snow Rig © Blender Foundation · CC BY 4.0 ; vêtements, matériaux et animation modifiés. Human Base Meshes · Blender Studio et contributeurs de la communauté · CC0. Three.js · MIT. Les zones colorées du mannequin sont des panneaux pédagogiques et ne remplacent pas les maillages anatomiques BodyParts3D manquants. Les images d’exercices et de marque ont été fournies par l’utilisateur ; les licences doivent encore être vérifiées avant publication.';

  @override
  String get speedLabel => 'Vitesse par défaut';

  @override
  String get qualityLabel => 'Qualité d’image';

  @override
  String get balanced => 'Équilibrée';

  @override
  String get battery => 'Économie de batterie';

  @override
  String get high => 'Élevée';

  @override
  String get exportBackup => 'Copier la sauvegarde locale';

  @override
  String get backupCopied =>
      'Sauvegarde copiée. Enregistrez-la dans le fichier de votre choix.';

  @override
  String get contentDraftNote =>
      'Les exercices sont des suggestions pédagogiques. Les illustrations ne remplacent pas les consignes propres à chaque exercice.';

  @override
  String get close => 'Fermer';

  @override
  String pausedAt(String time) {
    return 'En pause à $time s';
  }

  @override
  String phaseHeading(String source, String name) {
    return '$source · $name';
  }

  @override
  String get primaryShort => 'Principal';

  @override
  String get secondaryShort => 'Soutien';

  @override
  String get together => 'Ensemble';

  @override
  String get assistMuscles => 'Muscles de soutien';

  @override
  String get sceneNone => 'Sans matériel';

  @override
  String get sceneHome => 'À domicile';

  @override
  String get sceneGym => 'Salle de sport';

  @override
  String get sceneNoneHint => 'Au poids du corps, partout';

  @override
  String get sceneHomeHint =>
      'Élastiques, haltères et autre matériel à domicile';

  @override
  String get sceneGymHint => 'Machines et poids libres';

  @override
  String get chooseScene => 'Choisissez un cadre d’entraînement';

  @override
  String trainGroup(String name) {
    return 'Entraîne $name';
  }

  @override
  String moreCount(int count) {
    return '+$count';
  }

  @override
  String get deepMotionHint =>
      'Muscle profond · la couleur indique son emplacement';

  @override
  String get deepMusclesHint =>
      'Muscle profond · les hachures indiquent son emplacement';

  @override
  String get noDrillForTier =>
      'Aucun exercice pour ce muscle avec ce niveau de matériel';

  @override
  String get brandEyebrow => 'FLARE';

  @override
  String get welcomeHeadline => 'Thomas flare';

  @override
  String get welcomeLine =>
      'Suivez le mouvement et découvrez les muscles sollicités à chaque instant.';

  @override
  String get startApp => 'Commencer';

  @override
  String get welcomeFootPrefix => 'En continuant, vous confirmez avoir lu';

  @override
  String get safetySheetEyebrow => 'Avant l’entraînement';

  @override
  String get safetySheetTitle => 'Trois points à retenir';

  @override
  String get safetyRule1 => 'Échauffez d’abord vos poignets';

  @override
  String get safetyRule1Note =>
      'Mobilisez vos poignets et vos omoplates avant de vous entraîner.';

  @override
  String get safetyRule2 =>
      'Arrêtez en cas de douleur vive, d’engourdissement ou de vertige';

  @override
  String get safetyRule2Note =>
      'L’effort musculaire est normal ; la douleur ne l’est pas';

  @override
  String get safetyRule3 => 'Ce contenu enseigne des mouvements';

  @override
  String get safetyRule3Note =>
      'Il ne remplace ni un entraîneur, ni un médecin, ni des soins de rééducation. Faites-vous accompagner pour votre premier tour complet.';

  @override
  String get gotIt => 'Compris';

  @override
  String get startWithAssessment => 'Commencer par une autoévaluation';

  @override
  String get libraryHint => 'Trouver des exercices par groupe musculaire';

  @override
  String moreProgressHint(int count) {
    return '$count jours cette semaine';
  }

  @override
  String get playbackSpeed => 'Vitesse de lecture';

  @override
  String phaseMoment(String source) {
    return '$source · principaux muscles à cet instant';
  }

  @override
  String othersInvolved(String names) {
    return 'Autres muscles sollicités · $names';
  }

  @override
  String groupCount(int count) {
    return 'et $count groupes';
  }

  @override
  String get allSections => 'Toutes les zones';

  @override
  String get search => 'Rechercher';

  @override
  String get closeSearch => 'Fermer la recherche';

  @override
  String get clearSearch => 'Effacer la recherche';

  @override
  String get spec => 'Dose';

  @override
  String get moreCuesAndSafety =>
      'Plus de conseils, d’erreurs fréquentes et de consignes de sécurité';

  @override
  String get addTodayShort => 'Ajouter aujourd’hui';

  @override
  String get secondsUnit => 's';

  @override
  String get painStopShort => 'Arrêtez en cas de gêne';

  @override
  String get pathTitle => 'Parcours d’apprentissage';

  @override
  String continueLesson(String title) {
    return 'Continuer · $title';
  }

  @override
  String get allDone => 'Tout est terminé';

  @override
  String get confirmStageGates => 'À confirmer · conditions de l’étape';

  @override
  String get stageGates => 'Autoévaluation de l’étape · déclarative';

  @override
  String get weekDays => 'Jours d’entraînement cette semaine';

  @override
  String get streak => 'Jours consécutifs';

  @override
  String get recent => 'Récent';

  @override
  String get weekdayLabels => 'lun,mar,mer,jeu,ven,sam,dim';

  @override
  String get todayLabel => 'Aujourd’hui';

  @override
  String get completed => 'Terminé';

  @override
  String get playbackGroup => 'Lecture';

  @override
  String get otherGroup => 'Autres';

  @override
  String get aboutFlare => 'À propos de Flare';

  @override
  String get aboutHint => 'Version, sources et licences, données locales';

  @override
  String get safetyHint => 'Trois points avant l’entraînement';

  @override
  String get teachingTitle => 'Notes pédagogiques';

  @override
  String get licenses => 'Licences open source';

  @override
  String minutesShort(int count) {
    return '$count min';
  }

  @override
  String get lessonPhases => 'Phases de mouvement associées';

  @override
  String phasesShort(String list) {
    return 'Phases $list';
  }

  @override
  String get appearanceGroup => 'Apparence';

  @override
  String get appearanceLabel => 'Thème';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeLight => 'Clair';

  @override
  String get sceneLoading => 'Chargement du mouvement 3D';

  @override
  String get endSessionTitle => 'Terminer cette séance ?';

  @override
  String get endSessionBody =>
      'La partie effectuée sera enregistrée comme une séance incomplète.';

  @override
  String get endSessionConfirm => 'Terminer et enregistrer';

  @override
  String get keepTraining => 'Continuer l’entraînement';

  @override
  String get removedFromToday => 'Retiré de l’entraînement du jour';

  @override
  String get undo => 'Annuler';

  @override
  String get addedTodayToast => 'Ajouté à l’entraînement du jour';

  @override
  String trainedOn(String day) {
    return 'Entraînement effectué · $day';
  }

  @override
  String notTrainedOn(String day) {
    return 'Pas d’entraînement · $day';
  }

  @override
  String get drillDemo => 'Voir la démonstration de l’exercice';

  @override
  String get demoReplay => 'Rejouer';

  @override
  String get demoSeek => 'Position de lecture';

  @override
  String get demoSpeed => 'Vitesse de la démonstration';

  @override
  String get demoFailed =>
      'La vidéo est temporairement indisponible. Réessayez.';

  @override
  String get demoPaused =>
      'Entraînement en pause ; démonstration également en pause';

  @override
  String get languageLabel => 'Langue';

  @override
  String get languageSystem => 'Suivre le système';

  @override
  String get languageTitle => 'Langue de l’app';

  @override
  String get sceneAccessibleTitle => 'Mouvement 3D Thomas flare de Flare';

  @override
  String weekDayLabel(String day) {
    return 'Jour $day';
  }

  @override
  String get syncEffort => 'Carte musculaire';

  @override
  String get muscleMap => 'Carte musculaire';

  @override
  String get phaseMapAccessibility =>
      'Cartes musculaires de face et de dos synchronisées avec la phase du mouvement';

  @override
  String viewGroup(String group) {
    return 'Voir $group';
  }

  @override
  String get reviewFirstPhases =>
      'Revoir soi-même les phases 09–11 : l’appui arrière, les transferts de poids et l’appui latéral sont-ils fluides ?';

  @override
  String get reviewFullLoop =>
      'Revoir soi-même le cycle complet : les changements de main, l’ouverture des jambes et le rythme sont-ils fluides ?';

  @override
  String get wristFlexion => 'Flexion du poignet';

  @override
  String get wristExtension => 'Extension du poignet';

  @override
  String get plansByAngle => 'Par angle';

  @override
  String get plansByMuscle => 'Par groupe musculaire';

  @override
  String get anglePlanLabel => 'Plan par angle';

  @override
  String get musclePlanLabel => 'Plan musculaire';

  @override
  String get angleSupportPlanIntro =>
      'Une main au sol, jambes en V haut. Renforce cet appui.';

  @override
  String get deltoidsPlanIntro =>
      'Maintiens ton corps au-dessus d’une main. Tes deltoïdes portent chaque flare.';

  @override
  String get planTrainingContent => 'Séance';

  @override
  String get planMuscleLinkHint => 'Touche un muscle pour voir son plan';

  @override
  String get planSpecialized => 'Plan ciblé';

  @override
  String planRestSeconds(int seconds) {
    return 'Repos $seconds s';
  }

  @override
  String get planBodyweightSubstitution => 'Variante sans matériel';

  @override
  String get planBodyweightScene => 'Sans matériel';

  @override
  String get hubAngle => 'Angle';

  @override
  String get hubMuscle => 'Muscles';

  @override
  String hubMinutesFrom(int count) {
    return 'À partir de $count min';
  }

  @override
  String get hubThreeTiers => 'Trois niveaux';

  @override
  String get hubPrimaryMuscles => 'Muscles principaux de cette phase';

  @override
  String get hubSpecializedPlan => 'Programme ciblé';

  @override
  String get hubSupportTab => 'Appui';

  @override
  String get hubCoreTab => 'Tronc';

  @override
  String get hubLegsTab => 'Jambes';

  @override
  String get hubStillPlanning => 'En préparation';

  @override
  String get hubPlanComingSoon => 'Programme ciblé en préparation';

  @override
  String hubViewNamedPlan(String name) {
    return 'Voir le programme « $name »';
  }

  @override
  String get hubPhase09Caption =>
      'Prends appui sur les deux mains et lève les jambes écartées vers l’avant.';

  @override
  String get hubPhase10Caption =>
      'Transfère ton poids des deux mains à une seule.';

  @override
  String get hubPhase11Caption =>
      'Soutiens tout ton corps de côté sur une main. L’épaule d’appui travaille le plus.';

  @override
  String get hubPhase12Caption =>
      'Tourne-toi vers l’avant et inverse tes jambes en ciseaux devant toi.';

  @override
  String get hubPhase13Caption =>
      'Prends appui derrière toi et balaie vers l’arrière, jambes écartées.';

  @override
  String get hubPhase14Caption =>
      'Change de main d’appui et balaie vers l’arrière, jambes tendues.';

  @override
  String get hubPhase15Caption =>
      'Prends appui sur l’autre main et maintiens le V haut.';

  @override
  String get hubPhase16Caption =>
      'Pivote face au sol et balaie l’arrière avec les jambes.';

  @override
  String get planTierBeginner => 'Débutant';

  @override
  String get planTierIntermediate => 'Intermédiaire';

  @override
  String get planTierAdvanced => 'Avancé';

  @override
  String get planVariantBeginner => 'Débutant';

  @override
  String get planVariantPro => 'Pro';

  @override
  String get planActiveMuscles => 'Muscles sollicités';

  @override
  String get planExercises => 'Exercices';

  @override
  String planDosePerSide(String dose) {
    return '$dose · par côté';
  }

  @override
  String get planTierSummary => 'Débutant · Intermédiaire · Avancé';

  @override
  String get plans => 'Plans';

  @override
  String get plansHint => 'Entraînements ciblés et vos programmes';

  @override
  String get plansLastSession => 'Dernière séance';

  @override
  String get plansContinue => 'Continuer';

  @override
  String get plansToday => 'Aujourd’hui';

  @override
  String get plansYesterday => 'Hier';

  @override
  String plansFinishedCount(int completed, int total) {
    return '$completed/$total exercices';
  }

  @override
  String get plansNewCompactHint => 'Combinez vos exercices réguliers';

  @override
  String get plansNewEmptyHint =>
      'Regroupez les exercices que vous pratiquez le plus';

  @override
  String get plansAnglesTitle => 'Angles difficiles du flare';

  @override
  String get plansAnglesDescription =>
      'Gagnez en stabilité dans les phases les plus exigeantes.';

  @override
  String get plansMusclesTitle => 'Groupes musculaires à renforcer';

  @override
  String get plansMusclesDescription =>
      'Zones les plus sollicitées pendant un flare.';

  @override
  String plansSeeAll(int count) {
    return 'Voir les $count';
  }

  @override
  String get plansOneHandSupport => 'Appui sur une main';

  @override
  String get plansTwoHandSupport => 'Appui sur deux mains';

  @override
  String get plansThreeLevels => '3 niveaux';

  @override
  String get plansAiTitle => 'Programme IA';

  @override
  String get plansAiHint =>
      'Choisissez le lieu, la durée et le groupe musculaire.';

  @override
  String get plansAiUnavailable => 'IA indisponible';

  @override
  String get plansReady => 'Séances prêtes';

  @override
  String get plansMine => 'Mes plans';

  @override
  String get planNew => 'Nouveau plan';

  @override
  String get planNewHint =>
      'Regroupez vos exercices habituels et lancez-les d’un geste';

  @override
  String planMeta(int count, int minutes) {
    return '$count exercices · env. $minutes min';
  }

  @override
  String get planStart => 'Commencer';

  @override
  String get planSaveAsMine => 'Enregistrer comme mon plan';

  @override
  String get premiumCopyRoutine => 'Copier le plan';

  @override
  String get planSaved => 'Enregistré dans Mes plans';

  @override
  String get planEdit => 'Modifier';

  @override
  String get planDelete => 'Supprimer le plan';

  @override
  String get planDeleted => 'Plan supprimé';

  @override
  String get planNameHint => 'Nom du plan';

  @override
  String get planDefaultName => 'Ma séance';

  @override
  String get planAddDrills => 'Ajouter des exercices';

  @override
  String get planEmptyDrills => 'Aucun exercice pour l’instant. Ajoutez-en';

  @override
  String get planSave => 'Enregistrer';

  @override
  String get planAddTo => 'Ajouter à un plan';

  @override
  String planAddedTo(String name) {
    return 'Ajouté à « $name »';
  }

  @override
  String get planNewWith => 'Nouveau plan avec cet exercice';

  @override
  String get planNext => 'Suivant';

  @override
  String get planSkip => 'Passer';

  @override
  String get planAllDone => 'Séance terminée';

  @override
  String get pickerSearchHint => 'Rechercher des exercices';

  @override
  String pickerResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exercices au total',
      one: '1 exercice au total',
    );
    return '$_temp0';
  }

  @override
  String get pickerNoResults => 'Aucun exercice correspondant';

  @override
  String pickerPrimaryMuscles(String muscles) {
    return 'Muscles principaux : $muscles';
  }

  @override
  String get pickerTitle => 'Choisir des exercices';

  @override
  String pickerSelected(int count) {
    return '$count sélectionnés';
  }

  @override
  String get planReorderHint => 'Faites glisser la poignée pour réordonner';

  @override
  String get planRemoveDrill => 'Retirer du plan';

  @override
  String get presetWarmup => 'Échauffement';

  @override
  String get presetWarmupLine =>
      'Réveillez poignets et omoplates avant chaque séance';

  @override
  String get presetSupport => 'Appui des bras';

  @override
  String get presetSupportLine => 'Tenir le sol, rester stable';

  @override
  String get presetCore => 'Compression du tronc';

  @override
  String get presetCoreLine => 'Monter le bassin, replier les jambes';

  @override
  String get presetLegs => 'Cercles de jambes';

  @override
  String get presetLegsLine => 'Ouvrir les jambes, tourner large';

  @override
  String get presetSide => 'Appui latéral';

  @override
  String get presetSideLine =>
      'Planche latérale stable, épaule tenue au changement';

  @override
  String get presetFlare => 'Chaîne complète du flare';

  @override
  String get presetFlareLine => 'Tous les groupes clés du flare en une séance';

  @override
  String get planUpNext => 'Ensuite';

  @override
  String planDrillCount(int count) {
    return '$count exercices';
  }

  @override
  String get settingsHint => 'Apparence, lecture, qualité';

  @override
  String get planRunEnded => 'Séance terminée';

  @override
  String get trainerSoundOn => 'Activer la voix et les sons';

  @override
  String get trainerSoundOff => 'Désactiver la voix et les sons';

  @override
  String get filterAction => 'Filtrer';

  @override
  String get filterReset => 'Réinitialiser';

  @override
  String filterShowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Voir $count exercices',
      one: 'Voir 1 exercice',
    );
    return '$_temp0';
  }

  @override
  String get filterScene => 'Cadre';

  @override
  String get filterSection => 'Zone';

  @override
  String get pickerAdded => 'Ajouté';

  @override
  String get recordsStreakUnit => 'jours d’affilée';

  @override
  String get recordsSessions => 'Séances';

  @override
  String get recordsMinutes => 'Minutes';

  @override
  String get recordsDays => 'Jours d’entraînement';

  @override
  String get recordsThisWeek => 'Cette semaine';

  @override
  String get recordsHeatmap => '16 dernières semaines';

  @override
  String get recordsMilestones => 'Paliers';

  @override
  String milestoneDays(int count) {
    return '$count jours d’affilée';
  }

  @override
  String milestoneLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count jours',
      one: 'Encore 1 jour',
    );
    return '$_temp0';
  }

  @override
  String milestoneEarned(String date) {
    return 'Atteint le $date';
  }

  @override
  String get milestoneLocked => 'Verrouillé';

  @override
  String milestoneUnlocked(int count) {
    return 'Palier atteint : $count jours d’affilée';
  }

  @override
  String get recordsEmptyTitle => 'Aucune séance pour l’instant';

  @override
  String get recordsEmptyAction => 'Faire un premier exercice';

  @override
  String get heatLess => 'Moins';

  @override
  String get heatMore => 'Plus';

  @override
  String pickerAddCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ajouter $count exercices',
      one: 'Ajouter 1 exercice',
    );
    return '$_temp0';
  }

  @override
  String libraryDose(int sets, String amount) {
    return '$sets séries × $amount';
  }

  @override
  String get planEquipmentNeeded => 'Il faut :';

  @override
  String planEquipmentNameForId(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'mat': 'Tapis de sol',
      'chair': 'Chaise',
      'band': 'Élastique de résistance',
      'dumbbell': 'Haltère',
      'wall': 'Mur',
      'cable': 'Machine à poulies',
      'block': 'Brique de yoga',
      'pullup_bar': 'Barre de traction',
      'parallettes': 'Parallettes',
      'dip_bars': 'Barres à dips',
      'slider': 'Disques glissants',
      'rings': 'Anneaux de gymnastique',
      'landmine': 'Support landmine',
      'swiss_ball': 'Ballon de gym',
      'roman_chair': 'Chaise romaine',
      'kettlebell': 'Kettlebell',
      'reverse_hyper': 'Machine d’hyperextension inversée',
      'ghd': 'Banc pour fessiers et ischio-jambiers',
      'hip_abductor_machine': 'Machine à abducteurs de hanche',
      'leg_extension_machine': 'Machine d’extension des jambes',
      'foam_roller': 'Rouleau en mousse',
      'towel': 'Serviette',
      'doorframe': 'Encadrement de porte',
      'bench': 'Banc de musculation',
      'barbell': 'Barre de musculation',
      'clamp_pad': 'Petit coussin',
      'door_anchor': 'Ancrage de porte',
      'ankle_strap': 'Sangle de cheville',
      'countertop': 'Plan de travail stable',
      'ab_wheel': 'Roue abdominale',
      'stable_table': 'Table stable',
      'sofa_bed_anchor': 'Point d’ancrage sur un canapé ou un lit stable',
      'stairs': 'Escalier',
      'table': 'Table ou plan de travail',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get warmupCooldownHeading => 'Avant et après';

  @override
  String get preWorkoutWarmup => 'Échauffement';

  @override
  String get warmupStretch => 'Étirements avant séance';

  @override
  String get warmupActivation => 'Activation musculaire';

  @override
  String get noWarmupDrills =>
      'Aucun exercice d’échauffement disponible pour le moment';

  @override
  String get postWorkoutStretch => 'Après la séance';

  @override
  String preWorkoutWarmupPrompt(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return 'Pas encore échauffé ? $minutesString min d’';
  }

  @override
  String planCirclesInBothDirections(int count) {
    return '$count cercles par sens et par côté';
  }

  @override
  String get planCircleClockwise => 'Sens horaire';

  @override
  String get planCircleCounterclockwise => 'Sens antihoraire';

  @override
  String planPeakHold(int seconds) {
    return 'Tenir en haut $seconds s';
  }

  @override
  String get continuePostWorkoutStretch =>
      'Enchaîner avec la routine après la séance';

  @override
  String get cooldownPlanCardSubtitle => '3 niveaux · Poids du corps';

  @override
  String get cooldownStrengtheningHeading => 'A Renforcement ciblé';

  @override
  String get cooldownStretchHeading => 'B Étirements de tout le corps';

  @override
  String get skipCooldownStrengthening =>
      'Passer le renforcement et aller aux étirements';

  @override
  String get cooldownStrengtheningAdvice =>
      'Faites-le 2 à 3 fois par semaine, un jour sur deux. Passez le renforcement si vous avez déjà travaillé le haut du corps aujourd’hui ou si vos poignets sont douloureux.';

  @override
  String cooldownStrengtheningRounds(int rounds) {
    return '$rounds tours';
  }

  @override
  String cooldownStrengtheningRest(int seconds, int roundSeconds) {
    return '$seconds s entre les exercices · $roundSeconds s entre les tours';
  }

  @override
  String cooldownSecondsRange(int min, int max) {
    return '$min–$max s';
  }

  @override
  String cooldownRepsRange(int min, int max) {
    return '$min–$max répétitions';
  }

  @override
  String cooldownRepsPerPosition(int reps) {
    return '$reps répétitions par position';
  }

  @override
  String cooldownPnfSeconds(int seconds) {
    return '$seconds s de FNP';
  }

  @override
  String bodyweightPlanMinutes(int minutes) {
    return '$minutes min · Poids du corps';
  }

  @override
  String get temporaryPlanDemo => 'Démo provisoire';
}
