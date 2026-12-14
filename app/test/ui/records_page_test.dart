import 'dart:async';

import 'package:flare/control/learning_store.dart';
import 'package:flare/data/flare_shared_library.dart';
import 'package:flare/l10n/app_localizations.dart';
import 'package:flare/ui/content_pages.dart';
import 'package:flare/ui/plans_page.dart';
import 'package:flare/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ugk_trainer_runtime/engine.dart' as sdk;

import '../domain/fixtures.dart';
import '../domain/learning_store_test.dart' show MemoryStorage;

class _Memory implements LocalStateStorage {
  String? value;
  @override
  Future<String?> read(String key) async => value;
  @override
  Future<void> write(String key, String value) async => this.value = value;
}

Widget _app(Widget home, {double scale = 1}) => MaterialApp(
  theme: flareTheme(Brightness.dark),
  locale: const Locale('zh'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (context, child) => MediaQuery(
    data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
    child: child!,
  ),
  home: Scaffold(body: home),
);

void main() {
  final catalog = loadCatalogFixture();
  tearDown(() => FlareColors.use(Brightness.dark));

  test('milestones are dated by the first run that reached them', () {
    DateTime d(int day) => DateTime(2026, 10, day);
    final earned = ProgressPage.earnedDates({
      d(1), d(2), d(3), // 3 reached on Oct 3
      d(10), d(11), d(12), d(13), d(14), d(15), d(16), // 7 on Oct 16
    });
    expect(earned, {3: d(3), 7: d(16)});
    expect(ProgressPage.earnedDates({d(1), d(3), d(5)}), isEmpty);
  });

  testWidgets('records page: real stats, one-time celebration, 1.5× rows', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final storage = _Memory();
    final store = LearningStore(catalog: catalog, storage: storage);
    await store.initialize();
    addTearDown(store.dispose);
    final now = DateTime.now();
    for (var i = 0; i < 3; i++) {
      final start = DateTime(now.year, now.month, now.day - i, 7).toUtc();
      await store.logSession(
        TrainingSession(
          id: 's$i',
          drillId: 'obliques-A',
          startedAt: start,
          endedAt: start.add(const Duration(minutes: 5)),
          plannedSets: 3,
          completedSets: 3,
          activeSeconds: 120,
          completed: true,
          pain: false,
        ),
      );
    }
    Widget page() => ProgressPage(
      catalog: catalog,
      store: store,
      onBack: () {},
      onDrill: (_) {},
    );
    await tester.pumpWidget(_app(page(), scale: 1.5));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byKey(const ValueKey('records-celebrate')), findsOneWidget);
    expect(store.celebratedStreak, 3);
    expect(find.text('还差 4 天'), findsOneWidget);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -2000));
    await tester.pumpAndSettle();
    // Status tag and the sets label each stay on one line.
    final tag = tester.getSize(find.text('完成').first);
    expect(tag.height, lessThan(30));
    expect(find.textContaining('第\u00a03\u00a0/\u00a03\u00a0组'), findsWidgets);

    // Persisted: a fresh store from the same storage shows no banner again.
    final reopened = LearningStore(catalog: catalog, storage: storage);
    await reopened.initialize();
    addTearDown(reopened.dispose);
    expect(reopened.celebratedStreak, 3);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      _app(
        ProgressPage(
          catalog: catalog,
          store: reopened,
          onBack: () {},
          onDrill: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('records-celebrate')), findsNothing);
  });

  testWidgets('a pending delete cannot be repeated or raced by save', (
    tester,
  ) async {
    final store = LearningStore(catalog: catalog, storage: _Memory());
    await store.initialize();
    addTearDown(store.dispose);
    final existing = await store.createRoutine('Test', ['abs-A']);
    final held = Completer<void>();
    var deletes = 0;
    var saves = 0;
    await tester.pumpWidget(
      _app(
        RoutineEditorPage(
          catalog: catalog,
          store: store,
          routine: existing,
          onBack: () {},
          onSaved: (_) => saves++,
          onDeleted: () async {
            deletes++;
            await held.future;
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    final delete = find.byKey(const ValueKey('routine-delete'));
    await tester.ensureVisible(delete);
    await tester.pumpAndSettle();
    await tester.tap(delete);
    await tester.pump();
    await tester.tap(delete, warnIfMissed: false);
    await tester.tap(
      find.byKey(const ValueKey('routine-save')),
      warnIfMissed: false,
    );
    await tester.pump();
    held.complete();
    await tester.pumpAndSettle();
    expect((deletes, saves), (1, 0));
  });

  for (final editing in [false, true]) {
    testWidgets('routine save only closes on success (editing: $editing)', (
      tester,
    ) async {
      final storage = MemoryStorage();
      final store = LearningStore(catalog: catalog, storage: storage);
      await store.initialize();
      addTearDown(store.dispose);
      final existing = editing
          ? await store.createRoutine('Old', ['abs-A'])
          : null;
      var calls = 0;
      await tester.pumpWidget(
        _app(
          RoutineEditorPage(
            catalog: catalog,
            store: store,
            routine: existing,
            seedDrillIds: const ['abs-A'],
            onBack: () {},
            onSaved: (_) => calls++,
          ),
        ),
      );
      await tester.enterText(find.byKey(const ValueKey('routine-name')), 'New');
      storage.failWrite = true;
      final save = find.byKey(const ValueKey('routine-save'));
      await tester.tap(save);
      await tester.pumpAndSettle();
      expect(calls, 0);
      expect(find.text('New'), findsOneWidget);
      expect(find.textContaining('保存未完成'), findsOneWidget);
      storage.failWrite = false;
      await tester.tap(save);
      await tester.pumpAndSettle();
      expect(calls, 1);
      expect(store.routines.single.name, 'New');
    });
  }

  testWidgets(
    'SDK history shows localized names and the same day as the heatmap',
    (tester) async {
      final shared = await tester.runAsync(FlareShared.load);
      final previous = FlareShared.current;
      FlareShared.current = shared!;
      addTearDown(() => FlareShared.current = previous);
      final store = LearningStore(catalog: catalog, storage: _Memory());
      await store.initialize();
      addTearDown(store.dispose);
      final end = DateTime(2026, 12, 12, 0, 1);
      await store.saveTrainerSession(
        sdk.SessionResult(
          sessionId: 'night',
          planId: 'adductors',
          planTitle: 'Adductors',
          startedAt: end.subtract(const Duration(minutes: 2)),
          endedAt: end,
          activeSeconds: 120,
          endedEarly: false,
          completedExercises: 2,
          totalExercises: 2,
          items: [
            for (final (index, id) in [
              'h-butterfly-active',
              'retired-action',
            ].indexed)
              sdk.ItemResult(
                exerciseId: id,
                blockIndex: 0,
                itemInBlock: index,
                plannedSets: 1,
                completedSets: 1,
                activeSeconds: 60,
                status: sdk.ItemStatus.completed,
              ),
          ],
          discomfort: const [],
        ),
      );
      await tester.pumpWidget(
        _app(
          ProgressPage(
            catalog: catalog,
            store: store,
            onDrill: (_) => fail('No local drill'),
            now: () => end,
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -2000));
      await tester.pumpAndSettle();
      expect(
        find.text(shared.nameOf('h-butterfly-active', 'zh')!),
        findsOneWidget,
      );
      expect(find.text('retired-action'), findsOneWidget);
      expect(find.textContaining('00:01'), findsNWidgets(2));
      await tester.tap(find.text('retired-action'), warnIfMissed: false);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('picker: existing action is locked and new choice can toggle', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final catalog = loadCatalogFixture(includeFlarePlans: true);
    final store = LearningStore(catalog: catalog, storage: _Memory());
    await store.initialize();
    addTearDown(store.dispose);
    await store.createRoutine('热身', ['obliques-A']);
    await tester.pumpWidget(
      _app(
        RoutineEditorPage(
          catalog: catalog,
          store: store,
          routine: store.routines.first,
          onBack: () {},
          onSaved: (_) {},
          onDeleted: () {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('routine-add')));
    await tester.pumpAndSettle();
    final search = find.byKey(const ValueKey('picker-search'));
    await tester.enterText(search, catalog.drillById('obliques-A')!.name);
    await tester.pumpAndSettle();
    final added = find.byKey(const ValueKey('pick-obliques-A'));
    final done = find.byKey(const ValueKey('picker-done'));
    final status = tester.widget<Semantics>(
      find.descendant(
        of: added,
        matching: find.byWidgetPredicate(
          (widget) => widget is Semantics && widget.properties.label == '已加入',
        ),
      ),
    );
    expect(status.properties.enabled, isFalse);
    expect(status.properties.selected, isTrue);
    expect(
      find.descendant(of: added, matching: find.byIcon(Icons.check_rounded)),
      findsOneWidget,
    );
    await tester.tap(added);
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: done, matching: find.text('添加动作')),
      findsOneWidget,
    );

    await tester.enterText(search, catalog.drillById('forearms-A')!.name);
    await tester.pumpAndSettle();
    final tile = find.byKey(const ValueKey('pick-forearms-A'));
    expect(
      find.descendant(of: tile, matching: find.byIcon(Icons.add_rounded)),
      findsOneWidget,
    );
    await tester.tap(tile);
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: tile, matching: find.byIcon(Icons.check_rounded)),
      findsOneWidget,
    );
    expect(find.text('添加 1 个动作'), findsOneWidget);
    await tester.tap(tile);
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: tile, matching: find.byIcon(Icons.add_rounded)),
      findsOneWidget,
    );
    expect(
      find.descendant(of: done, matching: find.text('添加动作')),
      findsOneWidget,
    );
  });
}
