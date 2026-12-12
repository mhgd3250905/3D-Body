import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:ugk_trainer_runtime/ugk_trainer.dart';

import 'plan_voice_trace_stub.dart'
    if (dart.library.io) 'plan_voice_trace_io.dart';
import 'trainer_voice.dart' show flarePlanVoiceAssetRoot;

const _traceVoice = bool.fromEnvironment('FLARE_PLAN_VOICE_TRACE');
const traceTrainerTimingEnabled = bool.fromEnvironment(
  'FLARE_REP_TIMING_TRACE',
);

final _timingClock = Stopwatch()..start();

void traceTrainerTiming(String message) {
  if (traceTrainerTimingEnabled) {
    debugPrintSynchronously(
      'FlareRepTiming us=${_timingClock.elapsedMicroseconds} $message',
    );
  }
}

bool _isPlanClip(String asset) =>
    asset.startsWith('$flarePlanVoiceAssetRoot/') ||
    (asset.startsWith('file:') && asset.contains('/channel-plan-voice/'));

/// One app-scoped audio output, as required by the SDK. Old training routes
/// cannot deactivate the audio session owned by a newer route. Lifecycle
/// operations are serialized, including a slow OS audio-session shutdown.
final trainerAudio = TrainerAudioPool();

class TrainerAudioPool {
  TrainerAudioPool({VoiceOutput Function()? create})
    : _create = create ?? JustAudioVoiceOutput.new;

  final VoiceOutput Function() _create;
  VoiceOutput? _output;
  int _owner = 0;
  Future<void> _lifecycle = Future<void>.value();

  VoiceOutput _getOutput() => _output ??= _create();

  /// Training with guidance owns the iOS Now Playing session. Silent and
  /// non-keep-alive players must opt out of exclusive playback.
  TrainerAudioLease acquire({bool guidedPlayback = true}) {
    _getOutput();
    final hadOwner = _owner > 0;
    final lease = TrainerAudioLease._(this, ++_owner, guidedPlayback);
    if (hadOwner) {
      // Claiming a ready screen also silences its predecessor, even if the
      // old route's deferred dispose has not run yet. Begin joins this queue.
      unawaited(_run(_owner, (out) => out.end()).catchError((Object _) {}));
    }
    return lease;
  }

  Future<void> _run(int owner, Future<void> Function(VoiceOutput) action) {
    final next = _lifecycle.then((_) async {
      if (owner == _owner) await action(_getOutput());
    });
    // A platform failure must not poison later sessions' lifecycle queue.
    _lifecycle = next.catchError((Object _) {});
    return next;
  }
}

class TrainerAudioLease
    implements VoiceOutput, InterruptibleVoiceOutput, DeadlineVoiceOutput {
  TrainerAudioLease._(this._pool, this._owner, this._guidedPlayback);
  final bool _guidedPlayback;
  final TrainerAudioPool _pool;
  final int _owner;
  bool get _current => _owner == _pool._owner;

  @override
  Future<void> begin() => _pool._run(_owner, (out) {
    // The SDK sees the lease, so it cannot identify its native audio output.
    // Select the same session mode inside the existing ownership barrier.
    if (_guidedPlayback && out is JustAudioVoiceOutput) {
      return out.beginGuidedPlayback();
    }
    return out.begin();
  });

  @override
  Future<void> end() => _pool._run(_owner, (out) => out.end());
  @override
  Future<void> reactivate() => _pool._run(_owner, (out) async {
    if (out is InterruptibleVoiceOutput) {
      await (out as InterruptibleVoiceOutput).reactivate();
    } else {
      await out.begin();
    }
  });

  Future<void> _play(Future<void> Function(VoiceOutput) action) async {
    await _pool._lifecycle;
    if (_current) await action(_pool._getOutput());
  }

  @override
  Future<void> speak(List<String> assets) => _play((out) {
    if (traceTrainerTimingEnabled && out is StartReportingVoiceOutput) {
      final names = assets.map((asset) => asset.split('/').last).join(',');
      traceTrainerTiming('voice_requested=$names');
      return (out as StartReportingVoiceOutput).speakReportingStart(
        assets,
        () => traceTrainerTiming('voice_started=$names'),
      );
    }
    if (_traceVoice &&
        assets.length == 1 &&
        _isPlanClip(assets.single) &&
        out is StartReportingVoiceOutput) {
      return (out as StartReportingVoiceOutput).speakReportingStart(assets, () {
        unawaited(tracePlanVoice('started', assets.single));
      });
    }
    return out.speak(assets);
  });

  @override
  Future<void> speakBefore(
    List<String> assets,
    Duration latestStartDelay, {
    void Function()? onStarted,
  }) {
    final waiting = Stopwatch()..start();
    return _play((out) async {
      if (out is! DeadlineVoiceOutput) return;
      final names = traceTrainerTimingEnabled
          ? assets.map((asset) => asset.split('/').last).join(',')
          : null;
      final planClip =
          _traceVoice && assets.length == 1 && _isPlanClip(assets.single)
          ? assets.single
          : null;
      if (names != null) traceTrainerTiming('voice_requested=$names');
      final remaining = latestStartDelay - waiting.elapsed;
      if (remaining <= Duration.zero) return;
      await (out as DeadlineVoiceOutput).speakBefore(
        assets,
        remaining,
        onStarted: () {
          if (!_current) return;
          if (names != null) traceTrainerTiming('voice_started=$names');
          if (planClip != null) unawaited(tracePlanVoice('started', planClip));
          onStarted?.call();
        },
      );
    });
  }

  @override
  Future<void> chime(String asset) => _play((out) async {
    await out.chime(asset);
    if (_traceVoice && _isPlanClip(asset)) {
      unawaited(tracePlanVoice('effect', asset));
    }
  });
  @override
  Future<void> stopSpeech() => _play((out) {
    traceTrainerTiming('voice_stop');
    return out.stopSpeech();
  });
  @override
  set volume(double value) {
    if (_current) _pool._getOutput().volume = value;
  }

  @override
  Stream<AudioInterruption> get interruptions {
    final output = _pool._getOutput();
    return output is InterruptibleVoiceOutput
        ? (output as InterruptibleVoiceOutput).interruptions.where(
            (_) => _current,
          )
        : const Stream<AudioInterruption>.empty();
  }
}
