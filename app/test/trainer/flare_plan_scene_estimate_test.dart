import 'package:flare/data/catalog.dart';
import 'package:flare/data/flare_shared_library.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ugk_trainer_runtime/ugk_trainer.dart' as sdk;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Catalog catalog;
  late FlareShared shared;
  setUpAll(() async {
    catalog = await Catalog.load();
    shared = await FlareShared.load();
  });

  test('display rounds the current scene schedule up to a minute', () {
    final plan = catalog.plansForAngle(11).last;
    final guides = sdk.CatalogVoiceIndex.fromCatalogJson(shared.pack.raw);
    final builder = sdk.SessionBuilder(
      rhythms: shared.rhythms,
      voiceGuideFor: guides.guide,
      guideSideSwitchSecondsFor: guides.sideSwitchSeconds,
    );
    final estimates = <int>{};
    for (final scene in ['A', 'B', 'C']) {
      final resolved = shared.authoredPlan(plan, catalog, scene);
      final seconds = builder.planSeconds(resolved);
      final display = shared.authoredPlanMinutes(plan, catalog, scene);
      expect(display, (seconds / 60).ceil(), reason: scene);
      estimates.add(display!);
    }
    expect(estimates.length, greaterThan(1));
  });

  test('angle and legacy plans keep their scene equipment limits', () {
    const bodyweight = {'mat', 'wall', 'chair', 'towel', 'clamp-pad'};
    const home = {...bodyweight, 'band', 'dumbbell', 'slider'};
    final plans = [
      ...catalog.flarePlanAngles.expand(catalog.plansForAngle),
      for (final group in catalog.groups)
        for (final tier in [1, 2, 3])
          catalog.legacyMusclePlanById('muscle-${group.id}-t$tier')!,
    ];
    for (final plan in plans) {
      for (final (scene, allowed) in [('A', bodyweight), ('B', home)]) {
        final tools = shared.authoredPlanEquipment(plan, scene);
        expect(
          tools.difference(allowed),
          isEmpty,
          reason: '${plan.id} / $scene',
        );
      }
    }
    final wrists = catalog.legacyMusclePlanById('muscle-forearms-t2')!;
    expect(
      shared.authoredPlanEquipment(wrists, 'B'),
      containsAll(['chair', 'dumbbell']),
    );
    expect(shared.authoredPlanEquipment(wrists, 'C'), contains('bench'));
  });

  test('advanced towel pulldown has matching bodyweight and home doses', () {
    final plan = catalog.legacyMusclePlanById('muscle-lats-t3')!;
    for (final scene in ['A', 'B']) {
      final exercise = shared
          .authoredPlan(plan, catalog, scene)
          .items
          .singleWhere((item) => item.exerciseId == 'h-towel-pulldown');
      expect((exercise.sets, exercise.reps, exercise.restSeconds), (3, 10, 60));
    }
  });
}
