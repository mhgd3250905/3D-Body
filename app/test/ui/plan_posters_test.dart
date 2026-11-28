// Plan cards and plan rows must show the real drill poster, never the
// placeholder icon. Regression: master eb3b6e8 removed
// assets/drill_media/<id>.jpg but DrillPoster still pointed there.
import 'dart:io';
import 'package:flare/control/learning_store.dart';
import 'package:flare/data/flare_public_media.dart';
import 'package:flare/data/flare_retained_posters.dart';
import 'package:flare/data/flare_v5_drill.dart';
import 'package:flare/l10n/app_localizations.dart';
import 'package:flare/ui/plans_page.dart';
import 'package:flare/ui/drill_media.dart';
import 'package:flare/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import '../domain/fixtures.dart';

class _Memory implements LocalStateStorage {
  String? value;
  @override
  Future<String?> read(String key) async => value;
  @override
  Future<void> write(String key, String value) async => this.value = value;
}

Widget _app(Widget home) => MaterialApp(
  theme: flareTheme(Brightness.light),
  locale: const Locale('zh'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: SafeArea(child: home)),
);

/// Asset names of every Image under a DrillPoster.
List<String> _posterAssets(WidgetTester tester) => [
  for (final image in tester.widgetList<Image>(
    find.descendant(of: find.byType(DrillPoster), matching: find.byType(Image)),
  ))
    (image.image as AssetImage).assetName,
];

Future<void> _expectBundled(WidgetTester tester, List<String> assets) async {
  expect(assets, isNotEmpty);
  for (final a in assets) {
    expect(a, startsWith('assets/public_posters/'));
    final data = await tester.runAsync(() => rootBundle.load(a));
    expect(data!.lengthInBytes, greaterThan(0), reason: a);
  }
}

void main() {
  final catalog = loadCatalogFixture(includeFlarePlans: true);

  test(
    'offline fallbacks for every original poster are present in the asset manifest',
    () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
      final bundled = manifest.listAssets().toSet();
      final flat = bundled.where(
        (path) =>
            path.startsWith(FlarePublicMedia.posterRoot) &&
            !path.substring(FlarePublicMedia.posterRoot.length).contains('/'),
      );
      expect(
        flat,
        unorderedEquals(
          flareRetainedPosterIds.map(
            (id) => '${FlarePublicMedia.posterRoot}$id.webp',
          ),
        ),
      );
      for (final file in Directory(
        FlarePublicMedia.posterRoot,
      ).listSync().whereType<File>()) {
        final name = file.uri.pathSegments.last;
        if (!name.endsWith('.webp')) continue;
        final id = name.substring(0, name.length - '.webp'.length);
        if (id.startsWith('flare-v5-')) {
          expect(bundled, contains('${FlarePublicMedia.posterRoot}$name'));
          continue;
        }
        for (final path in [
          FlarePublicMedia.fallbackCoverAssetFor(id),
          FlarePublicMedia.fallbackThumbnailAssetFor(id),
        ]) {
          expect(bundled, contains(path), reason: id);
        }
      }
    },
  );

  test('every catalog drill resolves to a bundled poster', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    for (final d in catalog.drills) {
      final a = drillPosterAsset(d);
      expect(a, FlarePublicMedia.fallbackThumbnailAssetFor(d.id));
      expect((await rootBundle.load(a)).lengthInBytes, greaterThan(0));
    }
  });

  testWidgets(
    'offline plan rows and drill cards decode their bundled first frames',
    (tester) async {
      for (final id in ['abs-B', 'abs-A', 'scapular-C']) {
        final drill = catalog.drillById(id)!;
        final row = ValueKey('row-${drill.id}');
        final firstFrame = ValueKey('frame-${drill.id}');
        await tester.pumpWidget(
          _app(
            Column(
              children: [
                SizedBox(
                  key: row,
                  width: 48,
                  height: 48,
                  child: DrillPoster(drill),
                ),
                SizedBox(
                  key: firstFrame,
                  width: 220,
                  height: 220,
                  child: DrillMediaCard(drillId: drill.id),
                ),
              ],
            ),
          ),
        );
        final thumb = id == 'abs-B'
            ? '${FlarePublicMedia.thumbnailRoot}$id.webp'
            : 'assets/public_posters/$id.webp';
        final cover = id == 'abs-B'
            ? '${FlarePublicMedia.coverRoot}$id.webp'
            : thumb;
        for (final (key, asset) in [(row, thumb), (firstFrame, cover)]) {
          final image = find.descendant(
            of: find.byKey(key),
            matching: find.byType(Image),
          );
          expect(
            (tester.widget<Image>(image).image as AssetImage).assetName,
            asset,
          );
          final pixels = find.descendant(
            of: image,
            matching: find.byWidgetPredicate(
              (w) => w is RawImage && w.image != null,
            ),
          );
          for (var i = 0; i < 100 && pixels.evaluate().isEmpty; i++) {
            await tester.runAsync(
              () => Future<void>.delayed(const Duration(milliseconds: 10)),
            );
            await tester.pump();
          }
          expect(pixels, findsOneWidget, reason: asset);
        }
      }
    },
  );

  testWidgets('plans show bundled angle art and custom drill posters', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final s = LearningStore(catalog: catalog, storage: _Memory());
    await s.initialize();
    await s.acknowledgeSafety();
    await s.createRoutine('我的训练', const ['abs-A']);
    addTearDown(s.dispose);
    await tester.pumpWidget(
      _app(
        PlansPage(
          catalog: catalog,
          store: s,
          onOpenAngle: (_) {},
          onOpenMuscle: (_) {},
          onAllAngles: () {},
          onAllMuscles: () {},
          onContinue: () {},
          onRoutine: (_) {},
          onNewRoutine: () {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    await _expectBundled(tester, _posterAssets(tester));
    final angle = find.byKey(const ValueKey('plan-angle-11'));
    final image = tester.widget<Image>(
      find.descendant(of: angle, matching: find.byType(Image)).first,
    );
    final provider = image.image;
    final asset =
        (provider is ResizeImage ? provider.imageProvider : provider)
            as AssetImage;
    expect(asset.assetName, 'assets/angles/v5-phase-11.webp');
    final data = await tester.runAsync(() => rootBundle.load(asset.assetName));
    expect(data!.lengthInBytes, greaterThan(0));
  });

  testWidgets('plan detail rows show drill posters', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final drills = [
      catalog.drillById('forearms-A')!,
      catalog.drillById('abs-A')!,
      catalog.drillById(flareV5DrillId)!,
    ];
    await tester.pumpWidget(
      _app(
        PlanDetailPage(
          title: '托马斯练前热身',
          drills: drills,
          onBack: () {},
          onStart: () {},
          onDrill: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    final assets = _posterAssets(tester);
    expect(assets.length, drills.length);
    expect(assets, contains(flareV5PosterAsset));
    await _expectBundled(tester, assets);
  });
}
