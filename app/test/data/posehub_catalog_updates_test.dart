import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flare/data/catalog.dart';
import 'package:flare/data/flare_public_catalog.dart';
import 'package:flare/data/flare_public_media.dart';
import 'package:flare/data/posehub_catalog_updates.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ugk_coach/ugk_coach.dart' as coach;
import 'package:ugk_trainer_runtime/ugk_trainer_runtime.dart' as sdk;

import '../fixtures/warmup_sections_preview.dart' show warmupSectionsSnapshot;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('dev checks activate new warm-up sections without reinstalling', () async {
    const config = sdk.PoseHubCatalogUpdateConfig(
      channel: sdk.PoseHubCatalogChannel.dev,
    );
    final http = CatalogTestHttp(config.pointerUri);
    final store = sdk.MemoryPoseHubCatalogStore();
    final pack = await loadFlareBundledPublicCatalog();
    final known = flareCoachCatalogFromPublic(pack);
    final updates = (await PoseHubCatalogUpdates.start(
      config: config,
      store: store,
      http: http,
      loadLocal: () async => pack,
    ))!;
    addTearDown(updates.dispose);
    final events = <String>[];
    final subscription = updates.updater.planChanges.listen(
      (plan) => events.add(plan.id),
    );
    addTearDown(subscription.cancel);
    const version = PoseHubCatalogUpdates.bundledPackVersion;
    final contents = await File(flarePublicCatalogAsset).readAsBytes();
    final semantics = await File(flarePublicSemanticsAsset).readAsBytes();
    final voice = await File(
      'assets/data/flare-plan-voice-manifest.json',
    ).readAsBytes();
    final catalog = await Catalog.load();
    Future<Map<FlareWarmupSection, FlarePlan>> activeSections() async {
      final snapshot = await updates.planSnapshotFor(version);
      return catalog
          .withPlanSnapshot(snapshot)
          .flareWarmupPlan!
          .warmupSections(hasDrill: (id) => known[id] != null);
    }

    // The fixture switches from the 21 unsectioned rows in bundled r3 to
    // the split warm-up, including all seven activations in the bundled catalog.
    final initial = (await loadFlareBundledPlanSnapshot(warmupR3: true))!;
    final next = await warmupSectionsSnapshot(
      await File('test/fixtures/warmup_sections.json').readAsString(),
    );
    void publish(sdk.PoseHubPlanSnapshot snapshot) {
      http.files[snapshot.planPack.voiceManifest.uri] = () async => voice;
      http.publish(version, contents, pack, semantics, plans: snapshot);
    }

    publish(initial);
    await updates.updater.maybeCheck();
    final before = await activeSections();
    expect(before.keys, [FlareWarmupSection.stretch]);
    expect(before.values.single.items, hasLength(21));
    publish(next);
    expect(
      await updates.updater.maybeCheck(),
      sdk.PoseHubCatalogUpdateOutcome.throttled,
    );
    // checkNow reads the updated pointer on the same running app, even when
    // the action pack is unchanged. Cold launches use that same SDK check.
    await updates.updater.checkNow();
    final after = await activeSections();
    expect(after[FlareWarmupSection.stretch]!.items, hasLength(18));
    expect(after[FlareWarmupSection.activation]!.items, hasLength(7));
    expect(events, [initial.id, next.id]);
    expect((await updates.restorePlanSnapshot(initial.id))?.id, initial.id);
  });

  test(
    'old pack upgrades atomically with display files only and reopens offline',
    () async {
      final root = await Directory('.dart_tool').createTemp('flare-display-');
      addTearDown(() async {
        sdk.PoseHubActionLibrary.useVerifiedCache(null);
        PoseHubCatalogUpdates.activeStore = null;
        await root.delete(recursive: true);
      });
      sdk.PoseHubCatalogStore openStore() =>
          sdk.createPoseHubCatalogFileStore('${root.path}/catalog');
      final pointer = PoseHubCatalogUpdates.buildConfig.pointerUri;
      final http = CatalogTestHttp(pointer);
      final catalogBytes = await File(flarePublicCatalogAsset).readAsBytes();
      final semanticBytes = await File(flarePublicSemanticsAsset).readAsBytes();
      final published = coach.PoseHubAppTestCatalog.fromBytes(
        catalogBytes,
        semanticCatalogBytes: semanticBytes,
      );
      const nextPack = PoseHubCatalogUpdates.bundledPackVersion;
      final previous = await _oldBaseline(published, semanticBytes);
      expect(sdk.poseHubPackVersionOf(previous), 'r2-v11');
      expect(sdk.poseHubPackVersionOf(published), nextPack);
      expect(
        coach.sha256Hex(catalogBytes),
        PoseHubCatalogUpdates.bundledCatalogSha256,
      );
      final mediaBase = sdk.PoseHubActionLibrary.mediaBaseUriFor(published);
      final artwork = {
        for (final action in published.allActions) ...{
          action.cover.resolve(mediaBase): File(
            '${FlarePublicMedia.coverRoot}${action.id}.webp',
          ),
          action.thumbnail.resolve(mediaBase): File(
            '${FlarePublicMedia.thumbnailRoot}${action.id}.webp',
          ),
        },
      };
      final distinctArtwork = {
        for (final file in published.displayMediaFiles)
          (file.sha256, file.bytes): file.resolve(mediaBase),
      };
      for (final entry in artwork.entries) {
        http.files[entry.key] = entry.value.readAsBytes;
      }
      http.publish(nextPack, catalogBytes, published, semanticBytes);

      Future<PoseHubCatalogUpdates> launch(
        sdk.PoseHubCatalogStore store,
      ) async => (await PoseHubCatalogUpdates.start(
        store: store,
        http: http,
        assetRootDirectory: root.path,
        loadLocal: () async =>
            await sdk.readVerifiedPoseHubCatalog(store) ?? previous,
      ))!;

      final store = openStore();
      final first = await launch(store);
      final progress = <coach.PoseHubDisplayUpdateProgress>[];
      final changes = <coach.PoseHubAppTestCatalog>[];
      final firstController = sdk.PoseHubCatalogUpdateController(
        updater: first.updater,
        activateCatalog: (catalog) async => changes.add(catalog),
      );
      final progressSub = firstController.displayProgress.listen(progress.add);
      try {
        expect(http.requests, isEmpty);
        final firstCompleted = firstController.displayProgress.firstWhere(
          (event) => event.phase == coach.PoseHubDisplayUpdatePhase.completed,
        );
        final verified = first.updater.displayProgress.firstWhere(
          (event) => event.phase == coach.PoseHubDisplayUpdatePhase.completed,
        );
        expect(
          await firstController.maybeCheck(),
          sdk.PoseHubCatalogUpdateOutcome.updated,
        );
        expect((await firstCompleted).version, nextPack);
        final completed = await verified;
        expect(changes.map(sdk.poseHubPackVersionOf), [nextPack]);
        expect(
          progress.first.phase,
          coach.PoseHubDisplayUpdatePhase.downloading,
        );
        expect(completed.completedFiles, distinctArtwork.length + 2);
        expect(completed.receivedBytes, completed.totalBytes);
        expect(http.requests, hasLength(distinctArtwork.length + 3));
        expect(http.requests, containsAll(distinctArtwork.values));
        expect(artwork, hasLength(published.allActions.length * 2));
        expect(
          http.requests.where(
            (uri) => !uri.path.endsWith('.json') && !uri.path.endsWith('.webp'),
          ),
          isEmpty,
        );
        expect(
          sdk.poseHubPackVersionOf(await loadFlarePublicCatalog()),
          nextPack,
        );
      } finally {
        await progressSub.cancel();
        await firstController.dispose();
        first.dispose();
      }

      final reopenedStore = openStore();
      final reopened = (await sdk.readVerifiedPoseHubCatalog(reopenedStore))!;
      expect(sdk.poseHubPackVersionOf(reopened), nextPack);
      final cover = reopened.tryGet('chest-A')!.cover;
      final file = await sdk.PoseHubImageCache(
        rootDirectory: root.path,
      ).findLocal(cover, mediaBaseUri: mediaBase);
      expect(file, isNotNull);
      expect(
        coach.sha256Hex(await File.fromUri(file!).readAsBytes()),
        cover.sha256,
      );

      http.requests.clear();
      progress.clear();
      final second = await launch(reopenedStore);
      final secondController = sdk.PoseHubCatalogUpdateController(
        updater: second.updater,
        activateCatalog: (catalog) async => changes.add(catalog),
      );
      final secondProgress = secondController.displayProgress.listen(
        progress.add,
      );
      try {
        expect(
          await secondController.maybeCheck(),
          sdk.PoseHubCatalogUpdateOutcome.notModified,
        );
        expect(http.requests, [pointer]);
        expect(progress, isEmpty);

        // A later catalogue adds one new display file. Invalid bytes must
        // keep the active pack intact and leave the new transfer retryable.
        final failedPack = CatalogTestHttp.nextPack;
        final newArtwork = await artwork.values.first.readAsBytes();
        final bytes = Uint8List.fromList([...newArtwork, 0]);
        final descriptor = {
          'path': 'media/flare-home/$failedPack/frame.webp',
          'bytes': bytes.length,
          'sha256': coach.sha256Hex(bytes),
        };
        final nextBytes = utf8.encode(
          jsonEncode({
            ...published.raw,
            'pack': failedPack,
            'displayAssets': {'flare-home-frame': descriptor},
          }),
        );
        final next = coach.PoseHubAppTestCatalog.fromBytes(
          nextBytes,
          semanticCatalogBytes: semanticBytes,
        );
        http.publish(failedPack, nextBytes, next, semanticBytes);
        final newFile = next.displayAssets['flare-home-frame']!;
        final newUri = newFile.resolve(mediaBase);
        http.files[newUri] = () async => Uint8List(bytes.length);
        final failed = secondController.displayProgress.firstWhere(
          (event) => event.phase == coach.PoseHubDisplayUpdatePhase.failed,
        );
        expect(
          await secondController.checkNow(),
          sdk.PoseHubCatalogUpdateOutcome.failed,
        );
        await failed;
        expect(changes.map(sdk.poseHubPackVersionOf), [nextPack]);
        expect(
          sdk.poseHubPackVersionOf(
            (await sdk.readVerifiedPoseHubCatalog(reopenedStore))!,
          ),
          nextPack,
        );
        expect(
          await sdk.PoseHubImageCache(
            rootDirectory: root.path,
          ).findLocal(newFile, mediaBaseUri: mediaBase),
          isNull,
        );
        http.files[newUri] = () async => bytes;
        final retried = secondController.displayProgress.firstWhere(
          (event) => event.phase == coach.PoseHubDisplayUpdatePhase.completed,
        );
        expect(
          await secondController.checkNow(),
          sdk.PoseHubCatalogUpdateOutcome.updated,
        );
        await retried;
        expect(changes.map(sdk.poseHubPackVersionOf), [nextPack, failedPack]);
        expect(
          sdk.poseHubPackVersionOf(
            await loadFlarePublicCatalog(verifiedCache: reopenedStore),
          ),
          failedPack,
        );
      } finally {
        await secondProgress.cancel();
        await secondController.dispose();
        second.dispose();
      }
    },
    // r2-v46 verifies 1,176 display files plus both catalogs on disk.
    timeout: const Timeout(Duration(minutes: 2)),
  );
}

// The accepted r2-v11 app checkout can be supplied for a byte-for-byte replay.
// CI uses the same version and schema with the repository's current fixture.
Future<coach.PoseHubAppTestCatalog> _oldBaseline(
  coach.PoseHubAppTestCatalog published,
  List<int> semanticBytes,
) async {
  const oldApp = String.fromEnvironment('FLARE_OLD_PACK_APP');
  if (oldApp.isEmpty) {
    return coach.PoseHubAppTestCatalog.fromBytes(
      utf8.encode(jsonEncode({...published.raw, 'pack': 'r2-v11'})),
      semanticCatalogBytes: semanticBytes,
    );
  }
  final oldBytes = await File('$oldApp/$flarePublicCatalogAsset').readAsBytes();
  expect(
    coach.sha256Hex(oldBytes),
    '6f46c0a3fc0b6546193e2e3d867d90add55ce21bf0b8f3c482edaa507cdcabc0',
  );
  return coach.PoseHubAppTestCatalog.fromBytes(
    oldBytes,
    semanticCatalogBytes: await File(
      '$oldApp/$flarePublicSemanticsAsset',
    ).readAsBytes(),
  );
}

class CatalogTestHttp implements sdk.PoseHubCatalogHttpClient {
  CatalogTestHttp(this.pointer);

  // The updater ignores older versions before checking any files.
  static String get nextPack {
    final parts = PoseHubCatalogUpdates.bundledPackVersion.split('-v');
    return '${parts.first}-v${int.parse(parts.last) + 1}';
  }

  final Uri pointer;
  final files = <Uri, Future<List<int>> Function()>{};
  final requests = <Uri>[];
  late String _etag;

  void publish(
    String pack,
    List<int> bytes,
    coach.PoseHubAppTestCatalog catalog,
    List<int> semanticBytes, {
    sdk.PoseHubPlanSnapshot? plans,
  }) {
    _etag = plans?.id ?? pack;
    final uri = pointer.resolve('../$pack/catalog.json');
    final planUri = pointer.resolve('../plans/${plans?.version}.json');
    if (plans != null) {
      files[planUri] = () async => plans.planPack.jsonBytes;
    }
    files[pointer] = () async => utf8.encode(
      jsonEncode({
        'schema': 1,
        'pack': pack,
        'catalog': uri.toString(),
        'catalog_bytes': bytes.length,
        'catalog_sha256': coach.sha256Hex(bytes),
        'min_sdk': '0.8.0',
        'published_at': '2026-11-18T11:35:15+08:00',
        if (plans != null)
          'plans': {
            'url': planUri.toString(),
            'version': plans.version,
            'min_sdk': plans.minSdk,
            'sha256': plans.id,
            'bytes': plans.planPack.byteLength,
          },
      }),
    );
    files[uri] = () async => bytes;
    files[uri.resolve(catalog.semanticCatalogFile.path)] = () async =>
        semanticBytes;
  }

  @override
  Future<sdk.PoseHubCatalogHttpResponse> get(
    Uri uri, {
    Map<String, String> headers = const {},
    int maxBytes = 64 * 1024 * 1024,
  }) async {
    requests.add(uri);
    if (uri == pointer && headers['If-None-Match'] == _etag) {
      return sdk.PoseHubCatalogHttpResponse(304, Uint8List(0));
    }
    final read = files[uri];
    if (read == null) throw StateError('Unexpected download: $uri');
    final bytes = await read();
    if (bytes.length > maxBytes) throw StateError('Test response exceeds cap');
    return sdk.PoseHubCatalogHttpResponse(
      200,
      Uint8List.fromList(bytes),
      etag: uri == pointer ? _etag : null,
    );
  }
}
