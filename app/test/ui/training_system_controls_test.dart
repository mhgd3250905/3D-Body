import 'dart:io';

import 'package:flare/control/learning_store.dart';
import 'package:flare/data/flare_public_media.dart';
import 'package:flare/l10n/app_localizations.dart';
import 'package:flare/ui/theme.dart';
import 'package:flare/ui/trainer_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ugk_coach/ugk_coach.dart' as coach;
import 'package:ugk_trainer_runtime/ugk_trainer_runtime.dart' as sdk;

import '../domain/fixtures.dart';
import '../domain/learning_store_test.dart' show MemoryStorage;

class _Voice extends sdk.MutedVoiceOutput {
  int ended = 0;

  @override
  Future<void> end() async {
    ended++;
  }
}

final _plan = coach.TrainingPlan(
  id: 'system-controls',
  source: 'template',
  title: 'Flare',
  goal: 'flare',
  scene: 'home',
  level: 1,
  targetMinutes: 1,
  blocks: [
    coach.PlanBlock(
      id: 'main',
      name: 'Main',
      type: coach.BlockType.main,
      items: [
        for (final id in ['abs-A', 'abs-B'])
          coach.PlanItem(
            exerciseId: id,
            mode: coach.DoseMode.time,
            sets: 1,
            workSeconds: 15,
            perSide: false,
            restSeconds: 0,
          ),
      ],
    ),
  ],
);

void main() {
  testWidgets(
    'Flare publishes native training controls and follows system media keys',
    (tester) async {
      rootBundle.clear();
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      const channel = sdk.TrainingKeepAlive.channel;
      final messenger = tester.binding.defaultBinaryMessenger;
      final calls = <MethodCall>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call);
        return true;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

      final store = LearningStore(
        catalog: loadCatalogFixture(),
        storage: MemoryStorage(),
      );
      await store.initialize();
      addTearDown(store.dispose);
      final voice = _Voice();
      final directory = Directory.systemTemp.createTempSync('flare-controls-');
      addTearDown(() => directory.deleteSync(recursive: true));
      final policy = (await tester.runAsync(
        () => FlarePublicMedia.load(rootDirectory: directory.path),
      ))!;
      final previous = FlarePublicMedia.current;
      FlarePublicMedia.current = policy;
      addTearDown(() {
        FlarePublicMedia.current = previous;
        policy.repository.dispose();
      });

      await tester.pumpWidget(
        MaterialApp(
          theme: flareTheme(Brightness.light),
          locale: const Locale('zh'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: FlareTrainingPage(
            plan: _plan,
            catalog: store.catalog,
            store: store,
            voiceOutput: voice,
          ),
        ),
      );

      // Let real asset decoding complete without advancing the session clock.
      Future<void> waitFor(bool Function() ready) async {
        for (var i = 0; i < 200 && !ready(); i++) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 10)),
          );
          await tester.pump();
        }
        expect(ready(), isTrue);
      }

      Iterable<Map<Object?, Object?>> events(String method) => calls
          .where((call) => call.method == method)
          .map((call) => call.arguments as Map<Object?, Object?>);
      Map<Object?, Object?> state() =>
          events('setPlaybackState').last['playback'] as Map<Object?, Object?>;
      await waitFor(() => events('start').isNotEmpty);
      final start = events('start').first;
      final session = start['session']! as int;
      expect(start['mediaPlayback'], isTrue);
      final prep = start['playback'] as Map<Object?, Object?>;
      final first = store.catalog.drillById('abs-A')!.name;
      final second = store.catalog.drillById('abs-B')!.name;
      expect(prep['title'], first);
      // The SDK may extend the nominal ten seconds to finish the spoken intro.
      final prepMs = prep['durationMs']! as int;
      expect(prepMs, greaterThanOrEqualTo(10000));
      expect(prep['positionMs'], 0);

      Future<void> checkCover(String id) async {
        await waitFor(
          () => events('setArtwork').any((e) => e['artworkKey'] == id),
        );
        final art = events('setArtwork').last;
        expect(art['session'], session);
        expect(art['artworkKey'], id);
        expect((art['artwork'] as Uint8List).take(4), [137, 80, 78, 71]);
      }

      Future<void> command(String name, {int? owner}) async {
        await messenger.handlePlatformMessage(
          channel.name,
          channel.codec.encodeMethodCall(
            MethodCall('mediaControl', {
              'session': owner ?? session,
              'command': name,
            }),
          ),
          (_) {},
        );
        await tester.pump();
      }

      await checkCover('abs-A');
      await tester.pump(Duration(milliseconds: prepMs));
      await tester.pump(const Duration(seconds: 2));
      expect(state()['title'], first);
      expect(state()['durationMs'], greaterThanOrEqualTo(15000));
      await command('pause', owner: session - 1);
      expect(state()['paused'], isFalse);
      await command('pause');
      expect(state()['paused'], isTrue);
      expect(state()['positionMs'], 2000);
      await tester.pump(const Duration(seconds: 2));
      await command('resume');
      expect(state()['paused'], isFalse);
      expect(state()['positionMs'], 2000);
      // Muting this workout must not break headset play/pause.
      await tester.tap(find.byKey(const ValueKey('sound-toggle')));
      await tester.pump();
      final player = tester.widget<sdk.TrainerPlayer>(
        find.byType(sdk.TrainerPlayer),
      );
      expect(find.byTooltip(player.strings.soundOn), findsOneWidget);
      await command('toggle');
      expect(state()['paused'], isTrue);
      await command('toggle');
      expect(state()['paused'], isFalse);

      await command('next');
      expect(state()['title'], first);
      expect(state()['text'], contains(second));
      await command('next');
      expect(state()['title'], second);
      await checkCover('abs-B');
      await command('previous');
      expect(state()['title'], first);
      expect(state()['positionMs'], 0);

      await tester.pumpWidget(const SizedBox());
      expect(events('stop').single['session'], session);
      expect(sdk.TrainingKeepAlive.currentSession, isNull);
      expect(voice.ended, 1);
    },
    variant: TargetPlatformVariant({
      TargetPlatform.android,
      TargetPlatform.iOS,
    }),
  );
}
