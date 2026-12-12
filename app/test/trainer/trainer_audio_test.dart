import 'dart:async';

import 'package:flare/trainer/trainer_audio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ugk_trainer_runtime/ugk_trainer.dart';

class _DelayedAudio extends MutedVoiceOutput {
  final events = <String>[];
  Completer<void>? ending;
  @override
  Future<void> begin() async => events.add('begin');
  @override
  Future<void> end() async {
    events.add('end-start');
    await ending?.future;
    events.add('end-finish');
  }

  @override
  Future<void> speak(List<String> assets) async => events.add(assets.join(','));
  @override
  Future<void> stopSpeech() async => events.add('stop');
}

class _DeadlineAudio extends _DelayedAudio implements DeadlineVoiceOutput {
  final deadlines = <Duration>[];

  @override
  Future<void> speakBefore(
    List<String> assets,
    Duration latestStartDelay, {
    void Function()? onStarted,
  }) async {
    deadlines.add(latestStartDelay);
    events.add(assets.join(','));
    onStarted?.call();
  }
}

class _NativeOutput extends Fake implements JustAudioVoiceOutput {
  final calls = <String>[];

  @override
  Future<void> begin() async => calls.add('ordinary');

  @override
  Future<void> beginGuidedPlayback() async => calls.add('guided');

  @override
  Future<void> end() async => calls.add('end');
}

void main() {
  test(
    'the training audio lease enters guided playback for iOS controls',
    () async {
      final output = _NativeOutput();
      final pool = TrainerAudioPool(create: () => output);
      final lease = pool.acquire();
      await lease.begin();
      await lease.end();
      expect(output.calls, ['guided', 'end']);
    },
  );

  test('opting out of native controls keeps ordinary audio', () async {
    final output = _NativeOutput();
    final pool = TrainerAudioPool(create: () => output);
    final lease = pool.acquire(guidedPlayback: false);
    await lease.begin();
    await lease.end();
    expect(output.calls, ['ordinary', 'end']);
  });

  test(
    'a new ready page cleans up even when queued old end loses ownership',
    () async {
      final output = _DelayedAudio();
      final pool = TrainerAudioPool(create: () => output);
      final old = pool.acquire();
      await old.begin();
      await old.speak(['old-line']);
      // Do not yield: old end is queued but has not reached the OS yet.
      final queuedEnd = old.end();
      pool.acquire(); // The user remains on ready and never calls begin.
      await queuedEnd;
      await old.end(); // Wait behind the new owner's cleanup barrier.
      await old.stopSpeech();
      expect(output.events, ['begin', 'old-line', 'end-start', 'end-finish']);
    },
  );

  test(
    'new session waits for old OS shutdown and ignores stale owner',
    () async {
      final output = _DelayedAudio();
      var creates = 0;
      final pool = TrainerAudioPool(
        create: () {
          creates++;
          return output;
        },
      );
      final old = pool.acquire();
      await old.begin();
      output.ending = Completer<void>();
      final release = old.end();
      await Future<void>.delayed(Duration.zero);
      final current = pool.acquire();
      final start = current.begin();
      await Future<void>.delayed(Duration.zero);
      expect(output.events, ['begin', 'end-start']);
      output.ending!.complete();
      await release;
      await start;
      expect(output.events, [
        'begin',
        'end-start',
        'end-finish',
        'end-start',
        'end-finish',
        'begin',
      ]);
      await old.end();
      await old.stopSpeech();
      await old.speak(['stale']);
      await current.speak(['current']);
      expect(output.events.last, 'current');
      expect(output.events.where((e) => e == 'end-start'), hasLength(2));
      expect(output.events, isNot(contains('stale')));
      expect(output.events, isNot(contains('stop')));
      expect(creates, 1);
      await current.end();
    },
  );

  test(
    'audio lease drops expired speech while waiting for ownership',
    () async {
      final output = _DeadlineAudio();
      final pool = TrainerAudioPool(create: () => output);
      await pool.acquire().begin();
      output.ending = Completer<void>();
      final current = pool.acquire();
      final started = <String>[];
      final expired = current.speakBefore(
        ['expired'],
        const Duration(milliseconds: 1),
        onStarted: () => started.add('expired'),
      );
      const window = Duration(seconds: 10);
      final fresh = current.speakBefore(
        ['fresh'],
        window,
        onStarted: () => started.add('fresh'),
      );

      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(output.deadlines, isEmpty);
      output.ending!.complete();
      await Future.wait([expired, fresh]);
      expect(output.events, ['begin', 'end-start', 'end-finish', 'fresh']);
      expect(started, ['fresh']);
      expect(output.deadlines.single, greaterThan(Duration.zero));
      expect(output.deadlines.single, lessThan(window));
    },
  );
}
