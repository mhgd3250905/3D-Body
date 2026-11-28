import 'dart:convert';

import 'package:flare/data/posehub_catalog_updates.dart';
import 'package:flare/main.dart' show runFlareApp;
import 'package:flutter/services.dart';
import 'package:ugk_trainer_runtime/ugk_trainer_runtime.dart' as sdk;

// Local device entry point. The regular App never imports this fixture.
Future<void> main() => runFlareApp(() async {
  const encoded = String.fromEnvironment('FLARE_TEST_WARMUP_ITEMS');
  if (encoded.isEmpty) {
    throw StateError(
      'Pass the warmup_sections.json fixture as FLARE_TEST_WARMUP_ITEMS (base64)',
    );
  }
  final store = sdk.MemoryPoseHubCatalogStore();
  final config = sdk.PoseHubCatalogUpdateConfig(
    channel: sdk.PoseHubCatalogChannel.dev,
  );
  await sdk.PoseHubChannelPlanStore(
    store: store,
    channelUri: config.pointerUri,
  ).install(await warmupSectionsSnapshot(utf8.decode(base64Decode(encoded))));
  return PoseHubCatalogUpdates.start(
    store: store,
    config: config,
    http: _FixtureCatalogHttp(),
  );
});

// The 21 warmup items in the bundled r3 snapshot match r4. The JSON fixture
// overlays rows by drill ID, retaining order and authored doses. Its four
// appended rows have parsing-only test doses and no demonstration in r2-v29.
Future<sdk.PoseHubPlanSnapshot> warmupSectionsSnapshot(
  String fixtureJson,
) async {
  final patch = jsonDecode(fixtureJson) as Map<String, dynamic>;
  final source =
      jsonDecode(await rootBundle.loadString('assets/data/flare-plans-r3.json'))
          as Map<String, dynamic>;
  source['version'] = 'flare-warmup-sections-fixture';
  final plans = (source['plans'] as List).cast<Map<String, dynamic>>();
  final warmup = plans.singleWhere((plan) => plan['id'] == patch['id']);
  final items = (warmup['items'] as List).cast<Map<String, dynamic>>();
  for (final update in (patch['items'] as List).cast<Map<String, dynamic>>()) {
    final existing = items
        .where((item) => item['drill'] == update['drill'])
        .firstOrNull;
    if (existing == null) {
      items.add(update);
    } else {
      existing.addAll(update);
    }
  }
  final voice = await rootBundle.load(
    'assets/data/flare-plan-voice-manifest.json',
  );
  return sdk.PoseHubPlanSnapshot.fromBytes(
    utf8.encode(jsonEncode(source)),
    voice.buffer.asUint8List(voice.offsetInBytes, voice.lengthInBytes),
    minSdk: '1.0.2',
  );
}

// Keep startup catalog checks from replacing the in-memory fixture with the
// live channel selection. The media/player networking path is independent.
class _FixtureCatalogHttp implements sdk.PoseHubCatalogHttpClient {
  @override
  Future<sdk.PoseHubCatalogHttpResponse> get(
    Uri uri, {
    Map<String, String> headers = const {},
    int maxBytes = 64 * 1024 * 1024,
  }) async => sdk.PoseHubCatalogHttpResponse(404, Uint8List(0));
}
