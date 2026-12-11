import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('pt'),
    Locale('ru'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @premiumPreviewBadge.
  ///
  /// In zh, this message translates to:
  /// **'FLARE PRO'**
  String get premiumPreviewBadge;

  /// No description provided for @premiumPreviewSubscribe.
  ///
  /// In zh, this message translates to:
  /// **'解锁 Flare 会员'**
  String get premiumPreviewSubscribe;

  /// No description provided for @premiumPreviewFooter.
  ///
  /// In zh, this message translates to:
  /// **'开通后 · 训练、记录、自定义计划全部可用'**
  String get premiumPreviewFooter;

  /// No description provided for @premiumPreviewBenefitStreak.
  ///
  /// In zh, this message translates to:
  /// **'连续天数'**
  String get premiumPreviewBenefitStreak;

  /// No description provided for @premiumPreviewBenefitMilestones.
  ///
  /// In zh, this message translates to:
  /// **'里程碑'**
  String get premiumPreviewBenefitMilestones;

  /// No description provided for @premiumPreviewBenefitDuration.
  ///
  /// In zh, this message translates to:
  /// **'训练时长'**
  String get premiumPreviewBenefitDuration;

  /// No description provided for @premiumPreviewBenefitActions.
  ///
  /// In zh, this message translates to:
  /// **'自选动作'**
  String get premiumPreviewBenefitActions;

  /// No description provided for @premiumPreviewBenefitSets.
  ///
  /// In zh, this message translates to:
  /// **'自由组数'**
  String get premiumPreviewBenefitSets;

  /// No description provided for @premiumPreviewBenefitSaves.
  ///
  /// In zh, this message translates to:
  /// **'无限保存'**
  String get premiumPreviewBenefitSaves;

  /// No description provided for @premiumPreviewBenefitVoice.
  ///
  /// In zh, this message translates to:
  /// **'语音计时'**
  String get premiumPreviewBenefitVoice;

  /// No description provided for @premiumPreviewBenefitDemos.
  ///
  /// In zh, this message translates to:
  /// **'动作示范'**
  String get premiumPreviewBenefitDemos;

  /// No description provided for @premiumPreviewBenefitLogging.
  ///
  /// In zh, this message translates to:
  /// **'自动记录'**
  String get premiumPreviewBenefitLogging;

  /// No description provided for @premiumPreviewRecordsTitle.
  ///
  /// In zh, this message translates to:
  /// **'记录每一次训练'**
  String get premiumPreviewRecordsTitle;

  /// No description provided for @premiumPreviewRecordsHighlight.
  ///
  /// In zh, this message translates to:
  /// **'每一次'**
  String get premiumPreviewRecordsHighlight;

  /// No description provided for @premiumPreviewRecordsDescription.
  ///
  /// In zh, this message translates to:
  /// **'自动保存时长、连续天数和里程碑，进步一眼看清。'**
  String get premiumPreviewRecordsDescription;

  /// No description provided for @premiumPreviewPlanEditorTitle.
  ///
  /// In zh, this message translates to:
  /// **'组合你自己的计划'**
  String get premiumPreviewPlanEditorTitle;

  /// No description provided for @premiumPreviewPlanEditorHighlight.
  ///
  /// In zh, this message translates to:
  /// **'自己'**
  String get premiumPreviewPlanEditorHighlight;

  /// No description provided for @premiumPreviewPlanEditorDescription.
  ///
  /// In zh, this message translates to:
  /// **'自由挑选动作、调整组数，保存成你的专属计划。'**
  String get premiumPreviewPlanEditorDescription;

  /// No description provided for @premiumPreviewTrainingTitle.
  ///
  /// In zh, this message translates to:
  /// **'跟着练，每组都算数'**
  String get premiumPreviewTrainingTitle;

  /// No description provided for @premiumPreviewTrainingHighlight.
  ///
  /// In zh, this message translates to:
  /// **'每组'**
  String get premiumPreviewTrainingHighlight;

  /// No description provided for @premiumPreviewTrainingDescription.
  ///
  /// In zh, this message translates to:
  /// **'全程语音计时与动作示范，练完自动记录。'**
  String get premiumPreviewTrainingDescription;

  /// No description provided for @premiumConditionalTrial.
  ///
  /// In zh, this message translates to:
  /// **'符合资格可免费试用 {days} 天'**
  String premiumConditionalTrial(int days);

  /// No description provided for @premiumSubscribeAt.
  ///
  /// In zh, this message translates to:
  /// **'订阅 {price}'**
  String premiumSubscribeAt(String price);

  /// No description provided for @premiumTrialOffer.
  ///
  /// In zh, this message translates to:
  /// **'{days} 天免费试用'**
  String premiumTrialOffer(int days);

  /// No description provided for @premiumPlanSummary.
  ///
  /// In zh, this message translates to:
  /// **'{count} 套计划，托马斯每个难点都有专项练法'**
  String premiumPlanSummary(int count);

  /// No description provided for @premiumAngleCount.
  ///
  /// In zh, this message translates to:
  /// **'难点角度'**
  String get premiumAngleCount;

  /// No description provided for @premiumMuscleCount.
  ///
  /// In zh, this message translates to:
  /// **'肌群专项'**
  String get premiumMuscleCount;

  /// No description provided for @premiumLevelCount.
  ///
  /// In zh, this message translates to:
  /// **'难度档位'**
  String get premiumLevelCount;

  /// No description provided for @premiumVoiceTitle.
  ///
  /// In zh, this message translates to:
  /// **'跟练语音与 3D 示范'**
  String get premiumVoiceTitle;

  /// No description provided for @premiumVoiceDescription.
  ///
  /// In zh, this message translates to:
  /// **'计数、换边、休息全程提示'**
  String get premiumVoiceDescription;

  /// No description provided for @premiumCustomDescription.
  ///
  /// In zh, this message translates to:
  /// **'把常练动作组合成自己的计划'**
  String get premiumCustomDescription;

  /// No description provided for @premiumPerYear.
  ///
  /// In zh, this message translates to:
  /// **'/年'**
  String get premiumPerYear;

  /// No description provided for @premiumPerMonth.
  ///
  /// In zh, this message translates to:
  /// **'/月'**
  String get premiumPerMonth;

  /// No description provided for @premiumStoreOffline.
  ///
  /// In zh, this message translates to:
  /// **'暂未连上 {store}，价格以商店显示为准'**
  String premiumStoreOffline(String store);

  /// No description provided for @premiumStoreRetryFailed.
  ///
  /// In zh, this message translates to:
  /// **'仍未连上 {store}，请稍后重试'**
  String premiumStoreRetryFailed(String store);

  /// No description provided for @premiumTrialRenewal.
  ///
  /// In zh, this message translates to:
  /// **'试用结束后 {price} 自动续订，可随时在 {store} 取消'**
  String premiumTrialRenewal(String price, String store);

  /// No description provided for @premiumPaidRenewal.
  ///
  /// In zh, this message translates to:
  /// **'{price} 自动续订，可随时在 {store} 取消'**
  String premiumPaidRenewal(String price, String store);

  /// No description provided for @premiumStoreRenewal.
  ///
  /// In zh, this message translates to:
  /// **'订阅将自动续订，可在 {store} 取消'**
  String premiumStoreRenewal(String store);

  /// No description provided for @premiumTitle.
  ///
  /// In zh, this message translates to:
  /// **'解锁 Flare 会员'**
  String get premiumTitle;

  /// No description provided for @premiumSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'打造属于你的训练'**
  String get premiumSubtitle;

  /// No description provided for @premiumAiCoach.
  ///
  /// In zh, this message translates to:
  /// **'全部训练计划随时开练'**
  String get premiumAiCoach;

  /// No description provided for @premiumAiPlans.
  ///
  /// In zh, this message translates to:
  /// **'角度计划与肌群计划，初中高三档'**
  String get premiumAiPlans;

  /// No description provided for @premiumCustomWorkouts.
  ///
  /// In zh, this message translates to:
  /// **'无限自定义训练组'**
  String get premiumCustomWorkouts;

  /// No description provided for @premiumMonthly.
  ///
  /// In zh, this message translates to:
  /// **'月付'**
  String get premiumMonthly;

  /// No description provided for @premiumYearly.
  ///
  /// In zh, this message translates to:
  /// **'年付'**
  String get premiumYearly;

  /// No description provided for @premiumMonthlyEstimate.
  ///
  /// In zh, this message translates to:
  /// **'约 {price}/月'**
  String premiumMonthlyEstimate(String price);

  /// No description provided for @premiumSavings.
  ///
  /// In zh, this message translates to:
  /// **'省 {percent}%'**
  String premiumSavings(int percent);

  /// No description provided for @premiumTrial.
  ///
  /// In zh, this message translates to:
  /// **'免费试用 {days} 天'**
  String premiumTrial(int days);

  /// No description provided for @premiumSubscribe.
  ///
  /// In zh, this message translates to:
  /// **'订阅'**
  String get premiumSubscribe;

  /// No description provided for @premiumDisclosure.
  ///
  /// In zh, this message translates to:
  /// **'订阅将自动续订，可随时在 Google Play 取消。在试用结束前取消则不会扣费。'**
  String get premiumDisclosure;

  /// No description provided for @premiumRestore.
  ///
  /// In zh, this message translates to:
  /// **'恢复购买'**
  String get premiumRestore;

  /// No description provided for @premiumTerms.
  ///
  /// In zh, this message translates to:
  /// **'服务条款'**
  String get premiumTerms;

  /// No description provided for @premiumPrivacy.
  ///
  /// In zh, this message translates to:
  /// **'隐私政策'**
  String get premiumPrivacy;

  /// No description provided for @premiumStatus.
  ///
  /// In zh, this message translates to:
  /// **'Flare 会员'**
  String get premiumStatus;

  /// No description provided for @premiumActive.
  ///
  /// In zh, this message translates to:
  /// **'会员有效'**
  String get premiumActive;

  /// No description provided for @premiumInactive.
  ///
  /// In zh, this message translates to:
  /// **'未开通会员'**
  String get premiumInactive;

  /// No description provided for @premiumManage.
  ///
  /// In zh, this message translates to:
  /// **'管理订阅'**
  String get premiumManage;

  /// No description provided for @premiumUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'暂时无法连接商店，请重试。'**
  String get premiumUnavailable;

  /// No description provided for @premiumInviteEntry.
  ///
  /// In zh, this message translates to:
  /// **'输入邀请码'**
  String get premiumInviteEntry;

  /// No description provided for @premiumInviteRedeem.
  ///
  /// In zh, this message translates to:
  /// **'兑换'**
  String get premiumInviteRedeem;

  /// No description provided for @premiumInviteActive.
  ///
  /// In zh, this message translates to:
  /// **'邀请试用 · {date} 到期'**
  String premiumInviteActive(String date);

  /// No description provided for @premiumInviteFree.
  ///
  /// In zh, this message translates to:
  /// **'免费试用，不会自动续订。'**
  String get premiumInviteFree;

  /// No description provided for @premiumInviteInvalid.
  ///
  /// In zh, this message translates to:
  /// **'此邀请码无法使用。'**
  String get premiumInviteInvalid;

  /// No description provided for @premiumInviteAlreadyUsed.
  ///
  /// In zh, this message translates to:
  /// **'你已兑换过此邀请码。'**
  String get premiumInviteAlreadyUsed;

  /// No description provided for @premiumInvitePending.
  ///
  /// In zh, this message translates to:
  /// **'正在处理你的邀请，请稍后用同一个邀请码重试。'**
  String get premiumInvitePending;

  /// No description provided for @premiumInviteRateLimited.
  ///
  /// In zh, this message translates to:
  /// **'尝试次数过多，请稍后再试。'**
  String get premiumInviteRateLimited;

  /// No description provided for @premiumInviteUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'暂时无法兑换邀请码，请稍后再试。'**
  String get premiumInviteUnavailable;

  /// No description provided for @premiumRestoreEmpty.
  ///
  /// In zh, this message translates to:
  /// **'未找到有效订阅。'**
  String get premiumRestoreEmpty;

  /// No description provided for @premiumQuota.
  ///
  /// In zh, this message translates to:
  /// **'今日 AI 次数已用完（{limit} 次），明天再来。'**
  String premiumQuota(int limit);

  /// No description provided for @premiumRateLimit.
  ///
  /// In zh, this message translates to:
  /// **'请求过于频繁，请稍后再试。'**
  String get premiumRateLimit;

  /// No description provided for @premiumAiDisclaimer.
  ///
  /// In zh, this message translates to:
  /// **'AI 建议仅供参考，非医疗建议。'**
  String get premiumAiDisclaimer;

  /// No description provided for @actorBodyLabel.
  ///
  /// In zh, this message translates to:
  /// **'托马斯形象'**
  String get actorBodyLabel;

  /// No description provided for @actorBodyOriginal.
  ///
  /// In zh, this message translates to:
  /// **'卡通教练'**
  String get actorBodyOriginal;

  /// No description provided for @actorBodyTraining.
  ///
  /// In zh, this message translates to:
  /// **'训练人台'**
  String get actorBodyTraining;

  /// No description provided for @actorBodyShadow.
  ///
  /// In zh, this message translates to:
  /// **'夜影'**
  String get actorBodyShadow;

  /// No description provided for @actorBodyChrome.
  ///
  /// In zh, this message translates to:
  /// **'银翼'**
  String get actorBodyChrome;

  /// No description provided for @actorBodyStreet.
  ///
  /// In zh, this message translates to:
  /// **'街头'**
  String get actorBodyStreet;

  /// No description provided for @actorBodyRobot.
  ///
  /// In zh, this message translates to:
  /// **'机甲'**
  String get actorBodyRobot;

  /// No description provided for @actorBodyCyber.
  ///
  /// In zh, this message translates to:
  /// **'赛博银'**
  String get actorBodyCyber;

  /// No description provided for @appName.
  ///
  /// In zh, this message translates to:
  /// **'Flare 托马斯'**
  String get appName;

  /// Title of the Flare variant performed with both legs straight.
  ///
  /// In zh, this message translates to:
  /// **'托马斯（双腿伸直）'**
  String get flareStraightLegs;

  /// No description provided for @tagline.
  ///
  /// In zh, this message translates to:
  /// **'看懂动作，练好每一步'**
  String get tagline;

  /// No description provided for @watch.
  ///
  /// In zh, this message translates to:
  /// **'动作'**
  String get watch;

  /// No description provided for @library.
  ///
  /// In zh, this message translates to:
  /// **'训练'**
  String get library;

  /// No description provided for @path.
  ///
  /// In zh, this message translates to:
  /// **'路径'**
  String get path;

  /// No description provided for @progress.
  ///
  /// In zh, this message translates to:
  /// **'记录'**
  String get progress;

  /// No description provided for @settings.
  ///
  /// In zh, this message translates to:
  /// **'设置'**
  String get settings;

  /// No description provided for @motionBrand.
  ///
  /// In zh, this message translates to:
  /// **'Flare · 托马斯助手'**
  String get motionBrand;

  /// No description provided for @more.
  ///
  /// In zh, this message translates to:
  /// **'更多'**
  String get more;

  /// No description provided for @timeline.
  ///
  /// In zh, this message translates to:
  /// **'动作时间轴'**
  String get timeline;

  /// No description provided for @phaseLabel.
  ///
  /// In zh, this message translates to:
  /// **'动作阶段'**
  String get phaseLabel;

  /// No description provided for @viewLabel.
  ///
  /// In zh, this message translates to:
  /// **'镜头'**
  String get viewLabel;

  /// No description provided for @switchToMuscles.
  ///
  /// In zh, this message translates to:
  /// **'切换到直立肌群人体'**
  String get switchToMuscles;

  /// No description provided for @switchToMotion.
  ///
  /// In zh, this message translates to:
  /// **'切换到托马斯动作'**
  String get switchToMotion;

  /// No description provided for @fullLoop.
  ///
  /// In zh, this message translates to:
  /// **'完整循环 · 8 个阶段'**
  String get fullLoop;

  /// No description provided for @practiceLoop.
  ///
  /// In zh, this message translates to:
  /// **'循环当前阶段'**
  String get practiceLoop;

  /// No description provided for @restoreLoop.
  ///
  /// In zh, this message translates to:
  /// **'恢复整圈'**
  String get restoreLoop;

  /// No description provided for @play.
  ///
  /// In zh, this message translates to:
  /// **'播放'**
  String get play;

  /// No description provided for @pause.
  ///
  /// In zh, this message translates to:
  /// **'暂停'**
  String get pause;

  /// No description provided for @resume.
  ///
  /// In zh, this message translates to:
  /// **'继续'**
  String get resume;

  /// No description provided for @resetView.
  ///
  /// In zh, this message translates to:
  /// **'复位镜头'**
  String get resetView;

  /// No description provided for @front.
  ///
  /// In zh, this message translates to:
  /// **'正面'**
  String get front;

  /// No description provided for @back.
  ///
  /// In zh, this message translates to:
  /// **'背面'**
  String get back;

  /// No description provided for @goBack.
  ///
  /// In zh, this message translates to:
  /// **'返回'**
  String get goBack;

  /// No description provided for @side.
  ///
  /// In zh, this message translates to:
  /// **'侧面'**
  String get side;

  /// No description provided for @homeGoToTraining.
  ///
  /// In zh, this message translates to:
  /// **'前往训练'**
  String get homeGoToTraining;

  /// No description provided for @loadingScene.
  ///
  /// In zh, this message translates to:
  /// **'正在准备 3D 动作…'**
  String get loadingScene;

  /// No description provided for @sceneFailed.
  ///
  /// In zh, this message translates to:
  /// **'3D 暂时无法显示，请重新打开动作页'**
  String get sceneFailed;

  /// No description provided for @retry.
  ///
  /// In zh, this message translates to:
  /// **'重试'**
  String get retry;

  /// No description provided for @muscles.
  ///
  /// In zh, this message translates to:
  /// **'本阶段肌群'**
  String get muscles;

  /// No description provided for @primary.
  ///
  /// In zh, this message translates to:
  /// **'主要作用'**
  String get primary;

  /// No description provided for @secondary.
  ///
  /// In zh, this message translates to:
  /// **'协同作用'**
  String get secondary;

  /// No description provided for @teachingNote.
  ///
  /// In zh, this message translates to:
  /// **'色区是教学位置示意，不代表肌电、肌力或真实肌肉边界。'**
  String get teachingNote;

  /// No description provided for @deepNote.
  ///
  /// In zh, this message translates to:
  /// **'深层肌群用斜线表示所在部位。'**
  String get deepNote;

  /// No description provided for @deepMotionNote.
  ///
  /// In zh, this message translates to:
  /// **'深层肌群高亮表示所在部位。'**
  String get deepMotionNote;

  /// No description provided for @bothSides.
  ///
  /// In zh, this message translates to:
  /// **'双侧'**
  String get bothSides;

  /// No description provided for @leftSide.
  ///
  /// In zh, this message translates to:
  /// **'左侧'**
  String get leftSide;

  /// No description provided for @rightSide.
  ///
  /// In zh, this message translates to:
  /// **'右侧'**
  String get rightSide;

  /// No description provided for @whyHere.
  ///
  /// In zh, this message translates to:
  /// **'在这一阶段做什么'**
  String get whyHere;

  /// No description provided for @relatedDrills.
  ///
  /// In zh, this message translates to:
  /// **'针对性训练'**
  String get relatedDrills;

  /// No description provided for @sourceNote.
  ///
  /// In zh, this message translates to:
  /// **'模型与教学位置说明'**
  String get sourceNote;

  /// No description provided for @returnToMotion.
  ///
  /// In zh, this message translates to:
  /// **'返回同一帧'**
  String get returnToMotion;

  /// No description provided for @addToday.
  ///
  /// In zh, this message translates to:
  /// **'加入今日训练'**
  String get addToday;

  /// No description provided for @addedToday.
  ///
  /// In zh, this message translates to:
  /// **'已加入今日训练'**
  String get addedToday;

  /// No description provided for @tierA.
  ///
  /// In zh, this message translates to:
  /// **'A 徒手'**
  String get tierA;

  /// No description provided for @tierB.
  ///
  /// In zh, this message translates to:
  /// **'B 家用器械'**
  String get tierB;

  /// No description provided for @tierC.
  ///
  /// In zh, this message translates to:
  /// **'C 健身房'**
  String get tierC;

  /// No description provided for @all.
  ///
  /// In zh, this message translates to:
  /// **'全部'**
  String get all;

  /// No description provided for @supportSection.
  ///
  /// In zh, this message translates to:
  /// **'肩臂支撑'**
  String get supportSection;

  /// No description provided for @coreSection.
  ///
  /// In zh, this message translates to:
  /// **'核心协调'**
  String get coreSection;

  /// No description provided for @legsSection.
  ///
  /// In zh, this message translates to:
  /// **'髋腿摆动'**
  String get legsSection;

  /// No description provided for @searchDrills.
  ///
  /// In zh, this message translates to:
  /// **'搜索训练或肌群'**
  String get searchDrills;

  /// No description provided for @libraryCount.
  ///
  /// In zh, this message translates to:
  /// **'51 个训练 · 17 个肌群'**
  String get libraryCount;

  /// No description provided for @noResults.
  ///
  /// In zh, this message translates to:
  /// **'没有匹配的训练，试试其他关键词'**
  String get noResults;

  /// No description provided for @illustration.
  ///
  /// In zh, this message translates to:
  /// **'动作示意图'**
  String get illustration;

  /// No description provided for @dose.
  ///
  /// In zh, this message translates to:
  /// **'组次与时间'**
  String get dose;

  /// No description provided for @equipment.
  ///
  /// In zh, this message translates to:
  /// **'器械'**
  String get equipment;

  /// No description provided for @cues.
  ///
  /// In zh, this message translates to:
  /// **'动作要点'**
  String get cues;

  /// No description provided for @mistake.
  ///
  /// In zh, this message translates to:
  /// **'常见错误'**
  String get mistake;

  /// No description provided for @drillWhy.
  ///
  /// In zh, this message translates to:
  /// **'为什么练它'**
  String get drillWhy;

  /// No description provided for @safety.
  ///
  /// In zh, this message translates to:
  /// **'安全提示'**
  String get safety;

  /// No description provided for @startTimer.
  ///
  /// In zh, this message translates to:
  /// **'开始训练'**
  String get startTimer;

  /// No description provided for @today.
  ///
  /// In zh, this message translates to:
  /// **'今日训练'**
  String get today;

  /// No description provided for @todayEmpty.
  ///
  /// In zh, this message translates to:
  /// **'从肌群详解或训练库加入，组成今天的练习'**
  String get todayEmpty;

  /// No description provided for @remove.
  ///
  /// In zh, this message translates to:
  /// **'移出今日训练'**
  String get remove;

  /// No description provided for @clearMuscleFilter.
  ///
  /// In zh, this message translates to:
  /// **'清除肌群筛选'**
  String get clearMuscleFilter;

  /// No description provided for @countdown.
  ///
  /// In zh, this message translates to:
  /// **'准备'**
  String get countdown;

  /// No description provided for @work.
  ///
  /// In zh, this message translates to:
  /// **'练习中'**
  String get work;

  /// No description provided for @rest.
  ///
  /// In zh, this message translates to:
  /// **'组间休息'**
  String get rest;

  /// No description provided for @switchSide.
  ///
  /// In zh, this message translates to:
  /// **'换另一侧'**
  String get switchSide;

  /// No description provided for @finished.
  ///
  /// In zh, this message translates to:
  /// **'本次训练完成'**
  String get finished;

  /// No description provided for @abandoned.
  ///
  /// In zh, this message translates to:
  /// **'本次已结束'**
  String get abandoned;

  /// No description provided for @paused.
  ///
  /// In zh, this message translates to:
  /// **'已暂停'**
  String get paused;

  /// No description provided for @start.
  ///
  /// In zh, this message translates to:
  /// **'开始'**
  String get start;

  /// No description provided for @completeSet.
  ///
  /// In zh, this message translates to:
  /// **'本组完成'**
  String get completeSet;

  /// No description provided for @skipRest.
  ///
  /// In zh, this message translates to:
  /// **'结束休息'**
  String get skipRest;

  /// No description provided for @addRest.
  ///
  /// In zh, this message translates to:
  /// **'+15 秒休息'**
  String get addRest;

  /// No description provided for @saved.
  ///
  /// In zh, this message translates to:
  /// **'已保存在本机'**
  String get saved;

  /// No description provided for @saving.
  ///
  /// In zh, this message translates to:
  /// **'正在保存…'**
  String get saving;

  /// No description provided for @saveFailed.
  ///
  /// In zh, this message translates to:
  /// **'保存未完成，记录仍在本次会话中，请重试'**
  String get saveFailed;

  /// No description provided for @storageReadFailed.
  ///
  /// In zh, this message translates to:
  /// **'本地记录暂时无法读取，原数据已保留'**
  String get storageReadFailed;

  /// No description provided for @done.
  ///
  /// In zh, this message translates to:
  /// **'完成'**
  String get done;

  /// No description provided for @manualMode.
  ///
  /// In zh, this message translates to:
  /// **'按原训练说明完成，再手动确认本组'**
  String get manualMode;

  /// No description provided for @backgroundPause.
  ///
  /// In zh, this message translates to:
  /// **'切到后台时练习会暂停；回来后点继续'**
  String get backgroundPause;

  /// No description provided for @setsLabel.
  ///
  /// In zh, this message translates to:
  /// **'第 {current} / {total} 组'**
  String setsLabel(int current, int total);

  /// No description provided for @countLabel.
  ///
  /// In zh, this message translates to:
  /// **'{count} 次'**
  String countLabel(int count);

  /// No description provided for @secondsLabel.
  ///
  /// In zh, this message translates to:
  /// **'{seconds} 秒'**
  String secondsLabel(int seconds);

  /// No description provided for @stageLabel.
  ///
  /// In zh, this message translates to:
  /// **'阶段 {stage}'**
  String stageLabel(int stage);

  /// No description provided for @courseDraft.
  ///
  /// In zh, this message translates to:
  /// **'学习路径草案 · 18 课。课程与自评门槛尚待教练审核，不自动判断你已掌握动作。'**
  String get courseDraft;

  /// No description provided for @locked.
  ///
  /// In zh, this message translates to:
  /// **'完成前一阶段课程与自评后开启'**
  String get locked;

  /// No description provided for @current.
  ///
  /// In zh, this message translates to:
  /// **'当前阶段'**
  String get current;

  /// No description provided for @passed.
  ///
  /// In zh, this message translates to:
  /// **'已完成'**
  String get passed;

  /// No description provided for @lessons.
  ///
  /// In zh, this message translates to:
  /// **'课程'**
  String get lessons;

  /// No description provided for @gate.
  ///
  /// In zh, this message translates to:
  /// **'阶段自评'**
  String get gate;

  /// No description provided for @selfReport.
  ///
  /// In zh, this message translates to:
  /// **'自行确认，不是 AI 测评'**
  String get selfReport;

  /// No description provided for @confirmGate.
  ///
  /// In zh, this message translates to:
  /// **'我已在无痛情况下完成'**
  String get confirmGate;

  /// No description provided for @markLesson.
  ///
  /// In zh, this message translates to:
  /// **'标记本课已练习'**
  String get markLesson;

  /// No description provided for @lessonCompleted.
  ///
  /// In zh, this message translates to:
  /// **'本课已记录'**
  String get lessonCompleted;

  /// No description provided for @watchPhases.
  ///
  /// In zh, this message translates to:
  /// **'观看相关动作'**
  String get watchPhases;

  /// No description provided for @suggestedDrills.
  ///
  /// In zh, this message translates to:
  /// **'本课练习'**
  String get suggestedDrills;

  /// No description provided for @assessment.
  ///
  /// In zh, this message translates to:
  /// **'入门自评'**
  String get assessment;

  /// No description provided for @assessmentNote.
  ///
  /// In zh, this message translates to:
  /// **'按最近一次实际表现选择，只用于安排起点。手腕不适从阶段 1 开始；结果不是能力或医疗评估。'**
  String get assessmentNote;

  /// No description provided for @wristTest.
  ///
  /// In zh, this message translates to:
  /// **'手腕伸展'**
  String get wristTest;

  /// No description provided for @compressionTest.
  ///
  /// In zh, this message translates to:
  /// **'直腿抬腿'**
  String get compressionTest;

  /// No description provided for @supportTest.
  ///
  /// In zh, this message translates to:
  /// **'L-sit'**
  String get supportTest;

  /// No description provided for @dipsTest.
  ///
  /// In zh, this message translates to:
  /// **'受控臂屈伸次数'**
  String get dipsTest;

  /// No description provided for @hipTest.
  ///
  /// In zh, this message translates to:
  /// **'跨坐开胯'**
  String get hipTest;

  /// No description provided for @dipsGrade1.
  ///
  /// In zh, this message translates to:
  /// **'0–3 次 · 入门'**
  String get dipsGrade1;

  /// No description provided for @dipsGrade2.
  ///
  /// In zh, this message translates to:
  /// **'4–7 次 · 基础'**
  String get dipsGrade2;

  /// No description provided for @dipsGrade3.
  ///
  /// In zh, this message translates to:
  /// **'8–12 次 · 良好'**
  String get dipsGrade3;

  /// No description provided for @dipsGrade4.
  ///
  /// In zh, this message translates to:
  /// **'13 次以上 · 优秀'**
  String get dipsGrade4;

  /// No description provided for @grade1.
  ///
  /// In zh, this message translates to:
  /// **'尚未完成 / 有不适'**
  String get grade1;

  /// No description provided for @grade2.
  ///
  /// In zh, this message translates to:
  /// **'可以完成基础练习'**
  String get grade2;

  /// No description provided for @grade3.
  ///
  /// In zh, this message translates to:
  /// **'稳定完成，仍需巩固'**
  String get grade3;

  /// No description provided for @grade4.
  ///
  /// In zh, this message translates to:
  /// **'轻松完成，准备进阶'**
  String get grade4;

  /// No description provided for @gradeShort1.
  ///
  /// In zh, this message translates to:
  /// **'未完成'**
  String get gradeShort1;

  /// No description provided for @gradeShort2.
  ///
  /// In zh, this message translates to:
  /// **'能完成'**
  String get gradeShort2;

  /// No description provided for @gradeShort3.
  ///
  /// In zh, this message translates to:
  /// **'较稳定'**
  String get gradeShort3;

  /// No description provided for @gradeShort4.
  ///
  /// In zh, this message translates to:
  /// **'很轻松'**
  String get gradeShort4;

  /// No description provided for @dipsShort1.
  ///
  /// In zh, this message translates to:
  /// **'0–3'**
  String get dipsShort1;

  /// No description provided for @dipsShort2.
  ///
  /// In zh, this message translates to:
  /// **'4–7'**
  String get dipsShort2;

  /// No description provided for @dipsShort3.
  ///
  /// In zh, this message translates to:
  /// **'8–12'**
  String get dipsShort3;

  /// No description provided for @dipsShort4.
  ///
  /// In zh, this message translates to:
  /// **'13+'**
  String get dipsShort4;

  /// No description provided for @saveAssessment.
  ///
  /// In zh, this message translates to:
  /// **'保存自评起点'**
  String get saveAssessment;

  /// No description provided for @skipAssessment.
  ///
  /// In zh, this message translates to:
  /// **'从基础开始'**
  String get skipAssessment;

  /// No description provided for @assessmentSaved.
  ///
  /// In zh, this message translates to:
  /// **'自评已保存在本机'**
  String get assessmentSaved;

  /// No description provided for @welcomeTitle.
  ///
  /// In zh, this message translates to:
  /// **'把一整圈，拆成看得懂的每一步'**
  String get welcomeTitle;

  /// No description provided for @welcomeBody.
  ///
  /// In zh, this message translates to:
  /// **'旋转真实 3D，暂停选肌群，再进入对应练习。所有动作、图示与记录都在本机，离线也能使用。'**
  String get welcomeBody;

  /// No description provided for @welcomeStep1.
  ///
  /// In zh, this message translates to:
  /// **'看 · 慢放与八阶段'**
  String get welcomeStep1;

  /// No description provided for @welcomeStep2.
  ///
  /// In zh, this message translates to:
  /// **'懂 · 同一姿态的肌群作用'**
  String get welcomeStep2;

  /// No description provided for @welcomeStep3.
  ///
  /// In zh, this message translates to:
  /// **'练 · 组次计时与本地记录'**
  String get welcomeStep3;

  /// No description provided for @safetyBody.
  ///
  /// In zh, this message translates to:
  /// **'先热身手腕和肩部。按自己的能力练习，出现疼痛或头晕时停止。初次尝试全旋时，请在适合的场地由有经验的人陪同。内容用于动作学习，不作诊断。'**
  String get safetyBody;

  /// No description provided for @ackSafety.
  ///
  /// In zh, this message translates to:
  /// **'我已了解安全提示'**
  String get ackSafety;

  /// No description provided for @enterApp.
  ///
  /// In zh, this message translates to:
  /// **'进入 3D 动作'**
  String get enterApp;

  /// No description provided for @history.
  ///
  /// In zh, this message translates to:
  /// **'记录'**
  String get history;

  /// No description provided for @historyEmpty.
  ///
  /// In zh, this message translates to:
  /// **'完成一次计时训练，记录会留在这里'**
  String get historyEmpty;

  /// No description provided for @sessionCount.
  ///
  /// In zh, this message translates to:
  /// **'训练次数'**
  String get sessionCount;

  /// No description provided for @activeMinutes.
  ///
  /// In zh, this message translates to:
  /// **'练习分钟'**
  String get activeMinutes;

  /// No description provided for @lessonCount.
  ///
  /// In zh, this message translates to:
  /// **'已练课程'**
  String get lessonCount;

  /// No description provided for @incomplete.
  ///
  /// In zh, this message translates to:
  /// **'未完成'**
  String get incomplete;

  /// No description provided for @painFlag.
  ///
  /// In zh, this message translates to:
  /// **'记录了不适'**
  String get painFlag;

  /// No description provided for @aboutTitle.
  ///
  /// In zh, this message translates to:
  /// **'关于 Flare'**
  String get aboutTitle;

  /// No description provided for @aboutBody.
  ///
  /// In zh, this message translates to:
  /// **'观看托马斯全旋，了解各阶段的肌群作用，选择适合自己的训练并记录练习。动作、素材和训练记录都可离线使用。'**
  String get aboutBody;

  /// No description provided for @privacyTitle.
  ///
  /// In zh, this message translates to:
  /// **'本地数据与隐私'**
  String get privacyTitle;

  /// No description provided for @privacyBody.
  ///
  /// In zh, this message translates to:
  /// **'设置、我的计划、自评与训练记录只保存在当前设备。模型与素材来自 App 安装包；不向服务器上传。浏览器预览的数据属于当前浏览器，迁移或重装前请导出备份。'**
  String get privacyBody;

  /// No description provided for @creditsTitle.
  ///
  /// In zh, this message translates to:
  /// **'模型与素材来源'**
  String get creditsTitle;

  /// No description provided for @creditsBody.
  ///
  /// In zh, this message translates to:
  /// **'Snow Rig © Blender Foundation · CC BY 4.0，服饰、材质与动画已修改。Human Base Meshes · Blender Studio 与社区贡献者 · CC0。Three.js · MIT。人台色区是教学面板，不能冒充缺失的 BodyParts3D 解剖网格。训练图与品牌图由应用发行者提供。'**
  String get creditsBody;

  /// No description provided for @speedLabel.
  ///
  /// In zh, this message translates to:
  /// **'默认速度'**
  String get speedLabel;

  /// No description provided for @qualityLabel.
  ///
  /// In zh, this message translates to:
  /// **'画面质量'**
  String get qualityLabel;

  /// No description provided for @balanced.
  ///
  /// In zh, this message translates to:
  /// **'均衡'**
  String get balanced;

  /// No description provided for @battery.
  ///
  /// In zh, this message translates to:
  /// **'省电'**
  String get battery;

  /// No description provided for @high.
  ///
  /// In zh, this message translates to:
  /// **'高清'**
  String get high;

  /// No description provided for @exportBackup.
  ///
  /// In zh, this message translates to:
  /// **'复制本地备份'**
  String get exportBackup;

  /// No description provided for @backupCopied.
  ///
  /// In zh, this message translates to:
  /// **'备份已复制，请保存到自己的文件'**
  String get backupCopied;

  /// No description provided for @contentDraftNote.
  ///
  /// In zh, this message translates to:
  /// **'训练为教学建议，图示不替代逐条动作说明。'**
  String get contentDraftNote;

  /// No description provided for @close.
  ///
  /// In zh, this message translates to:
  /// **'关闭'**
  String get close;

  /// No description provided for @pausedAt.
  ///
  /// In zh, this message translates to:
  /// **'暂停于 {time} 秒'**
  String pausedAt(String time);

  /// No description provided for @phaseHeading.
  ///
  /// In zh, this message translates to:
  /// **'{source} · {name}'**
  String phaseHeading(String source, String name);

  /// No description provided for @primaryShort.
  ///
  /// In zh, this message translates to:
  /// **'主力'**
  String get primaryShort;

  /// No description provided for @secondaryShort.
  ///
  /// In zh, this message translates to:
  /// **'协同'**
  String get secondaryShort;

  /// No description provided for @together.
  ///
  /// In zh, this message translates to:
  /// **'一起发力'**
  String get together;

  /// No description provided for @assistMuscles.
  ///
  /// In zh, this message translates to:
  /// **'协助发力'**
  String get assistMuscles;

  /// No description provided for @sceneNone.
  ///
  /// In zh, this message translates to:
  /// **'徒手'**
  String get sceneNone;

  /// No description provided for @sceneHome.
  ///
  /// In zh, this message translates to:
  /// **'居家'**
  String get sceneHome;

  /// No description provided for @sceneGym.
  ///
  /// In zh, this message translates to:
  /// **'健身房'**
  String get sceneGym;

  /// No description provided for @sceneNoneHint.
  ///
  /// In zh, this message translates to:
  /// **'徒手，随时随地'**
  String get sceneNoneHint;

  /// No description provided for @sceneHomeHint.
  ///
  /// In zh, this message translates to:
  /// **'弹力带、哑铃等家用器械'**
  String get sceneHomeHint;

  /// No description provided for @sceneGymHint.
  ///
  /// In zh, this message translates to:
  /// **'器械和自由重量'**
  String get sceneGymHint;

  /// No description provided for @chooseScene.
  ///
  /// In zh, this message translates to:
  /// **'选一个训练场景'**
  String get chooseScene;

  /// No description provided for @trainGroup.
  ///
  /// In zh, this message translates to:
  /// **'练{name}'**
  String trainGroup(String name);

  /// No description provided for @moreCount.
  ///
  /// In zh, this message translates to:
  /// **'+{count}'**
  String moreCount(int count);

  /// No description provided for @deepMotionHint.
  ///
  /// In zh, this message translates to:
  /// **'深层肌群 · 颜色示意所在部位'**
  String get deepMotionHint;

  /// No description provided for @deepMusclesHint.
  ///
  /// In zh, this message translates to:
  /// **'深层肌群 · 斜线示意所在部位'**
  String get deepMusclesHint;

  /// No description provided for @noDrillForTier.
  ///
  /// In zh, this message translates to:
  /// **'这个肌群暂无该器械档的训练'**
  String get noDrillForTier;

  /// No description provided for @brandEyebrow.
  ///
  /// In zh, this message translates to:
  /// **'FLARE'**
  String get brandEyebrow;

  /// No description provided for @welcomeHeadline.
  ///
  /// In zh, this message translates to:
  /// **'托马斯全旋'**
  String get welcomeHeadline;

  /// No description provided for @welcomeLine.
  ///
  /// In zh, this message translates to:
  /// **'跟着动作，看懂每一刻哪里在发力。'**
  String get welcomeLine;

  /// No description provided for @startApp.
  ///
  /// In zh, this message translates to:
  /// **'开始'**
  String get startApp;

  /// No description provided for @welcomeFootPrefix.
  ///
  /// In zh, this message translates to:
  /// **'继续即表示已阅读'**
  String get welcomeFootPrefix;

  /// No description provided for @safetySheetEyebrow.
  ///
  /// In zh, this message translates to:
  /// **'练之前'**
  String get safetySheetEyebrow;

  /// No description provided for @safetySheetTitle.
  ///
  /// In zh, this message translates to:
  /// **'三件事'**
  String get safetySheetTitle;

  /// No description provided for @safetyRule1.
  ///
  /// In zh, this message translates to:
  /// **'每次先热身手腕'**
  String get safetyRule1;

  /// No description provided for @safetyRule1Note.
  ///
  /// In zh, this message translates to:
  /// **'先把手腕和肩胛活动开，再开始训练'**
  String get safetyRule1Note;

  /// No description provided for @safetyRule2.
  ///
  /// In zh, this message translates to:
  /// **'刺痛、麻木、头晕就停'**
  String get safetyRule2;

  /// No description provided for @safetyRule2Note.
  ///
  /// In zh, this message translates to:
  /// **'酸可以，痛不行'**
  String get safetyRule2Note;

  /// No description provided for @safetyRule3.
  ///
  /// In zh, this message translates to:
  /// **'这是动作教学'**
  String get safetyRule3;

  /// No description provided for @safetyRule3Note.
  ///
  /// In zh, this message translates to:
  /// **'不能替代教练、医生或康复治疗；初次全旋请有人陪同'**
  String get safetyRule3Note;

  /// No description provided for @gotIt.
  ///
  /// In zh, this message translates to:
  /// **'我知道了'**
  String get gotIt;

  /// No description provided for @startWithAssessment.
  ///
  /// In zh, this message translates to:
  /// **'先做入门自评'**
  String get startWithAssessment;

  /// No description provided for @libraryHint.
  ///
  /// In zh, this message translates to:
  /// **'按肌群找动作'**
  String get libraryHint;

  /// No description provided for @moreProgressHint.
  ///
  /// In zh, this message translates to:
  /// **'本周 {count} 天'**
  String moreProgressHint(int count);

  /// No description provided for @playbackSpeed.
  ///
  /// In zh, this message translates to:
  /// **'播放速度'**
  String get playbackSpeed;

  /// No description provided for @phaseMoment.
  ///
  /// In zh, this message translates to:
  /// **'{source} · 这一刻的主力'**
  String phaseMoment(String source);

  /// No description provided for @othersInvolved.
  ///
  /// In zh, this message translates to:
  /// **'其他参与 · {names}'**
  String othersInvolved(String names);

  /// No description provided for @groupCount.
  ///
  /// In zh, this message translates to:
  /// **'等 {count} 组'**
  String groupCount(int count);

  /// No description provided for @allSections.
  ///
  /// In zh, this message translates to:
  /// **'全部部位'**
  String get allSections;

  /// No description provided for @search.
  ///
  /// In zh, this message translates to:
  /// **'搜索'**
  String get search;

  /// No description provided for @closeSearch.
  ///
  /// In zh, this message translates to:
  /// **'关闭搜索'**
  String get closeSearch;

  /// No description provided for @clearSearch.
  ///
  /// In zh, this message translates to:
  /// **'清空搜索'**
  String get clearSearch;

  /// No description provided for @spec.
  ///
  /// In zh, this message translates to:
  /// **'剂量'**
  String get spec;

  /// No description provided for @moreCuesAndSafety.
  ///
  /// In zh, this message translates to:
  /// **'更多要点、常见错误与安全'**
  String get moreCuesAndSafety;

  /// No description provided for @addTodayShort.
  ///
  /// In zh, this message translates to:
  /// **'加入今日'**
  String get addTodayShort;

  /// No description provided for @secondsUnit.
  ///
  /// In zh, this message translates to:
  /// **'秒'**
  String get secondsUnit;

  /// No description provided for @painStopShort.
  ///
  /// In zh, this message translates to:
  /// **'不适，停止练习'**
  String get painStopShort;

  /// No description provided for @pathTitle.
  ///
  /// In zh, this message translates to:
  /// **'学习路径'**
  String get pathTitle;

  /// No description provided for @continueLesson.
  ///
  /// In zh, this message translates to:
  /// **'继续 · {title}'**
  String continueLesson(String title);

  /// No description provided for @allDone.
  ///
  /// In zh, this message translates to:
  /// **'全部完成'**
  String get allDone;

  /// No description provided for @confirmStageGates.
  ///
  /// In zh, this message translates to:
  /// **'待确认 · 本阶段过关条件'**
  String get confirmStageGates;

  /// No description provided for @stageGates.
  ///
  /// In zh, this message translates to:
  /// **'阶段自评 · 自行确认'**
  String get stageGates;

  /// No description provided for @weekDays.
  ///
  /// In zh, this message translates to:
  /// **'本周练习天数'**
  String get weekDays;

  /// No description provided for @streak.
  ///
  /// In zh, this message translates to:
  /// **'连续天数'**
  String get streak;

  /// No description provided for @recent.
  ///
  /// In zh, this message translates to:
  /// **'最近'**
  String get recent;

  /// No description provided for @weekdayLabels.
  ///
  /// In zh, this message translates to:
  /// **'一,二,三,四,五,六,日'**
  String get weekdayLabels;

  /// No description provided for @todayLabel.
  ///
  /// In zh, this message translates to:
  /// **'今天'**
  String get todayLabel;

  /// No description provided for @completed.
  ///
  /// In zh, this message translates to:
  /// **'完成'**
  String get completed;

  /// No description provided for @playbackGroup.
  ///
  /// In zh, this message translates to:
  /// **'播放'**
  String get playbackGroup;

  /// No description provided for @otherGroup.
  ///
  /// In zh, this message translates to:
  /// **'其他'**
  String get otherGroup;

  /// No description provided for @aboutFlare.
  ///
  /// In zh, this message translates to:
  /// **'关于 Flare'**
  String get aboutFlare;

  /// No description provided for @aboutHint.
  ///
  /// In zh, this message translates to:
  /// **'版本、来源与许可、本地数据'**
  String get aboutHint;

  /// No description provided for @safetyHint.
  ///
  /// In zh, this message translates to:
  /// **'练之前的三件事'**
  String get safetyHint;

  /// No description provided for @teachingTitle.
  ///
  /// In zh, this message translates to:
  /// **'教学说明'**
  String get teachingTitle;

  /// No description provided for @licenses.
  ///
  /// In zh, this message translates to:
  /// **'开源许可'**
  String get licenses;

  /// No description provided for @minutesShort.
  ///
  /// In zh, this message translates to:
  /// **'{count} 分钟'**
  String minutesShort(int count);

  /// No description provided for @lessonPhases.
  ///
  /// In zh, this message translates to:
  /// **'相关动作阶段'**
  String get lessonPhases;

  /// No description provided for @phasesShort.
  ///
  /// In zh, this message translates to:
  /// **'阶段 {list}'**
  String phasesShort(String list);

  /// No description provided for @appearanceGroup.
  ///
  /// In zh, this message translates to:
  /// **'外观'**
  String get appearanceGroup;

  /// No description provided for @appearanceLabel.
  ///
  /// In zh, this message translates to:
  /// **'主题'**
  String get appearanceLabel;

  /// No description provided for @themeSystem.
  ///
  /// In zh, this message translates to:
  /// **'跟随系统'**
  String get themeSystem;

  /// No description provided for @themeDark.
  ///
  /// In zh, this message translates to:
  /// **'深色'**
  String get themeDark;

  /// No description provided for @themeLight.
  ///
  /// In zh, this message translates to:
  /// **'浅色'**
  String get themeLight;

  /// No description provided for @sceneLoading.
  ///
  /// In zh, this message translates to:
  /// **'正在载入 3D 动作'**
  String get sceneLoading;

  /// No description provided for @endSessionTitle.
  ///
  /// In zh, this message translates to:
  /// **'结束这次练习？'**
  String get endSessionTitle;

  /// No description provided for @endSessionBody.
  ///
  /// In zh, this message translates to:
  /// **'已完成的部分会存为一条未完成记录。'**
  String get endSessionBody;

  /// No description provided for @endSessionConfirm.
  ///
  /// In zh, this message translates to:
  /// **'结束并保存'**
  String get endSessionConfirm;

  /// No description provided for @keepTraining.
  ///
  /// In zh, this message translates to:
  /// **'继续练'**
  String get keepTraining;

  /// No description provided for @removedFromToday.
  ///
  /// In zh, this message translates to:
  /// **'已移出今日训练'**
  String get removedFromToday;

  /// No description provided for @undo.
  ///
  /// In zh, this message translates to:
  /// **'撤销'**
  String get undo;

  /// No description provided for @addedTodayToast.
  ///
  /// In zh, this message translates to:
  /// **'已加入今日训练'**
  String get addedTodayToast;

  /// No description provided for @trainedOn.
  ///
  /// In zh, this message translates to:
  /// **'{day}，已训练'**
  String trainedOn(String day);

  /// No description provided for @notTrainedOn.
  ///
  /// In zh, this message translates to:
  /// **'{day}，未训练'**
  String notTrainedOn(String day);

  /// No description provided for @drillDemo.
  ///
  /// In zh, this message translates to:
  /// **'观看动作示范'**
  String get drillDemo;

  /// No description provided for @demoReplay.
  ///
  /// In zh, this message translates to:
  /// **'重播'**
  String get demoReplay;

  /// No description provided for @demoSeek.
  ///
  /// In zh, this message translates to:
  /// **'播放进度'**
  String get demoSeek;

  /// No description provided for @demoSpeed.
  ///
  /// In zh, this message translates to:
  /// **'示范速度'**
  String get demoSpeed;

  /// No description provided for @demoFailed.
  ///
  /// In zh, this message translates to:
  /// **'视频暂时无法播放，请重试'**
  String get demoFailed;

  /// No description provided for @demoPaused.
  ///
  /// In zh, this message translates to:
  /// **'训练已暂停，示范也已暂停'**
  String get demoPaused;

  /// No description provided for @languageLabel.
  ///
  /// In zh, this message translates to:
  /// **'语言'**
  String get languageLabel;

  /// No description provided for @languageSystem.
  ///
  /// In zh, this message translates to:
  /// **'跟随系统'**
  String get languageSystem;

  /// No description provided for @languageTitle.
  ///
  /// In zh, this message translates to:
  /// **'App 语言'**
  String get languageTitle;

  /// No description provided for @sceneAccessibleTitle.
  ///
  /// In zh, this message translates to:
  /// **'Flare 托马斯全旋 3D 动作'**
  String get sceneAccessibleTitle;

  /// No description provided for @weekDayLabel.
  ///
  /// In zh, this message translates to:
  /// **'星期{day}'**
  String weekDayLabel(String day);

  /// No description provided for @syncEffort.
  ///
  /// In zh, this message translates to:
  /// **'肌群图'**
  String get syncEffort;

  /// No description provided for @muscleMap.
  ///
  /// In zh, this message translates to:
  /// **'肌群图'**
  String get muscleMap;

  /// No description provided for @phaseMapAccessibility.
  ///
  /// In zh, this message translates to:
  /// **'随动作阶段同步的肌群正面和背面定位图'**
  String get phaseMapAccessibility;

  /// No description provided for @viewGroup.
  ///
  /// In zh, this message translates to:
  /// **'查看{group}'**
  String viewGroup(String group);

  /// No description provided for @reviewFirstPhases.
  ///
  /// In zh, this message translates to:
  /// **'自行回顾 09–11：后撑、移重与侧撑是否连贯'**
  String get reviewFirstPhases;

  /// No description provided for @reviewFullLoop.
  ///
  /// In zh, this message translates to:
  /// **'自行回顾整圈：换手、开腿与节奏是否连贯'**
  String get reviewFullLoop;

  /// No description provided for @wristFlexion.
  ///
  /// In zh, this message translates to:
  /// **'腕屈'**
  String get wristFlexion;

  /// No description provided for @wristExtension.
  ///
  /// In zh, this message translates to:
  /// **'腕伸'**
  String get wristExtension;

  /// No description provided for @plansByAngle.
  ///
  /// In zh, this message translates to:
  /// **'按角度'**
  String get plansByAngle;

  /// No description provided for @plansByMuscle.
  ///
  /// In zh, this message translates to:
  /// **'按肌群'**
  String get plansByMuscle;

  /// No description provided for @anglePlanLabel.
  ///
  /// In zh, this message translates to:
  /// **'角度计划'**
  String get anglePlanLabel;

  /// No description provided for @musclePlanLabel.
  ///
  /// In zh, this message translates to:
  /// **'肌群计划'**
  String get musclePlanLabel;

  /// No description provided for @angleSupportPlanIntro.
  ///
  /// In zh, this message translates to:
  /// **'单手撑地、双腿打开成高 V，练稳这一下的支撑力量'**
  String get angleSupportPlanIntro;

  /// No description provided for @deltoidsPlanIntro.
  ///
  /// In zh, this message translates to:
  /// **'单臂承重、把身体顶在手上方，托马斯每一圈都靠它'**
  String get deltoidsPlanIntro;

  /// No description provided for @planTrainingContent.
  ///
  /// In zh, this message translates to:
  /// **'训练内容'**
  String get planTrainingContent;

  /// No description provided for @planMuscleLinkHint.
  ///
  /// In zh, this message translates to:
  /// **'点肌群看专项计划'**
  String get planMuscleLinkHint;

  /// No description provided for @planSpecialized.
  ///
  /// In zh, this message translates to:
  /// **'专项计划'**
  String get planSpecialized;

  /// No description provided for @planRestSeconds.
  ///
  /// In zh, this message translates to:
  /// **'休息 {seconds} 秒'**
  String planRestSeconds(int seconds);

  /// No description provided for @planBodyweightSubstitution.
  ///
  /// In zh, this message translates to:
  /// **'徒手替换'**
  String get planBodyweightSubstitution;

  /// No description provided for @planBodyweightScene.
  ///
  /// In zh, this message translates to:
  /// **'徒手'**
  String get planBodyweightScene;

  /// No description provided for @hubAngle.
  ///
  /// In zh, this message translates to:
  /// **'角度'**
  String get hubAngle;

  /// No description provided for @hubMuscle.
  ///
  /// In zh, this message translates to:
  /// **'肌群'**
  String get hubMuscle;

  /// Starting duration of a beginner training plan, in minutes.
  ///
  /// In zh, this message translates to:
  /// **'{count} 分钟起'**
  String hubMinutesFrom(int count);

  /// No description provided for @hubThreeTiers.
  ///
  /// In zh, this message translates to:
  /// **'三档'**
  String get hubThreeTiers;

  /// No description provided for @hubPrimaryMuscles.
  ///
  /// In zh, this message translates to:
  /// **'这一刻的主力'**
  String get hubPrimaryMuscles;

  /// No description provided for @hubSpecializedPlan.
  ///
  /// In zh, this message translates to:
  /// **'专项计划'**
  String get hubSpecializedPlan;

  /// No description provided for @hubSupportTab.
  ///
  /// In zh, this message translates to:
  /// **'支撑'**
  String get hubSupportTab;

  /// No description provided for @hubCoreTab.
  ///
  /// In zh, this message translates to:
  /// **'核心'**
  String get hubCoreTab;

  /// No description provided for @hubLegsTab.
  ///
  /// In zh, this message translates to:
  /// **'腿部'**
  String get hubLegsTab;

  /// No description provided for @hubStillPlanning.
  ///
  /// In zh, this message translates to:
  /// **'还在编排'**
  String get hubStillPlanning;

  /// No description provided for @hubPlanComingSoon.
  ///
  /// In zh, this message translates to:
  /// **'专项计划准备中'**
  String get hubPlanComingSoon;

  /// Call to action for the currently selected training plan.
  ///
  /// In zh, this message translates to:
  /// **'查看「{name}」计划'**
  String hubViewNamedPlan(String name);

  /// No description provided for @hubPhase09Caption.
  ///
  /// In zh, this message translates to:
  /// **'双手撑地，开腿抬过前方'**
  String get hubPhase09Caption;

  /// No description provided for @hubPhase10Caption.
  ///
  /// In zh, this message translates to:
  /// **'从双手移重到单手'**
  String get hubPhase10Caption;

  /// No description provided for @hubPhase11Caption.
  ///
  /// In zh, this message translates to:
  /// **'单手撑起全身侧立，支撑肩最吃力。'**
  String get hubPhase11Caption;

  /// No description provided for @hubPhase12Caption.
  ///
  /// In zh, this message translates to:
  /// **'身体转向正面，双腿剪刀式换位过前。'**
  String get hubPhase12Caption;

  /// No description provided for @hubPhase13Caption.
  ///
  /// In zh, this message translates to:
  /// **'双手在身后撑地，开腿后扫'**
  String get hubPhase13Caption;

  /// No description provided for @hubPhase14Caption.
  ///
  /// In zh, this message translates to:
  /// **'换手接重，长腿向后扫'**
  String get hubPhase14Caption;

  /// No description provided for @hubPhase15Caption.
  ///
  /// In zh, this message translates to:
  /// **'换侧单手撑地，保持高 V'**
  String get hubPhase15Caption;

  /// No description provided for @hubPhase16Caption.
  ///
  /// In zh, this message translates to:
  /// **'转身朝下，双腿扫过后方'**
  String get hubPhase16Caption;

  /// No description provided for @planTierBeginner.
  ///
  /// In zh, this message translates to:
  /// **'初级'**
  String get planTierBeginner;

  /// No description provided for @planTierIntermediate.
  ///
  /// In zh, this message translates to:
  /// **'中级'**
  String get planTierIntermediate;

  /// No description provided for @planTierAdvanced.
  ///
  /// In zh, this message translates to:
  /// **'高级'**
  String get planTierAdvanced;

  /// No description provided for @planVariantBeginner.
  ///
  /// In zh, this message translates to:
  /// **'入门'**
  String get planVariantBeginner;

  /// No description provided for @planVariantPro.
  ///
  /// In zh, this message translates to:
  /// **'专业'**
  String get planVariantPro;

  /// No description provided for @planActiveMuscles.
  ///
  /// In zh, this message translates to:
  /// **'发力肌群'**
  String get planActiveMuscles;

  /// No description provided for @planExercises.
  ///
  /// In zh, this message translates to:
  /// **'动作'**
  String get planExercises;

  /// No description provided for @planDosePerSide.
  ///
  /// In zh, this message translates to:
  /// **'{dose} · 每侧'**
  String planDosePerSide(String dose);

  /// No description provided for @planTierSummary.
  ///
  /// In zh, this message translates to:
  /// **'初级 · 中级 · 高级'**
  String get planTierSummary;

  /// No description provided for @plans.
  ///
  /// In zh, this message translates to:
  /// **'计划'**
  String get plans;

  /// No description provided for @plansHint.
  ///
  /// In zh, this message translates to:
  /// **'专项练习与我的计划'**
  String get plansHint;

  /// No description provided for @plansLastSession.
  ///
  /// In zh, this message translates to:
  /// **'上次练到'**
  String get plansLastSession;

  /// No description provided for @plansContinue.
  ///
  /// In zh, this message translates to:
  /// **'继续'**
  String get plansContinue;

  /// No description provided for @plansToday.
  ///
  /// In zh, this message translates to:
  /// **'今天'**
  String get plansToday;

  /// No description provided for @plansYesterday.
  ///
  /// In zh, this message translates to:
  /// **'昨天'**
  String get plansYesterday;

  /// No description provided for @plansFinishedCount.
  ///
  /// In zh, this message translates to:
  /// **'{completed}/{total} 个动作'**
  String plansFinishedCount(int completed, int total);

  /// No description provided for @plansNewCompactHint.
  ///
  /// In zh, this message translates to:
  /// **'组合常练动作'**
  String get plansNewCompactHint;

  /// No description provided for @plansNewEmptyHint.
  ///
  /// In zh, this message translates to:
  /// **'把常练的动作组合起来'**
  String get plansNewEmptyHint;

  /// No description provided for @plansAnglesTitle.
  ///
  /// In zh, this message translates to:
  /// **'托马斯难点角度'**
  String get plansAnglesTitle;

  /// No description provided for @plansAnglesDescription.
  ///
  /// In zh, this message translates to:
  /// **'一圈里最吃力的几下，先把它们练稳'**
  String get plansAnglesDescription;

  /// No description provided for @plansMusclesTitle.
  ///
  /// In zh, this message translates to:
  /// **'补短板肌群'**
  String get plansMusclesTitle;

  /// No description provided for @plansMusclesDescription.
  ///
  /// In zh, this message translates to:
  /// **'托马斯里负荷最大、最容易受伤的部位'**
  String get plansMusclesDescription;

  /// No description provided for @plansSeeAll.
  ///
  /// In zh, this message translates to:
  /// **'全部 {count} 个'**
  String plansSeeAll(int count);

  /// No description provided for @plansOneHandSupport.
  ///
  /// In zh, this message translates to:
  /// **'单手支撑'**
  String get plansOneHandSupport;

  /// No description provided for @plansTwoHandSupport.
  ///
  /// In zh, this message translates to:
  /// **'双手支撑'**
  String get plansTwoHandSupport;

  /// No description provided for @plansThreeLevels.
  ///
  /// In zh, this message translates to:
  /// **'3 档'**
  String get plansThreeLevels;

  /// No description provided for @plansAiTitle.
  ///
  /// In zh, this message translates to:
  /// **'AI 定制'**
  String get plansAiTitle;

  /// No description provided for @plansAiHint.
  ///
  /// In zh, this message translates to:
  /// **'说出场地、时长和想练的部位，排一份专项计划'**
  String get plansAiHint;

  /// No description provided for @plansAiUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'暂未接入 AI'**
  String get plansAiUnavailable;

  /// No description provided for @plansReady.
  ///
  /// In zh, this message translates to:
  /// **'成套训练'**
  String get plansReady;

  /// No description provided for @plansMine.
  ///
  /// In zh, this message translates to:
  /// **'我的计划'**
  String get plansMine;

  /// No description provided for @planNew.
  ///
  /// In zh, this message translates to:
  /// **'新建计划'**
  String get planNew;

  /// No description provided for @planNewHint.
  ///
  /// In zh, this message translates to:
  /// **'把常练的动作组合起来，下次一键开始'**
  String get planNewHint;

  /// No description provided for @planMeta.
  ///
  /// In zh, this message translates to:
  /// **'{count} 个动作 · 约 {minutes} 分钟'**
  String planMeta(int count, int minutes);

  /// No description provided for @planStart.
  ///
  /// In zh, this message translates to:
  /// **'开始训练'**
  String get planStart;

  /// No description provided for @planSaveAsMine.
  ///
  /// In zh, this message translates to:
  /// **'存为我的计划'**
  String get planSaveAsMine;

  /// No description provided for @premiumCopyRoutine.
  ///
  /// In zh, this message translates to:
  /// **'复制计划'**
  String get premiumCopyRoutine;

  /// No description provided for @planSaved.
  ///
  /// In zh, this message translates to:
  /// **'已存到我的计划'**
  String get planSaved;

  /// No description provided for @planEdit.
  ///
  /// In zh, this message translates to:
  /// **'编辑'**
  String get planEdit;

  /// No description provided for @planDelete.
  ///
  /// In zh, this message translates to:
  /// **'删除计划'**
  String get planDelete;

  /// No description provided for @planDeleted.
  ///
  /// In zh, this message translates to:
  /// **'已删除计划'**
  String get planDeleted;

  /// No description provided for @planNameHint.
  ///
  /// In zh, this message translates to:
  /// **'计划名称'**
  String get planNameHint;

  /// No description provided for @planDefaultName.
  ///
  /// In zh, this message translates to:
  /// **'我的训练'**
  String get planDefaultName;

  /// No description provided for @planAddDrills.
  ///
  /// In zh, this message translates to:
  /// **'添加动作'**
  String get planAddDrills;

  /// No description provided for @planEmptyDrills.
  ///
  /// In zh, this message translates to:
  /// **'还没有动作，先添加几个'**
  String get planEmptyDrills;

  /// No description provided for @planSave.
  ///
  /// In zh, this message translates to:
  /// **'保存'**
  String get planSave;

  /// No description provided for @planAddTo.
  ///
  /// In zh, this message translates to:
  /// **'加入计划'**
  String get planAddTo;

  /// No description provided for @planAddedTo.
  ///
  /// In zh, this message translates to:
  /// **'已加入「{name}」'**
  String planAddedTo(String name);

  /// No description provided for @planNewWith.
  ///
  /// In zh, this message translates to:
  /// **'新建计划并加入'**
  String get planNewWith;

  /// No description provided for @planNext.
  ///
  /// In zh, this message translates to:
  /// **'下一个'**
  String get planNext;

  /// No description provided for @planSkip.
  ///
  /// In zh, this message translates to:
  /// **'跳过'**
  String get planSkip;

  /// No description provided for @planAllDone.
  ///
  /// In zh, this message translates to:
  /// **'这一套练完了'**
  String get planAllDone;

  /// No description provided for @pickerSearchHint.
  ///
  /// In zh, this message translates to:
  /// **'搜索动作'**
  String get pickerSearchHint;

  /// No description provided for @pickerResultsCount.
  ///
  /// In zh, this message translates to:
  /// **'共 {count} 个动作'**
  String pickerResultsCount(int count);

  /// No description provided for @pickerNoResults.
  ///
  /// In zh, this message translates to:
  /// **'没有找到相关动作'**
  String get pickerNoResults;

  /// No description provided for @pickerPrimaryMuscles.
  ///
  /// In zh, this message translates to:
  /// **'主练：{muscles}'**
  String pickerPrimaryMuscles(String muscles);

  /// No description provided for @pickerTitle.
  ///
  /// In zh, this message translates to:
  /// **'选择动作'**
  String get pickerTitle;

  /// No description provided for @pickerSelected.
  ///
  /// In zh, this message translates to:
  /// **'已选 {count} 个'**
  String pickerSelected(int count);

  /// No description provided for @planReorderHint.
  ///
  /// In zh, this message translates to:
  /// **'拖动右侧把手调整顺序'**
  String get planReorderHint;

  /// No description provided for @planRemoveDrill.
  ///
  /// In zh, this message translates to:
  /// **'移出计划'**
  String get planRemoveDrill;

  /// No description provided for @presetWarmup.
  ///
  /// In zh, this message translates to:
  /// **'热身激活'**
  String get presetWarmup;

  /// No description provided for @presetWarmupLine.
  ///
  /// In zh, this message translates to:
  /// **'手腕和肩胛先醒过来，每次练前做'**
  String get presetWarmupLine;

  /// No description provided for @presetSupport.
  ///
  /// In zh, this message translates to:
  /// **'肩臂支撑'**
  String get presetSupport;

  /// No description provided for @presetSupportLine.
  ///
  /// In zh, this message translates to:
  /// **'撑得住、撑得稳'**
  String get presetSupportLine;

  /// No description provided for @presetCore.
  ///
  /// In zh, this message translates to:
  /// **'核心折叠'**
  String get presetCore;

  /// No description provided for @presetCoreLine.
  ///
  /// In zh, this message translates to:
  /// **'髋抬得起，腿收得进'**
  String get presetCoreLine;

  /// No description provided for @presetLegs.
  ///
  /// In zh, this message translates to:
  /// **'腿部绕环'**
  String get presetLegs;

  /// No description provided for @presetLegsLine.
  ///
  /// In zh, this message translates to:
  /// **'腿打得开、甩得圆'**
  String get presetLegsLine;

  /// No description provided for @presetSide.
  ///
  /// In zh, this message translates to:
  /// **'侧撑换手'**
  String get presetSide;

  /// No description provided for @presetSideLine.
  ///
  /// In zh, this message translates to:
  /// **'侧撑稳，换手不塌肩'**
  String get presetSideLine;

  /// No description provided for @presetFlare.
  ///
  /// In zh, this message translates to:
  /// **'托马斯全链'**
  String get presetFlare;

  /// No description provided for @presetFlareLine.
  ///
  /// In zh, this message translates to:
  /// **'一次练到托马斯的主力肌群'**
  String get presetFlareLine;

  /// No description provided for @planUpNext.
  ///
  /// In zh, this message translates to:
  /// **'接下来'**
  String get planUpNext;

  /// No description provided for @planDrillCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 个动作'**
  String planDrillCount(int count);

  /// No description provided for @settingsHint.
  ///
  /// In zh, this message translates to:
  /// **'外观、播放与画质'**
  String get settingsHint;

  /// No description provided for @planRunEnded.
  ///
  /// In zh, this message translates to:
  /// **'本轮训练已结束'**
  String get planRunEnded;

  /// No description provided for @trainerSoundOn.
  ///
  /// In zh, this message translates to:
  /// **'开启语音和提示音'**
  String get trainerSoundOn;

  /// No description provided for @trainerSoundOff.
  ///
  /// In zh, this message translates to:
  /// **'关闭语音和提示音'**
  String get trainerSoundOff;

  /// No description provided for @filterAction.
  ///
  /// In zh, this message translates to:
  /// **'筛选'**
  String get filterAction;

  /// No description provided for @filterReset.
  ///
  /// In zh, this message translates to:
  /// **'重置'**
  String get filterReset;

  /// No description provided for @filterShowCount.
  ///
  /// In zh, this message translates to:
  /// **'显示 {count} 个动作'**
  String filterShowCount(int count);

  /// No description provided for @filterScene.
  ///
  /// In zh, this message translates to:
  /// **'场景'**
  String get filterScene;

  /// No description provided for @filterSection.
  ///
  /// In zh, this message translates to:
  /// **'部位'**
  String get filterSection;

  /// No description provided for @pickerAdded.
  ///
  /// In zh, this message translates to:
  /// **'已加入'**
  String get pickerAdded;

  /// No description provided for @recordsStreakUnit.
  ///
  /// In zh, this message translates to:
  /// **'天连续训练'**
  String get recordsStreakUnit;

  /// No description provided for @recordsSessions.
  ///
  /// In zh, this message translates to:
  /// **'累计次数'**
  String get recordsSessions;

  /// No description provided for @recordsMinutes.
  ///
  /// In zh, this message translates to:
  /// **'累计分钟'**
  String get recordsMinutes;

  /// No description provided for @recordsDays.
  ///
  /// In zh, this message translates to:
  /// **'训练天数'**
  String get recordsDays;

  /// No description provided for @recordsThisWeek.
  ///
  /// In zh, this message translates to:
  /// **'本周'**
  String get recordsThisWeek;

  /// No description provided for @recordsHeatmap.
  ///
  /// In zh, this message translates to:
  /// **'近 16 周'**
  String get recordsHeatmap;

  /// No description provided for @recordsMilestones.
  ///
  /// In zh, this message translates to:
  /// **'里程碑'**
  String get recordsMilestones;

  /// No description provided for @milestoneDays.
  ///
  /// In zh, this message translates to:
  /// **'连续 {count} 天'**
  String milestoneDays(int count);

  /// No description provided for @milestoneLeft.
  ///
  /// In zh, this message translates to:
  /// **'还差 {count} 天'**
  String milestoneLeft(int count);

  /// No description provided for @milestoneEarned.
  ///
  /// In zh, this message translates to:
  /// **'{date} 达成'**
  String milestoneEarned(String date);

  /// No description provided for @milestoneLocked.
  ///
  /// In zh, this message translates to:
  /// **'未解锁'**
  String get milestoneLocked;

  /// No description provided for @milestoneUnlocked.
  ///
  /// In zh, this message translates to:
  /// **'解锁里程碑：连续 {count} 天'**
  String milestoneUnlocked(int count);

  /// No description provided for @recordsEmptyTitle.
  ///
  /// In zh, this message translates to:
  /// **'还没有训练记录'**
  String get recordsEmptyTitle;

  /// No description provided for @recordsEmptyAction.
  ///
  /// In zh, this message translates to:
  /// **'去练第一个动作'**
  String get recordsEmptyAction;

  /// No description provided for @heatLess.
  ///
  /// In zh, this message translates to:
  /// **'少'**
  String get heatLess;

  /// No description provided for @heatMore.
  ///
  /// In zh, this message translates to:
  /// **'多'**
  String get heatMore;

  /// No description provided for @pickerAddCount.
  ///
  /// In zh, this message translates to:
  /// **'添加 {count} 个动作'**
  String pickerAddCount(int count);

  /// No description provided for @libraryDose.
  ///
  /// In zh, this message translates to:
  /// **'{sets} 组 × {amount}'**
  String libraryDose(int sets, String amount);

  /// No description provided for @planEquipmentNeeded.
  ///
  /// In zh, this message translates to:
  /// **'需要：'**
  String get planEquipmentNeeded;

  /// Individual equipment labels by catalog ID. Keep select keys unchanged. An empty other branch hides unrecognized equipment.
  ///
  /// In zh, this message translates to:
  /// **'{id, select, mat{瑜伽垫} chair{椅子} band{弹力带} dumbbell{哑铃} wall{墙} cable{绳索训练机} block{瑜伽砖} pullup_bar{单杠} parallettes{俯卧撑架} dip_bars{双杠} slider{滑盘} rings{吊环} landmine{地雷杆} swiss_ball{健身球} roman_chair{罗马椅} kettlebell{壶铃} reverse_hyper{反向挺身机} ghd{臀腿训练器} hip_abductor_machine{髋外展机} leg_extension_machine{腿屈伸机} foam_roller{泡沫轴} towel{毛巾} doorframe{门框} bench{训练凳} barbell{杠铃} clamp_pad{夹垫} door_anchor{门锚} ankle_strap{脚踝绑带} countertop{稳固台面} ab_wheel{健腹轮} stable_table{稳固桌子} sofa_bed_anchor{稳固沙发或床的固定点} stairs{台阶} table{桌子或台面} other{}}'**
  String planEquipmentNameForId(String id);

  /// No description provided for @warmupCooldownHeading.
  ///
  /// In zh, this message translates to:
  /// **'练前练后'**
  String get warmupCooldownHeading;

  /// No description provided for @preWorkoutWarmup.
  ///
  /// In zh, this message translates to:
  /// **'练前热身'**
  String get preWorkoutWarmup;

  /// No description provided for @warmupStretch.
  ///
  /// In zh, this message translates to:
  /// **'练前拉伸'**
  String get warmupStretch;

  /// No description provided for @warmupActivation.
  ///
  /// In zh, this message translates to:
  /// **'肌群激活'**
  String get warmupActivation;

  /// No description provided for @noWarmupDrills.
  ///
  /// In zh, this message translates to:
  /// **'暂无可用的热身动作'**
  String get noWarmupDrills;

  /// No description provided for @postWorkoutStretch.
  ///
  /// In zh, this message translates to:
  /// **'练后'**
  String get postWorkoutStretch;

  /// No description provided for @preWorkoutWarmupPrompt.
  ///
  /// In zh, this message translates to:
  /// **'还没热身？先做 {minutes} 分钟'**
  String preWorkoutWarmupPrompt(int minutes);

  /// No description provided for @planCirclesInBothDirections.
  ///
  /// In zh, this message translates to:
  /// **'每侧顺逆各 {count} 圈'**
  String planCirclesInBothDirections(int count);

  /// No description provided for @planCircleClockwise.
  ///
  /// In zh, this message translates to:
  /// **'顺时针'**
  String get planCircleClockwise;

  /// No description provided for @planCircleCounterclockwise.
  ///
  /// In zh, this message translates to:
  /// **'逆时针'**
  String get planCircleCounterclockwise;

  /// No description provided for @planPeakHold.
  ///
  /// In zh, this message translates to:
  /// **'顶峰停 {seconds} 秒'**
  String planPeakHold(int seconds);

  /// No description provided for @continuePostWorkoutStretch.
  ///
  /// In zh, this message translates to:
  /// **'接着做练后'**
  String get continuePostWorkoutStretch;

  /// No description provided for @cooldownPlanCardSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'初／中／高 · 徒手'**
  String get cooldownPlanCardSubtitle;

  /// No description provided for @cooldownStrengtheningHeading.
  ///
  /// In zh, this message translates to:
  /// **'A 专项补强'**
  String get cooldownStrengtheningHeading;

  /// No description provided for @cooldownStretchHeading.
  ///
  /// In zh, this message translates to:
  /// **'B 全身拉伸'**
  String get cooldownStretchHeading;

  /// No description provided for @skipCooldownStrengthening.
  ///
  /// In zh, this message translates to:
  /// **'跳过补强，直接全身拉伸'**
  String get skipCooldownStrengthening;

  /// No description provided for @cooldownStrengtheningAdvice.
  ///
  /// In zh, this message translates to:
  /// **'建议每周 2–3 次、隔天做；当天已练上肢力量或手腕发酸请直接跳过'**
  String get cooldownStrengtheningAdvice;

  /// No description provided for @cooldownStrengtheningRounds.
  ///
  /// In zh, this message translates to:
  /// **'{rounds} 轮'**
  String cooldownStrengtheningRounds(int rounds);

  /// No description provided for @cooldownStrengtheningRest.
  ///
  /// In zh, this message translates to:
  /// **'动作间休息 {seconds} 秒 · 轮间休息 {roundSeconds} 秒'**
  String cooldownStrengtheningRest(int seconds, int roundSeconds);

  /// No description provided for @cooldownSecondsRange.
  ///
  /// In zh, this message translates to:
  /// **'{min}–{max} 秒'**
  String cooldownSecondsRange(int min, int max);

  /// No description provided for @cooldownRepsRange.
  ///
  /// In zh, this message translates to:
  /// **'{min}–{max} 次'**
  String cooldownRepsRange(int min, int max);

  /// No description provided for @cooldownRepsPerPosition.
  ///
  /// In zh, this message translates to:
  /// **'各 {reps} 次'**
  String cooldownRepsPerPosition(int reps);

  /// No description provided for @cooldownPnfSeconds.
  ///
  /// In zh, this message translates to:
  /// **'PNF {seconds} 秒'**
  String cooldownPnfSeconds(int seconds);

  /// No description provided for @bodyweightPlanMinutes.
  ///
  /// In zh, this message translates to:
  /// **'{minutes} 分钟 · 徒手'**
  String bodyweightPlanMinutes(int minutes);

  /// No description provided for @temporaryPlanDemo.
  ///
  /// In zh, this message translates to:
  /// **'临时示范'**
  String get temporaryPlanDemo;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'ko',
    'pt',
    'ru',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
