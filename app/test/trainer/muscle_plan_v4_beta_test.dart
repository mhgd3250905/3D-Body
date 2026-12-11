import 'dart:convert';
import 'dart:io';

import 'package:flare/data/catalog.dart';
import 'package:flare/data/flare_shared_library.dart';
import 'package:flare/trainer/training_plan_adapter.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ugk_coach/ugk_coach.dart' as coach;
import 'package:ugk_trainer_runtime/ugk_trainer.dart' as trainer;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final fixture = Platform.environment['FLARE_V4_BETA_CATALOG'];

  test(
    'all 34 v4 plans start through the r2-v46 training runtime',
    () async {
      final manifest = File(fixture!);
      final semantics = File.fromUri(
        manifest.absolute.uri.resolve('catalog/catalog.json'),
      );
      final pack = coach.PoseHubAppTestCatalog.fromBytes(
        await manifest.readAsBytes(),
        semanticCatalogBytes: await semantics.readAsBytes(),
      );
      expect(trainer.poseHubPackVersionOf(pack), 'r2-v46');

      final catalog = await Catalog.load();
      final shared = await FlareShared.load(activeCatalog: pack);
      final asset =
          jsonDecode(
                await File('assets/data/flare-local-plans.json').readAsString(),
              )
              as Map<String, dynamic>;
      final rows = {
        for (final row in (asset['plans'] as List).cast<Map<String, dynamic>>())
          if (row['kind'] == 'muscle') row['id'] as String: row,
      };
      final plans = catalog.flarePlanMuscles
          .expand(catalog.plansForMuscle)
          .toList();
      expect(plans, hasLength(34));
      expect(rows, hasLength(34));
      final builder = shared.sessionBuilder();
      final allIds = <String>{};
      var itemCount = 0;

      for (final plan in plans) {
        final authored = (rows[plan.id]!['items'] as List)
            .cast<Map<String, dynamic>>();
        final ids = authored.map((row) => row['drill'] as String).toList();
        allIds.addAll(ids);
        itemCount += ids.length;
        for (final id in ids) {
          expect(
            pack.tryGet(id)?.availableForTraining,
            isTrue,
            reason: '${plan.id}: $id',
          );
        }

        final resolved = shared.authoredPlan(plan, catalog, plan.sceneFor('C'));
        final items = resolved.items.toList();
        expect(items.map((item) => item.exerciseId), ids, reason: plan.id);
        for (final (index, row) in authored.indexed) {
          final item = items[index];
          expect(
            (
              item.sets,
              item.reps,
              item.workSeconds,
              item.restSeconds,
              item.perSide,
            ),
            (
              row['sets'],
              row['reps'],
              row['seconds'],
              row['restSeconds'],
              row['perSide'],
            ),
            reason: '${plan.id}: ${item.exerciseId}',
          );
        }

        final playable = expandSegmentedTrainingPlan(
          resolved,
          catalog,
          known: (id) => shared.catalog[id] != null,
        );
        final phases = builder.phases(playable);
        final work = phases.where((phase) => phase.isWork).toList();
        final order = {
          for (final phase in work) phase.itemIndex: phase.exerciseId,
        };
        expect(
          order.keys,
          List.generate(ids.length, (index) => index),
          reason: plan.id,
        );
        expect(order.values, ids, reason: plan.id);
        final engine = trainer.SessionEngine(phases);
        final firstWorkTime = phases
            .takeWhile((phase) => !phase.isWork)
            .fold(0.0, (seconds, phase) => seconds + phase.seconds);
        engine.update(firstWorkTime);
        expect(
          (engine.phase.isWork, engine.phase.exerciseId),
          (true, ids.first),
          reason: plan.id,
        );
      }
      expect(itemCount, 180);
      expect(allIds, hasLength(159));
    },
    skip: fixture == null
        ? 'Set FLARE_V4_BETA_CATALOG to the r2-v46 manifest.'
        : false,
  );
}
