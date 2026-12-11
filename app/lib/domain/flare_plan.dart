enum FlarePlanKind { angle, muscle, warmup, cooldown }

enum FlarePlanVariant {
  beginner(1),
  pro(3);

  const FlarePlanVariant(this.tier);

  final int tier;
}

enum FlareWarmupSection { stretch, activation }

enum FlareStretchPosture { standing, kneeling, seated, supine }

/// A curated plan with authored exercises and doses.
class FlarePlan {
  FlarePlan._({
    required this.id,
    required this.kind,
    required this.target,
    required List<int> mirrors,
    required this.tier,
    this.variant,
    this.estimatedMinutes,
    this.selectedSection,
    required List<FlarePlanItem> items,
    required List<FlarePlanItem> strengtheningItems,
    required this.strengtheningRounds,
    required this.strengtheningRestSeconds,
    required this.strengtheningRoundRestSeconds,
  }) : mirrors = List.unmodifiable(mirrors),
       items = List.unmodifiable(items),
       strengtheningItems = List.unmodifiable(strengtheningItems);

  final String id;
  final FlarePlanKind kind;

  /// Phase source or muscle group for targeted plans.
  final Object? target;
  int? get phaseSource => kind == FlarePlanKind.angle ? target as int : null;
  String? get groupId => kind == FlarePlanKind.muscle ? target as String : null;
  final List<int> mirrors;
  final int tier;
  final FlarePlanVariant? variant;
  final int? estimatedMinutes;
  final FlareWarmupSection? selectedSection;

  /// The pack and its voice manifest keep using [id]. Record the section
  /// separately in the SDK plan ID so an unfinished session stays in its tab.
  String get executionId =>
      selectedSection == null ? id : '$id#${selectedSection!.name}';
  bool get isSupplemental =>
      kind == FlarePlanKind.warmup || kind == FlarePlanKind.cooldown;

  /// Plans with a fixed prescription use the existing scene token in logs.
  String sceneFor(String preferred) =>
      isSupplemental || variant != null ? 'A' : preferred;

  final List<FlarePlanItem> items;

  final List<FlarePlanItem> strengtheningItems;
  final int strengtheningRounds;
  final int strengtheningRestSeconds;
  final int strengtheningRoundRestSeconds;

  Iterable<FlarePlanItem> get allItems sync* {
    yield* strengtheningItems;
    yield* items;
  }

  Map<FlareWarmupSection, FlarePlan> warmupSections({
    required bool Function(String) hasDrill,
  }) {
    final available = items.where(
      (item) => item.trainingMediaIdsForScene('A').values.every(hasDrill),
    );
    return {
      for (final section in FlareWarmupSection.values)
        section: ?_warmupSection(section, available),
    };
  }

  /// Use the exercises actually scheduled at start, even if a newer catalog
  /// has since added more of this snapshot's demonstrations.
  FlarePlan? recordedWarmupSection(
    FlareWarmupSection section,
    Set<String> recordedIds,
  ) => _warmupSection(
    section,
    items.where(
      (item) => recordedIds.contains(item.trainingDrillForScene('A')),
    ),
  );

  FlarePlan? _warmupSection(
    FlareWarmupSection section,
    Iterable<FlarePlanItem> available,
  ) {
    if (kind != FlarePlanKind.warmup) return null;
    final selected = available
        .where((item) => item.section == section)
        .toList();
    if (selected.isEmpty) return null;
    if (selected.length == items.length &&
        section == FlareWarmupSection.stretch) {
      return this;
    }
    final minutes = (estimatedMinutes! * selected.length / items.length)
        .round();
    return FlarePlan._(
      id: id,
      kind: kind,
      target: target,
      mirrors: mirrors,
      tier: tier,
      estimatedMinutes: minutes < 1 ? 1 : minutes,
      selectedSection: section,
      items: selected,
      strengtheningItems: strengtheningItems,
      strengtheningRounds: strengtheningRounds,
      strengtheningRestSeconds: strengtheningRestSeconds,
      strengtheningRoundRestSeconds: strengtheningRoundRestSeconds,
    );
  }

  /// Use the SDK item ID so reposition times also work after resuming a
  /// partial plan, where block and item indices may change.
  Map<String, FlareStretchPosture> stretchPosturesForScene(String scene) => {
    for (final item in items) item.trainingDrillForScene(scene): ?item.posture,
  };

  factory FlarePlan.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final kind = switch (json['kind']) {
      'angle' => FlarePlanKind.angle,
      'muscle' => FlarePlanKind.muscle,
      'warmup' => FlarePlanKind.warmup,
      'cooldown' => FlarePlanKind.cooldown,
      _ => throw const FormatException('Unknown Flare plan kind'),
    };
    final target = json['target'];
    final mirrors = json['mirrors'] ?? const [];
    final supplemental =
        kind == FlarePlanKind.warmup || kind == FlarePlanKind.cooldown;
    final variant = switch (json['variant']) {
      null => null,
      'beginner' => FlarePlanVariant.beginner,
      'pro' => FlarePlanVariant.pro,
      _ => throw FormatException('Unknown Flare plan variant: $id'),
    };
    final authoredTier = json['tier'];
    final tier =
        variant?.tier ?? (supplemental ? authoredTier ?? 1 : authoredTier);
    final estimatedMinutes = json['estimatedMinutes'];
    final items = json['items'];
    final strengtheningItems = json['strengtheningItems'] ?? const [];
    final strengtheningRounds = json['strengtheningRounds'] ?? 0;
    final strengtheningRestSeconds = json['strengtheningRestSeconds'] ?? 0;
    final strengtheningRoundRestSeconds =
        json['strengtheningRoundRestSeconds'] ?? 0;
    if (id is! String ||
        id.isEmpty ||
        (kind == FlarePlanKind.angle && target is! int) ||
        (kind == FlarePlanKind.muscle &&
            (target is! String || target.isEmpty)) ||
        mirrors is! List ||
        mirrors.any((value) => value is! int) ||
        (kind != FlarePlanKind.angle && mirrors.isNotEmpty) ||
        (variant != null &&
            (kind != FlarePlanKind.muscle ||
                (authoredTier != null &&
                    (authoredTier is! int || authoredTier != variant.tier)))) ||
        (supplemental &&
            (target != null ||
                (kind == FlarePlanKind.warmup && json['tier'] != null) ||
                estimatedMinutes is! int ||
                estimatedMinutes < 1)) ||
        (!supplemental && estimatedMinutes != null) ||
        tier is! int ||
        tier < 1 ||
        tier > 3 ||
        items is! List ||
        items.isEmpty ||
        strengtheningItems is! List ||
        strengtheningRounds is! int ||
        strengtheningRestSeconds is! int ||
        strengtheningRoundRestSeconds is! int ||
        strengtheningRestSeconds < 0 ||
        strengtheningRoundRestSeconds < 0 ||
        (strengtheningItems.isEmpty
            ? strengtheningRounds != 0 ||
                  strengtheningRestSeconds != 0 ||
                  strengtheningRoundRestSeconds != 0
            : kind != FlarePlanKind.cooldown || strengtheningRounds < 2)) {
      throw FormatException('Invalid Flare plan: $id');
    }
    return FlarePlan._(
      id: id,
      kind: kind,
      target: target,
      mirrors: mirrors.cast<int>(),
      tier: tier,
      variant: variant,
      estimatedMinutes: estimatedMinutes as int?,
      items: [
        for (final (index, item) in items.indexed)
          FlarePlanItem.fromJson(
            Map<String, dynamic>.from(item as Map),
            // Older warm-ups locate their voice clips by original position.
            fallbackVoiceKey: kind == FlarePlanKind.warmup
                ? 'supplemental.$id.${index + 1}'
                : null,
          ),
      ],
      strengtheningItems: [
        for (final item in strengtheningItems)
          FlarePlanItem.fromJson(Map<String, dynamic>.from(item as Map)),
      ],
      strengtheningRounds: strengtheningRounds,
      strengtheningRestSeconds: strengtheningRestSeconds,
      strengtheningRoundRestSeconds: strengtheningRoundRestSeconds,
    );
  }
}

/// An authored exercise and its optional scene-specific substitutions.
class FlarePlanItem {
  const FlarePlanItem._({
    required this.drill,
    required this.dose,
    required this.section,
    this.trainingDrill,
    this.secondaryStretchDrill,
    this.posture,
    this.bodyweight,
    this.bodyweightDose,
    this.home,
    this.homeDose,
    this.voiceCue,
    this.voiceKey,
    this.safetyNote,
    this.displayName,
    this.displayNameEn,
    required this.usesPlaceholderDemo,
  });

  final String drill;
  final FlarePlanDose dose;
  final FlareWarmupSection section;

  /// Optional training identity when two movements share one demonstration.
  final String? trainingDrill;
  final String? secondaryStretchDrill;
  final FlareStretchPosture? posture;
  final String? bodyweight;
  final FlarePlanDose? bodyweightDose;
  final String? home;
  final FlarePlanDose? homeDose;
  final String? voiceCue;
  final String? voiceKey;
  final String? safetyNote;

  /// An authored movement name for the plan's presentation.
  final String? displayName;
  final String? displayNameEn;
  final bool usesPlaceholderDemo;

  int get sets => dose.sets;
  int? get reps => dose.reps;
  int? get seconds => dose.seconds;
  int get restSeconds => dose.restSeconds;
  bool get perSide => dose.perSide;

  String drillForScene(String tier) => switch (tier) {
    'A' => bodyweight ?? drill,
    'B' => home ?? drill,
    _ => drill,
  };

  String trainingDrillForScene(String tier) {
    final media = drillForScene(tier);
    return media == drill ? trainingDrill ?? media : media;
  }

  String? secondaryStretchTrainingIdForScene(String tier) =>
      secondaryStretchDrill == null
      ? null
      : '${trainingDrillForScene(tier)}-secondary';

  String? pnfTrainingIdForScene(String tier) =>
      doseForScene(tier).pnfSeconds == null
      ? null
      : '${trainingDrillForScene(tier)}-pnf';

  Map<String, String> trainingMediaIdsForScene(String tier) {
    final media = drillForScene(tier);
    return {
      trainingDrillForScene(tier): media,
      ?secondaryStretchTrainingIdForScene(tier): ?secondaryStretchDrill,
      ?pnfTrainingIdForScene(tier): media,
    };
  }

  FlarePlanDose doseForScene(String tier) => switch (tier) {
    'A' => bodyweightDose ?? dose,
    'B' => homeDose ?? dose,
    _ => dose,
  };

  factory FlarePlanItem.fromJson(
    Map<String, dynamic> json, {
    String? fallbackVoiceKey,
  }) {
    final drill = json['drill'];
    if (drill is! String || drill.isEmpty) {
      throw FormatException('Invalid Flare plan item: $drill');
    }

    String? optionalText(String key) {
      final value = json[key];
      if (value == null || (value is String && value.isNotEmpty)) {
        return value as String?;
      }
      throw FormatException('Invalid $key for Flare plan item: $drill');
    }

    FlarePlanDose? override(String key) {
      final value = json[key];
      if (value == null) return null;
      if (value is! Map<String, dynamic>) {
        throw FormatException('Invalid $key for Flare plan item: $drill');
      }
      return FlarePlanDose._fromJson(value, '$drill/$key');
    }

    // TODO: Replace temporary demo IDs when their exact demonstrations
    // are available from Pose-Hub, then remove the placeholder flag.
    final demoPending = json['demoPending'] ?? false;
    final displayName = optionalText('displayName');
    final displayNameEn = optionalText('displayNameEn');
    if (demoPending is! bool ||
        (demoPending && displayName == null) ||
        (displayName == null) != (displayNameEn == null)) {
      throw FormatException('Invalid placeholder demonstration: $drill');
    }

    final posture = switch (json['posture']) {
      null => null,
      'standing' => FlareStretchPosture.standing,
      'kneeling' => FlareStretchPosture.kneeling,
      'seated' => FlareStretchPosture.seated,
      'supine' => FlareStretchPosture.supine,
      _ => throw FormatException('Invalid stretch posture: $drill'),
    };

    final dose = FlarePlanDose._fromJson(json, drill);
    final secondary = optionalText('secondaryStretchDrill');
    if (secondary != null && (dose.seconds == null || dose.seconds! < 2)) {
      throw FormatException(
        'A dual stretch needs at least two seconds: $drill',
      );
    }

    return FlarePlanItem._(
      drill: drill,
      dose: dose,
      section: json['section'] == 'activation'
          ? FlareWarmupSection.activation
          : FlareWarmupSection.stretch,
      trainingDrill: optionalText('trainingDrill'),
      secondaryStretchDrill: secondary,
      posture: posture,
      bodyweight: optionalText('bodyweight'),
      bodyweightDose: override('bodyweightDose'),
      home: optionalText('home'),
      homeDose: override('homeDose'),
      voiceCue: optionalText('voiceCue'),
      voiceKey: optionalText('voiceKey') ?? fallbackVoiceKey,
      safetyNote: optionalText('safetyNote'),
      displayName: displayName,
      displayNameEn: displayNameEn,
      usesPlaceholderDemo: demoPending,
    );
  }
}

enum FlarePlanMovement {
  bothCircleDirections,
  alternatingHipSwitch,
  threeWayWristRocks,
}

/// An ordered movement within one authored work interval.
class FlarePlanWorkSegment {
  const FlarePlanWorkSegment._({
    required this.id,
    required this.label,
    this.seconds,
    this.reps,
    this.rhythm,
  });

  final String id;
  final String label;
  final int? seconds;
  final int? reps;
  final Map<String, dynamic>? rhythm;

  factory FlarePlanWorkSegment._fromJson(
    Map<String, dynamic> json,
    String exercise,
  ) {
    final id = json['id'];
    final label = json['label'];
    final seconds = json['seconds'];
    final reps = json['reps'];
    final rhythm = json['rhythm'];
    if (id is! String ||
        id.isEmpty ||
        label is! String ||
        label.isEmpty ||
        (reps == null) == (seconds == null) ||
        (reps != null && (reps is! int || reps < 1)) ||
        (seconds != null && (seconds is! int || seconds < 1)) ||
        (rhythm != null && (reps == null || rhythm is! Map<String, dynamic>))) {
      throw FormatException('Invalid work segment: $exercise/$id');
    }
    return FlarePlanWorkSegment._(
      id: id,
      label: label,
      seconds: seconds as int?,
      reps: reps as int?,
      rhythm: rhythm == null
          ? null
          : Map.unmodifiable(rhythm as Map<String, dynamic>),
    );
  }
}

/// A complete dose, independent of the drill's catalog defaults.
class FlarePlanDose {
  const FlarePlanDose._({
    required this.sets,
    this.reps,
    this.seconds,
    this.holdSeconds,
    this.pnfSeconds,
    this.recommendedMin,
    this.recommendedMax,
    required this.repPositions,
    required this.repPositionsEn,
    required this.workSegments,
    this.lastPositionHoldSeconds,
    this.rhythm,
    this.movement,
    required this.restSeconds,
    required this.perSide,
  });

  final int sets;
  final int? reps;
  final int? seconds;
  final int? holdSeconds;
  final int? pnfSeconds;
  final int? recommendedMin;
  final int? recommendedMax;
  final List<String> repPositions;
  final List<String>? repPositionsEn;

  List<String> repPositionsFor(String language) =>
      language == 'zh' ? repPositions : repPositionsEn ?? repPositions;
  final List<FlarePlanWorkSegment> workSegments;
  final int? lastPositionHoldSeconds;
  final Map<String, dynamic>? rhythm;
  final FlarePlanMovement? movement;
  final int restSeconds;
  final bool perSide;

  bool get bothCircleDirections =>
      movement == FlarePlanMovement.bothCircleDirections;

  factory FlarePlanDose._fromJson(Map<String, dynamic> json, String label) {
    final sets = json['sets'];
    final reps = json['reps'];
    final seconds = json['seconds'];
    final holdSeconds = json['holdSeconds'];
    final pnfSeconds = json['pnfSeconds'];
    final recommendedMin = json['recommendedMin'];
    final recommendedMax = json['recommendedMax'];
    final repPositions = json['repPositions'] ?? const [];
    final repPositionsEn = json['repPositionsEn'];
    final workSegments = json['workSegments'] ?? const [];
    final lastPositionHoldSeconds = json['lastPositionHoldSeconds'];
    final rhythm = json['rhythm'];
    final amount = reps ?? seconds;
    final movement = switch (json['movement']) {
      null => null,
      'bothCircleDirections' => FlarePlanMovement.bothCircleDirections,
      'alternatingHipSwitch' => FlarePlanMovement.alternatingHipSwitch,
      'threeWayWristRocks' => FlarePlanMovement.threeWayWristRocks,
      _ => throw FormatException('Invalid Flare plan movement: $label'),
    };
    final restSeconds = json['restSeconds'];
    final perSide = json['perSide'] ?? false;
    if (sets is! int ||
        sets < 1 ||
        (reps == null) == (seconds == null) ||
        (reps != null && (reps is! int || reps < 1)) ||
        (seconds != null && (seconds is! int || seconds < 1)) ||
        (holdSeconds != null &&
            (holdSeconds is! int || holdSeconds < 1 || reps == null)) ||
        (pnfSeconds != null &&
            (pnfSeconds is! int || pnfSeconds < 1 || seconds == null)) ||
        ((recommendedMin != null || recommendedMax != null) &&
            (recommendedMin is! int ||
                recommendedMax is! int ||
                recommendedMin < 1 ||
                amount is! int ||
                amount < recommendedMin ||
                amount > recommendedMax)) ||
        repPositions is! List ||
        repPositions.any((value) => value is! String || value.isEmpty) ||
        repPositions.toSet().length != repPositions.length ||
        (repPositions.isNotEmpty && reps == null) ||
        (repPositionsEn != null &&
            (repPositionsEn is! List ||
                repPositionsEn.length != repPositions.length ||
                repPositionsEn.any(
                  (value) => value is! String || value.isEmpty,
                ))) ||
        workSegments is! List ||
        workSegments.any((segment) => segment is! Map<String, dynamic>) ||
        (workSegments.isNotEmpty &&
            (seconds == null || perSide != false || movement != null)) ||
        (lastPositionHoldSeconds != null &&
            (lastPositionHoldSeconds is! int ||
                lastPositionHoldSeconds < 1 ||
                repPositions.isEmpty)) ||
        (rhythm != null && (rhythm is! Map<String, dynamic> || reps == null)) ||
        restSeconds is! int ||
        restSeconds < 0 ||
        perSide is! bool ||
        switch (movement) {
          FlarePlanMovement.bothCircleDirections ||
          FlarePlanMovement.alternatingHipSwitch => reps == null,
          FlarePlanMovement.threeWayWristRocks =>
            seconds is! int || seconds < 3 || perSide,
          null => false,
        }) {
      throw FormatException('Invalid Flare plan dose: $label');
    }
    final parsedSegments = [
      for (final segment in workSegments)
        FlarePlanWorkSegment._fromJson(segment as Map<String, dynamic>, label),
    ];
    if (parsedSegments.map((segment) => segment.id).toSet().length !=
            parsedSegments.length ||
        (parsedSegments.isNotEmpty &&
            parsedSegments.every((segment) => segment.seconds != null) &&
            parsedSegments.fold<int>(
                  0,
                  (sum, segment) => sum + segment.seconds!,
                ) !=
                seconds)) {
      throw FormatException('Invalid work segment total: $label');
    }
    return FlarePlanDose._(
      sets: sets,
      reps: reps as int?,
      seconds: seconds as int?,
      holdSeconds: holdSeconds as int?,
      pnfSeconds: pnfSeconds as int?,
      recommendedMin: recommendedMin as int?,
      recommendedMax: recommendedMax as int?,
      repPositions: List.unmodifiable(repPositions.cast<String>()),
      repPositionsEn: repPositionsEn == null
          ? null
          : List.unmodifiable((repPositionsEn as List).cast<String>()),
      workSegments: List.unmodifiable(parsedSegments),
      lastPositionHoldSeconds: lastPositionHoldSeconds as int?,
      rhythm: rhythm == null
          ? null
          : Map.unmodifiable(rhythm as Map<String, dynamic>),
      movement: movement,
      restSeconds: restSeconds,
      perSide: perSide,
    );
  }
}
