import 'dart:io';

import 'package:flare/control/learning_store.dart';
import 'package:flare/data/catalog.dart';
import 'package:flare/data/flare_action_picker_scope.dart';
import 'package:flare/data/flare_picker_routine_drill.dart';
import 'package:flare/data/flare_public_media.dart';
import 'package:flare/data/flare_shared_library.dart';
import 'package:flare/data/posehub_catalog_updates.dart';
import 'package:flare/l10n/app_localizations.dart';
import 'package:flare/trainer/training_plan_adapter.dart';
import 'package:flare/ui/flare_action_picker_page.dart';
import 'package:flare/ui/page_kit.dart' show FlareNavBar;
import 'package:flare/ui/theme.dart';
import 'package:flare/ui/flare_plan_detail_page.dart' show FlarePlanTag;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ugk_coach/ugk_coach.dart' as coach;
import 'package:ugk_trainer_runtime/ugk_trainer.dart' as sdk;

import 'flow_regressions_test.dart' show MemoryStateStorage, phoneSize, testApp;

Finder _key(String key) => find.byKey(ValueKey(key));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final oldStore = PoseHubCatalogUpdates.activeStore;
  final oldShared = FlareShared.current;
  final oldMedia = FlarePublicMedia.current;
  const oldApp = String.fromEnvironment('FLARE_V44_APP');
  late Catalog catalog;
  late FlareShared legacy;
  late Catalog oldCatalog;
  sdk.TrainingMediaPolicy? legacyMedia;
  late FlareShared shared;
  late sdk.TrainingMediaPolicy media;
  late Directory cache;

  setUpAll(() async {
    PoseHubCatalogUpdates.activeStore = null;
    shared = await FlareShared.load();
    catalog = withFlarePickerRoutineDrills(await Catalog.load(), shared);
    final cacheParent = Directory('../output/public-library-flow-tests')
      ..createSync(recursive: true);
    cache = cacheParent.createTempSync('action-picker-');
    media = await FlarePublicMedia.load(
      activeCatalog: shared.pack,
      rootDirectory: cache.path,
    );
    if (oldApp.isNotEmpty) {
      final manifest = File('$oldApp/assets/public_media/catalog.json');
      final semantics = File.fromUri(
        manifest.absolute.uri.resolve('catalog/catalog.json'),
      );
      final pack = coach.PoseHubAppTestCatalog.fromBytes(
        await manifest.readAsBytes(),
        semanticCatalogBytes: await semantics.readAsBytes(),
      );
      expect(sdk.poseHubPackVersionOf(pack), 'r2-v44');
      legacy = await FlareShared.load(activeCatalog: pack);
      oldCatalog = withFlarePickerRoutineDrills(await Catalog.load(), legacy);
      legacyMedia = await FlarePublicMedia.load(
        activeCatalog: pack,
        rootDirectory: cache.path,
      );
    }
    FlareShared.current = shared;
    FlarePublicMedia.current = media;
  });

  tearDownAll(() async {
    PoseHubCatalogUpdates.activeStore = oldStore;
    FlareShared.current = oldShared;
    FlarePublicMedia.current = oldMedia;
    media.repository.dispose();
    legacyMedia?.repository.dispose();
    await cache.delete(recursive: true);
  });

  for (final brightness in Brightness.values) {
    testWidgets('search geometry and focus in $brightness', (tester) async {
      await phoneSize(tester);
      addTearDown(() => FlareColors.use(Brightness.dark));
      await tester.pumpWidget(
        MaterialApp(
          theme: flareTheme(brightness),
          locale: const Locale('zh'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) {
            FlareColors.use(Theme.of(context).brightness);
            return child!;
          },
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => showDrillPicker(context, catalog: catalog),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      final control = _key('picker-search-control');
      final search = _key('picker-search');
      final mode = _key('picker-mode');
      final icon = find.descendant(
        of: control,
        matching: find.byIcon(Icons.search_rounded),
      );
      final editable = find.descendant(
        of: search,
        matching: find.byType(EditableText),
      );
      final clear = find.widgetWithIcon(IconButton, Icons.cancel_rounded);
      final rect = tester.getRect(control);
      final modeRect = tester.getRect(mode);
      final iconRect = tester.getRect(icon);
      final editableRect = tester.getRect(editable);
      expect(rect.height, 48);
      expect(rect.left, 16);
      expect(rect.right, modeRect.right);
      expect(rect.left, modeRect.left);
      expect(rect.top - tester.getRect(find.byType(FlareNavBar)).bottom, 12);
      expect(modeRect.top - rect.bottom, 12);
      expect(tester.getRect(_key('picker-all')).top - modeRect.bottom, 12);
      expect(iconRect.size, const Size.square(20));
      expect(iconRect.left - rect.left, 16);
      expect(editableRect.left - iconRect.right, 10);
      expect(editableRect.center.dy, closeTo(rect.center.dy, .5));
      expect(clear, findsNothing);

      BoxDecoration decoration() =>
          tester.widget<DecoratedBox>(control).decoration as BoxDecoration;
      final p = FlareColors.palette;
      final field = tester.widget<TextField>(search);
      expect(decoration().color, p.surface);
      expect(
        decoration().borderRadius,
        const BorderRadius.all(Radius.circular(14)),
      );
      expect(decoration().border, Border.all(color: p.hairline));
      expect(field.style!.fontSize, 16);
      expect(field.style!.fontWeight, FontWeight.w400);
      expect(field.decoration!.hintText, '搜索动作');
      expect(field.decoration!.hintStyle!.fontSize, 16);
      expect(field.decoration!.hintStyle!.color, p.secondary);

      await tester.tap(icon);
      await tester.pumpAndSettle();
      expect(field.focusNode!.hasFocus, isTrue);
      expect(decoration().border, Border.all(color: p.accent, width: 1.5));
      await tester.enterText(search, 'abcd');
      await tester.pumpAndSettle();
      final clearRect = tester.getRect(clear);
      expect(clearRect.size, const Size.square(44));
      expect(rect.right - clearRect.right, 8);
      expect(
        tester.getSize(find.byIcon(Icons.cancel_rounded)),
        const Size.square(18),
      );
      expect(tester.widget<IconButton>(clear).color, p.secondary);
      await tester.tap(clear);
      await tester.pumpAndSettle();
      expect(field.controller!.text, isEmpty);
      expect(clear, findsNothing);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets(
    'filters only authored actions and keeps selections after switching',
    (tester) async {
      await phoneSize(tester);
      List<String>? confirmed;
      await tester.pumpWidget(
        testApp(
          Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () async {
                  confirmed = await showDrillPicker(context, catalog: catalog);
                },
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.text('共 55 个动作'), findsOneWidget);
      expect(tester.getSize(_key('picker-search-control')).height, 48);
      expect(tester.getSize(_key('picker-mode')).height, 44);
      final scope = FlareActionPickerScope.fromCatalog(catalog);
      final firstId = scope.angles.first.actionIds.first;
      await tester.tap(_key('pick-$firstId'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('肌群'));
      await tester.pumpAndSettle();
      expect(find.text('共 159 个动作'), findsOneWidget);
      expect(tester.widget<FlarePlanTag>(_key('picker-all')).selected, isTrue);
      final firstMuscleKey = _key(scope.muscles.first.id);
      final visibleMuscleIds = scope.muscles.first.actionIds.where(
        (id) => shared.catalog[id] != null,
      );
      await tester.tap(firstMuscleKey);
      await tester.pumpAndSettle();
      expect(tester.widget<FlarePlanTag>(firstMuscleKey).selected, isTrue);
      expect(find.text('共 ${visibleMuscleIds.length} 个动作'), findsOneWidget);
      final excludedName = shared.catalog['t-kneeling-scap-pushup']!.name.of(
        'zh',
      );
      await tester.enterText(_key('picker-search'), excludedName);
      await tester.pumpAndSettle();
      expect(find.text('没有找到相关动作'), findsOneWidget);
      await tester.tap(find.byTooltip('清空搜索'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('角度'));
      await tester.pumpAndSettle();
      expect(tester.widget<FlarePlanTag>(_key('picker-all')).selected, isTrue);
      expect(find.text('共 55 个动作'), findsOneWidget);
      final plus = _key('pick-$firstId');
      expect(
        find.descendant(of: plus, matching: find.byIcon(Icons.check_rounded)),
        findsOneWidget,
      );
      await tester.tap(plus);
      await tester.pumpAndSettle();
      await tester.tap(plus);
      await tester.pumpAndSettle();
      await tester.tap(_key('picker-done'));
      await tester.pumpAndSettle();
      expect(confirmed, [firstId]);
      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets(
    'SDK footer adds an action without losing picker scroll position',
    (tester) async {
      await phoneSize(tester);
      await tester.pumpWidget(
        testApp(
          Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => showDrillPicker(context, catalog: catalog),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      final list = tester.widget<CustomScrollView>(_key('picker-scroll'));
      list.controller!.jumpTo(310);
      await tester.pumpAndSettle();
      final offset = list.controller!.offset;
      final detail = find
          .byWidgetPredicate((widget) {
            final key = widget.key;
            return key is ValueKey<String> &&
                key.value.startsWith('picker-detail-');
          })
          .hitTestable()
          .first;
      final id = (tester.widget(detail).key! as ValueKey<String>).value
          .substring('picker-detail-'.length);
      Future<void> openDetails() async {
        await tester.tap(detail);
        await tester.pumpAndSettle();
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 2)),
        );
        await tester.pumpAndSettle();
        final detailSheet = find.byType(sdk.TrainingLibraryDetail);
        expect(detailSheet, findsOneWidget);
        final route = ModalRoute.of(tester.element(detailSheet));
        expect(route, isA<ModalBottomSheetRoute<bool>>());
        expect(route!.settings.name, 'training_library_detail/$id');
      }

      await openDetails();
      final footer = _key('library-detail-start');
      await tester.ensureVisible(footer);
      await tester.pumpAndSettle();
      expect(find.text('加入计划'), findsOneWidget);
      await tester.tap(footer);
      await tester.pumpAndSettle();
      expect(list.controller!.offset, closeTo(offset, .01));

      await openDetails();
      expect(tester.widget<FilledButton>(footer).onPressed, isNull);
      expect(find.text('已加入'), findsOneWidget);
      Navigator.of(tester.element(footer)).pop();
      await tester.pumpAndSettle();
      expect(list.controller!.offset, closeTo(offset, .01));
      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets(
    'picker follows the SDK when the verified online pack becomes active',
    (tester) async {
      await phoneSize(tester);
      FlareShared.current = legacy;
      final active = ValueNotifier(legacyMedia!);
      addTearDown(() => FlareShared.current = shared);
      addTearDown(active.dispose);
      await tester.pumpWidget(
        MaterialApp(
          theme: flareTheme(),
          locale: const Locale('zh'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => ValueListenableBuilder(
            valueListenable: active,
            child: child,
            builder: (_, value, child) =>
                sdk.TrainingMediaPolicyScope(policy: value, child: child!),
          ),
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => showDrillPicker(context, catalog: oldCatalog),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('肌群'));
      await tester.pumpAndSettle();
      expect(find.text('共 134 个动作'), findsOneWidget);
      FlareShared.current = shared;
      active.value = media;
      await tester.pumpAndSettle();
      expect(find.text('共 159 个动作'), findsOneWidget);
      final onlineAction = shared.catalog['h-boat-pose']!;
      await tester.enterText(_key('picker-search'), onlineAction.name.of('zh'));
      await tester.pumpAndSettle();
      expect(_key('pick-h-boat-pose'), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      FlareShared.current = shared;
    },
    skip: oldApp.isEmpty,
  );

  test('an online v4 pick survives reopening without that pack', () async {
    const id = 'h-boat-pose';
    final storage = MemoryStateStorage();
    final sdkCatalog = shared;
    final onlineCatalog = catalog;
    final store = LearningStore(catalog: onlineCatalog, storage: storage);
    await store.initialize();
    final saved = (await store.createRoutine('测试', [id]))!;
    expect(onlineCatalog.drillById(id), isNotNull);
    expect(oldCatalog.drillById(id), isNull);
    final offline = LearningStore(catalog: oldCatalog, storage: storage);
    await offline.initialize();
    expect(offline.routineById(saved.id)!.drillIds, [id]);
    await offline.updateRoutine(saved.id, name: '仍保留');
    final reopened = LearningStore(catalog: onlineCatalog, storage: storage);
    await reopened.initialize();
    final drills = reopened.routineById(saved.id)!.drills(onlineCatalog);
    final plan = trainingPlanFromDrills(
      title: '测试',
      drills: drills,
      sourceCatalog: sdkCatalog.catalog,
    );
    final published = sdkCatalog.catalog[id]!;
    expect(plan.items.single.exerciseId, id);
    expect(plan.items.single.sets, published.defaultDose.sets);
    expect(plan.items.single.workSeconds, published.defaultDose.seconds);
    expect(plan.items.single.perSide, published.unilateral);
    store.dispose();
    offline.dispose();
    reopened.dispose();
  }, skip: oldApp.isEmpty);
}
