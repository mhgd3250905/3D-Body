import 'package:flare/l10n/app_localizations.dart';
import 'package:flare/trainer/trainer_strings.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ugk_trainer_runtime/ugk_trainer.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('SDK player labels resolve for all fourteen host locales', () async {
    expect(AppLocalizations.supportedLocales.length, 14);
    for (final locale in AppLocalizations.supportedLocales) {
      final app = await AppLocalizations.delegate.load(locale);
      final s = trainerStrings(app);
      for (final text in [
        s.prepFirst,
        s.roundOf(2, 3),
        s.setOf(1, 2),
        s.switchTo(Side.left),
        s.sideName(Side.right),
        s.discomfortBody,
        s.discomfortContinue,
        s.discomfortSkip,
        s.closeConfirm,
        s.completeSet,
        s.doneFull,
        s.saveFailed,
        s.mediaUnavailable,
        s.notificationText,
        s.extendRest,
        s.completeTimedPhase,
        s.soundOn,
        s.soundOff,
        ...trainerWristDirections(app),
        trainerTimedWristCue(app),
        s.dose(reps: true, amount: 12, perSide: true),
        trainerLoadFailed(app),
        trainerMoveUnavailable(app),
      ]) {
        expect(text.trim(), isNotEmpty, reason: locale.toString());
      }
      expect(s.notificationText, app.library);
      expect(s.notificationExerciseOf(2, 3), app.plansFinishedCount(2, 3));
      expect(s.notificationSeconds(15), app.secondsLabel(15));
      expect(
        s.notificationRest('Flare'),
        '${app.rest} · ${app.planUpNext} Flare',
      );
      expect(s.extendRest, app.addRest);
      final (_, _, _, comfortable, tight, pain) = trainerRestFeedbackLabels(
        app,
      );
      expect(
        (s.restFeedbackComfortable, s.restFeedbackTight, s.restFeedbackPain),
        (comfortable, tight, pain),
      );
      expect(s.restFeedbackEdit, app.planEdit);
      expect(trainerWristDirections(app), hasLength(4));
      if (app.localeName == 'zh') {
        expect(trainerWristDirections(app), ['手指朝前', '手指朝侧', '手指朝后', '手背撑地']);
        expect(trainerTimedWristCue(app), '每个手位轻摇约 15 秒');
        expect(s.restFeedbackRecorded('舒服'), '已选择 · 舒服');
      }
      if (app.localeName == 'en') {
        expect(trainerWristDirections(app), [
          'Fingers forward',
          'Fingers sideways',
          'Fingers backward',
          'Backs of hands down',
        ]);
      }
      expect(s.sideName(Side.left), app.leftSide);
      expect(s.sideName(Side.right), app.rightSide);
    }
  });
}
