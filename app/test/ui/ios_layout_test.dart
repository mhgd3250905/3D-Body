import 'dart:io';

import 'package:flare/control/learning_store.dart';
import 'package:flare/data/catalog.dart';
import 'package:flare/data/flare_public_media.dart';
import 'package:flare/data/flare_shared_library.dart';
import 'package:flare/l10n/app_localizations.dart';
import 'package:flare/platform/scene/scene_controller.dart';
import 'package:flare/ui/app_shell.dart';
import 'package:flare/ui/content_pages.dart';
import 'package:flare/ui/flare_plan_detail_page.dart';
import 'package:flare/ui/flare_training_hub_page.dart';
import 'package:flare/ui/motion_controls.dart';
import 'package:flare/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ugk_trainer_runtime/ugk_trainer.dart' as sdk;

class _MemoryStorage implements LocalStateStorage {
  String? value;
  @override
  Future<String?> read(String key) async => value;
  @override
  Future<void> write(String key, String value) async => this.value = value;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Catalog catalog;
  late Directory detailCache;
  late sdk.TrainingMediaPolicy detailMedia;
  final previousShared = FlareShared.current;
  final previousMedia = FlarePublicMedia.current;
  setUpAll(() async {
    catalog = await Catalog.load();
    final shared = await FlareShared.load();
    final cacheParent = Directory('../output/public-library-flow-tests')
      ..createSync(recursive: true);
    detailCache = cacheParent.createTempSync('ios-plan-details-');
    detailMedia = await FlarePublicMedia.load(
      activeCatalog: shared.pack,
      rootDirectory: detailCache.path,
    );
    FlareShared.current = shared;
    FlarePublicMedia.current = detailMedia;
  });
  tearDownAll(() async {
    FlareShared.current = previousShared;
    FlarePublicMedia.current = previousMedia;
    detailMedia.repository.dispose();
    await detailCache.delete(recursive: true);
  });
  for (final (name, size, top, bottom, side) in [
    ('SE3', const Size(375, 667), 20.0, 0.0, 0.0),
    ('iPhone13', const Size(390, 844), 47.0, 34.0, 0.0),
    ('ProMax', const Size(440, 956), 62.0, 34.0, 0.0),
    ('SE3 landscape', const Size(667, 375), 0.0, 0.0, 0.0),
    ('iPhone13 landscape', const Size(844, 390), 0.0, 21.0, 47.0),
  ]) {
    for (final brightness in Brightness.values) {
      for (final scale in [1.0, 2.0]) {
        testWidgets(
          '$name ${brightness.name} text $scale core pages fit',
          (tester) async {
            tester.view.physicalSize = size;
            tester.view.devicePixelRatio = 1;
            tester.view.padding = FakeViewPadding(
              top: top,
              bottom: bottom,
              left: side,
              right: side,
            );
            tester.view.viewPadding = FakeViewPadding(
              top: top,
              bottom: bottom,
              left: side,
              right: side,
            );
            addTearDown(tester.view.resetPhysicalSize);
            addTearDown(tester.view.resetDevicePixelRatio);
            addTearDown(tester.view.resetPadding);
            addTearDown(tester.view.resetViewPadding);
            final store = LearningStore(
              catalog: catalog,
              storage: _MemoryStorage(),
            );
            await store.initialize();
            await store.acknowledgeSafety();
            final scene = SceneController();
            addTearDown(store.dispose);
            addTearDown(scene.dispose);
            await tester.pumpWidget(
              MaterialApp(
                theme: flareTheme(
                  brightness,
                ).copyWith(platform: TargetPlatform.iOS),
                locale: const Locale('zh'),
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                builder: (context, child) {
                  FlareColors.use(brightness);
                  return MediaQuery(
                    data: MediaQuery.of(
                      context,
                    ).copyWith(textScaler: TextScaler.linear(scale)),
                    child: child!,
                  );
                },
                home: FlareShell(
                  catalog: catalog,
                  store: store,
                  sceneController: scene,
                  enableScene: false,
                ),
              ),
            );
            scene.receiveEvent({
              'source': 'flare-scene',
              'type': 'ready',
              'time': 0,
            });
            scene.receiveEvent({
              'source': 'flare-scene',
              'type': 'state',
              'time': 2.375,
              'playing': false,
              'phase': 11,
            });
            await tester.pumpAndSettle();
            expect(tester.takeException(), isNull, reason: 'home');
            scene.receiveEvent({
              'source': 'flare-scene',
              'type': 'select',
              'time': 2.375,
              'groupId': 'triceps',
            });
            await tester.pumpAndSettle();
            expect(tester.takeException(), isNull, reason: 'muscle plan');
            final plan = find.byType(FlarePlanDetailPage);
            expect(plan, findsOneWidget);
            expect(
              tester
                  .widget<FlarePlanDetailPage>(plan)
                  .plans
                  .map((variant) => variant.id),
              ['muscle-triceps-beginner', 'muscle-triceps-pro'],
            );
            final planScroll = find.descendant(
              of: plan,
              matching: find.byType(Scrollable),
            );
            final pro = find.descendant(
              of: find.byKey(const ValueKey('flare-plan-tier')),
              matching: find.text('专业'),
            );
            await tester.scrollUntilVisible(pro, 180, scrollable: planScroll);
            await Scrollable.ensureVisible(tester.element(pro), alignment: .35);
            await tester.pumpAndSettle();
            await tester.tap(pro);
            await tester.pumpAndSettle();
            final exercise = find.byKey(
              const ValueKey('flare-plan-item-1-triceps-A'),
            );
            await tester.scrollUntilVisible(
              exercise,
              180,
              scrollable: planScroll,
            );
            await Scrollable.ensureVisible(
              tester.element(exercise),
              alignment: .35,
            );
            await tester.pumpAndSettle();
            expect(exercise.hitTestable(), findsOneWidget);
            await tester.tap(exercise);
            final sheet = find.byType(sdk.TrainingLibraryDetail);
            for (
              var attempt = 0;
              attempt < 30 && sheet.evaluate().isEmpty;
              attempt++
            ) {
              await tester.runAsync(
                () => Future<void>.delayed(const Duration(milliseconds: 10)),
              );
              await tester.pump(const Duration(milliseconds: 100));
            }
            await tester.pumpAndSettle();
            expect(sheet, findsOneWidget);
            expect(
              tester.widget<sdk.TrainingLibraryDetail>(sheet).action.id,
              'forearms-A',
            );
            expect(find.byType(DrillDetailPage), findsNothing);
            expect(tester.takeException(), isNull, reason: 'exercise detail');

            // Return through the muscle plan to the home menu.
            for (var page = 0; page < 2; page++) {
              await tester.binding.handlePopRoute();
              await tester.pumpAndSettle();
            }
            await tester.tap(find.byKey(const ValueKey('home-menu-chip')));
            await tester.pumpAndSettle();
            await tester.tap(find.byKey(const ValueKey('more-library')));
            await tester.pumpAndSettle();

            expect(find.byType(FlareTrainingHubPage), findsOneWidget);
            final timeline = tester.widget<MotionTimeline>(
              find.byKey(const ValueKey('hub-timeline')),
            );
            expect(timeline.phase, 11);
            expect(timeline.time, 2.375);
            final viewPlan = find.byKey(const ValueKey('hub-view-plan'));
            expect(viewPlan, findsOneWidget);
            expect(
              tester.getRect(viewPlan).bottom,
              lessThanOrEqualTo(size.height - bottom),
            );
            expect(tester.takeException(), isNull, reason: 'training hub');
            await tester.pumpWidget(const SizedBox());
          },
          tags: name.contains('landscape') ? ['landscape'] : ['portrait'],
        );
      }
    }
  }
}
