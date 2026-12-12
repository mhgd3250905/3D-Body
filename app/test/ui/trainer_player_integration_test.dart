import 'dart:convert';
import 'dart:io';

import 'package:flare/control/learning_store.dart';
import 'package:flare/data/catalog.dart';
import 'package:flare/data/flare_drill_resolver.dart';
import 'package:flare/data/flare_public_media.dart';
import 'package:flare/data/flare_shared_library.dart';
import 'package:flare/data/flare_v5_drill.dart';
import 'package:flare/l10n/app_localizations.dart';
import 'package:flare/l10n/languages.dart';
import 'package:flare/platform/scene/scene_controller.dart';
import 'package:flare/trainer/trainer_voice.dart';
import 'package:flare/trainer/training_plan_adapter.dart';
import 'package:flare/ui/app_shell.dart';
import 'package:flare/ui/content_pages.dart';
import 'package:flare/ui/flare_v5_media.dart';
import 'package:flare/ui/theme.dart';
import 'package:flare/ui/trainer_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ugk_coach/ugk_coach.dart' as uc;
import 'package:ugk_trainer_runtime/ugk_trainer.dart' as sdk;

import '../domain/fixtures.dart';
import 'flow_regressions_test.dart' as flow;

class _Storage implements LocalStateStorage {
  String? value;
  bool failNext = false;
  @override
  Future<String?> read(String key) async => value;
  @override
  Future<void> write(String key, String value) async {
    if (failNext) {
      failNext = false;
      throw StateError('test write failure');
    }
    this.value = value;
  }
}

class _RecordingVoiceOutput extends sdk.MutedVoiceOutput {
  final spoken = <String>[];

  @override
  Future<void> speak(List<String> assets) async {
    spoken.addAll(assets);
  }
}

uc.TrainingPlan _plan({bool reps = false}) => uc.TrainingPlan(
  id: 'player-integration',
  source: 'template',
  title: 'Integration',
  goal: 'flare',
  scene: 'home',
  level: 1,
  targetMinutes: 1,
  blocks: [
    uc.PlanBlock(
      id: 'main',
      name: 'Main',
      type: uc.BlockType.main,
      items: [
        const uc.PlanItem(
          exerciseId: 'abs-A',
          mode: uc.DoseMode.time,
          sets: 1,
          workSeconds: 1,
          perSide: false,
          restSeconds: 0,
        ),
        uc.PlanItem(
          exerciseId: 'chest-A',
          mode: reps ? uc.DoseMode.reps : uc.DoseMode.time,
          sets: 1,
          reps: reps ? 2 : null,
          workSeconds: reps ? null : 1,
          perSide: false,
          restSeconds: 0,
        ),
      ],
    ),
  ],
);

Future<void> _advance(WidgetTester tester, int seconds) async {
  for (var n = 0; n < seconds * 10; n++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Duration for fixtures with fixed prep and no guided side changes.
/// Explicit timers in the playback copy take precedence over default reps.
double _sessionSeconds(sdk.TrainerPlayer player) => sdk.SessionBuilder(
  rhythms: player.rhythms,
  rhythmDefaults: player.rhythmDefaults,
  prepSeconds: player.prepSeconds,
  transitionSeconds: player.transitionSeconds,
).phases(player.plan).fold(0.0, (total, phase) => total + phase.seconds);

sdk.TrainerPlayer _player(WidgetTester tester) =>
    tester.widget<sdk.TrainerPlayer>(find.byType(sdk.TrainerPlayer));

Future<void> _expectPoster(WidgetTester tester, String id) async {
  final media = find.byWidgetPredicate(
    (widget) => widget is sdk.DrillMediaView && widget.media.id == id,
  );
  expect(media, findsOneWidget);
  expect(
    tester.widget<sdk.DrillMediaView>(media).media.posterAsset,
    '${FlarePublicMedia.coverRoot}$id.webp',
  );
  final decoded = find.descendant(
    of: media,
    matching: find.byWidgetPredicate(
      (widget) => widget is RawImage && widget.image != null,
    ),
  );
  // Asset IO and codec callbacks need real asynchronous work; advancing the
  // fake session clock could skip the very segment whose poster we inspect.
  for (var i = 0; i < 100 && decoded.evaluate().isEmpty; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await tester.pump();
  }
  expect(decoded, findsWidgets);
}

Future<LearningStore> _open(
  WidgetTester tester, {
  String language = 'zh',
  bool dark = false,
  bool sound = true,
  bool reps = false,
  uc.TrainingPlan? sdkPlan,
  Catalog? catalog,
  FlarePlan? supplementalPlan,
  sdk.TrainingMediaPolicy? mediaPolicy,
  sdk.VoiceOutput? voiceOutput,
  _Storage? storage,
  List<sdk.SessionResult>? popped,
  ValueNotifier<bool>? previewLocked,
  VoidCallback? onContinueCooldown,
  double textScale = 1,
}) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final store = LearningStore(
    catalog: catalog ?? loadCatalogFixture(),
    storage: storage ?? _Storage(),
  );
  await store.initialize();
  if (!sound) await store.updateSettings(sound: false);
  addTearDown(store.dispose);
  await tester.pumpWidget(
    MaterialApp(
      theme: flareTheme(Brightness.light),
      darkTheme: flareTheme(Brightness.dark),
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      locale: localeForLanguage(language),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) {
        final page = MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        );
        return mediaPolicy == null
            ? page
            : sdk.TrainingMediaPolicyScope(policy: mediaPolicy, child: page);
      },
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: TextButton(
              key: const ValueKey('open-player'),
              onPressed: () async {
                Widget trainingPage(bool locked) => FlareTrainingPage(
                  plan: sdkPlan ?? _plan(reps: reps),
                  catalog: store.catalog,
                  store: store,
                  startInPreview: previewLocked != null,
                  previewLocked: locked,
                  onContinueCooldown: onContinueCooldown,
                  supplementalPlan: supplementalPlan,
                  voiceOutput: voiceOutput ?? sdk.MutedVoiceOutput(),
                  keepAlive: false,
                );
                final result = await Navigator.of(context)
                    .push<sdk.SessionResult>(
                      MaterialPageRoute(
                        builder: (_) => previewLocked == null
                            ? trainingPage(false)
                            : ValueListenableBuilder<bool>(
                                valueListenable: previewLocked,
                                builder: (_, locked, _) => trainingPage(locked),
                              ),
                      ),
                    );
                if (result != null) popped?.add(result);
              },
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.byKey(const ValueKey('open-player')));
  for (
    var i = 0;
    i < 30 && find.byType(sdk.TrainerPlayer).evaluate().isEmpty;
    i++
  ) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
  expect(find.byType(sdk.TrainerPlayer), findsOneWidget);
  await tester.pump(const Duration(milliseconds: 400));
  return store;
}

void main() {
  setUpAll(() async {
    for (final name in [
      'FlareSans',
      'NotoSansKR',
      'NotoSansArabic',
      'NotoSansDevanagari',
    ]) {
      await (FontLoader(
        name,
      )..addFont(rootBundle.load('assets/fonts/$name.ttf'))).load();
    }
  });
  setUp(() {
    // Cached futures must not leak from one test's fake async zone to the next.
    rootBundle.clear();
  });
  tearDown(() {
    PaintingBinding.instance.imageCache.clear();
    PaintingBinding.instance.imageCache.clearLiveImages();
  });

  testWidgets('locked training preview requires manual Start after unlock', (
    tester,
  ) async {
    final locked = ValueNotifier(true);
    addTearDown(locked.dispose);
    final semantics = tester.ensureSemantics();
    try {
      final store = await _open(tester, previewLocked: locked);
      final start = find.byKey(const ValueKey('start-training'));
      final startLabel = _player(tester).strings.startTraining;

      final stage = find.byKey(const ValueKey('player-v1-media-viewport'));
      String countdownValue() => tester
          .widget<sdk.TrainerV1PhaseCountdown>(
            find.byType(sdk.TrainerV1PhaseCountdown),
          )
          .value;
      final prepCountdown = countdownValue();
      final stageElement = tester.element(stage);

      expect(_player(tester).startMode, sdk.TrainerStartMode.training);
      expect(_player(tester).startGate, isNotNull);
      expect(
        find.textContaining(_player(tester).strings.prepFirst),
        findsOneWidget,
      );
      expect(find.byType(sdk.TrainerPoster), findsOneWidget);
      expect(start, findsNothing);
      expect(find.bySemanticsLabel(startLabel), findsNothing);
      expect(countdownValue(), prepCountdown);

      await _advance(tester, 15);
      expect(start, findsNothing);
      expect(countdownValue(), prepCountdown);
      expect(store.trainerSessions, isEmpty);

      locked.value = false;
      await _advance(tester, 15);
      expect(start.hitTestable(), findsOneWidget);
      expect(countdownValue(), prepCountdown);
      expect(tester.element(stage), same(stageElement));
      expect(store.trainerSessions, isEmpty);

      await tester.tap(start);
      await _advance(tester, 2);
      expect(start, findsNothing);
      expect(countdownValue(), isNot(prepCountdown));
      expect(tester.element(stage), same(stageElement));
    } finally {
      semantics.dispose();
    }
  });

  for (final exit in ['close', 'edge swipe', 'system back']) {
    testWidgets('locked training preview exits via $exit without saving', (
      tester,
    ) async {
      final locked = ValueNotifier(true);
      addTearDown(locked.dispose);
      final results = <sdk.SessionResult>[];
      final store = await _open(tester, previewLocked: locked, popped: results);
      switch (exit) {
        case 'close':
          await tester.tap(find.byKey(const ValueKey('close')));
        case 'edge swipe':
          await tester.dragFrom(const Offset(12, 300), const Offset(160, 0));
        case 'system back':
          await tester.binding.handlePopRoute();
      }
      await tester.pumpAndSettle();
      expect(find.byType(FlareTrainingPage), findsNothing);
      expect(results, isEmpty);
      expect(store.trainerSessions, isEmpty);
    });
  }

  testWidgets('paid training retains the system-back confirmation', (
    tester,
  ) async {
    final store = await _open(tester);
    final player = _player(tester);
    expect(player.startMode, sdk.TrainerStartMode.training);
    expect(
      find.byKey(const ValueKey('player-v1-media-viewport')),
      findsOneWidget,
    );

    await tester.binding.handlePopRoute();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byKey(const ValueKey('close-confirm')), findsOneWidget);
    expect(find.byType(FlareTrainingPage), findsOneWidget);
    expect(store.trainerSessions, isEmpty);

    await tester.tap(find.text(player.strings.closeCancel));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byKey(const ValueKey('close-confirm')), findsNothing);
    expect(find.byType(FlareTrainingPage), findsOneWidget);
  });

  testWidgets('V5 and public media run in the same SDK session', (
    tester,
  ) async {
    final policy = (await tester.runAsync(
      () => FlarePublicMedia.load(
        rootDirectory: '../output/trainer-widget-media-20261102',
        prefetchBeforeTraining: false,
      ),
    ))!;
    FlarePublicMedia.current = policy;
    addTearDown(() {
      FlarePublicMedia.current = null;
      policy.repository.dispose();
    });
    final base = _plan();
    final plan = base.copyWith(
      blocks: [
        uc.PlanBlock(
          id: 'main',
          name: 'Main',
          type: uc.BlockType.main,
          items: [
            const uc.PlanItem(
              exerciseId: flareV5DrillId,
              mode: uc.DoseMode.reps,
              sets: 1,
              reps: 1,
              perSide: false,
              restSeconds: 0,
            ),
            base.items.first,
          ],
        ),
      ],
    );
    final store = await _open(tester, sdkPlan: plan);
    expect(policy.posterAssetFor(flareV5DrillId), flareV5PosterAsset);
    expect(policy.actionFor(flareV5DrillId), isNull);
    expect(find.byType(FlareV5Media), findsOneWidget);
    final player = _player(tester);
    final phases = sdk.SessionBuilder(
      rhythms: player.rhythms,
      rhythmDefaults: player.rhythmDefaults,
      prepSeconds: player.prepSeconds,
      transitionSeconds: player.transitionSeconds,
    ).phases(player.plan);
    final firstWork = phases.firstWhere((phase) => phase.isWork);
    expect(firstWork.countedOnClock, isTrue);
    await _advance(tester, phases.first.seconds.ceil() + 1);
    expect(find.byKey(const ValueKey('counter')), findsOneWidget);
    expect(find.byType(FlareV5Media), findsOneWidget);
    await _advance(tester, firstWork.seconds.ceil() + 1);
    expect(find.byType(FlareV5Media), findsNothing);
    await _expectPoster(tester, base.items.first.exerciseId);
    await _advance(tester, player.transitionSeconds + 12);
    expect(store.trainerSessions.single.full, isTrue);
    expect(store.trainerSessions.single.items.map((item) => item.exerciseId), [
      flareV5DrillId,
      base.items.first.exerciseId,
    ]);
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  });

  for (final singleDrill in [false, true]) {
    testWidgets(
      '${singleDrill ? 'selected drill' : 'saved circuit'} in the App shell completes in the SDK and returns',
      (tester) async {
        final semantics = tester.ensureSemantics();
        try {
          await flow.phoneSize(tester);
          final storage = _Storage();
          final catalog = loadCatalogFixture();
          final store = LearningStore(catalog: catalog, storage: storage);
          await store.initialize();
          await store.acknowledgeSafety();
          addTearDown(store.dispose);
          final plan = _plan().copyWith(
            blocks: [
              uc.PlanBlock(
                id: 'selected-circuit',
                name: 'Circuit',
                type: uc.BlockType.circuit,
                rounds: 2,
                restBetweenRoundsSeconds: 1,
                items: _plan().items.toList(),
              ),
            ],
          );
          final routine = await store.createRoutine(
            'Selected routine',
            const ['abs-A'],
            sdkPlan: singleDrill ? null : plan,
            doses: const {
              'abs-A': RoutineDose(
                sets: 1,
                mode: DoseMode.time,
                target: 1,
                perSide: false,
                restSec: 0,
              ),
            },
          );
          final scene = SceneController(commandSink: (_) {});
          addTearDown(scene.dispose);
          final received = <uc.TrainingPlan>[];
          await tester.pumpWidget(
            flow.testApp(
              FlareShell(
                catalog: catalog,
                store: store,
                sceneController: scene,
                enableScene: false,
                trainingPageBuilder: (value) {
                  received.add(value);
                  return FlareTrainingPage(
                    plan: value,
                    catalog: catalog,
                    store: store,
                    voiceOutput: sdk.MutedVoiceOutput(),
                    keepAlive: false,
                  );
                },
              ),
            ),
          );
          await tester.pumpAndSettle();
          scene.receiveEvent({
            'source': 'flare-scene',
            'type': 'ready',
            'time': 0.0,
            'period': 9.0,
            'phase': {'source': 9},
          });
          await tester.pumpAndSettle();
          await flow.openPlansFromHome(tester);
          await tester.tap(find.byKey(ValueKey('routine-${routine!.id}')));
          await tester.pumpAndSettle();
          if (singleDrill) {
            await tester.tap(find.byKey(const ValueKey('plan-row-abs-A')));
            await tester.pumpAndSettle();
            final context = tester.element(find.byType(DrillDetailPage));
            await tester.tap(
              find.text(AppLocalizations.of(context).startTimer),
            );
          } else {
            await tester.tap(find.byKey(const ValueKey('plan-start')));
          }
          for (
            var i = 0;
            i < 50 && find.byType(sdk.TrainerPlayer).evaluate().isEmpty;
            i++
          ) {
            await tester.runAsync(
              () => Future<void>.delayed(const Duration(milliseconds: 10)),
            );
            await tester.pump(const Duration(milliseconds: 100));
          }
          expect(received, hasLength(1));
          expect(find.byType(sdk.TrainerPlayer), findsOneWidget);
          if (singleDrill) {
            expect(received.single.items.single.exerciseId, 'abs-A');
            expect(received.single.items.single.workSeconds, 1);
          } else {
            expect(
              received.single.toJson(),
              plan.copyWith(id: routine.id).toJson(),
            );
          }
          final player = _player(tester);
          // Includes prep, prescribed timers, transitions and circuit rests.
          final total = _sessionSeconds(player);
          await _advance(tester, total.ceil() - 3);
          expect(find.byKey(const ValueKey('finish')), findsNothing);
          expect(store.trainerSessions, isEmpty);
          await _advance(tester, 5);
          expect(find.byKey(const ValueKey('finish')), findsOneWidget);
          expect(store.trainerSessions, hasLength(1));
          final result = store.trainerSessions.single;
          expect(result.planId, received.single.id);
          expect(result.full, isTrue);
          expect(result.items, hasLength(singleDrill ? 1 : 2));
          expect(
            result.items.map((item) => item.completedSets),
            singleDrill ? [1] : [2, 2],
          );
          expect(store.sessions.every((row) => row.completed), isTrue);
          final restored = LearningStore(catalog: catalog, storage: storage);
          await restored.initialize();
          expect(restored.trainerSessions.single.toJson(), result.toJson());
          expect(restored.sessions, hasLength(singleDrill ? 1 : 2));
          restored.dispose();
          await tester.pumpAndSettle();
          await tester.tap(find.byKey(const ValueKey('finish')));
          await tester.pumpAndSettle();
          expect(find.byType(FlareTrainingPage), findsNothing);
          expect(received, hasLength(1));
          expect(store.trainerSessions.single.sessionId, result.sessionId);
          expect(tester.takeException(), isNull);
          await tester.pumpWidget(const SizedBox());
        } finally {
          semantics.dispose();
        }
      },
    );
  }

  for (final sound in [true, false]) {
    testWidgets(
      'a missing voice cache keeps side order and time (sound: $sound)',
      (tester) async {
        final shared = (await tester.runAsync(() => FlareShared.load()))!;
        final previous = FlareShared.current;
        FlareShared.current = shared;
        addTearDown(() => FlareShared.current = previous);
        final plan = trainingPlanFromDrills(
          title: 'Offline',
          drills: [sharedDisplayDrill(shared.catalog, 'deltoids-B')!],
          sourceCatalog: shared.catalog,
          timing: shared.routineTiming,
        );
        expect(plan.targetMinutes, 9);
        var denied = false;
        const path = MethodChannel('plugins.flutter.io/path_provider');
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(path, (
          call,
        ) async {
          if (call.method == 'getApplicationSupportDirectory') denied = true;
          throw PlatformException(code: 'unavailable');
        });
        await _open(tester, sdkPlan: plan, sound: sound);
        expect(denied, isTrue);
        final player = _player(tester);
        expect(player.voice!.settings.voice, sound);
        expect(player.voice!.settings.chimes, sound);
        final source = player.voice!.source;
        final script = sdk.SessionScript(source: source, lang: 'zh');
        final actual = sdk.SessionBuilder(
          rhythms: player.rhythms,
          switchSecondsFor: script.switchSecondsFor,
          prepSecondsFor: sound ? script.prepSecondsFor : null,
          voiceGuideFor: source.voiceGuide,
          guideSideSwitchSecondsFor: source.sideSwitchSecondsFor,
        );
        expect(
          (actual.planSeconds(player.plan) / 60).ceil(),
          plan.targetMinutes,
        );
        final phases = actual.phases(player.plan);
        expect(
          phases.singleWhere((p) => p.kind == sdk.PhaseKind.switchSide).seconds,
          10,
        );
        expect(phases.where((p) => p.kind == sdk.PhaseKind.rest), hasLength(4));
        await tester.pumpWidget(const SizedBox());
      },
    );
  }

  testWidgets('one SDK route plays both items, persists once, returns once', (
    tester,
  ) async {
    final popped = <sdk.SessionResult>[];
    final store = await _open(tester, popped: popped);
    final total = _sessionSeconds(_player(tester));
    // 10 s prep + abs-A 1 s + 15 s transition + chest-A 1 s.
    expect(total, 27);
    await _advance(tester, total.ceil() - 3);
    expect(find.byKey(const ValueKey('finish')), findsNothing);
    expect(store.trainerSessions, isEmpty);
    await _advance(tester, 5);
    expect(find.byKey(const ValueKey('finish')), findsOneWidget);
    expect(find.text('这一套练完了'), findsOneWidget);
    expect(store.trainerSessions, hasLength(1));
    expect(store.trainerSessions.single.full, isTrue);
    expect(store.sessions.map((row) => row.drillId), ['abs-A', 'chest-A']);
    expect(store.sessions.every((row) => row.completed), isTrue);
    await tester.tap(find.byKey(const ValueKey('finish')));
    await tester.pumpAndSettle();
    expect(popped.single.sessionId, store.trainerSessions.single.sessionId);
    expect(find.byType(FlareTrainingPage), findsNothing);
    expect(store.sessions, hasLength(2));
  });

  testWidgets('cooldown follows Finish and returns the saved SDK result once', (
    tester,
  ) async {
    var continued = 0;
    final popped = <sdk.SessionResult>[];
    final store = await _open(
      tester,
      popped: popped,
      onContinueCooldown: () => continued++,
    );
    final cooldown = find.byKey(const ValueKey('continue-cooldown'));
    expect(cooldown, findsNothing);
    await _advance(tester, _sessionSeconds(_player(tester)).ceil() + 2);
    await tester.pumpAndSettle();

    final finish = find.byKey(const ValueKey('finish'));
    final replay = find.byKey(const ValueKey('flare-completion-replay'));
    expect(cooldown, findsOneWidget);
    expect(tester.getSize(cooldown).height, 48);
    expect(
      tester.getTopLeft(cooldown).dy - tester.getBottomLeft(finish).dy,
      10,
    );
    expect(tester.getTopLeft(replay).dy, tester.getBottomLeft(cooldown).dy);
    expect(store.trainerSessions, hasLength(1));

    await tester.tap(cooldown);
    await tester.pumpAndSettle();
    expect(continued, 1);
    expect(find.byType(FlareTrainingPage), findsNothing);
    expect(popped.single.sessionId, store.trainerSessions.single.sessionId);
    expect(store.sessions, hasLength(2));
  });

  testWidgets('transition rest previews the next move with its dose', (
    tester,
  ) async {
    await _open(tester, reps: true);
    final player = _player(tester);
    await _advance(tester, 12);
    final card = find.byKey(const ValueKey('flare-rest-next'));
    final preview = tester.widget<Text>(
      find.descendant(of: card, matching: find.byType(Text)),
    );
    expect(
      preview.textSpan!.toPlainText(),
      '下一个 · ${player.drillOf('chest-A')!.name} · 2 次',
    );
    expect(find.text('组间休息 · 15 秒'), findsOneWidget);
    expect(find.text('组间休息 · 2 次'), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  });

  testWidgets('partial completion labels the completed and total moves', (
    tester,
  ) async {
    final popped = <sdk.SessionResult>[];
    final store = await _open(tester, popped: popped);
    await _advance(tester, 12);
    final skip = find.byKey(const ValueKey('skip'));
    expect(TooltipVisibility.of(tester.element(skip)), isTrue);
    await tester.tap(skip);
    await tester.pump(const Duration(milliseconds: 150));
    await tester.tap(skip);
    await _advance(tester, 2);

    expect(find.text('今天先练到这里\n完成 1/2 个动作'), findsOneWidget);
    expect(find.text('这一套练完了'), findsNothing);
    expect(store.trainerSessions.single.completedExercises, 1);
    final finish = find.byKey(const ValueKey('finish'));
    expect(TooltipVisibility.of(tester.element(finish)), isFalse);
    expect(find.text('跳过'), findsNothing);
    await tester.tap(finish);
    await tester.pumpAndSettle();
    expect(popped.single.sessionId, store.trainerSessions.single.sessionId);
    expect(find.byType(FlareTrainingPage), findsNothing);
  });

  for (final failsOnce in [false, true]) {
    testWidgets(
      'zero completed moves ${failsOnce ? 'retries saving before return' : 'return without a result view'}',
      (tester) async {
        final storage = _Storage();
        final popped = <sdk.SessionResult>[];
        final store = await _open(tester, storage: storage, popped: popped);
        storage.failNext = failsOnce;
        final skip = find.byKey(const ValueKey('skip'));
        for (var step = 0; step < 4; step++) {
          await tester.tap(skip);
          await tester.pump(const Duration(milliseconds: 120));
        }
        await _advance(tester, 2);
        if (failsOnce) {
          final retry = find.byKey(const ValueKey('save-retry'));
          expect(retry, findsOneWidget);
          expect(popped, isEmpty);
          await tester.tap(retry);
        } else {
          expect(find.byKey(const ValueKey('finish')), findsNothing);
        }
        await tester.pumpAndSettle();
        expect(popped.single.completedExercises, 0);
        expect(store.trainerSessions.single.sessionId, popped.single.sessionId);
        expect(store.sessions.map((row) => row.completed), [false, false]);
        expect(find.byType(FlareTrainingPage), findsNothing);
      },
    );
  }

  testWidgets(
    'SDK save retry retains the same session without duplicate history',
    (tester) async {
      final storage = _Storage();
      final store = await _open(tester, storage: storage);
      storage.failNext = true;
      await _advance(tester, _sessionSeconds(_player(tester)).ceil() + 2);
      expect(find.byKey(const ValueKey('save-retry')), findsOneWidget);
      final id = store.trainerSessions.single.sessionId;
      await tester.tap(find.byKey(const ValueKey('save-retry')));
      await tester.pump();
      await tester.pump();
      expect(find.byKey(const ValueKey('save-retry')), findsNothing);
      expect(store.trainerSessions.single.sessionId, id);
      expect(store.sessions, hasLength(2));
      final restored = LearningStore(catalog: store.catalog, storage: storage);
      await restored.initialize();
      expect(restored.trainerSessions.single.sessionId, id);
      expect(restored.sessions, hasLength(2));
      restored.dispose();
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
    },
  );

  testWidgets('r2 needs-review rep cadence is counted on the SDK clock', (
    tester,
  ) async {
    final store = await _open(tester, reps: true);
    final player = _player(tester);
    expect(player.rhythms.containsKey('glute-max-A'), isTrue);
    // ai-reviewed-r2-needs-user-review rows play as the SDK delivers them.
    final chest = player.rhythms['chest-A']!;
    expect(chest.selfPaced, isFalse);
    expect(chest.counted, isTrue);
    expect(chest.phases.map((phase) => phase.id), ['go', 'hold', 'back']);
    expect(chest.cycleFor(), 8);
    expect(player.sessionBuilder, isNull);
    final voice = player.voice!.source;
    final phases = sdk.SessionBuilder(
      rhythms: player.rhythms,
      prepSeconds: player.prepSeconds,
      transitionSeconds: player.transitionSeconds,
      voiceGuideFor: voice.voiceGuide,
    ).phases(player.plan);
    final work = phases.lastWhere((phase) => phase.isWork);
    final transition = phases[phases.indexOf(work) - 1];
    final script = sdk.SessionScript(source: voice, lang: 'zh');
    expect(work.seconds, 16);
    expect(work.startsRepsOnBeat, isTrue);
    final countIn = script
        .cues(transition, planSeconds: 32)
        .where((cue) => cue.onBeat)
        .toList();
    expect(countIn.map((cue) => cue.voiceClips), [
      ['n.3'],
      ['n.2'],
      ['n.1'],
      ['p.go'],
    ]);
    final go = countIn.last;
    expect(go.at + script.len(go.voiceClips), lessThan(transition.seconds));
    final counts = script
        .cues(work, planSeconds: 32)
        .where((cue) => cue.onBeat && cue.priority == sdk.CuePriority.count);
    expect(counts.map((cue) => cue.at), [0, 8]);
    expect(counts.map((cue) => cue.voiceClips), [
      ['n.1'],
      ['n.2'],
    ]);
    expect(counts.map((cue) => work.repAt(cue.at)), [1, 2]);
    expect(_sessionSeconds(player), 42);
    final total = _sessionSeconds(player);
    await _advance(tester, total.ceil() - 3);
    expect(find.byKey(const ValueKey('complete-set-button')), findsNothing);
    expect(store.trainerSessions, isEmpty);
    await _advance(tester, 5);
    expect(store.trainerSessions.single.full, isTrue);
    expect(store.trainerSessions.single.items.last.completedSets, 1);
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  });

  testWidgets('skipping counted prep speaks Go before the first visible rep', (
    tester,
  ) async {
    final base = _plan(reps: true);
    final plan = base.copyWith(
      blocks: [
        uc.PlanBlock(
          id: 'counted',
          name: 'Counted',
          type: uc.BlockType.main,
          items: [base.items.last],
        ),
      ],
    );
    final output = _RecordingVoiceOutput();
    await _open(tester, sdkPlan: plan, voiceOutput: output);
    final player = _player(tester);
    final source = player.voice!.source;
    final go = source.asset('p.go', lang: 'zh');
    final one = source.asset('n.1', lang: 'zh');
    final countIn = {
      go,
      one,
      source.asset('n.2', lang: 'zh'),
      source.asset('n.3', lang: 'zh'),
    };
    Iterable<String> prompts() => output.spoken.where(countIn.contains);
    String counter() => tester
        .widget<sdk.TrainerV1PhaseCountdown>(
          find.byType(sdk.TrainerV1PhaseCountdown),
        )
        .value;
    output.spoken.clear();

    await tester.tap(find.byKey(const ValueKey('skip')));
    for (var frame = 0; frame < 6; frame++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(prompts(), [go]);
    expect(counter(), isEmpty);
    final goMs = (source.seconds('p.go', lang: 'zh') * 1000).round();
    expect(goMs, greaterThan(300));
    for (var elapsed = 300; elapsed <= goMs + 200; elapsed += 50) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(prompts(), [go, one]);
    expect(counter(), '1');
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  });

  testWidgets(
    'Player V1 shows rest feedback between sets and resets it per set',
    (tester) async {
      final base = _plan();
      final plan = base.copyWith(
        blocks: [
          uc.PlanBlock(
            id: 'main',
            name: 'Main',
            type: uc.BlockType.main,
            items: [
              base.items.first.copyWith(
                sets: 3,
                workSeconds: 2,
                restSeconds: 20,
              ),
            ],
          ),
        ],
      );
      await _open(tester, sdkPlan: plan);
      final player = _player(tester);
      expect(player.theme.usePlayerV1, isTrue);
      final drillId = player.plan.items.first.exerciseId;
      expect(player.drillOf(drillId), same(player.drillOf(drillId)));
      final panel = find.byType(sdk.TrainerRestFeedbackPanel);
      await _advance(tester, 16);
      expect(panel, findsOneWidget);
      expect(
        tester.widget<sdk.TrainerRestFeedbackPanel>(panel).selected,
        isNull,
      );
      final playerBeforeChoice = _player(tester);
      await tester.tap(
        find.byKey(const ValueKey('player-v1-rest-comfortable')).hitTestable(),
      );
      await tester.pump();
      expect(_player(tester), same(playerBeforeChoice));
      expect(
        tester.widget<sdk.TrainerRestFeedbackPanel>(panel).selected,
        sdk.TrainerRestFeedbackChoice.comfortable,
      );

      await _advance(tester, 22);
      expect(
        tester.widget<sdk.TrainerRestFeedbackPanel>(panel).selected,
        isNull,
      );
      await tester.tap(
        find.byKey(const ValueKey('player-v1-rest-pain')).hitTestable(),
      );
      await _advance(tester, 1);
      expect(
        find.text(_player(tester).strings.discomfortTitle),
        findsOneWidget,
      );
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
    },
  );

  testWidgets(
    'optional SDK controls extend rest, complete timer and toggle sound',
    (tester) async {
      final base = _plan();
      final plan = base.copyWith(
        blocks: [
          uc.PlanBlock(
            id: 'main',
            name: 'Main',
            type: uc.BlockType.main,
            items: [
              base.items.first.copyWith(workSeconds: 30),
              base.items.last.copyWith(workSeconds: 8),
            ],
          ),
        ],
      );
      final store = await _open(tester, sdkPlan: plan);
      final player = tester.widget<sdk.TrainerPlayer>(
        find.byType(sdk.TrainerPlayer),
      );
      expect(player.showExtendRest, isTrue);
      expect(player.showCompleteTimedPhase, isTrue);
      expect(player.showSoundToggle, isTrue);
      expect(player.showSkipSegment, isFalse);
      await tester.tap(find.byKey(const ValueKey('sound-toggle')));
      await tester.pump();
      expect(find.byTooltip(player.strings.soundOn), findsOneWidget);
      await _advance(tester, 11);
      await tester.tap(find.byKey(const ValueKey('complete-timed-phase')));
      await tester.pump();
      expect(find.byKey(const ValueKey('extend-rest')), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('extend-rest')));
      await _advance(tester, 16);
      expect(find.byKey(const ValueKey('extend-rest')), findsOneWidget);
      expect(store.trainerSessions, isEmpty);
      // After the extended rest, the final timed set is still running.
      await _advance(tester, 16);
      expect(find.byKey(const ValueKey('extend-rest')), findsNothing);
      expect(
        find.byKey(const ValueKey('complete-timed-phase')),
        findsOneWidget,
      );
      expect(store.trainerSessions, isEmpty);
      await _advance(tester, 8);
      expect(store.trainerSessions.single.full, isTrue);
      expect(store.sessions, hasLength(2));
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
    },
  );

  testWidgets('segments use their own media but persist one parent result', (
    tester,
  ) async {
    final policy = await tester.runAsync(
      () => FlarePublicMedia.load(
        rootDirectory: '../output/trainer-widget-media-20261102',
        prefetchBeforeTraining: false,
      ),
    );
    FlarePublicMedia.current = policy;
    addTearDown(() {
      FlarePublicMedia.current = null;
      policy!.repository.dispose();
    });
    final parent = uc.PlanItem(
      exerciseId: 'scapular-A',
      mode: uc.DoseMode.reps,
      sets: 1,
      perSide: false,
      restSeconds: 0,
      segments: const [
        uc.PlanSegment(
          id: 'a',
          exerciseId: 'abs-A',
          mode: uc.DoseMode.time,
          workSeconds: 3,
          label: 'Segment A',
        ),
        uc.PlanSegment(
          id: 'b',
          exerciseId: 'chest-A',
          mode: uc.DoseMode.time,
          workSeconds: 3,
          label: 'Segment B',
        ),
      ],
    );
    final plan = _plan().copyWith(
      blocks: [
        uc.PlanBlock(
          id: 'main',
          name: 'Main',
          type: uc.BlockType.main,
          items: [parent],
        ),
      ],
    );
    final store = await _open(tester, sdkPlan: plan);
    await _advance(tester, 11);
    await _expectPoster(tester, 'abs-A');
    await _advance(tester, 3);
    await _expectPoster(tester, 'chest-A');
    expect(store.trainerSessions, isEmpty);
    // Segment B (chest-A) runs its r2 counted cadence to the session end.
    await _advance(tester, (_sessionSeconds(_player(tester)) - 14).ceil() + 2);
    expect(store.trainerSessions.single.items, hasLength(1));
    expect(store.trainerSessions.single.items.single.completedSets, 1);
    expect(store.sessions.single.drillId, 'scapular-A');
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  });

  for (final language in ['zh', 'en']) {
    testWidgets('leg-by-leg hip circles mirror only the left leg ($language)', (
      tester,
    ) async {
      const id = 'h-quad-cars';
      final (temporary, policy, shared, authored) = (await tester.runAsync(
        () async {
          final pack =
              jsonDecode(
                    await rootBundle.loadString(
                      'assets/data/flare-plans-r3.json',
                    ),
                  )
                  as Map<String, dynamic>;
          final warmup = (pack['plans'] as List)
              .cast<Map<String, dynamic>>()
              .singleWhere((plan) => plan['id'] == 'general-warmup');
          final row = (warmup['items'] as List)
              .cast<Map<String, dynamic>>()
              .singleWhere((item) => item['drill'] == id);
          final authored = FlarePlan.fromJson({
            ...warmup,
            'items': [row],
          });
          final parent = await Directory(
            '../output/public-library-flow-tests',
          ).create(recursive: true);
          final temporary = await parent.createTemp('warmup-mirror-');
          final policy = await FlarePublicMedia.load(
            rootDirectory: temporary.path,
          );
          final shared = await FlareShared.load(activeCatalog: policy.catalog);
          return (temporary, policy, shared, authored);
        },
      ))!;
      addTearDown(() async {
        policy.repository.dispose();
        await temporary.delete(recursive: true);
      });

      final catalog = loadCatalogFixture();
      await _open(
        tester,
        language: language,
        catalog: catalog,
        supplementalPlan: authored,
        sdkPlan: shared.authoredPlan(
          authored,
          catalog,
          'A',
          language: language,
        ),
        mediaPolicy: policy,
      );
      final player = _player(tester);
      final phases = player.sessionBuilder!.phases(player.plan);
      final work = phases.where((phase) => phase.isWork).toList();
      expect(work.map((phase) => (phase.segmentId, phase.reps)), [
        ('右腿向外', 5),
        ('右腿向内', 5),
        ('左腿向外', 5),
        ('左腿向内', 5),
      ]);
      expect(work.map((phase) => phase.side), [
        sdk.Side.right,
        sdk.Side.right,
        sdk.Side.left,
        sdk.Side.left,
      ]);

      final media = find.byWidgetPredicate(
        (widget) => widget is sdk.TrainingActionMedia && widget.actionId == id,
      );
      await _advance(tester, phases.first.seconds.ceil() + 1);
      for (final (index, phase) in work.indexed) {
        final active = tester.widget<sdk.TrainingActionMedia>(media);
        expect(active.mirrored, index >= 2, reason: phase.segmentId);
        if (index < work.length - 1) {
          await _advance(tester, phase.seconds.round());
        }
      }
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
      expect(tester.takeException(), isNull);
    });
  }

  for (final cooldown in [false, true]) {
    final planName = cooldown ? 'cooldown' : 'warm-up';
    testWidgets('the $planName route speaks the dose before the technique', (
      tester,
    ) async {
      final (catalog, shared) = (await tester.runAsync(() async {
        return (await Catalog.load(), await FlareShared.load());
      }))!;
      final authored = cooldown
          ? catalog.flareCooldownPlans[1]
          : catalog.flareWarmupPlan!;
      final output = _RecordingVoiceOutput();
      await _open(
        tester,
        catalog: catalog,
        supplementalPlan: authored,
        sdkPlan: shared.authoredPlan(authored, catalog, 'A'),
        voiceOutput: output,
      );

      const root = '$flarePlanVoiceAssetRoot/';
      final technique = cooldown
          ? 'supplemental.cooldown.strength.2.1'
          : 'supplemental.general-warmup.1';
      await _advance(tester, _player(tester).prepSeconds.ceil() + 3);
      final planned = output.spoken
          .where(
            (path) => path.startsWith(
              '$root'
              'supplemental.',
            ),
          )
          .toList();
      final intro = '$root$technique.intro.m4a';
      final guide = '$root$technique.m4a';
      expect(planned.where((path) => path == intro), hasLength(1));
      expect(planned.where((path) => path == guide), hasLength(1));
      expect(planned.indexOf(intro), lessThan(planned.indexOf(guide)));
      if (cooldown) {
        const kickoff =
            '$root'
            'supplemental.cooldown.kickoff.3.m4a';
        expect(planned.first, kickoff);
      }
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
      expect(tester.takeException(), isNull);
    });
  }

  for (final language in languageNames.keys) {
    for (final dark in [false, true]) {
      for (final scale in [1.0, 1.5]) {
        testWidgets(
          'SDK player $language ${dark ? 'dark' : 'light'} at ${scale}x has no layout errors',
          (tester) async {
            await _open(
              tester,
              language: language,
              dark: dark,
              textScale: scale,
            );
            final player = tester.widget<sdk.TrainerPlayer>(
              find.byType(sdk.TrainerPlayer),
            );
            expect(player.theme.usePlayerV1, isTrue);
            final labels = AppLocalizations.of(
              tester.element(find.byType(sdk.TrainerPlayer)),
            );
            expect(player.strings.upcomingLabel, labels.planUpNext);
            expect(player.strings.instructionsLabel, labels.cues);
            expect(player.strings.restLabel, labels.rest);
            expect(player.strings.pause, isNotEmpty);
            expect(
              player.voice!.settings.language,
              language == 'zh_Hant' ? 'zh' : language,
            );
            expect(find.byKey(const ValueKey('pause')), findsOneWidget);
            expect(tester.takeException(), isNull);
            await tester.pumpWidget(const SizedBox());
            await tester.pump();
            expect(tester.takeException(), isNull);
          },
        );
      }
    }
  }
}
