import 'package:flare/data/catalog.dart';
import 'package:flare/data/flare_drill_resolver.dart';
import 'package:flare/data/flare_shared_library.dart';
import 'package:flare/domain/training_plan.dart';
import 'package:flare/l10n/app_localizations.dart';
import 'package:flare/trainer/flare_plan_resume.dart';
import 'package:flare/trainer/trainer_voice.dart';
import 'package:flare/trainer/training_plan_adapter.dart';
import 'package:flare/ui/plans_page.dart';
import 'package:flare/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ugk_coach/ugk_coach.dart' as uc;
import 'package:ugk_trainer_runtime/ugk_trainer_runtime.dart' as sdk;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Catalog local;
  late FlareShared shared;
  late sdk.SessionBuilder player;

  setUpAll(() async {
    local = await Catalog.load();
    shared = await FlareShared.load();
    final guides = sdk.CatalogVoiceIndex.fromCatalogJson(
      shared.pack.raw,
      baseUrl: sdk.PoseHubActionLibrary.mediaBaseUriFor(shared.pack),
    );
    player = sdk.SessionBuilder(
      rhythms: shared.rhythms,
      voiceGuideFor: guides.guide,
      guideSideSwitchSecondsFor: guides.sideSwitchSeconds,
    );
  });

  test('all angle and muscle estimates match guided playback', () {
    final plans = [
      for (final angle in local.flarePlanAngles) ...local.plansForAngle(angle),
      for (final group in local.groups)
        for (final tier in [1, 2, 3])
          local.legacyMusclePlanById('muscle-${group.id}-t$tier')!,
      for (final muscle in local.flarePlanMuscles)
        ...local.plansForMuscle(muscle),
    ];
    final mismatches = <String>[];
    var checked = 0;
    for (final authored in {for (final p in plans) p.id: p}.values) {
      for (final scene in ['A', 'B', 'C']) {
        final plan = shared.authoredPlan(authored, local, scene);
        final execution = expandSegmentedTrainingPlan(
          plan,
          local,
          rhythms: shared.rhythms,
          known: (id) => shared.catalog[id] != null,
        );
        final seconds = player
            .phases(execution)
            .where((p) => p.kind != sdk.PhaseKind.prep)
            .fold(0.0, (sum, p) => sum + p.seconds);
        final minutes = (seconds / 60).ceil();
        if (plan.targetMinutes != minutes) {
          mismatches.add('${plan.id}/$scene ${plan.targetMinutes} vs $minutes');
        }
        checked++;
      }
    }
    // 72 angle/legacy plans plus 34 v4 plans under all three preferences.
    expect(checked, (72 + 34) * 3);
    expect(mismatches, isEmpty, reason: '${mismatches.length} of $checked');
  });

  test('resume estimates only remaining moves using the active side order', () {
    final original = trainingPlanFromDrills(
      title: 'Resume',
      id: 'r1',
      drills: [
        sharedDisplayDrill(shared.catalog, 'abs-A')!,
        sharedDisplayDrill(shared.catalog, 'deltoids-B')!,
      ],
      sourceCatalog: shared.catalog,
      timing: shared.routineTiming,
    );
    final routine = TrainingRoutine(
      id: original.id,
      name: original.title,
      drillIds: original.exerciseIds.toList(),
      sdkPlan: original,
    );
    final phases = player.phases(original);
    final elapsed =
        phases
            .takeWhile((p) => p.itemIndex == 0)
            .fold(0.0, (sum, p) => sum + p.seconds) +
        1;
    final result =
        sdk.SessionRecorder(
          plan: original,
          totalExercises: 2,
          startedAt: DateTime.now().subtract(Duration(seconds: elapsed.ceil())),
        ).finish(
          sdk.SessionEngine(phases)..update(elapsed),
          activeSeconds: elapsed,
        );
    expect(result.completedExercises, 1);
    final resume = FlarePlanResume.resolve(
      catalog: local,
      sessions: [result],
      routines: [routine],
    )!;
    final remaining = resume.continueFrom(
      original,
      rhythms: shared.rhythms,
      timing: shared.routineTiming,
      catalog: local,
    )!;
    expect(remaining.items.single, same(original.items.last));
    expect(
      remaining.targetMinutes,
      (player.planSeconds(remaining) / 60).ceil(),
    );
  });

  test('AI duration counts one alternating pair for either dose style', () {
    const timing = uc.PlanDuration();
    var perSide = 0;
    final wholePairs = <String>{};
    for (final drill in shared.catalog.drills) {
      final rhythm = shared.rhythms[drill.id]!;
      if (!rhythm.alternatePair) continue;
      if (drill.unilateral) {
        perSide++;
      } else {
        wholePairs.add(drill.id);
      }
      expect(
        timing.repSeconds(drill) * (drill.unilateral ? 2 : 1),
        closeTo(rhythm.cycleFor(), 1e-8),
        reason: drill.id,
      );
    }
    expect(perSide, 70);
    expect(wholePairs, {
      's-9090',
      't-9090-hip-switch-planted',
      't-high-plank-back-kick',
    });
  });

  test('an explicit saved timer stays timed on a counted public action', () {
    final routine = TrainingRoutine(
      id: 'custom',
      name: 'Existing plan',
      drillIds: const ['deltoids-A'],
      doses: const {
        'deltoids-A': RoutineDose(
          sets: 2,
          mode: DoseMode.time,
          target: 12,
          perSide: true,
          restSec: 34,
        ),
      },
    );
    final plan = trainingPlanFromDrills(
      title: routine.name,
      drills: routine.drills(local),
      sourceCatalog: shared.catalog,
      timing: shared.routineTiming,
    );
    final phases = player.phases(
      expandSegmentedTrainingPlan(plan, local, rhythms: shared.rhythms),
    );
    expect(plan.items.single.segments, isEmpty);
    final work = phases.where((p) => p.isWork);
    expect(work.map((p) => p.seconds), [12, 12, 12, 12]);
    expect(work.every((p) => p.reps == null), isTrue);
    expect(phases.singleWhere((p) => p.kind == sdk.PhaseKind.rest).seconds, 34);
  });

  test('prep is separate from the displayed plan and count-in beats', () async {
    final routine = TrainingRoutine(
      id: 'timing',
      name: 'Two moves',
      drillIds: const ['abs-A', 'chest-A'],
      doses: const {
        'abs-A': RoutineDose(
          sets: 1,
          mode: DoseMode.time,
          target: 20,
          perSide: false,
          restSec: 30,
        ),
        'chest-A': RoutineDose(
          sets: 1,
          mode: DoseMode.reps,
          target: 2,
          perSide: true,
          restSec: 45,
        ),
      },
    );
    final plan = trainingPlanFromDrills(
      title: routine.name,
      drills: routine.drills(local),
      sourceCatalog: shared.catalog,
      timing: shared.routineTiming,
    );
    final phases = player.phases(plan);
    expect(phases.map((p) => p.seconds), [10, 20, 15, 16, 0]);
    expect(phases.first.kind, sdk.PhaseKind.prep);
    expect(phases[2].kind, sdk.PhaseKind.rest);
    expect(phases[3].startsRepsOnBeat, isTrue);
    expect(plan.targetMinutes, 1);
    final seconds = estimateTrainingPlanSeconds(
      plan,
      local,
      timing: shared.routineTiming,
    );
    expect(seconds, 51);
    final source = await loadTrainerVoiceSource(leftFirst: false);
    final script = sdk.SessionScript(source: source, lang: 'zh');
    final counts = script
        .cues(phases[3], planSeconds: seconds)
        .where((cue) => cue.onBeat && cue.priority == sdk.CuePriority.count);
    expect(counts.map((cue) => cue.at), [0, 8]);
    expect(counts.map((cue) => cue.voiceClips), [
      ['n.1'],
      ['n.2'],
    ]);
  });

  for (final savedSdkPlan in [false, true]) {
    testWidgets('detail uses active execution timing (SDK: $savedSdkPlan)', (
      tester,
    ) async {
      final previous = FlareShared.current;
      FlareShared.current = shared;
      addTearDown(() => FlareShared.current = previous);
      final drills = [
        if (savedSdkPlan)
          sharedDisplayDrill(shared.catalog, 'deltoids-B')!
        else
          local.drillById('deltoids-B')!,
      ];
      final plan = trainingPlanFromDrills(
        title: 'Slow reps',
        drills: drills,
        sourceCatalog: shared.catalog,
        timing: shared.routineTiming,
      );
      final expanded = expandSegmentedTrainingPlan(
        plan,
        local,
        rhythms: shared.rhythms,
      );
      final phases = player.phases(expanded);
      final item = plan.items.single;
      final work = phases.where((p) => p.isWork);
      expect(work, hasLength(2 * item.sets));
      expect(work.every((p) => p.seconds == 14 * item.reps!), isTrue);
      final rest = phases.where((p) => p.kind == sdk.PhaseKind.rest);
      expect(rest, hasLength(2 * (item.sets - 1)));
      expect(rest.every((p) => p.seconds == item.restSeconds), isTrue);
      expect(
        phases.singleWhere((p) => p.kind == sdk.PhaseKind.switchSide).seconds,
        10,
      );
      final seconds = phases
          .where((p) => p.kind != sdk.PhaseKind.prep)
          .fold(0.0, (sum, p) => sum + p.seconds);
      await tester.pumpWidget(
        MaterialApp(
          theme: flareTheme(Brightness.dark),
          locale: const Locale('zh'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: PlanDetailPage(
              title: plan.title,
              catalog: local,
              sdkPlan: savedSdkPlan ? plan : null,
              drills: drills,
              onBack: () {},
              onStart: () {},
              onDrill: (_) {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final strings = AppLocalizations.of(
        tester.element(find.byType(PlanDetailPage)),
      );
      expect(
        find.text(strings.planMeta(1, (seconds / 60).ceil())),
        findsOneWidget,
      );
      expect(plan.targetMinutes, (seconds / 60).ceil());
    });
  }
}
