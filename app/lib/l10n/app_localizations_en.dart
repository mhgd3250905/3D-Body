// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get premiumPreviewBadge => 'FLARE PRO';

  @override
  String get premiumPreviewSubscribe => 'Unlock Flare Pro';

  @override
  String get premiumPreviewFooter =>
      'Training, history and custom plans, all unlocked';

  @override
  String get premiumPreviewBenefitStreak => 'Streaks';

  @override
  String get premiumPreviewBenefitMilestones => 'Milestones';

  @override
  String get premiumPreviewBenefitDuration => 'Workout time';

  @override
  String get premiumPreviewBenefitActions => 'Choose exercises';

  @override
  String get premiumPreviewBenefitSets => 'Flexible sets';

  @override
  String get premiumPreviewBenefitSaves => 'Unlimited saves';

  @override
  String get premiumPreviewBenefitVoice => 'Voice timer';

  @override
  String get premiumPreviewBenefitDemos => 'Exercise demos';

  @override
  String get premiumPreviewBenefitLogging => 'Auto logging';

  @override
  String get premiumPreviewRecordsTitle => 'Log every workout';

  @override
  String get premiumPreviewRecordsHighlight => 'every';

  @override
  String get premiumPreviewRecordsDescription =>
      'Automatically save workout time, streaks and milestones to see your progress at a glance.';

  @override
  String get premiumPreviewPlanEditorTitle => 'Build your own plan';

  @override
  String get premiumPreviewPlanEditorHighlight => 'your own';

  @override
  String get premiumPreviewPlanEditorDescription =>
      'Choose exercises, adjust sets and save your own training plan.';

  @override
  String get premiumPreviewTrainingTitle =>
      'Follow along, make every set count';

  @override
  String get premiumPreviewTrainingHighlight => 'every set';

  @override
  String get premiumPreviewTrainingDescription =>
      'Follow timed voice cues and exercise demos. Your workout is logged when you finish.';

  @override
  String premiumConditionalTrial(int days) {
    return 'Free trial for $days days if eligible';
  }

  @override
  String premiumSubscribeAt(String price) {
    return 'Subscribe $price';
  }

  @override
  String premiumTrialOffer(int days) {
    return '$days-day free trial';
  }

  @override
  String premiumPlanSummary(int count) {
    return '$count plans for every phase of the Flare';
  }

  @override
  String get premiumAngleCount => 'Key angles';

  @override
  String get premiumMuscleCount => 'Muscle groups';

  @override
  String get premiumLevelCount => 'Levels';

  @override
  String get premiumVoiceTitle => 'Voice guidance and 3D demos';

  @override
  String get premiumVoiceDescription => 'Prompts for reps, sides and rests';

  @override
  String get premiumCustomDescription =>
      'Build a plan from your go-to exercises';

  @override
  String get premiumPerYear => '/yr';

  @override
  String get premiumPerMonth => '/mo';

  @override
  String premiumStoreOffline(String store) {
    return 'Can’t reach $store. Store prices apply.';
  }

  @override
  String premiumStoreRetryFailed(String store) {
    return 'Still can’t reach $store. Try again later.';
  }

  @override
  String premiumTrialRenewal(String price, String store) {
    return 'After the trial, renews at $price. Cancel anytime in $store.';
  }

  @override
  String premiumPaidRenewal(String price, String store) {
    return 'Renews at $price. Cancel anytime in $store.';
  }

  @override
  String premiumStoreRenewal(String store) {
    return 'Renews automatically. Cancel in $store.';
  }

  @override
  String get premiumTitle => 'Unlock Flare Premium';

  @override
  String get premiumSubtitle => 'Build training that\'s yours';

  @override
  String get premiumAiCoach => 'Start any training plan anytime';

  @override
  String get premiumAiPlans =>
      'Three levels of plans by angle and muscle group';

  @override
  String get premiumCustomWorkouts => 'Unlimited custom workouts';

  @override
  String get premiumMonthly => 'Monthly';

  @override
  String get premiumYearly => 'Yearly';

  @override
  String premiumMonthlyEstimate(String price) {
    return 'About $price/month';
  }

  @override
  String premiumSavings(int percent) {
    return 'Save $percent%';
  }

  @override
  String premiumTrial(int days) {
    return 'Start $days-day free trial';
  }

  @override
  String get premiumSubscribe => 'Subscribe';

  @override
  String get premiumDisclosure =>
      'Subscription renews automatically. Cancel anytime in Google Play. Cancel before the trial ends and you won\'t be charged.';

  @override
  String get premiumRestore => 'Restore purchases';

  @override
  String get premiumTerms => 'Terms of service';

  @override
  String get premiumPrivacy => 'Privacy policy';

  @override
  String get premiumStatus => 'Flare Premium';

  @override
  String get premiumActive => 'Membership active';

  @override
  String get premiumInactive => 'No active membership';

  @override
  String get premiumManage => 'Manage subscription';

  @override
  String get premiumUnavailable => 'The store is unavailable. Try again.';

  @override
  String get premiumInviteEntry => 'Enter an invite code';

  @override
  String get premiumInviteRedeem => 'Redeem';

  @override
  String premiumInviteActive(String date) {
    return 'Invitation trial · Expires $date';
  }

  @override
  String get premiumInviteFree =>
      'Free access ends automatically and does not renew.';

  @override
  String get premiumInviteInvalid => 'This invitation code could not be used.';

  @override
  String get premiumInviteAlreadyUsed =>
      'You already redeemed this invitation code.';

  @override
  String get premiumInvitePending =>
      'Your invitation is being processed. Try the same code again shortly.';

  @override
  String get premiumInviteRateLimited => 'Too many attempts. Try again later.';

  @override
  String get premiumInviteUnavailable =>
      'Invitation redemption is currently unavailable. Try again later.';

  @override
  String get premiumRestoreEmpty => 'No active subscription was found.';

  @override
  String premiumQuota(int limit) {
    return 'You\'ve used all $limit AI requests for today. Come back tomorrow.';
  }

  @override
  String get premiumRateLimit => 'Too many requests. Try again shortly.';

  @override
  String get premiumAiDisclaimer =>
      'AI suggestions are for reference only, not medical advice.';

  @override
  String get actorBodyLabel => 'Thomas character';

  @override
  String get actorBodyOriginal => 'Cartoon coach';

  @override
  String get actorBodyTraining => 'Training mannequin';

  @override
  String get actorBodyShadow => 'Shadow';

  @override
  String get actorBodyChrome => 'Silver Wing';

  @override
  String get actorBodyStreet => 'Street';

  @override
  String get actorBodyRobot => 'Mecha';

  @override
  String get actorBodyCyber => 'Cyber Silver';

  @override
  String get appName => 'Flare';

  @override
  String get flareStraightLegs => 'Flare (Straight Legs)';

  @override
  String get tagline => 'Understand the move. Train every step.';

  @override
  String get watch => 'Motion';

  @override
  String get library => 'Training';

  @override
  String get path => 'Path';

  @override
  String get progress => 'Log';

  @override
  String get settings => 'Settings';

  @override
  String get motionBrand => 'Flare · Coach';

  @override
  String get more => 'More';

  @override
  String get timeline => 'Motion timeline';

  @override
  String get phaseLabel => 'Motion phase';

  @override
  String get viewLabel => 'View';

  @override
  String get switchToMuscles => 'Switch to the standing muscle model';

  @override
  String get switchToMotion => 'Switch to the flare motion';

  @override
  String get fullLoop => 'Full loop · 8 phases';

  @override
  String get practiceLoop => 'Loop this phase';

  @override
  String get restoreLoop => 'Restore full loop';

  @override
  String get play => 'Play';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Resume';

  @override
  String get resetView => 'Reset view';

  @override
  String get front => 'Front';

  @override
  String get back => 'Back';

  @override
  String get goBack => 'Back';

  @override
  String get side => 'Side';

  @override
  String get homeGoToTraining => 'Go to training';

  @override
  String get loadingScene => 'Preparing 3D motion…';

  @override
  String get sceneFailed =>
      '3D view is temporarily unavailable. Reopen the motion page.';

  @override
  String get retry => 'Retry';

  @override
  String get muscles => 'Muscles in this phase';

  @override
  String get primary => 'Primary role';

  @override
  String get secondary => 'Supporting role';

  @override
  String get teachingNote =>
      'Colored areas show teaching locations. They do not represent EMG activity, muscle force, or exact muscle boundaries.';

  @override
  String get deepNote => 'Hatching marks the location of deeper muscles.';

  @override
  String get deepMotionNote =>
      'A highlight marks the location of a deeper muscle.';

  @override
  String get bothSides => 'Both sides';

  @override
  String get leftSide => 'Left side';

  @override
  String get rightSide => 'Right side';

  @override
  String get whyHere => 'Role in this phase';

  @override
  String get relatedDrills => 'Targeted exercises';

  @override
  String get sourceNote => 'Model and teaching-location notes';

  @override
  String get returnToMotion => 'Return to the same frame';

  @override
  String get addToday => 'Add to today’s training';

  @override
  String get addedToday => 'Added to today’s training';

  @override
  String get tierA => 'A Bodyweight';

  @override
  String get tierB => 'B Home equipment';

  @override
  String get tierC => 'C Gym';

  @override
  String get all => 'All';

  @override
  String get supportSection => 'Shoulder and arm support';

  @override
  String get coreSection => 'Core coordination';

  @override
  String get legsSection => 'Hip and leg swing';

  @override
  String get searchDrills => 'Search exercises or muscles';

  @override
  String get libraryCount => '51 exercises · 17 muscle groups';

  @override
  String get noResults => 'No matching exercises. Try another search.';

  @override
  String get illustration => 'Exercise demonstration';

  @override
  String get dose => 'Sets and time';

  @override
  String get equipment => 'Equipment';

  @override
  String get cues => 'Form cues';

  @override
  String get mistake => 'Common mistakes';

  @override
  String get drillWhy => 'Why this exercise';

  @override
  String get safety => 'Safety';

  @override
  String get startTimer => 'Start training';

  @override
  String get today => 'Today’s training';

  @override
  String get todayEmpty =>
      'Add exercises from muscle details or the library to build today’s session';

  @override
  String get remove => 'Remove from today’s training';

  @override
  String get clearMuscleFilter => 'Clear muscle filter';

  @override
  String get countdown => 'Get ready';

  @override
  String get work => 'Training';

  @override
  String get rest => 'Rest between sets';

  @override
  String get switchSide => 'Switch sides';

  @override
  String get finished => 'Training complete';

  @override
  String get abandoned => 'Session ended';

  @override
  String get paused => 'Paused';

  @override
  String get start => 'Start';

  @override
  String get completeSet => 'Complete set';

  @override
  String get skipRest => 'End rest';

  @override
  String get addRest => '+15 sec rest';

  @override
  String get saved => 'Saved on this device';

  @override
  String get saving => 'Saving…';

  @override
  String get saveFailed =>
      'Could not finish saving. This session is still available; try again.';

  @override
  String get storageReadFailed =>
      'Local records are temporarily unavailable. Your original data has been kept.';

  @override
  String get done => 'Done';

  @override
  String get manualMode =>
      'Follow the exercise instructions, then confirm each set manually';

  @override
  String get backgroundPause =>
      'Training pauses when the app goes to the background. Tap Resume when you return.';

  @override
  String setsLabel(int current, int total) {
    return 'Set $current of $total';
  }

  @override
  String countLabel(int count) {
    return '$count reps';
  }

  @override
  String secondsLabel(int seconds) {
    return '$seconds sec';
  }

  @override
  String stageLabel(int stage) {
    return 'Stage $stage';
  }

  @override
  String get courseDraft =>
      'Learning path draft · 18 lessons. Lesson content and self-assessment thresholds still need coach review; completion does not automatically mean you have mastered the move.';

  @override
  String get locked =>
      'Unlock after completing the previous stage’s lessons and self-assessment';

  @override
  String get current => 'Current stage';

  @override
  String get passed => 'Complete';

  @override
  String get lessons => 'Lessons';

  @override
  String get gate => 'Stage self-assessment';

  @override
  String get selfReport => 'Self-reported; not an AI assessment';

  @override
  String get confirmGate => 'I completed this without pain';

  @override
  String get markLesson => 'Mark lesson as practiced';

  @override
  String get lessonCompleted => 'Practice recorded';

  @override
  String get watchPhases => 'Watch related motion';

  @override
  String get suggestedDrills => 'Exercises for this lesson';

  @override
  String get assessment => 'Starting self-assessment';

  @override
  String get assessmentNote =>
      'Choose based on your most recent actual performance. This only helps choose a starting point. If your wrist is uncomfortable, start at Stage 1. This is not an ability or medical assessment.';

  @override
  String get wristTest => 'Wrist extension';

  @override
  String get compressionTest => 'Straight-leg raise';

  @override
  String get supportTest => 'L-sit';

  @override
  String get dipsTest => 'Controlled dips';

  @override
  String get hipTest => 'Straddle hip opening';

  @override
  String get dipsGrade1 => '0–3 reps · Beginner';

  @override
  String get dipsGrade2 => '4–7 reps · Basic';

  @override
  String get dipsGrade3 => '8–12 reps · Good';

  @override
  String get dipsGrade4 => '13+ reps · Excellent';

  @override
  String get grade1 => 'Not completed / discomfort';

  @override
  String get grade2 => 'Can complete basic exercises';

  @override
  String get grade3 => 'Steady completion; more practice needed';

  @override
  String get grade4 => 'Comfortable completion; ready to progress';

  @override
  String get gradeShort1 => 'Not yet';

  @override
  String get gradeShort2 => 'Can do it';

  @override
  String get gradeShort3 => 'Steady';

  @override
  String get gradeShort4 => 'Easy';

  @override
  String get dipsShort1 => '0–3';

  @override
  String get dipsShort2 => '4–7';

  @override
  String get dipsShort3 => '8–12';

  @override
  String get dipsShort4 => '13+';

  @override
  String get saveAssessment => 'Save self-assessed starting point';

  @override
  String get skipAssessment => 'Start with the basics';

  @override
  String get assessmentSaved => 'Self-assessment saved on this device';

  @override
  String get welcomeTitle => 'Break one full circle into clear steps';

  @override
  String get welcomeBody =>
      'Rotate a real 3D model, pause to select muscles, then open a matching exercise. Motion, illustrations, and records stay on this device and work offline.';

  @override
  String get welcomeStep1 => 'Watch · Slow motion and eight phases';

  @override
  String get welcomeStep2 => 'Understand · Muscle roles in each pose';

  @override
  String get welcomeStep3 => 'Train · Sets, timers, and local records';

  @override
  String get safetyBody =>
      'Warm up your wrists and shoulders first. Train within your ability, and stop if you feel pain or dizziness. For your first full circle, choose a suitable space and have an experienced person nearby. This content teaches movement; it does not provide a diagnosis.';

  @override
  String get ackSafety => 'I understand the safety guidance';

  @override
  String get enterApp => 'Open 3D motion';

  @override
  String get history => 'Records';

  @override
  String get historyEmpty => 'Complete a timed session to see it here';

  @override
  String get sessionCount => 'Sessions';

  @override
  String get activeMinutes => 'Training minutes';

  @override
  String get lessonCount => 'Lessons practiced';

  @override
  String get incomplete => 'Incomplete';

  @override
  String get painFlag => 'Discomfort recorded';

  @override
  String get aboutTitle => 'About Flare';

  @override
  String get aboutBody =>
      'Local development build 1.0.0. Watch a flare, learn the muscle roles in each phase, choose suitable exercises, and record your practice. Motion, media, and training records work offline.';

  @override
  String get privacyTitle => 'Local data and privacy';

  @override
  String get privacyBody =>
      'Settings, your plans, self-assessments, and training records are stored only on this device. Models and media come with the app; nothing is uploaded to a server. Browser preview data belongs to that browser. Export a backup before moving or reinstalling.';

  @override
  String get creditsTitle => 'Model and media sources';

  @override
  String get creditsBody =>
      'Snow Rig © Blender Foundation · CC BY 4.0; clothing, materials, and animation modified. Human Base Meshes · Blender Studio and community contributors · CC0. Three.js · MIT. Colored mannequin areas are teaching panels and do not stand in for missing BodyParts3D anatomy meshes. Exercise and brand images were supplied by the user; license checks still need to be completed before release.';

  @override
  String get speedLabel => 'Default speed';

  @override
  String get qualityLabel => 'Image quality';

  @override
  String get balanced => 'Balanced';

  @override
  String get battery => 'Battery saver';

  @override
  String get high => 'High';

  @override
  String get exportBackup => 'Copy local backup';

  @override
  String get backupCopied => 'Backup copied. Save it to a file of your choice.';

  @override
  String get contentDraftNote =>
      'Exercises are teaching suggestions. Illustrations do not replace the instructions for each exercise.';

  @override
  String get close => 'Close';

  @override
  String pausedAt(String time) {
    return 'Paused at $time sec';
  }

  @override
  String phaseHeading(String source, String name) {
    return '$source · $name';
  }

  @override
  String get primaryShort => 'Primary';

  @override
  String get secondaryShort => 'Supporting';

  @override
  String get together => 'Work together';

  @override
  String get assistMuscles => 'Supporting muscles';

  @override
  String get sceneNone => 'No equipment';

  @override
  String get sceneHome => 'At home';

  @override
  String get sceneGym => 'Gym';

  @override
  String get sceneNoneHint => 'Bodyweight, anywhere';

  @override
  String get sceneHomeHint =>
      'Resistance bands, dumbbells, and other home equipment';

  @override
  String get sceneGymHint => 'Machines and free weights';

  @override
  String get chooseScene => 'Choose a training setting';

  @override
  String trainGroup(String name) {
    return 'Train $name';
  }

  @override
  String moreCount(int count) {
    return '+$count';
  }

  @override
  String get deepMotionHint => 'Deeper muscle · color marks its location';

  @override
  String get deepMusclesHint => 'Deeper muscle · hatching marks its location';

  @override
  String get noDrillForTier =>
      'No exercises for this muscle are available at this equipment level';

  @override
  String get brandEyebrow => 'FLARE';

  @override
  String get welcomeHeadline => 'Flare';

  @override
  String get welcomeLine =>
      'Follow the motion and see which muscles work at each moment.';

  @override
  String get startApp => 'Get started';

  @override
  String get welcomeFootPrefix => 'By continuing, you confirm you have read';

  @override
  String get safetySheetEyebrow => 'Before training';

  @override
  String get safetySheetTitle => 'Three things to know';

  @override
  String get safetyRule1 => 'Warm up your wrists first';

  @override
  String get safetyRule1Note =>
      'Move your wrists and shoulder blades before you start training.';

  @override
  String get safetyRule2 => 'Stop for sharp pain, numbness, or dizziness';

  @override
  String get safetyRule2Note => 'Muscle effort is okay; pain is not';

  @override
  String get safetyRule3 => 'This teaches movement';

  @override
  String get safetyRule3Note =>
      'It does not replace a coach, doctor, or rehabilitation care. Have someone nearby for your first full circle.';

  @override
  String get gotIt => 'Got it';

  @override
  String get startWithAssessment => 'Start with a self-assessment';

  @override
  String get libraryHint => 'Find exercises by muscle group';

  @override
  String moreProgressHint(int count) {
    return '$count days this week';
  }

  @override
  String get playbackSpeed => 'Playback speed';

  @override
  String phaseMoment(String source) {
    return '$source · primary muscles at this moment';
  }

  @override
  String othersInvolved(String names) {
    return 'Also involved · $names';
  }

  @override
  String groupCount(int count) {
    return 'and $count groups';
  }

  @override
  String get allSections => 'All body areas';

  @override
  String get search => 'Search';

  @override
  String get closeSearch => 'Close search';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get spec => 'Dose';

  @override
  String get moreCuesAndSafety => 'More cues, common mistakes, and safety';

  @override
  String get addTodayShort => 'Add today';

  @override
  String get secondsUnit => 'sec';

  @override
  String get painStopShort => 'Stop if you feel discomfort';

  @override
  String get pathTitle => 'Learning path';

  @override
  String continueLesson(String title) {
    return 'Continue · $title';
  }

  @override
  String get allDone => 'All done';

  @override
  String get confirmStageGates => 'To confirm · stage requirements';

  @override
  String get stageGates => 'Stage self-assessment · self-reported';

  @override
  String get weekDays => 'Training days this week';

  @override
  String get streak => 'Day streak';

  @override
  String get recent => 'Recent';

  @override
  String get weekdayLabels => 'Mon,Tue,Wed,Thu,Fri,Sat,Sun';

  @override
  String get todayLabel => 'Today';

  @override
  String get completed => 'Complete';

  @override
  String get playbackGroup => 'Playback';

  @override
  String get otherGroup => 'Other';

  @override
  String get aboutFlare => 'About Flare';

  @override
  String get aboutHint => 'Version, sources and licenses, local data';

  @override
  String get safetyHint => 'Three things before training';

  @override
  String get teachingTitle => 'Teaching notes';

  @override
  String get licenses => 'Open-source licenses';

  @override
  String minutesShort(int count) {
    return '$count min';
  }

  @override
  String get lessonPhases => 'Related motion phases';

  @override
  String phasesShort(String list) {
    return 'Phases $list';
  }

  @override
  String get appearanceGroup => 'Appearance';

  @override
  String get appearanceLabel => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeLight => 'Light';

  @override
  String get sceneLoading => 'Loading 3D motion';

  @override
  String get endSessionTitle => 'End this session?';

  @override
  String get endSessionBody =>
      'The completed portion will be saved as an incomplete record.';

  @override
  String get endSessionConfirm => 'End and save';

  @override
  String get keepTraining => 'Keep training';

  @override
  String get removedFromToday => 'Removed from today’s training';

  @override
  String get undo => 'Undo';

  @override
  String get addedTodayToast => 'Added to today’s training';

  @override
  String trainedOn(String day) {
    return 'Trained · $day';
  }

  @override
  String notTrainedOn(String day) {
    return 'Not trained · $day';
  }

  @override
  String get drillDemo => 'Watch exercise demo';

  @override
  String get demoReplay => 'Replay';

  @override
  String get demoSeek => 'Playback position';

  @override
  String get demoSpeed => 'Demo speed';

  @override
  String get demoFailed => 'Video is temporarily unavailable. Try again.';

  @override
  String get demoPaused => 'Training paused; demo paused too';

  @override
  String get languageLabel => 'Language';

  @override
  String get languageSystem => 'Follow system';

  @override
  String get languageTitle => 'App language';

  @override
  String get sceneAccessibleTitle => 'Flare 3D motion';

  @override
  String weekDayLabel(String day) {
    return '$day';
  }

  @override
  String get syncEffort => 'Muscle map';

  @override
  String get muscleMap => 'Muscle map';

  @override
  String get phaseMapAccessibility =>
      'Front and back muscle maps synchronized with the motion phase';

  @override
  String viewGroup(String group) {
    return 'View $group';
  }

  @override
  String get reviewFirstPhases =>
      'Self-review phases 09–11: did rear support, weight shifts, and side support flow smoothly?';

  @override
  String get reviewFullLoop =>
      'Self-review the full loop: did hand changes, leg openings, and rhythm flow smoothly?';

  @override
  String get wristFlexion => 'Wrist flexion';

  @override
  String get wristExtension => 'Wrist extension';

  @override
  String get plansByAngle => 'By angle';

  @override
  String get plansByMuscle => 'By muscle group';

  @override
  String get anglePlanLabel => 'Angle plan';

  @override
  String get musclePlanLabel => 'Muscle plan';

  @override
  String get angleSupportPlanIntro =>
      'One hand down, legs in a high V. Build strength for a steady hold.';

  @override
  String get deltoidsPlanIntro =>
      'Hold your body over one hand. Your delts drive every flare.';

  @override
  String get planTrainingContent => 'Workout';

  @override
  String get planMuscleLinkHint => 'Tap a muscle for its plan';

  @override
  String get planSpecialized => 'Focused plan';

  @override
  String planRestSeconds(int seconds) {
    return 'Rest $seconds sec';
  }

  @override
  String get planBodyweightSubstitution => 'Bodyweight swap';

  @override
  String get planBodyweightScene => 'Bodyweight';

  @override
  String get hubAngle => 'Angle';

  @override
  String get hubMuscle => 'Muscles';

  @override
  String hubMinutesFrom(int count) {
    return 'From $count min';
  }

  @override
  String get hubThreeTiers => 'Three levels';

  @override
  String get hubPrimaryMuscles => 'Main muscles in this phase';

  @override
  String get hubSpecializedPlan => 'Targeted plan';

  @override
  String get hubSupportTab => 'Support';

  @override
  String get hubCoreTab => 'Core';

  @override
  String get hubLegsTab => 'Legs';

  @override
  String get hubStillPlanning => 'In preparation';

  @override
  String get hubPlanComingSoon => 'Targeted plan in preparation';

  @override
  String hubViewNamedPlan(String name) {
    return 'View the “$name” plan';
  }

  @override
  String get hubPhase09Caption =>
      'Plant both hands and lift your spread legs forward.';

  @override
  String get hubPhase10Caption => 'Shift your weight from both hands to one.';

  @override
  String get hubPhase11Caption =>
      'Support your whole body sideways on one hand. That shoulder works hardest.';

  @override
  String get hubPhase12Caption =>
      'Turn to face forward and scissor your legs past the front.';

  @override
  String get hubPhase13Caption =>
      'Plant both hands behind you and sweep your legs back.';

  @override
  String get hubPhase14Caption =>
      'Switch hands and sweep your straight legs back.';

  @override
  String get hubPhase15Caption =>
      'Support on the other hand and hold a high V.';

  @override
  String get hubPhase16Caption =>
      'Turn face down and sweep your legs behind you.';

  @override
  String get planTierBeginner => 'Beginner';

  @override
  String get planTierIntermediate => 'Intermediate';

  @override
  String get planTierAdvanced => 'Advanced';

  @override
  String get planVariantBeginner => 'Beginner';

  @override
  String get planVariantPro => 'Pro';

  @override
  String get planActiveMuscles => 'Muscles worked';

  @override
  String get planExercises => 'Exercises';

  @override
  String planDosePerSide(String dose) {
    return '$dose · per side';
  }

  @override
  String get planTierSummary => 'Beginner · Intermediate · Advanced';

  @override
  String get plans => 'Plans';

  @override
  String get plansHint => 'Targeted workouts and your plans';

  @override
  String get plansLastSession => 'Last session';

  @override
  String get plansContinue => 'Continue';

  @override
  String get plansToday => 'Today';

  @override
  String get plansYesterday => 'Yesterday';

  @override
  String plansFinishedCount(int completed, int total) {
    return '$completed/$total exercises';
  }

  @override
  String get plansNewCompactHint => 'Combine your regular exercises';

  @override
  String get plansNewEmptyHint => 'Group the exercises you do most';

  @override
  String get plansAnglesTitle => 'Challenging flare angles';

  @override
  String get plansAnglesDescription =>
      'Build stability in the toughest moments of a full flare.';

  @override
  String get plansMusclesTitle => 'Muscle groups to strengthen';

  @override
  String get plansMusclesDescription =>
      'Areas under the most strain during a flare.';

  @override
  String plansSeeAll(int count) {
    return 'All $count';
  }

  @override
  String get plansOneHandSupport => 'One-hand support';

  @override
  String get plansTwoHandSupport => 'Two-hand support';

  @override
  String get plansThreeLevels => '3 levels';

  @override
  String get plansAiTitle => 'AI plan';

  @override
  String get plansAiHint =>
      'Choose a setting, duration and muscle group for a targeted plan.';

  @override
  String get plansAiUnavailable => 'AI is unavailable';

  @override
  String get plansReady => 'Ready-made sets';

  @override
  String get plansMine => 'My plans';

  @override
  String get planNew => 'New plan';

  @override
  String get planNewHint =>
      'Group the drills you repeat and start them in one tap';

  @override
  String planMeta(int count, int minutes) {
    return '$count drills · about $minutes min';
  }

  @override
  String get planStart => 'Start';

  @override
  String get planSaveAsMine => 'Save as my plan';

  @override
  String get premiumCopyRoutine => 'Copy plan';

  @override
  String get planSaved => 'Saved to My plans';

  @override
  String get planEdit => 'Edit';

  @override
  String get planDelete => 'Delete plan';

  @override
  String get planDeleted => 'Plan deleted';

  @override
  String get planNameHint => 'Plan name';

  @override
  String get planDefaultName => 'My session';

  @override
  String get planAddDrills => 'Add drills';

  @override
  String get planEmptyDrills => 'No drills yet. Add a few to begin';

  @override
  String get planSave => 'Save';

  @override
  String get planAddTo => 'Add to plan';

  @override
  String planAddedTo(String name) {
    return 'Added to “$name”';
  }

  @override
  String get planNewWith => 'New plan with this drill';

  @override
  String get planNext => 'Next';

  @override
  String get planSkip => 'Skip';

  @override
  String get planAllDone => 'Set complete';

  @override
  String get pickerSearchHint => 'Search drills';

  @override
  String pickerResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count drills',
      one: '1 drill',
    );
    return '$_temp0';
  }

  @override
  String get pickerNoResults => 'No matching drills found';

  @override
  String pickerPrimaryMuscles(String muscles) {
    return 'Main muscles: $muscles';
  }

  @override
  String get pickerTitle => 'Choose drills';

  @override
  String pickerSelected(int count) {
    return '$count selected';
  }

  @override
  String get planReorderHint => 'Drag the handle to reorder';

  @override
  String get planRemoveDrill => 'Remove from plan';

  @override
  String get presetWarmup => 'Warm-up';

  @override
  String get presetWarmupLine =>
      'Wake up wrists and shoulder blades before every session';

  @override
  String get presetSupport => 'Arm support';

  @override
  String get presetSupportLine => 'Hold the floor, stay stable';

  @override
  String get presetCore => 'Core compression';

  @override
  String get presetCoreLine => 'Lift the hips, fold the legs in';

  @override
  String get presetLegs => 'Leg circles';

  @override
  String get presetLegsLine => 'Open the legs, swing them round';

  @override
  String get presetSide => 'Side support';

  @override
  String get presetSideLine =>
      'Steady side plank, no shoulder sag on the switch';

  @override
  String get presetFlare => 'Full flare chain';

  @override
  String get presetFlareLine => 'Every main flare muscle group in one set';

  @override
  String get planUpNext => 'Up next';

  @override
  String planDrillCount(int count) {
    return '$count drills';
  }

  @override
  String get settingsHint => 'Appearance, playback, quality';

  @override
  String get planRunEnded => 'Session ended';

  @override
  String get trainerSoundOn => 'Turn on voice and sounds';

  @override
  String get trainerSoundOff => 'Turn off voice and sounds';

  @override
  String get filterAction => 'Filter';

  @override
  String get filterReset => 'Reset';

  @override
  String filterShowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $count drills',
      one: 'Show 1 drill',
    );
    return '$_temp0';
  }

  @override
  String get filterScene => 'Setting';

  @override
  String get filterSection => 'Body area';

  @override
  String get pickerAdded => 'Added';

  @override
  String get recordsStreakUnit => 'day streak';

  @override
  String get recordsSessions => 'Sessions';

  @override
  String get recordsMinutes => 'Minutes';

  @override
  String get recordsDays => 'Days trained';

  @override
  String get recordsThisWeek => 'This week';

  @override
  String get recordsHeatmap => 'Last 16 weeks';

  @override
  String get recordsMilestones => 'Milestones';

  @override
  String milestoneDays(int count) {
    return '$count-day streak';
  }

  @override
  String milestoneLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days to go',
      one: '1 day to go',
    );
    return '$_temp0';
  }

  @override
  String milestoneEarned(String date) {
    return 'Earned $date';
  }

  @override
  String get milestoneLocked => 'Locked';

  @override
  String milestoneUnlocked(int count) {
    return 'Milestone unlocked: $count-day streak';
  }

  @override
  String get recordsEmptyTitle => 'No sessions yet';

  @override
  String get recordsEmptyAction => 'Try your first drill';

  @override
  String get heatLess => 'Less';

  @override
  String get heatMore => 'More';

  @override
  String pickerAddCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $count drills',
      one: 'Add 1 drill',
    );
    return '$_temp0';
  }

  @override
  String libraryDose(int sets, String amount) {
    return '$sets sets × $amount';
  }

  @override
  String get planEquipmentNeeded => 'You\'ll need:';

  @override
  String planEquipmentNameForId(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'mat': 'Exercise mat',
      'chair': 'Chair',
      'band': 'Resistance band',
      'dumbbell': 'Dumbbell',
      'wall': 'Wall',
      'cable': 'Cable machine',
      'block': 'Yoga block',
      'pullup_bar': 'Pull-up bar',
      'parallettes': 'Parallettes',
      'dip_bars': 'Dip bars',
      'slider': 'Exercise sliders',
      'rings': 'Gymnastic rings',
      'landmine': 'Landmine attachment',
      'swiss_ball': 'Exercise ball',
      'roman_chair': 'Roman chair',
      'kettlebell': 'Kettlebell',
      'reverse_hyper': 'Reverse hyper machine',
      'ghd': 'Glute-ham developer',
      'hip_abductor_machine': 'Hip abductor machine',
      'leg_extension_machine': 'Leg extension machine',
      'foam_roller': 'Foam roller',
      'towel': 'Towel',
      'doorframe': 'Doorframe',
      'bench': 'Weight bench',
      'barbell': 'Barbell',
      'clamp_pad': 'Small pad',
      'door_anchor': 'Door anchor',
      'ankle_strap': 'Ankle strap',
      'countertop': 'Sturdy countertop',
      'ab_wheel': 'Ab wheel',
      'stable_table': 'Sturdy table',
      'sofa_bed_anchor': 'Secure anchor point on a sofa or bed',
      'stairs': 'Stairs',
      'table': 'Table or countertop',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get warmupCooldownHeading => 'Before and after';

  @override
  String get preWorkoutWarmup => 'Pre-workout warm-up';

  @override
  String get warmupStretch => 'Pre-workout stretching';

  @override
  String get warmupActivation => 'Muscle activation';

  @override
  String get noWarmupDrills => 'No warm-up exercises available yet';

  @override
  String get postWorkoutStretch => 'Post-workout';

  @override
  String preWorkoutWarmupPrompt(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return 'Not warmed up? Try the $minutesString-minute ';
  }

  @override
  String planCirclesInBothDirections(int count) {
    return '$count circles each way per side';
  }

  @override
  String get planCircleClockwise => 'Clockwise';

  @override
  String get planCircleCounterclockwise => 'Counterclockwise';

  @override
  String planPeakHold(int seconds) {
    return 'Hold at the top for $seconds s';
  }

  @override
  String get continuePostWorkoutStretch => 'Continue with post-workout';

  @override
  String get cooldownPlanCardSubtitle => '3 levels · Bodyweight';

  @override
  String get cooldownStrengtheningHeading => 'A Targeted strengthening';

  @override
  String get cooldownStretchHeading => 'B Full-body stretching';

  @override
  String get skipCooldownStrengthening =>
      'Skip strengthening and go to full-body stretching';

  @override
  String get cooldownStrengtheningAdvice =>
      'Aim for 2–3 times a week on alternate days. Skip strengthening if you already trained upper-body strength today or your wrists feel sore.';

  @override
  String cooldownStrengtheningRounds(int rounds) {
    return '$rounds rounds';
  }

  @override
  String cooldownStrengtheningRest(int seconds, int roundSeconds) {
    return '${seconds}s between exercises · ${roundSeconds}s between rounds';
  }

  @override
  String cooldownSecondsRange(int min, int max) {
    return '$min–$max sec';
  }

  @override
  String cooldownRepsRange(int min, int max) {
    return '$min–$max reps';
  }

  @override
  String cooldownRepsPerPosition(int reps) {
    return '$reps reps each';
  }

  @override
  String cooldownPnfSeconds(int seconds) {
    return '${seconds}s PNF';
  }

  @override
  String bodyweightPlanMinutes(int minutes) {
    return '$minutes min · Bodyweight';
  }

  @override
  String get temporaryPlanDemo => 'Temporary demo';
}
