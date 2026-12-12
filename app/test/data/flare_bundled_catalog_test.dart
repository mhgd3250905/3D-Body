import 'dart:convert';
import 'dart:io';

import 'package:flare/data/flare_public_catalog.dart';
import 'package:flare/data/flare_public_media.dart';
import 'package:flare/data/flare_shared_library.dart';
import 'package:flare/trainer/trainer_voice.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ugk_coach/ugk_coach.dart' as coach;
import 'package:ugk_trainer_runtime/ugk_trainer_runtime.dart' as sdk;

Future<Uint8List> _bytes(String path) async {
  final data = await rootBundle.load(path);
  return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FlareShared shared;
  late sdk.VoiceSource voice;

  setUpAll(() async {
    shared = await FlareShared.load();
    final dir = Directory('.dart_tool').createTempSync('offline-names-');
    addTearDown(() => dir.deleteSync(recursive: true));
    voice = await sdk.withPoseHubCatalogVoice(
      await loadTrainerVoiceSource(leftFirst: false),
      catalog: shared.pack,
      cacheDirectory: dir.path,
    );
  });

  test(
    'all bundled display assets match delivery and frame-zero metadata',
    () async {
      final pack = shared.pack;
      expect(sdk.poseHubPackVersionOf(pack), 'r2-v46');
      expect(
        coach.sha256Hex(await _bytes(flarePublicCatalogAsset)),
        sdk.PoseHubActionLibrary.catalogSha256,
      );
      final semantic = pack.raw['semanticCatalog'] as Map;
      final bytes = await _bytes(flarePublicSemanticsAsset);
      expect(bytes, hasLength(semantic['bytes'] as int));
      expect(coach.sha256Hex(bytes), semantic['sha256']);
      const frames = sdk.PoseHubActionLibrary.standingAssetRoot;
      final index =
          jsonDecode(await rootBundle.loadString('${frames}index.json')) as Map;
      expect(index['pack'], sdk.poseHubPackVersionOf(pack));
      final stills = index['actions'] as Map;
      expect(stills.keys, unorderedEquals(pack.allActions.map((a) => a.id)));
      for (final action in pack.allActions) {
        final id = action.id;
        final still = stills[id] as Map;
        expect(still['videoPath'], action.video.path, reason: id);
        expect(still['videoSha256'], action.video.sha256, reason: id);
        for (final (path, size, hash) in [
          (
            FlarePublicMedia.coverAssetFor(id),
            action.cover.bytes,
            action.cover.sha256,
          ),
          (
            FlarePublicMedia.thumbnailAssetFor(id),
            action.thumbnail.bytes,
            action.thumbnail.sha256,
          ),
          (
            '$frames$id.webp',
            still['imageBytes'] as int,
            still['imageSha256'] as String,
          ),
        ]) {
          final data = await _bytes(path);
          expect(data, hasLength(size), reason: path);
          expect(coach.sha256Hex(data), hash, reason: path);
        }
      }
    },
    timeout: const Timeout(Duration(minutes: 2)),
  );

  test(
    'offline action names use the runtime recordings with a cold cache',
    () async {
      const root =
          '${sdk.TrainerRuntimeAssets.runtimePrefix}assets/catalog_voice_names';
      final manifest =
          jsonDecode(await rootBundle.loadString('$root/manifest.json')) as Map;
      expect(manifest['pack'], sdk.PoseHubActionLibrary.packVersion);
      expect(manifest['catalogSha256'], sdk.PoseHubActionLibrary.catalogSha256);
      final index = sdk.CatalogVoiceIndex.fromCatalogJson(
        shared.pack.raw,
        requireValidFiles: true,
      );
      final checked = <String>{};
      final bilingual = <String>{};
      for (final action in shared.pack.semanticCompleteActions) {
        final id = action.id;
        var hits = 0;
        for (final language in ['zh', 'en']) {
          expect(shared.nameOf(id, language)?.trim(), isNotEmpty, reason: id);
          final clip = index.clip(id, 'name', language);
          if (clip == null) continue;
          final key = voice.drill(id, sdk.DrillLine.name);
          if (key == null || !voice.has(key, lang: language)) continue;
          final path = voice.asset(key, lang: language);
          expect(path, '$root/$language/name.${clip.sha256}.m4a', reason: id);
          expect(voice.seconds(key, lang: language), greaterThan(0));
          if (checked.add(path)) {
            final data = await _bytes(path);
            expect(data, hasLength(clip.bytes), reason: path);
            expect(coach.sha256Hex(data), clip.sha256, reason: path);
          }
          hits++;
        }
        if (hits == 2) bilingual.add(id);
      }
      expect(checked, hasLength(981));
      expect(bilingual, hasLength(491));
      expect(bilingual.intersection(shared.allowedActionIds), hasLength(203));
    },
    timeout: const Timeout(Duration(minutes: 2)),
  );

  testWidgets(
    'single practice keeps the execution dose and timing of all trainable actions',
    (tester) async {
      await tester.pumpWidget(const MaterialApp(home: SizedBox()));
      final context = tester.element(find.byType(SizedBox).last);
      final script = sdk.SessionScript(source: voice, lang: 'zh');
      final session = sdk.SessionBuilder(
        rhythms: shared.rhythms,
        prepSeconds: 0,
        switchSecondsFor: (item, rhythm, side) =>
            script.switchSecondsFor(item, rhythm, side),
        voiceGuideFor: voice.voiceGuide,
        guideSideSwitchSecondsFor: voice.sideSwitchSecondsFor,
      );
      var count = 0;
      for (final action in shared.pack.semanticCompleteActions) {
        final id = action.id;
        final page = sdk.PoseHubSinglePracticePage(
          action: action,
          mediaBaseUri: sdk.PoseHubActionLibrary.mediaBaseUriFor(shared.pack),
          voice: sdk.TrainerVoice(
            source: voice,
            output: sdk.MutedVoiceOutput(),
          ),
        );
        final player = page.build(context) as sdk.TrainerPlayer;
        expect(
          player.drillOf(id)?.thumbnailAsset,
          '${sdk.PoseHubActionLibrary.standingAssetRoot}$id.webp',
          reason: id,
        );
        final item = player.plan.items.single;
        final dose = action.raw['defaultDose'] as Map;
        expect(
          (
            item.exerciseId,
            item.mode.name,
            item.sets,
            item.reps,
            item.workSeconds,
            item.restSeconds,
            item.perSide,
          ),
          (
            id,
            dose['mode'],
            dose['sets'],
            dose['reps'],
            dose['seconds'],
            dose['restSeconds'],
            action.raw['unilateral'],
          ),
          reason: id,
        );
        // Timed holds ignore the optional lead-in of the catalog video.
        // Compare the rhythms actually used to generate work phases.
        final practice = sdk.SessionBuilder(rhythms: player.rhythms);
        expect(
          practice.rhythmOf(item).toJson(),
          session.rhythmOf(item).toJson(),
          reason: id,
        );
        expect(player.prepSeconds, 0);
        final elapsed = session
            .phases(player.plan)
            .fold(0.0, (total, p) => total + p.seconds);
        expect(player.plan.targetMinutes, (elapsed / 60).ceil(), reason: id);
        count++;
      }
      expect(count, 587);
    },
  );
}
