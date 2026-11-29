// Bundle verified catalogue artwork and fetch training media on demand.
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:ugk_coach/ugk_coach.dart' as coach;
import 'package:ugk_trainer_runtime/ugk_trainer_runtime.dart' as trainer;

import 'flare_public_catalog.dart';
import 'flare_retained_posters.dart';
import 'flare_v5_drill.dart';
import 'posehub_catalog_updates.dart';

abstract final class FlarePublicMedia {
  static const posterRoot = 'assets/public_posters/';
  static const coverRoot =
      '$posterRoot${PoseHubCatalogUpdates.bundledPackVersion}/cover/';
  static const thumbnailRoot =
      '$posterRoot${PoseHubCatalogUpdates.bundledPackVersion}/thumbnail/';

  /// The active verified snapshot; bare widget tests may omit the policy.
  static trainer.TrainingMediaPolicy? current;

  static trainer.TrainingMediaPolicy? of(BuildContext context) =>
      trainer.TrainingMediaPolicyScope.maybeOf(context) ?? current;

  static String coverAssetFor(String id) =>
      id == flareV5DrillId ? flareV5PosterAsset : '$coverRoot$id.webp';

  static String thumbnailAssetFor(String id) =>
      id == flareV5DrillId ? flareV5PosterAsset : '$thumbnailRoot$id.webp';

  /// Preserve the original first frame when the catalog offers a different
  /// pose or omits a local drill. The SDK's verified catalog files always use
  /// [coverAssetFor] and [thumbnailAssetFor] to match their published hashes.
  static String fallbackCoverAssetFor(String id) =>
      flareRetainedPosterIds.contains(id)
      ? '$posterRoot$id.webp'
      : coverAssetFor(id);

  static String fallbackThumbnailAssetFor(String id) =>
      flareRetainedPosterIds.contains(id)
      ? '$posterRoot$id.webp'
      : thumbnailAssetFor(id);

  static Future<trainer.TrainingMediaPolicy> load({
    coach.PoseHubAppTestCatalog? activeCatalog,
    AssetBundle? bundle,
    String? rootDirectory,
    bool prefetchBeforeTraining = false,
  }) async {
    final assets = bundle ?? rootBundle;
    final catalog =
        activeCatalog ?? await loadFlarePublicCatalog(bundle: assets);
    final bundled =
        trainer.poseHubPackVersionOf(catalog) ==
            PoseHubCatalogUpdates.bundledPackVersion
        ? catalog
        : await loadFlareBundledPublicCatalog(bundle: assets);
    final assetsBySha = {
      for (final action in bundled.allActions)
        action.cover.sha256: coverAssetFor(action.id),
      for (final action in bundled.allActions)
        action.thumbnail.sha256: thumbnailAssetFor(action.id),
    };
    final repository = await trainer.TrainingMediaRepository.fromCatalog(
      catalog: catalog,
      catalogRevision: poseHubCatalogRevisionOf(catalog),
      mediaBaseUrls: [trainer.PoseHubActionLibrary.mediaBaseUriFor(catalog)],
      rootDirectory: rootDirectory,
      bundledFileLoader: (file) async {
        final asset = assetsBySha[file.sha256];
        if (asset == null) return null;
        final bytes = await assets.load(asset);
        return bytes.buffer.asUint8List(
          bytes.offsetInBytes,
          bytes.lengthInBytes,
        );
      },
    );
    return _FlareTrainingMediaPolicy(
      repository: repository,
      bundled: bundled,
      prefetchBeforeTraining: prefetchBeforeTraining,
    );
  }
}

class _FlareTrainingMediaPolicy extends trainer.TrainingMediaPolicy {
  const _FlareTrainingMediaPolicy({
    required super.repository,
    required this.bundled,
    required super.prefetchBeforeTraining,
  }) : super(posterAssetRoot: FlarePublicMedia.coverRoot);

  final coach.PoseHubAppTestCatalog bundled;

  @override
  String? posterAssetFor(String id) {
    if (id == flareV5DrillId) return flareV5PosterAsset;
    if (bundled.tryGet(id) == null) return null;
    return super.posterAssetFor(id);
  }
}
