import 'catalog.dart';

/// Featured angles first, then the remaining positions in the timeline.
Iterable<Phase> orderedFlarePlanAngles(Catalog catalog) sync* {
  for (final source in {11, 9, 15, ...catalog.phases.map((p) => p.source)}) {
    final phase = catalog.phaseBySource(source);
    if (phase != null && catalog.plansForAngle(source).isNotEmpty) {
      yield phase;
    }
  }
}

/// Featured muscles first, then the remaining groups with authored plans.
Iterable<MuscleGroup> orderedFlarePlanMuscles(Catalog catalog) sync* {
  for (final id in {
    'deltoids',
    'triceps',
    'forearms',
    'rotator-cuff',
    ...catalog.flarePlanMuscles,
  }) {
    final muscle = catalog.groupById(id);
    if (muscle != null && catalog.plansForMuscle(id).isNotEmpty) {
      yield muscle;
    }
  }
}

/// One angle or muscle from the authored plan catalogue.
class FlareActionPickerCategory {
  const FlareActionPickerCategory._({
    required this.id,
    required this.label,
    required this.actionIds,
    this.phase,
    this.muscle,
  });

  final String id;
  final String label;
  final List<String> actionIds;
  final Phase? phase;
  final MuscleGroup? muscle;
}

/// Action IDs selectable from Flare's active angle and muscle plans.
class FlareActionPickerScope {
  FlareActionPickerScope._(
    List<FlareActionPickerCategory> angles,
    List<FlareActionPickerCategory> muscles,
  ) : angles = List.unmodifiable(angles),
      muscles = List.unmodifiable(muscles),
      categories = List.unmodifiable([...angles, ...muscles]),
      actionIds = List.unmodifiable({
        for (final category in [...angles, ...muscles]) ...category.actionIds,
      });

  factory FlareActionPickerScope.fromCatalog(Catalog catalog) {
    return FlareActionPickerScope._(
      [
        for (final phase in orderedFlarePlanAngles(catalog))
          FlareActionPickerCategory._(
            id: 'angle-${phase.source}',
            label: phase.name,
            phase: phase,
            actionIds: _actions(catalog.plansForAngle(phase.source)),
          ),
      ],
      [
        for (final muscle in orderedFlarePlanMuscles(catalog))
          FlareActionPickerCategory._(
            id: 'muscle-${muscle.id}',
            label: muscle.shortLabel,
            muscle: muscle,
            actionIds: _actions(catalog.plansForMuscle(muscle.id)),
          ),
      ],
    );
  }

  final List<FlareActionPickerCategory> angles;
  final List<FlareActionPickerCategory> muscles;
  final List<FlareActionPickerCategory> categories;
  final List<String> actionIds;

  static List<String> _actions(List<FlarePlan> plans) {
    return List.unmodifiable({
      // Catalog orders the plans by difficulty. Keep the main prescription
      // first in each row, followed by its bodyweight and home alternatives.
      for (final plan in plans)
        for (final item in plan.items)
          for (final scene in ['C', 'A', 'B'])
            ...item.trainingMediaIdsForScene(plan.sceneFor(scene)).values,
    });
  }
}
