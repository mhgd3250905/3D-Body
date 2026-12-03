import 'package:flare/data/catalog.dart';
import 'package:flare/data/flare_shared_library.dart';
import 'package:flare/trainer/trainer_voice.dart';
import 'package:flare/trainer/training_plan_adapter.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ugk_trainer_runtime/ugk_trainer.dart' as sdk;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'cooldown announcements follow the actual tier, phase, and side',
    () async {
      final catalog = await Catalog.load();
      final shared = await FlareShared.load();
      final base = await sdk.withPoseHubCatalogVoice(
        await loadTrainerVoiceSource(language: 'zh', leftFirst: false),
        catalog: shared.pack,
      );
      for (final plan in catalog.flareCooldownPlans) {
        final source = await withSupplementalTrainerVoice(
          base,
          plan,
          language: 'zh',
        );
        expect(hasFlarePlanAnnouncements(source), isTrue);
        final byId = {
          for (final item in plan.allItems)
            item.trainingDrillForScene('A'): item,
        };
        final mediaIds = {
          for (final item in plan.allItems)
            ...item.trainingMediaIdsForScene('A'),
        };
        bool known(String id) => shared.catalog[mediaIds[id] ?? id] != null;
        for (final skip in [false, true]) {
          final session = expandSegmentedTrainingPlan(
            shared.authoredPlan(plan, catalog, 'A', skipStrengthening: skip),
            catalog,
            known: known,
          );
          final phases = FlareCooldownSessionBuilder(
            strengtheningRestSeconds: plan.strengtheningRestSeconds,
            stretchPostures: plan.stretchPosturesForScene('A'),
            rhythms: shared.rhythms,
            known: known,
            prepSeconds: skip ? 5 : 10,
          ).phases(session);
          final script = buildSupplementalTrainerScript(
            source,
            'zh',
            plan: plan,
            phases: phases,
          );
          final seconds = phases.fold(0.0, (sum, p) => sum + p.seconds);
          List<sdk.VoiceCue> cues(sdk.SessionPhase p) =>
              script.cues(p, planSeconds: seconds);
          final works = phases.where((p) => p.isWork);
          void expectCountIn(sdk.SessionPhase phase) {
            final countIn = cues(phase).where((cue) => cue.onBeat).toList();
            expect(countIn.map((cue) => cue.clips), [
              ['chime.tick', 'n.3'],
              ['chime.tick', 'n.2'],
              ['chime.tick', 'n.1'],
              ['p.go'],
            ]);
            final go = countIn.last;
            for (var i = 0; i < 3; i++) {
              expect(countIn[i].at, closeTo(go.at - (3 - i), 1e-9));
            }
            expect(go.at + script.len(go.clips), lessThan(phase.seconds));
          }

          String keyOf(sdk.SessionPhase p) =>
              byId[p.item!.exerciseId]!.voiceKey!;
          final starts = [
            for (final p in phases)
              if (p.kind == sdk.PhaseKind.prep || p.nextExerciseId != null) p,
          ];
          expect(phases.first.seconds, skip ? 5 : 10);
          for (final phase in starts) {
            final technique = keyOf(phase);
            final intro = technique.contains('.stretch.')
                ? '$technique.intro.${plan.tier}'
                : '$technique.intro';
            final startsOnBeat =
                phase.repCountTiming == sdk.RepCountTiming.beatStart;
            final scheduled = cues(phase);
            final spoken = scheduled.expand((cue) => cue.voiceClips).toList();
            expect(spoken, [
              if (!skip && phase.kind == sdk.PhaseKind.prep)
                'supplemental.cooldown.kickoff.${plan.strengtheningRounds}',
              if (phase.kind == sdk.PhaseKind.roundRest)
                'supplemental.cooldown.round.${phase.round}',
              intro,
              if (startsOnBeat) ...['n.3', 'n.2', 'n.1', 'p.go'],
            ], reason: '${plan.id}: $intro');
            if (startsOnBeat) {
              expectCountIn(phase);
              final introduction = scheduled.singleWhere(
                (cue) => cue.voiceClips.contains(intro),
              );
              expect(introduction.at, lessThan(phase.seconds - 3));
            } else {
              expect(scheduled.any((cue) => cue.onBeat), isFalse);
              final ticks = scheduled.where(
                (cue) => cue.chimes.contains('chime.tick'),
              );
              expect(ticks.map((cue) => cue.at), [
                for (final remaining in [3, 2, 1])
                  if (phase.seconds > remaining) phase.seconds - remaining,
              ]);
            }
            for (final cue in scheduled.where(
              (cue) => cue.voiceClips.isNotEmpty,
            )) {
              expect(
                cue.at + source.total(cue.voiceClips, lang: 'zh'),
                lessThan(phase.seconds),
              );
            }
          }
          for (final phase in phases.where(
            (phase) =>
                phase.kind == sdk.PhaseKind.switchSide &&
                phase.repCountTiming == sdk.RepCountTiming.beatStart,
          )) {
            expectCountIn(phase);
          }
          for (final phase in works.where((phase) => phase.startsRepsOnBeat)) {
            final scheduled = cues(phase);
            final reminders = scheduled.where(
              (cue) => cue.voiceClips.contains('p.last_rep'),
            );
            final beats = scheduled
                .where((cue) => cue.onBeat && !reminders.contains(cue))
                .toList();
            expect(beats.map((cue) => cue.at), [
              for (var rep = 0; rep < phase.reps!; rep++)
                rep * phase.repBeatSeconds,
            ], reason: '${plan.id}: ${phase.exerciseId}');
            expect(beats.map((cue) => cue.voiceClips), [
              for (var rep = 1; rep <= phase.reps!; rep++)
                ['n.${phase.repCountOffset + rep}'],
            ]);
            if (phase.endsCountedSet && beats.length > 1) {
              for (final reminder in reminders) {
                expect(reminder.at, greaterThan(beats[beats.length - 2].at));
                expect(
                  reminder.at + script.len(reminder.voiceClips),
                  lessThan(beats.last.at),
                );
              }
            }
            if (phase.repCountOffset == 0) {
              expect(beats.first.chimes, ['chime.start']);
            }
            expect(beats.every((cue) => !cue.atWorkEnd), isTrue);
            expect(
              phase.seconds - beats.last.at,
              closeTo(phase.repBeatSeconds, 1e-9),
            );
          }
          for (final itemIndex in works.map((p) => p.itemIndex).toSet()) {
            final occurrence = works.where((p) => p.itemIndex == itemIndex);
            final key = keyOf(occurrence.first);
            final all = occurrence
                .expand(cues)
                .expand((cue) => cue.clips)
                .toList();
            expect(all.where((clip) => clip == key), [
              key,
            ], reason: '${plan.id}: $key');
            expect(
              source.line(key, lang: 'zh'),
              byId[occurrence.first.item!.exerciseId]!.voiceCue,
            );
            expect(
              (await rootBundle.load(
                source.asset(key, lang: 'zh'),
              )).lengthInBytes,
              greaterThan(0),
            );
          }
          for (final phase in works.where(
            (p) => p.side != null && p.segmentId != 'pnf-press',
          )) {
            final scheduled = cues(phase);
            final label = 'supplemental.side.${phase.side!.name}';
            if (phase.startsRepsOnBeat) {
              expect(scheduled.first.onBeat, isTrue);
              final side = scheduled.singleWhere(
                (cue) => cue.voiceClips.contains(label),
              );
              expect(side.at, 0);
              expect(side.queueWithoutCutting, isTrue);
            } else {
              expect(scheduled.first.chimes, contains('chime.$label'));
            }
          }
          for (final phase in works.where(
            (p) => p.rhythm?.alternatePair == true,
          )) {
            final prefix = phase.startsRepsOnBeat
                ? 'supplemental.side.'
                : 'chime.supplemental.side.';
            final sideCues = cues(phase)
                .where(
                  (cue) => cue.clips.any((clip) => clip.startsWith(prefix)),
                )
                .toList();
            final first = phase.rhythm!.pairFirstSide!;
            final second = first == 'left' ? 'right' : 'left';
            expect(sideCues.expand((cue) => cue.clips), [
              for (var rep = 0; rep < phase.reps!; rep++) ...[
                '$prefix$first',
                '$prefix$second',
              ],
            ]);
            if (phase.startsRepsOnBeat) {
              final firstSideSeconds = phase.rhythm!
                  .phasesFor(hold: phase.holdSeconds)
                  .takeWhile((part) => part.side == first)
                  .fold(0.0, (sum, part) => sum + part.seconds);
              expect(sideCues.every((cue) => cue.queueWithoutCutting), isTrue);
              for (var rep = 0; rep < phase.reps!; rep++) {
                final start = rep * phase.repBeatSeconds;
                expect(sideCues[rep * 2].at, start);
                expect(
                  sideCues[rep * 2 + 1].at,
                  closeTo(start + firstSideSeconds, 1e-9),
                );
              }
            }
          }
          final allWork = works.expand(cues).expand((cue) => cue.clips).toSet();
          expect(
            allWork,
            contains(
              'chime.supplemental.cooldown.stretch.5.segment.wrist-extended',
            ),
          );
          expect(allWork, contains('supplemental.cooldown.stretch.13.breath'));
          final pnf = works.where((p) => p.segmentId == 'pnf-press');
          expect(pnf.length, plan.tier == 3 ? 4 : 0);
          for (final phase in pnf) {
            final cue = cues(phase).single;
            expect(cue.voiceClips, ['supplemental.cooldown.pnf']);
            expect(cue.at, 0);
            expect(cue.subtitle, flareCooldownPnfCue);
            expect(phase.seconds, 5);
          }
        }
      }
    },
  );

  test(
    'supplemental announcements do not replace the English source',
    () async {
      final catalog = await Catalog.load();
      final base = await loadTrainerVoiceSource(
        language: 'en',
        leftFirst: false,
      );
      final source = await withSupplementalTrainerVoice(
        base,
        catalog.flareCooldownPlan,
        language: 'en',
      );
      expect(source, same(base));
      expect(hasFlarePlanAnnouncements(source), isFalse);
    },
  );
}
