import 'package:flare/data/flare_action_picker_scope.dart';
import 'package:flutter_test/flutter_test.dart';

import '../domain/fixtures.dart';

void main() {
  final catalog = loadCatalogFixture(includeFlarePlans: true);
  final scope = FlareActionPickerScope.fromCatalog(catalog);

  test('follows the Plans tab angle and muscle order', () {
    expect(scope.angles.map((category) => category.phase!.source), [
      11,
      9,
      15,
      10,
      12,
      13,
      14,
      16,
    ]);
    expect(scope.angles.map((category) => category.phase), [
      ...orderedFlarePlanAngles(catalog),
    ]);
    expect(scope.muscles.map((category) => category.muscle!.id), [
      ...{
        'deltoids',
        'triceps',
        'forearms',
        'rotator-cuff',
        ...catalog.flarePlanMuscles,
      },
    ]);
    expect(scope.muscles.map((category) => category.muscle), [
      ...orderedFlarePlanMuscles(catalog),
    ]);
    expect(scope.muscles, hasLength(17));
    expect(scope.categories, [...scope.angles, ...scope.muscles]);
  });

  test('angle rows keep prescription order and include scene alternatives', () {
    final firstSide = scope.angles.singleWhere((c) => c.id == 'angle-11');
    final secondSide = scope.angles.singleWhere((c) => c.id == 'angle-15');

    expect(firstSide.actionIds, [
      'forearms-A',
      'h-short-side-plank',
      'deltoids-A',
      'rotator-cuff-A',
      'h-side-er',
      'hip-abductors-B',
      'w-clamshell',
      'hip-abductors-A',
      'triceps-B',
      'triceps-A',
      'deltoids-B',
      'chest-A',
      't-flare-side-hold',
      'h-pike-pushup',
      'rotator-cuff-B',
    ]);
    expect(secondSide.actionIds, firstSide.actionIds);
  });

  test('v4 beginner movements come before Pro and scopes deduplicate', () {
    final deltoids = scope.muscles.first;
    expect(deltoids.actionIds, [
      'h-pike-scapular-elevation',
      't-pike-hold',
      'h-wall-elbow-abduction-hold',
      'deltoids-A',
      'h-dolphin-pose',
      'h-crossbody',
      'h-feet-elevated-pike-pushup',
      't-wall-handstand-shift',
      't-wall-handstand-hold',
      't-straddle-planche',
    ]);
    final angleIds = {
      for (final category in scope.angles) ...category.actionIds,
    };
    final muscleIds = {
      for (final category in scope.muscles) ...category.actionIds,
    };
    expect(angleIds, hasLength(55));
    expect(muscleIds, hasLength(159));
    expect(scope.actionIds, [
      ...{...angleIds, ...muscleIds},
    ]);
    expect(scope.actionIds, hasLength(174));
  });
}
