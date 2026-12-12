import 'dart:async';
import 'dart:convert';

import 'package:flare/control/learning_store.dart';
import 'package:flare/domain/assessment.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fixtures.dart';

class MemoryStorage implements LocalStateStorage {
  MemoryStorage({this.value});
  String? value;
  bool failRead = false;
  bool failWrite = false;
  Completer<void>? holdFirstWrite;
  final writes = <String>[];

  @override
  Future<String?> read(String key) async {
    if (failRead) throw StateError('Read unavailable');
    return value;
  }

  @override
  Future<void> write(String key, String value) async {
    if (failWrite) throw StateError('Write unavailable');
    writes.add(value);
    if (writes.length == 1 && holdFirstWrite != null) {
      await holdFirstWrite!.future;
    }
    this.value = value;
  }
}

void main() {
  final catalog = loadCatalogFixture();
  final day = DateTime(2026, 10, 8, 18);

  test('expert assessment IDs and exact dips count boundaries stay intact', () {
    expect(LearningStore.assessmentIds, {
      'wrist',
      'pike',
      'straddle',
      'dips',
      'lsit',
    });
    for (final count in [0, 3]) {
      expect(assessmentGradeForDips(count), 1);
    }
    for (final count in [4, 7]) {
      expect(assessmentGradeForDips(count), 2);
    }
    for (final count in [8, 12]) {
      expect(assessmentGradeForDips(count), 3);
    }
    for (final count in [13, 50]) {
      expect(assessmentGradeForDips(count), 4);
    }
    expect(() => assessmentGradeForDips(-1), throwsArgumentError);
  });

  TrainingSession session({
    String id = 'work-1',
    String drillId = 'deltoids-A',
    int sets = 3,
    bool completed = true,
    bool pain = false,
  }) => TrainingSession(
    id: id,
    drillId: drillId,
    startedAt: day.subtract(const Duration(minutes: 2)),
    endedAt: day,
    activeSeconds: 30,
    completedSets: sets,
    plannedSets: 3,
    pain: pain,
    completed: completed,
  );

  test(
    'training snapshot revision tracks mutations and the local day',
    () async {
      var now = day;
      final store = LearningStore(
        catalog: catalog,
        storage: MemoryStorage(),
        now: () => now,
      );
      addTearDown(store.dispose);
      await store.initialize();

      expect(store.trainingDay, '2026-10-08');
      expect(store.trainingDataRevision, 0);
      await store.setLastTime(2.15);
      expect(store.trainingDataRevision, 0);

      await store.addToToday('deltoids-A');
      await store.addToToday('deltoids-A');
      expect(store.trainingDataRevision, 1);
      await store.logSession(session());
      await store.logSession(session());
      await store.retrySave();
      expect(store.trainingDataRevision, 2);

      now = DateTime(2026, 10, 9, 1);
      store.refreshDate();
      expect(store.trainingDay, '2026-10-09');
      expect(store.trainingDataRevision, 2);
    },
  );

  test(
    'settings, last frame, deduplicated dated plan and self-reports restore',
    () async {
      var now = day;
      final storage = MemoryStorage();
      final store = LearningStore(
        catalog: catalog,
        storage: storage,
        now: () => now,
      );
      await Future.wait([store.initialize(), store.initialize()]);
      expect(store.safetyAccepted, isFalse);
      expect(store.settings.speed, 0.25);
      await store.acknowledgeSafety();
      await store.updateSettings(tier: 'B', speed: 0.5, weeklyGoal: 4);
      expect(store.settings.cooldownTier, 1);
      expect(await store.updateSettings(cooldownTier: 3), isTrue);
      await store.setLastTime(2.15);
      await store.addToToday('deltoids-A');
      await store.addToToday('deltoids-A');
      await store.addToToday('serratus-A');
      await store.completeLesson('stage-1-lesson-1');
      await store.reportGate('compression20', true);
      expect(store.todayIds, ['deltoids-A', 'serratus-A']);
      final restored = LearningStore(
        catalog: catalog,
        storage: storage,
        now: () => now,
      );
      await restored.initialize();
      expect(restored.safetyAccepted, isTrue);
      expect(restored.settings.tier, 'B');
      expect(restored.settings.cooldownTier, 3);
      expect(restored.settings.speed, 0.5);
      expect(restored.settings.weeklyGoal, 4);
      expect(restored.lastTime, 2.15);
      expect(restored.todayIds, store.todayIds);
      expect(restored.completedLessonIds, contains('stage-1-lesson-1'));
      expect(restored.gateReports['compression20'], isTrue);
      now = DateTime(2026, 10, 9, 1);
      expect(store.todayIds, isEmpty);
      await store.addToToday('forearms-A');
      expect(store.todayIds, ['forearms-A']);
      await store.removeFromToday('forearms-A');
      expect(store.todayIds, isEmpty);
      expect(() => store.updateSettings(speed: 0.8), throwsArgumentError);
      expect(() => store.addToToday('fictional-drill'), throwsArgumentError);
    },
  );

  test(
    'completed and interrupted session saves are idempotent and never pass gates',
    () async {
      final storage = MemoryStorage();
      final store = LearningStore(
        catalog: catalog,
        storage: storage,
        now: () => day,
      );
      await store.initialize();
      await store.logSession(session());
      await store.logSession(session());
      await store.logSession(
        session(id: 'pain-stop', sets: 0, completed: false, pain: true),
      );
      expect(store.sessions, hasLength(2));
      expect(store.sessions.last.pain, isTrue);
      expect(store.completedTodayIds, {'deltoids-A'});
      expect(store.todayActiveSeconds, 60);
      expect(store.completedLessonIds, isEmpty);
      expect(store.gateReports, isEmpty);
      expect(store.streakDays, 1);
      expect(store.weekTrainingDays, 1);
      final restored = LearningStore(
        catalog: catalog,
        storage: storage,
        now: () => day,
      );
      await restored.initialize();
      expect(restored.sessions, hasLength(2));
      expect(restored.sessions.first.startedAt.isUtc, isTrue);
      expect(
        () => store.logSession(session(id: 'work-1', pain: true)),
        throwsArgumentError,
      );
      expect(
        () => store.logSession(session(id: 'invalid', sets: 1)),
        throwsArgumentError,
      );
    },
  );

  test(
    'malformed, partial, unknown-version and invalid-reference data are preserved',
    () async {
      for (final original in [
        '{unfinished',
        '{"version":9}',
        '{"version":1}',
      ]) {
        final storage = MemoryStorage(value: original);
        final store = LearningStore(
          catalog: catalog,
          storage: storage,
          now: () => day,
        );
        await store.initialize();
        expect(store.corruptState, isTrue);
        expect(store.storageError, isNotNull);
        expect(await store.acknowledgeSafety(), isFalse);
        expect(await store.logSession(session()), isFalse);
        expect(await store.retrySave(), isFalse);
        expect(storage.value, original);
        expect(storage.writes, isEmpty);
      }
      final validStorage = MemoryStorage();
      final valid = LearningStore(
        catalog: catalog,
        storage: validStorage,
        now: () => day,
      );
      await valid.initialize();
      await valid.acknowledgeSafety();
      final json = jsonDecode(validStorage.value!) as Map<String, dynamic>;
      json['completedLessonIds'] = ['missing-lesson'];
      final original = jsonEncode(json);
      final storage = MemoryStorage(value: original);
      final store = LearningStore(catalog: catalog, storage: storage);
      await store.initialize();
      expect(store.corruptState, isTrue);
      expect(store.completedLessonIds, isEmpty);
      await store.retrySave();
      expect(storage.value, original);
    },
  );

  test('unread storage cannot be replaced by a default snapshot', () async {
    final storage = MemoryStorage(value: 'existing-data')..failRead = true;
    final store = LearningStore(catalog: catalog, storage: storage);
    await store.initialize();
    expect(store.persistenceBlocked, isTrue);
    expect(store.corruptState, isFalse);
    expect(await store.addToToday('deltoids-A'), isFalse);
    expect(storage.value, 'existing-data');
    expect(storage.writes, isEmpty);
  });

  test(
    'failed writes keep unsaved changes in memory and retry without duplicate rows',
    () async {
      final storage = MemoryStorage()..failWrite = true;
      final store = LearningStore(
        catalog: catalog,
        storage: storage,
        now: () => day,
      );
      await store.initialize();
      expect(await store.logSession(session()), isFalse);
      expect(store.sessions, hasLength(1));
      expect(store.storageError, isNotNull);
      storage.failWrite = false;
      expect(await store.logSession(session()), isTrue);
      expect(store.sessions, hasLength(1));
      expect(store.storageError, isNull);
      final restored = LearningStore(
        catalog: catalog,
        storage: storage,
        now: () => day,
      );
      await restored.initialize();
      expect(restored.sessions, hasLength(1));
    },
  );

  test(
    'serialized saves cannot let an older delayed snapshot erase newer state',
    () async {
      final hold = Completer<void>();
      final storage = MemoryStorage()..holdFirstWrite = hold;
      final store = LearningStore(
        catalog: catalog,
        storage: storage,
        now: () => day,
      );
      await store.initialize();
      final first = store.acknowledgeSafety();
      final second = store.addToToday('deltoids-A');
      final third = store.logSession(session());
      await Future<void>.delayed(Duration.zero);
      expect(storage.writes, hasLength(1));
      hold.complete();
      expect(await Future.wait([first, second, third]), everyElement(isTrue));
      final saved = jsonDecode(storage.value!) as Map;
      expect((saved['today'] as Map)['ids'], ['deltoids-A']);
      expect(saved['sessions'], hasLength(1));
      expect(saved['safetyAccepted'], isTrue);
    },
  );

  test(
    'five self-reported grades place stages 1..3, wrist first, with skip to 1',
    () async {
      final store = LearningStore(
        catalog: catalog,
        storage: MemoryStorage(),
        now: () => day,
      );
      await store.initialize();
      Map<String, int> grades(int grade) => {
        for (final id in LearningStore.assessmentIds) id: grade,
      };
      await store.recordAssessment({...grades(4), 'wrist': 1});
      expect(store.startStage, 1);
      await store.recordAssessment(grades(2));
      expect(store.startStage, 2);
      expect(store.isStageUnlocked(2), isTrue);
      expect(store.isStageUnlocked(3), isFalse);
      await store.recordAssessment(grades(4));
      expect(store.startStage, 3);
      expect(store.currentStage, 3);
      await store.skipAssessment();
      expect(store.startStage, 1);
      expect(store.assessmentGrades, isEmpty);
      expect(() => store.recordAssessment({'wrist': 4}), throwsArgumentError);
      expect(() => store.recordAssessment(grades(5)), throwsArgumentError);
    },
  );

  test(
    'course progress needs every lesson plus explicit self-report, never AI score',
    () async {
      final store = LearningStore(
        catalog: catalog,
        storage: MemoryStorage(),
        now: () => day,
      );
      await store.initialize();
      final stage = catalog.stages.first;
      for (final lesson in stage.lessons) {
        await store.completeLesson(lesson.id);
      }
      expect(store.isStagePassed(1), isFalse);
      for (final gate in stage.gates) {
        await store.reportGate(gate.id, true);
      }
      expect(store.isStagePassed(1), isTrue);
      expect(store.currentStage, 2);
      expect(store.isStageUnlocked(2), isTrue);
      await store.completeLesson(stage.lessons.first.id, completed: false);
      expect(store.isStagePassed(1), isFalse);
      expect(store.isStageUnlocked(2), isFalse);
      await store.reportGate('ai9to11', true);
      expect(store.gateReports['ai9to11'], isTrue);
      expect(store.isStagePassed(4), isFalse);
    },
  );

  test(
    'read-modify-save retains unknown version-1 root and settings fields',
    () async {
      final storage = MemoryStorage();
      final initial = LearningStore(catalog: catalog, storage: storage);
      await initial.initialize();
      await initial.acknowledgeSafety();
      final saved = jsonDecode(storage.value!) as Map<String, dynamic>;
      saved['customBackupNote'] = 'retain me';
      (saved['settings'] as Map)['futureCameraChoice'] = 'back';
      storage.value = jsonEncode(saved);
      final restored = LearningStore(catalog: catalog, storage: storage);
      await restored.initialize();
      await restored.updateSettings(tier: 'C', actorBody: 'training');
      final updated = jsonDecode(storage.value!) as Map;
      expect(updated['customBackupNote'], 'retain me');
      expect((updated['settings'] as Map)['futureCameraChoice'], 'back');
      expect((updated['settings'] as Map)['actorBody'], 'training');
      final reloaded = LearningStore(catalog: catalog, storage: storage);
      await reloaded.initialize();
      expect(reloaded.settings.actorBody, 'training');
    },
  );

  test('all athlete choices persist and restore with personal state', () async {
    for (final body in [
      'original',
      'training',
      'shadow',
      'chrome',
      'street',
      'robot',
      'cyber',
    ]) {
      final storage = MemoryStorage();
      final store = LearningStore(catalog: catalog, storage: storage);
      await store.initialize();
      await store.setLastTime(2.15);
      await store.addToToday('deltoids-A');
      expect(await store.updateSettings(actorBody: body), isTrue);
      final restored = LearningStore(catalog: catalog, storage: storage);
      await restored.initialize();
      expect(restored.settings.actorBody, body);
      expect(restored.settings.valid, isTrue);
      expect(restored.lastTime, 2.15);
      expect(restored.todayIds, ['deltoids-A']);
      final saved = jsonDecode(storage.value!) as Map;
      expect((saved['settings'] as Map)['actorBody'], body);
    }
  });

  test(
    'unknown saved athlete falls back without losing personal state',
    () async {
      final storage = MemoryStorage();
      final initial = LearningStore(catalog: catalog, storage: storage);
      await initial.initialize();
      await initial.setLastTime(2.15);
      await initial.addToToday('deltoids-A');
      final saved = jsonDecode(storage.value!) as Map<String, dynamic>;
      (saved['settings'] as Map)['actorBody'] = 'future-character';
      storage.value = jsonEncode(saved);
      final restored = LearningStore(catalog: catalog, storage: storage);
      await restored.initialize();
      expect(restored.corruptState, isFalse);
      expect(restored.settings.actorBody, 'original');
      expect(restored.lastTime, 2.15);
      expect(restored.todayIds, ['deltoids-A']);
      expect(
        () => restored.updateSettings(actorBody: 'future-character'),
        throwsArgumentError,
      );
    },
  );

  test('settings saved before appearance existed follow the device', () {
    final legacy = LearningSettings.fromJson({
      'tier': 'B',
      'speed': 0.5,
      'cues': true,
      'sound': true,
      'haptics': true,
      'weeklyGoal': 3,
    });
    expect(legacy.themeMode, 'system');
    expect(legacy.actorBody, 'original');
    expect(legacy.cooldownTier, 1);
    expect(legacy.valid, isTrue);
    expect(legacy.copyWith(themeMode: 'sepia').valid, isFalse);
    expect(legacy.copyWith(themeMode: 'light').toJson()['themeMode'], 'light');
    expect(legacy.copyWith(actorBody: 'other').valid, isFalse);
    expect(legacy.copyWith(cooldownTier: 4).valid, isFalse);
    expect(
      LearningSettings.fromJson({
        ...legacy.toJson(),
        'cooldownTier': 4,
      }).cooldownTier,
      1,
    );
    expect(
      LearningSettings.fromJson({
        ...legacy.toJson(),
        'actorBody': 'other',
      }).actorBody,
      'original',
    );
  });

  test(
    'saved plans persist, keep order, and older states load without them',
    () async {
      final storage = MemoryStorage();
      final store = LearningStore(catalog: catalog, storage: storage);
      await store.initialize();
      final routine = await store.createRoutine('  赛前热身 ', [
        'forearms-A',
        'deltoids-A',
      ]);
      expect(routine!.name, '赛前热身');
      await store.addToRoutine(routine.id, 'abs-B');
      await store.addToRoutine(routine.id, 'abs-B');
      await store.updateRoutine(
        routine.id,
        drillIds: ['abs-B', 'forearms-A', 'deltoids-A'],
      );
      expect(
        () => store.updateRoutine(routine.id, drillIds: []),
        throwsArgumentError,
      );
      final restored = LearningStore(catalog: catalog, storage: storage);
      await restored.initialize();
      expect(restored.routines.single.drillIds, [
        'abs-B',
        'forearms-A',
        'deltoids-A',
      ]);
      expect(restored.routines.single.name, '赛前热身');
      await restored.deleteRoutine(routine.id);
      expect(restored.routines, isEmpty);
      await restored.restoreRoutine(routine, 0);
      expect(restored.routines.single.id, routine.id);
      restored.dispose();
      store.dispose();

      // A version 1 state saved before plans existed still loads, and a set
      // whose drills left the catalog keeps only the drills that remain.
      final old = jsonDecode(storage.value!) as Map<String, dynamic>;
      old.remove('routines');
      final legacy = MemoryStorage(value: jsonEncode(old));
      final fromOld = LearningStore(catalog: catalog, storage: legacy);
      await fromOld.initialize();
      expect(fromOld.corruptState, isFalse);
      expect(fromOld.routines, isEmpty);
      fromOld.dispose();
      old['routines'] = [
        {
          'id': 'x',
          'name': '旧',
          'drillIds': ['gone-A', 'abs-A'],
        },
        {
          'id': 'y',
          'name': '空',
          'drillIds': ['gone-A'],
        },
      ];
      final pruned = LearningStore(
        catalog: catalog,
        storage: MemoryStorage(value: jsonEncode(old)),
      );
      await pruned.initialize();
      expect(pruned.routines.single.drillIds, ['abs-A']);
      pruned.dispose();
    },
  );

  test(
    'failed routine writes never publish or leak into a later save',
    () async {
      final storage = MemoryStorage()..failWrite = true;
      final store = LearningStore(catalog: catalog, storage: storage);
      await store.initialize();
      addTearDown(store.dispose);
      expect(await store.createRoutine('Draft', ['abs-A']), isNull);
      expect(store.routines, isEmpty);
      expect(store.trainingDataRevision, 0);
      storage.failWrite = false;
      final saved = (await store.createRoutine('Retry', ['abs-B']))!;
      storage.failWrite = true;
      expect(await store.updateRoutine(saved.id, name: 'Unwritten'), isFalse);
      expect(store.routines.single.name, 'Retry');
      expect(await store.deleteRoutine(saved.id), isFalse);
      expect(store.routines.single.name, 'Retry');
      storage.failWrite = false;
      await store.updateSettings(tier: 'C');
      final reopened = LearningStore(catalog: catalog, storage: storage);
      addTearDown(reopened.dispose);
      await reopened.initialize();
      expect(reopened.routines.single.name, 'Retry');
      expect(reopened.settings.tier, 'C');
      expect(await store.deleteRoutine(saved.id), isTrue);
      expect(await store.deleteRoutine(saved.id), isFalse);
      storage.failWrite = true;
      expect(await store.restoreRoutine(saved, 0), isFalse);
      expect(store.routines, isEmpty);
    },
  );

  test('blocked storage cannot acknowledge a new routine', () async {
    final storage = MemoryStorage(value: 'keep')..failRead = true;
    final store = LearningStore(catalog: catalog, storage: storage);
    addTearDown(store.dispose);
    await store.initialize();
    expect(await store.createRoutine('Draft', ['abs-A']), isNull);
    expect(store.routines, isEmpty);
    expect(storage.value, 'keep');
    expect(storage.writes, isEmpty);
  });

  test(
    'queued plans and settings survive a delayed write and a fixed clock',
    () async {
      final hold = Completer<void>();
      final storage = MemoryStorage()..holdFirstWrite = hold;
      final store = LearningStore(
        catalog: catalog,
        storage: storage,
        now: () => day,
      );
      addTearDown(store.dispose);
      await store.initialize();
      final first = store.createRoutine('A', ['abs-A']);
      final second = store.createRoutine('B', ['abs-B']);
      final settings = store.updateSettings(tier: 'B');
      await Future<void>.delayed(Duration.zero);
      hold.complete();
      final a = (await first)!;
      final b = (await second)!;
      expect(await settings, isTrue);
      expect(a.id, isNot(b.id));
      final restored = LearningStore(catalog: catalog, storage: storage);
      addTearDown(restored.dispose);
      await restored.initialize();
      expect(restored.routines.map((r) => r.name), ['A', 'B']);
      expect(restored.settings.tier, 'B');
      await Future.wait([
        restored.addToRoutine(a.id, 'abs-C'),
        restored.addToRoutine(a.id, 'deltoids-A'),
      ]);
      expect(restored.routineById(a.id)!.drillIds, [
        'abs-A',
        'abs-C',
        'deltoids-A',
      ]);
      await restored.deleteRoutine(a.id);
      expect(restored.routines.single.id, b.id);
    },
  );

  test('every preset resolves one drill per group in each scene', () {
    for (final preset in PresetPlan.all) {
      for (final tier in ['A', 'B', 'C']) {
        final drills = preset.drills(catalog, tier);
        expect(
          drills,
          hasLength(preset.groupIds.length),
          reason: '${preset.id}/$tier',
        );
        expect(drills.every((drill) => drill.tier == tier), isTrue);
        expect(estimateMinutes(drills), inInclusiveRange(5, 60));
      }
    }
  });
}
