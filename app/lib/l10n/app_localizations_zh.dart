// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get premiumPreviewBadge => 'FLARE PRO';

  @override
  String get premiumPreviewSubscribe => '解锁 Flare 会员';

  @override
  String get premiumPreviewFooter => '开通后 · 训练、记录、自定义计划全部可用';

  @override
  String get premiumPreviewBenefitStreak => '连续天数';

  @override
  String get premiumPreviewBenefitMilestones => '里程碑';

  @override
  String get premiumPreviewBenefitDuration => '训练时长';

  @override
  String get premiumPreviewBenefitActions => '自选动作';

  @override
  String get premiumPreviewBenefitSets => '自由组数';

  @override
  String get premiumPreviewBenefitSaves => '无限保存';

  @override
  String get premiumPreviewBenefitVoice => '语音计时';

  @override
  String get premiumPreviewBenefitDemos => '动作示范';

  @override
  String get premiumPreviewBenefitLogging => '自动记录';

  @override
  String get premiumPreviewRecordsTitle => '记录每一次训练';

  @override
  String get premiumPreviewRecordsHighlight => '每一次';

  @override
  String get premiumPreviewRecordsDescription => '自动保存时长、连续天数和里程碑，进步一眼看清。';

  @override
  String get premiumPreviewPlanEditorTitle => '组合你自己的计划';

  @override
  String get premiumPreviewPlanEditorHighlight => '自己';

  @override
  String get premiumPreviewPlanEditorDescription => '自由挑选动作、调整组数，保存成你的专属计划。';

  @override
  String get premiumPreviewTrainingTitle => '跟着练，每组都算数';

  @override
  String get premiumPreviewTrainingHighlight => '每组';

  @override
  String get premiumPreviewTrainingDescription => '全程语音计时与动作示范，练完自动记录。';

  @override
  String premiumConditionalTrial(int days) {
    return '符合资格可免费试用 $days 天';
  }

  @override
  String premiumSubscribeAt(String price) {
    return '订阅 $price';
  }

  @override
  String premiumTrialOffer(int days) {
    return '$days 天免费试用';
  }

  @override
  String premiumPlanSummary(int count) {
    return '$count 套计划，托马斯每个难点都有专项练法';
  }

  @override
  String get premiumAngleCount => '难点角度';

  @override
  String get premiumMuscleCount => '肌群专项';

  @override
  String get premiumLevelCount => '难度档位';

  @override
  String get premiumVoiceTitle => '跟练语音与 3D 示范';

  @override
  String get premiumVoiceDescription => '计数、换边、休息全程提示';

  @override
  String get premiumCustomDescription => '把常练动作组合成自己的计划';

  @override
  String get premiumPerYear => '/年';

  @override
  String get premiumPerMonth => '/月';

  @override
  String premiumStoreOffline(String store) {
    return '暂未连上 $store，价格以商店显示为准';
  }

  @override
  String premiumStoreRetryFailed(String store) {
    return '仍未连上 $store，请稍后重试';
  }

  @override
  String premiumTrialRenewal(String price, String store) {
    return '试用结束后 $price 自动续订，可随时在 $store 取消';
  }

  @override
  String premiumPaidRenewal(String price, String store) {
    return '$price 自动续订，可随时在 $store 取消';
  }

  @override
  String premiumStoreRenewal(String store) {
    return '订阅将自动续订，可在 $store 取消';
  }

  @override
  String get premiumTitle => '解锁 Flare 会员';

  @override
  String get premiumSubtitle => '打造属于你的训练';

  @override
  String get premiumAiCoach => '全部训练计划随时开练';

  @override
  String get premiumAiPlans => '角度计划与肌群计划，初中高三档';

  @override
  String get premiumCustomWorkouts => '无限自定义训练组';

  @override
  String get premiumMonthly => '月付';

  @override
  String get premiumYearly => '年付';

  @override
  String premiumMonthlyEstimate(String price) {
    return '约 $price/月';
  }

  @override
  String premiumSavings(int percent) {
    return '省 $percent%';
  }

  @override
  String premiumTrial(int days) {
    return '免费试用 $days 天';
  }

  @override
  String get premiumSubscribe => '订阅';

  @override
  String get premiumDisclosure => '订阅将自动续订，可随时在 Google Play 取消。在试用结束前取消则不会扣费。';

  @override
  String get premiumRestore => '恢复购买';

  @override
  String get premiumTerms => '服务条款';

  @override
  String get premiumPrivacy => '隐私政策';

  @override
  String get premiumStatus => 'Flare 会员';

  @override
  String get premiumActive => '会员有效';

  @override
  String get premiumInactive => '未开通会员';

  @override
  String get premiumManage => '管理订阅';

  @override
  String get premiumUnavailable => '暂时无法连接商店，请重试。';

  @override
  String get premiumInviteEntry => '输入邀请码';

  @override
  String get premiumInviteRedeem => '兑换';

  @override
  String premiumInviteActive(String date) {
    return '邀请试用 · $date 到期';
  }

  @override
  String get premiumInviteFree => '免费试用，不会自动续订。';

  @override
  String get premiumInviteInvalid => '此邀请码无法使用。';

  @override
  String get premiumInviteAlreadyUsed => '你已兑换过此邀请码。';

  @override
  String get premiumInvitePending => '正在处理你的邀请，请稍后用同一个邀请码重试。';

  @override
  String get premiumInviteRateLimited => '尝试次数过多，请稍后再试。';

  @override
  String get premiumInviteUnavailable => '暂时无法兑换邀请码，请稍后再试。';

  @override
  String get premiumRestoreEmpty => '未找到有效订阅。';

  @override
  String premiumQuota(int limit) {
    return '今日 AI 次数已用完（$limit 次），明天再来。';
  }

  @override
  String get premiumRateLimit => '请求过于频繁，请稍后再试。';

  @override
  String get premiumAiDisclaimer => 'AI 建议仅供参考，非医疗建议。';

  @override
  String get actorBodyLabel => '托马斯形象';

  @override
  String get actorBodyOriginal => '卡通教练';

  @override
  String get actorBodyTraining => '训练人台';

  @override
  String get actorBodyShadow => '夜影';

  @override
  String get actorBodyChrome => '银翼';

  @override
  String get actorBodyStreet => '街头';

  @override
  String get actorBodyRobot => '机甲';

  @override
  String get actorBodyCyber => '赛博银';

  @override
  String get appName => 'Flare 托马斯';

  @override
  String get flareStraightLegs => '托马斯（双腿伸直）';

  @override
  String get tagline => '看懂动作，练好每一步';

  @override
  String get watch => '动作';

  @override
  String get library => '训练';

  @override
  String get path => '路径';

  @override
  String get progress => '记录';

  @override
  String get settings => '设置';

  @override
  String get motionBrand => 'Flare · 托马斯助手';

  @override
  String get more => '更多';

  @override
  String get timeline => '动作时间轴';

  @override
  String get phaseLabel => '动作阶段';

  @override
  String get viewLabel => '镜头';

  @override
  String get switchToMuscles => '切换到直立肌群人体';

  @override
  String get switchToMotion => '切换到托马斯动作';

  @override
  String get fullLoop => '完整循环 · 8 个阶段';

  @override
  String get practiceLoop => '循环当前阶段';

  @override
  String get restoreLoop => '恢复整圈';

  @override
  String get play => '播放';

  @override
  String get pause => '暂停';

  @override
  String get resume => '继续';

  @override
  String get resetView => '复位镜头';

  @override
  String get front => '正面';

  @override
  String get back => '背面';

  @override
  String get goBack => '返回';

  @override
  String get side => '侧面';

  @override
  String get homeGoToTraining => '前往训练';

  @override
  String get loadingScene => '正在准备 3D 动作…';

  @override
  String get sceneFailed => '3D 暂时无法显示，请重新打开动作页';

  @override
  String get retry => '重试';

  @override
  String get muscles => '本阶段肌群';

  @override
  String get primary => '主要作用';

  @override
  String get secondary => '协同作用';

  @override
  String get teachingNote => '色区是教学位置示意，不代表肌电、肌力或真实肌肉边界。';

  @override
  String get deepNote => '深层肌群用斜线表示所在部位。';

  @override
  String get deepMotionNote => '深层肌群高亮表示所在部位。';

  @override
  String get bothSides => '双侧';

  @override
  String get leftSide => '左侧';

  @override
  String get rightSide => '右侧';

  @override
  String get whyHere => '在这一阶段做什么';

  @override
  String get relatedDrills => '针对性训练';

  @override
  String get sourceNote => '模型与教学位置说明';

  @override
  String get returnToMotion => '返回同一帧';

  @override
  String get addToday => '加入今日训练';

  @override
  String get addedToday => '已加入今日训练';

  @override
  String get tierA => 'A 徒手';

  @override
  String get tierB => 'B 家用器械';

  @override
  String get tierC => 'C 健身房';

  @override
  String get all => '全部';

  @override
  String get supportSection => '肩臂支撑';

  @override
  String get coreSection => '核心协调';

  @override
  String get legsSection => '髋腿摆动';

  @override
  String get searchDrills => '搜索训练或肌群';

  @override
  String get libraryCount => '51 个训练 · 17 个肌群';

  @override
  String get noResults => '没有匹配的训练，试试其他关键词';

  @override
  String get illustration => '动作示意图';

  @override
  String get dose => '组次与时间';

  @override
  String get equipment => '器械';

  @override
  String get cues => '动作要点';

  @override
  String get mistake => '常见错误';

  @override
  String get drillWhy => '为什么练它';

  @override
  String get safety => '安全提示';

  @override
  String get startTimer => '开始训练';

  @override
  String get today => '今日训练';

  @override
  String get todayEmpty => '从肌群详解或训练库加入，组成今天的练习';

  @override
  String get remove => '移出今日训练';

  @override
  String get clearMuscleFilter => '清除肌群筛选';

  @override
  String get countdown => '准备';

  @override
  String get work => '练习中';

  @override
  String get rest => '组间休息';

  @override
  String get switchSide => '换另一侧';

  @override
  String get finished => '本次训练完成';

  @override
  String get abandoned => '本次已结束';

  @override
  String get paused => '已暂停';

  @override
  String get start => '开始';

  @override
  String get completeSet => '本组完成';

  @override
  String get skipRest => '结束休息';

  @override
  String get addRest => '+15 秒休息';

  @override
  String get saved => '已保存在本机';

  @override
  String get saving => '正在保存…';

  @override
  String get saveFailed => '保存未完成，记录仍在本次会话中，请重试';

  @override
  String get storageReadFailed => '本地记录暂时无法读取，原数据已保留';

  @override
  String get done => '完成';

  @override
  String get manualMode => '按原训练说明完成，再手动确认本组';

  @override
  String get backgroundPause => '切到后台时练习会暂停；回来后点继续';

  @override
  String setsLabel(int current, int total) {
    return '第 $current / $total 组';
  }

  @override
  String countLabel(int count) {
    return '$count 次';
  }

  @override
  String secondsLabel(int seconds) {
    return '$seconds 秒';
  }

  @override
  String stageLabel(int stage) {
    return '阶段 $stage';
  }

  @override
  String get courseDraft => '学习路径草案 · 18 课。课程与自评门槛尚待教练审核，不自动判断你已掌握动作。';

  @override
  String get locked => '完成前一阶段课程与自评后开启';

  @override
  String get current => '当前阶段';

  @override
  String get passed => '已完成';

  @override
  String get lessons => '课程';

  @override
  String get gate => '阶段自评';

  @override
  String get selfReport => '自行确认，不是 AI 测评';

  @override
  String get confirmGate => '我已在无痛情况下完成';

  @override
  String get markLesson => '标记本课已练习';

  @override
  String get lessonCompleted => '本课已记录';

  @override
  String get watchPhases => '观看相关动作';

  @override
  String get suggestedDrills => '本课练习';

  @override
  String get assessment => '入门自评';

  @override
  String get assessmentNote => '按最近一次实际表现选择，只用于安排起点。手腕不适从阶段 1 开始；结果不是能力或医疗评估。';

  @override
  String get wristTest => '手腕伸展';

  @override
  String get compressionTest => '直腿抬腿';

  @override
  String get supportTest => 'L-sit';

  @override
  String get dipsTest => '受控臂屈伸次数';

  @override
  String get hipTest => '跨坐开胯';

  @override
  String get dipsGrade1 => '0–3 次 · 入门';

  @override
  String get dipsGrade2 => '4–7 次 · 基础';

  @override
  String get dipsGrade3 => '8–12 次 · 良好';

  @override
  String get dipsGrade4 => '13 次以上 · 优秀';

  @override
  String get grade1 => '尚未完成 / 有不适';

  @override
  String get grade2 => '可以完成基础练习';

  @override
  String get grade3 => '稳定完成，仍需巩固';

  @override
  String get grade4 => '轻松完成，准备进阶';

  @override
  String get gradeShort1 => '未完成';

  @override
  String get gradeShort2 => '能完成';

  @override
  String get gradeShort3 => '较稳定';

  @override
  String get gradeShort4 => '很轻松';

  @override
  String get dipsShort1 => '0–3';

  @override
  String get dipsShort2 => '4–7';

  @override
  String get dipsShort3 => '8–12';

  @override
  String get dipsShort4 => '13+';

  @override
  String get saveAssessment => '保存自评起点';

  @override
  String get skipAssessment => '从基础开始';

  @override
  String get assessmentSaved => '自评已保存在本机';

  @override
  String get welcomeTitle => '把一整圈，拆成看得懂的每一步';

  @override
  String get welcomeBody => '旋转真实 3D，暂停选肌群，再进入对应练习。所有动作、图示与记录都在本机，离线也能使用。';

  @override
  String get welcomeStep1 => '看 · 慢放与八阶段';

  @override
  String get welcomeStep2 => '懂 · 同一姿态的肌群作用';

  @override
  String get welcomeStep3 => '练 · 组次计时与本地记录';

  @override
  String get safetyBody =>
      '先热身手腕和肩部。按自己的能力练习，出现疼痛或头晕时停止。初次尝试全旋时，请在适合的场地由有经验的人陪同。内容用于动作学习，不作诊断。';

  @override
  String get ackSafety => '我已了解安全提示';

  @override
  String get enterApp => '进入 3D 动作';

  @override
  String get history => '记录';

  @override
  String get historyEmpty => '完成一次计时训练，记录会留在这里';

  @override
  String get sessionCount => '训练次数';

  @override
  String get activeMinutes => '练习分钟';

  @override
  String get lessonCount => '已练课程';

  @override
  String get incomplete => '未完成';

  @override
  String get painFlag => '记录了不适';

  @override
  String get aboutTitle => '关于 Flare';

  @override
  String get aboutBody => '观看托马斯全旋，了解各阶段的肌群作用，选择适合自己的训练并记录练习。动作、素材和训练记录都可离线使用。';

  @override
  String get privacyTitle => '本地数据与隐私';

  @override
  String get privacyBody =>
      '设置、我的计划、自评与训练记录只保存在当前设备。模型与素材来自 App 安装包；不向服务器上传。浏览器预览的数据属于当前浏览器，迁移或重装前请导出备份。';

  @override
  String get creditsTitle => '模型与素材来源';

  @override
  String get creditsBody =>
      'Snow Rig © Blender Foundation · CC BY 4.0，服饰、材质与动画已修改。Human Base Meshes · Blender Studio 与社区贡献者 · CC0。Three.js · MIT。人台色区是教学面板，不能冒充缺失的 BodyParts3D 解剖网格。训练图与品牌图由应用发行者提供。';

  @override
  String get speedLabel => '默认速度';

  @override
  String get qualityLabel => '画面质量';

  @override
  String get balanced => '均衡';

  @override
  String get battery => '省电';

  @override
  String get high => '高清';

  @override
  String get exportBackup => '复制本地备份';

  @override
  String get backupCopied => '备份已复制，请保存到自己的文件';

  @override
  String get contentDraftNote => '训练为教学建议，图示不替代逐条动作说明。';

  @override
  String get close => '关闭';

  @override
  String pausedAt(String time) {
    return '暂停于 $time 秒';
  }

  @override
  String phaseHeading(String source, String name) {
    return '$source · $name';
  }

  @override
  String get primaryShort => '主力';

  @override
  String get secondaryShort => '协同';

  @override
  String get together => '一起发力';

  @override
  String get assistMuscles => '协助发力';

  @override
  String get sceneNone => '徒手';

  @override
  String get sceneHome => '居家';

  @override
  String get sceneGym => '健身房';

  @override
  String get sceneNoneHint => '徒手，随时随地';

  @override
  String get sceneHomeHint => '弹力带、哑铃等家用器械';

  @override
  String get sceneGymHint => '器械和自由重量';

  @override
  String get chooseScene => '选一个训练场景';

  @override
  String trainGroup(String name) {
    return '练$name';
  }

  @override
  String moreCount(int count) {
    return '+$count';
  }

  @override
  String get deepMotionHint => '深层肌群 · 颜色示意所在部位';

  @override
  String get deepMusclesHint => '深层肌群 · 斜线示意所在部位';

  @override
  String get noDrillForTier => '这个肌群暂无该器械档的训练';

  @override
  String get brandEyebrow => 'FLARE';

  @override
  String get welcomeHeadline => '托马斯全旋';

  @override
  String get welcomeLine => '跟着动作，看懂每一刻哪里在发力。';

  @override
  String get startApp => '开始';

  @override
  String get welcomeFootPrefix => '继续即表示已阅读';

  @override
  String get safetySheetEyebrow => '练之前';

  @override
  String get safetySheetTitle => '三件事';

  @override
  String get safetyRule1 => '每次先热身手腕';

  @override
  String get safetyRule1Note => '先把手腕和肩胛活动开，再开始训练';

  @override
  String get safetyRule2 => '刺痛、麻木、头晕就停';

  @override
  String get safetyRule2Note => '酸可以，痛不行';

  @override
  String get safetyRule3 => '这是动作教学';

  @override
  String get safetyRule3Note => '不能替代教练、医生或康复治疗；初次全旋请有人陪同';

  @override
  String get gotIt => '我知道了';

  @override
  String get startWithAssessment => '先做入门自评';

  @override
  String get libraryHint => '按肌群找动作';

  @override
  String moreProgressHint(int count) {
    return '本周 $count 天';
  }

  @override
  String get playbackSpeed => '播放速度';

  @override
  String phaseMoment(String source) {
    return '$source · 这一刻的主力';
  }

  @override
  String othersInvolved(String names) {
    return '其他参与 · $names';
  }

  @override
  String groupCount(int count) {
    return '等 $count 组';
  }

  @override
  String get allSections => '全部部位';

  @override
  String get search => '搜索';

  @override
  String get closeSearch => '关闭搜索';

  @override
  String get clearSearch => '清空搜索';

  @override
  String get spec => '剂量';

  @override
  String get moreCuesAndSafety => '更多要点、常见错误与安全';

  @override
  String get addTodayShort => '加入今日';

  @override
  String get secondsUnit => '秒';

  @override
  String get painStopShort => '不适，停止练习';

  @override
  String get pathTitle => '学习路径';

  @override
  String continueLesson(String title) {
    return '继续 · $title';
  }

  @override
  String get allDone => '全部完成';

  @override
  String get confirmStageGates => '待确认 · 本阶段过关条件';

  @override
  String get stageGates => '阶段自评 · 自行确认';

  @override
  String get weekDays => '本周练习天数';

  @override
  String get streak => '连续天数';

  @override
  String get recent => '最近';

  @override
  String get weekdayLabels => '一,二,三,四,五,六,日';

  @override
  String get todayLabel => '今天';

  @override
  String get completed => '完成';

  @override
  String get playbackGroup => '播放';

  @override
  String get otherGroup => '其他';

  @override
  String get aboutFlare => '关于 Flare';

  @override
  String get aboutHint => '版本、来源与许可、本地数据';

  @override
  String get safetyHint => '练之前的三件事';

  @override
  String get teachingTitle => '教学说明';

  @override
  String get licenses => '开源许可';

  @override
  String minutesShort(int count) {
    return '$count 分钟';
  }

  @override
  String get lessonPhases => '相关动作阶段';

  @override
  String phasesShort(String list) {
    return '阶段 $list';
  }

  @override
  String get appearanceGroup => '外观';

  @override
  String get appearanceLabel => '主题';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get themeDark => '深色';

  @override
  String get themeLight => '浅色';

  @override
  String get sceneLoading => '正在载入 3D 动作';

  @override
  String get endSessionTitle => '结束这次练习？';

  @override
  String get endSessionBody => '已完成的部分会存为一条未完成记录。';

  @override
  String get endSessionConfirm => '结束并保存';

  @override
  String get keepTraining => '继续练';

  @override
  String get removedFromToday => '已移出今日训练';

  @override
  String get undo => '撤销';

  @override
  String get addedTodayToast => '已加入今日训练';

  @override
  String trainedOn(String day) {
    return '$day，已训练';
  }

  @override
  String notTrainedOn(String day) {
    return '$day，未训练';
  }

  @override
  String get drillDemo => '观看动作示范';

  @override
  String get demoReplay => '重播';

  @override
  String get demoSeek => '播放进度';

  @override
  String get demoSpeed => '示范速度';

  @override
  String get demoFailed => '视频暂时无法播放，请重试';

  @override
  String get demoPaused => '训练已暂停，示范也已暂停';

  @override
  String get languageLabel => '语言';

  @override
  String get languageSystem => '跟随系统';

  @override
  String get languageTitle => 'App 语言';

  @override
  String get sceneAccessibleTitle => 'Flare 托马斯全旋 3D 动作';

  @override
  String weekDayLabel(String day) {
    return '星期$day';
  }

  @override
  String get syncEffort => '肌群图';

  @override
  String get muscleMap => '肌群图';

  @override
  String get phaseMapAccessibility => '随动作阶段同步的肌群正面和背面定位图';

  @override
  String viewGroup(String group) {
    return '查看$group';
  }

  @override
  String get reviewFirstPhases => '自行回顾 09–11：后撑、移重与侧撑是否连贯';

  @override
  String get reviewFullLoop => '自行回顾整圈：换手、开腿与节奏是否连贯';

  @override
  String get wristFlexion => '腕屈';

  @override
  String get wristExtension => '腕伸';

  @override
  String get plansByAngle => '按角度';

  @override
  String get plansByMuscle => '按肌群';

  @override
  String get anglePlanLabel => '角度计划';

  @override
  String get musclePlanLabel => '肌群计划';

  @override
  String get angleSupportPlanIntro => '单手撑地、双腿打开成高 V，练稳这一下的支撑力量';

  @override
  String get deltoidsPlanIntro => '单臂承重、把身体顶在手上方，托马斯每一圈都靠它';

  @override
  String get planTrainingContent => '训练内容';

  @override
  String get planMuscleLinkHint => '点肌群看专项计划';

  @override
  String get planSpecialized => '专项计划';

  @override
  String planRestSeconds(int seconds) {
    return '休息 $seconds 秒';
  }

  @override
  String get planBodyweightSubstitution => '徒手替换';

  @override
  String get planBodyweightScene => '徒手';

  @override
  String get hubAngle => '角度';

  @override
  String get hubMuscle => '肌群';

  @override
  String hubMinutesFrom(int count) {
    return '$count 分钟起';
  }

  @override
  String get hubThreeTiers => '三档';

  @override
  String get hubPrimaryMuscles => '这一刻的主力';

  @override
  String get hubSpecializedPlan => '专项计划';

  @override
  String get hubSupportTab => '支撑';

  @override
  String get hubCoreTab => '核心';

  @override
  String get hubLegsTab => '腿部';

  @override
  String get hubStillPlanning => '还在编排';

  @override
  String get hubPlanComingSoon => '专项计划准备中';

  @override
  String hubViewNamedPlan(String name) {
    return '查看「$name」计划';
  }

  @override
  String get hubPhase09Caption => '双手撑地，开腿抬过前方';

  @override
  String get hubPhase10Caption => '从双手移重到单手';

  @override
  String get hubPhase11Caption => '单手撑起全身侧立，支撑肩最吃力。';

  @override
  String get hubPhase12Caption => '身体转向正面，双腿剪刀式换位过前。';

  @override
  String get hubPhase13Caption => '双手在身后撑地，开腿后扫';

  @override
  String get hubPhase14Caption => '换手接重，长腿向后扫';

  @override
  String get hubPhase15Caption => '换侧单手撑地，保持高 V';

  @override
  String get hubPhase16Caption => '转身朝下，双腿扫过后方';

  @override
  String get planTierBeginner => '初级';

  @override
  String get planTierIntermediate => '中级';

  @override
  String get planTierAdvanced => '高级';

  @override
  String get planVariantBeginner => '入门';

  @override
  String get planVariantPro => '专业';

  @override
  String get planActiveMuscles => '发力肌群';

  @override
  String get planExercises => '动作';

  @override
  String planDosePerSide(String dose) {
    return '$dose · 每侧';
  }

  @override
  String get planTierSummary => '初级 · 中级 · 高级';

  @override
  String get plans => '计划';

  @override
  String get plansHint => '专项练习与我的计划';

  @override
  String get plansLastSession => '上次练到';

  @override
  String get plansContinue => '继续';

  @override
  String get plansToday => '今天';

  @override
  String get plansYesterday => '昨天';

  @override
  String plansFinishedCount(int completed, int total) {
    return '$completed/$total 个动作';
  }

  @override
  String get plansNewCompactHint => '组合常练动作';

  @override
  String get plansNewEmptyHint => '把常练的动作组合起来';

  @override
  String get plansAnglesTitle => '托马斯难点角度';

  @override
  String get plansAnglesDescription => '一圈里最吃力的几下，先把它们练稳';

  @override
  String get plansMusclesTitle => '补短板肌群';

  @override
  String get plansMusclesDescription => '托马斯里负荷最大、最容易受伤的部位';

  @override
  String plansSeeAll(int count) {
    return '全部 $count 个';
  }

  @override
  String get plansOneHandSupport => '单手支撑';

  @override
  String get plansTwoHandSupport => '双手支撑';

  @override
  String get plansThreeLevels => '3 档';

  @override
  String get plansAiTitle => 'AI 定制';

  @override
  String get plansAiHint => '说出场地、时长和想练的部位，排一份专项计划';

  @override
  String get plansAiUnavailable => '暂未接入 AI';

  @override
  String get plansReady => '成套训练';

  @override
  String get plansMine => '我的计划';

  @override
  String get planNew => '新建计划';

  @override
  String get planNewHint => '把常练的动作组合起来，下次一键开始';

  @override
  String planMeta(int count, int minutes) {
    return '$count 个动作 · 约 $minutes 分钟';
  }

  @override
  String get planStart => '开始训练';

  @override
  String get planSaveAsMine => '存为我的计划';

  @override
  String get premiumCopyRoutine => '复制计划';

  @override
  String get planSaved => '已存到我的计划';

  @override
  String get planEdit => '编辑';

  @override
  String get planDelete => '删除计划';

  @override
  String get planDeleted => '已删除计划';

  @override
  String get planNameHint => '计划名称';

  @override
  String get planDefaultName => '我的训练';

  @override
  String get planAddDrills => '添加动作';

  @override
  String get planEmptyDrills => '还没有动作，先添加几个';

  @override
  String get planSave => '保存';

  @override
  String get planAddTo => '加入计划';

  @override
  String planAddedTo(String name) {
    return '已加入「$name」';
  }

  @override
  String get planNewWith => '新建计划并加入';

  @override
  String get planNext => '下一个';

  @override
  String get planSkip => '跳过';

  @override
  String get planAllDone => '这一套练完了';

  @override
  String get pickerSearchHint => '搜索动作';

  @override
  String pickerResultsCount(int count) {
    return '共 $count 个动作';
  }

  @override
  String get pickerNoResults => '没有找到相关动作';

  @override
  String pickerPrimaryMuscles(String muscles) {
    return '主练：$muscles';
  }

  @override
  String get pickerTitle => '选择动作';

  @override
  String pickerSelected(int count) {
    return '已选 $count 个';
  }

  @override
  String get planReorderHint => '拖动右侧把手调整顺序';

  @override
  String get planRemoveDrill => '移出计划';

  @override
  String get presetWarmup => '热身激活';

  @override
  String get presetWarmupLine => '手腕和肩胛先醒过来，每次练前做';

  @override
  String get presetSupport => '肩臂支撑';

  @override
  String get presetSupportLine => '撑得住、撑得稳';

  @override
  String get presetCore => '核心折叠';

  @override
  String get presetCoreLine => '髋抬得起，腿收得进';

  @override
  String get presetLegs => '腿部绕环';

  @override
  String get presetLegsLine => '腿打得开、甩得圆';

  @override
  String get presetSide => '侧撑换手';

  @override
  String get presetSideLine => '侧撑稳，换手不塌肩';

  @override
  String get presetFlare => '托马斯全链';

  @override
  String get presetFlareLine => '一次练到托马斯的主力肌群';

  @override
  String get planUpNext => '接下来';

  @override
  String planDrillCount(int count) {
    return '$count 个动作';
  }

  @override
  String get settingsHint => '外观、播放与画质';

  @override
  String get planRunEnded => '本轮训练已结束';

  @override
  String get trainerSoundOn => '开启语音和提示音';

  @override
  String get trainerSoundOff => '关闭语音和提示音';

  @override
  String get filterAction => '筛选';

  @override
  String get filterReset => '重置';

  @override
  String filterShowCount(int count) {
    return '显示 $count 个动作';
  }

  @override
  String get filterScene => '场景';

  @override
  String get filterSection => '部位';

  @override
  String get pickerAdded => '已加入';

  @override
  String get recordsStreakUnit => '天连续训练';

  @override
  String get recordsSessions => '累计次数';

  @override
  String get recordsMinutes => '累计分钟';

  @override
  String get recordsDays => '训练天数';

  @override
  String get recordsThisWeek => '本周';

  @override
  String get recordsHeatmap => '近 16 周';

  @override
  String get recordsMilestones => '里程碑';

  @override
  String milestoneDays(int count) {
    return '连续 $count 天';
  }

  @override
  String milestoneLeft(int count) {
    return '还差 $count 天';
  }

  @override
  String milestoneEarned(String date) {
    return '$date 达成';
  }

  @override
  String get milestoneLocked => '未解锁';

  @override
  String milestoneUnlocked(int count) {
    return '解锁里程碑：连续 $count 天';
  }

  @override
  String get recordsEmptyTitle => '还没有训练记录';

  @override
  String get recordsEmptyAction => '去练第一个动作';

  @override
  String get heatLess => '少';

  @override
  String get heatMore => '多';

  @override
  String pickerAddCount(int count) {
    return '添加 $count 个动作';
  }

  @override
  String libraryDose(int sets, String amount) {
    return '$sets 组 × $amount';
  }

  @override
  String get planEquipmentNeeded => '需要：';

  @override
  String planEquipmentNameForId(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'mat': '瑜伽垫',
      'chair': '椅子',
      'band': '弹力带',
      'dumbbell': '哑铃',
      'wall': '墙',
      'cable': '绳索训练机',
      'block': '瑜伽砖',
      'pullup_bar': '单杠',
      'parallettes': '俯卧撑架',
      'dip_bars': '双杠',
      'slider': '滑盘',
      'rings': '吊环',
      'landmine': '地雷杆',
      'swiss_ball': '健身球',
      'roman_chair': '罗马椅',
      'kettlebell': '壶铃',
      'reverse_hyper': '反向挺身机',
      'ghd': '臀腿训练器',
      'hip_abductor_machine': '髋外展机',
      'leg_extension_machine': '腿屈伸机',
      'foam_roller': '泡沫轴',
      'towel': '毛巾',
      'doorframe': '门框',
      'bench': '训练凳',
      'barbell': '杠铃',
      'clamp_pad': '夹垫',
      'door_anchor': '门锚',
      'ankle_strap': '脚踝绑带',
      'countertop': '稳固台面',
      'ab_wheel': '健腹轮',
      'stable_table': '稳固桌子',
      'sofa_bed_anchor': '稳固沙发或床的固定点',
      'stairs': '台阶',
      'table': '桌子或台面',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get warmupCooldownHeading => '练前练后';

  @override
  String get preWorkoutWarmup => '练前热身';

  @override
  String get warmupStretch => '练前拉伸';

  @override
  String get warmupActivation => '肌群激活';

  @override
  String get noWarmupDrills => '暂无可用的热身动作';

  @override
  String get postWorkoutStretch => '练后';

  @override
  String preWorkoutWarmupPrompt(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '还没热身？先做 $minutesString 分钟';
  }

  @override
  String planCirclesInBothDirections(int count) {
    return '每侧顺逆各 $count 圈';
  }

  @override
  String get planCircleClockwise => '顺时针';

  @override
  String get planCircleCounterclockwise => '逆时针';

  @override
  String planPeakHold(int seconds) {
    return '顶峰停 $seconds 秒';
  }

  @override
  String get continuePostWorkoutStretch => '接着做练后';

  @override
  String get cooldownPlanCardSubtitle => '初／中／高 · 徒手';

  @override
  String get cooldownStrengtheningHeading => 'A 专项补强';

  @override
  String get cooldownStretchHeading => 'B 全身拉伸';

  @override
  String get skipCooldownStrengthening => '跳过补强，直接全身拉伸';

  @override
  String get cooldownStrengtheningAdvice => '建议每周 2–3 次、隔天做；当天已练上肢力量或手腕发酸请直接跳过';

  @override
  String cooldownStrengtheningRounds(int rounds) {
    return '$rounds 轮';
  }

  @override
  String cooldownStrengtheningRest(int seconds, int roundSeconds) {
    return '动作间休息 $seconds 秒 · 轮间休息 $roundSeconds 秒';
  }

  @override
  String cooldownSecondsRange(int min, int max) {
    return '$min–$max 秒';
  }

  @override
  String cooldownRepsRange(int min, int max) {
    return '$min–$max 次';
  }

  @override
  String cooldownRepsPerPosition(int reps) {
    return '各 $reps 次';
  }

  @override
  String cooldownPnfSeconds(int seconds) {
    return 'PNF $seconds 秒';
  }

  @override
  String bodyweightPlanMinutes(int minutes) {
    return '$minutes 分钟 · 徒手';
  }

  @override
  String get temporaryPlanDemo => '临时示范';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get premiumPreviewBadge => 'FLARE PRO';

  @override
  String get premiumPreviewSubscribe => '解鎖 Flare 會員';

  @override
  String get premiumPreviewFooter => '開通後 · 訓練、記錄、自訂計畫全部可用';

  @override
  String get premiumPreviewBenefitStreak => '連續天數';

  @override
  String get premiumPreviewBenefitMilestones => '里程碑';

  @override
  String get premiumPreviewBenefitDuration => '訓練時長';

  @override
  String get premiumPreviewBenefitActions => '自選動作';

  @override
  String get premiumPreviewBenefitSets => '自由組數';

  @override
  String get premiumPreviewBenefitSaves => '無限儲存';

  @override
  String get premiumPreviewBenefitVoice => '語音計時';

  @override
  String get premiumPreviewBenefitDemos => '動作示範';

  @override
  String get premiumPreviewBenefitLogging => '自動記錄';

  @override
  String get premiumPreviewRecordsTitle => '記錄每一次訓練';

  @override
  String get premiumPreviewRecordsHighlight => '每一次';

  @override
  String get premiumPreviewRecordsDescription => '自動儲存時長、連續天數和里程碑，進步一目了然。';

  @override
  String get premiumPreviewPlanEditorTitle => '組合你自己的計畫';

  @override
  String get premiumPreviewPlanEditorHighlight => '自己';

  @override
  String get premiumPreviewPlanEditorDescription => '自由挑選動作、調整組數，儲存成你的專屬計畫。';

  @override
  String get premiumPreviewTrainingTitle => '跟著練，每組都算數';

  @override
  String get premiumPreviewTrainingHighlight => '每組';

  @override
  String get premiumPreviewTrainingDescription => '全程語音計時與動作示範，練完自動記錄。';

  @override
  String premiumConditionalTrial(int days) {
    return '符合資格可免費試用 $days 天';
  }

  @override
  String premiumSubscribeAt(String price) {
    return '訂閱 $price';
  }

  @override
  String premiumTrialOffer(int days) {
    return '$days 天免費試用';
  }

  @override
  String premiumPlanSummary(int count) {
    return '$count 套計畫，托馬斯每個難點都有專項練法';
  }

  @override
  String get premiumAngleCount => '難點角度';

  @override
  String get premiumMuscleCount => '肌群專項';

  @override
  String get premiumLevelCount => '難度級別';

  @override
  String get premiumVoiceTitle => '跟練語音與 3D 示範';

  @override
  String get premiumVoiceDescription => '全程提示次數、換邊與休息';

  @override
  String get premiumCustomDescription => '把常練動作組合成自己的計畫';

  @override
  String get premiumPerYear => '/年';

  @override
  String get premiumPerMonth => '/月';

  @override
  String premiumStoreOffline(String store) {
    return '暫未連上 $store，價格以商店顯示為準';
  }

  @override
  String premiumStoreRetryFailed(String store) {
    return '仍未連上 $store，請稍後重試';
  }

  @override
  String premiumTrialRenewal(String price, String store) {
    return '試用結束後 $price 自動續訂，可隨時在 $store 取消';
  }

  @override
  String premiumPaidRenewal(String price, String store) {
    return '$price 自動續訂，可隨時在 $store 取消';
  }

  @override
  String premiumStoreRenewal(String store) {
    return '訂閱將自動續訂，可在 $store 取消';
  }

  @override
  String get premiumTitle => '解鎖 Flare 會員';

  @override
  String get premiumSubtitle => '打造屬於你的訓練';

  @override
  String get premiumAiCoach => '全部訓練計畫隨時開練';

  @override
  String get premiumAiPlans => '角度計畫與肌群計畫，初中高三級';

  @override
  String get premiumCustomWorkouts => '無限自訂訓練組';

  @override
  String get premiumMonthly => '月付';

  @override
  String get premiumYearly => '年付';

  @override
  String premiumMonthlyEstimate(String price) {
    return '約 $price/月';
  }

  @override
  String premiumSavings(int percent) {
    return '省 $percent%';
  }

  @override
  String premiumTrial(int days) {
    return '免費試用 $days 天';
  }

  @override
  String get premiumSubscribe => '訂閱';

  @override
  String get premiumDisclosure => '訂閱會自動續訂，可隨時在 Google Play 取消。在試用結束前取消就不會扣費。';

  @override
  String get premiumRestore => '恢復購買';

  @override
  String get premiumTerms => '服務條款';

  @override
  String get premiumPrivacy => '隱私權政策';

  @override
  String get premiumStatus => 'Flare 會員';

  @override
  String get premiumActive => '會員有效';

  @override
  String get premiumInactive => '未開通會員';

  @override
  String get premiumManage => '管理訂閱';

  @override
  String get premiumUnavailable => '暫時無法連線至商店，請再試一次。';

  @override
  String get premiumInviteEntry => '輸入邀請碼';

  @override
  String get premiumInviteRedeem => '兌換';

  @override
  String premiumInviteActive(String date) {
    return '邀請試用 · $date 到期';
  }

  @override
  String get premiumInviteFree => '免費試用，不會自動續訂。';

  @override
  String get premiumInviteInvalid => '此邀請碼無法使用。';

  @override
  String get premiumInviteAlreadyUsed => '你已兌換過此邀請碼。';

  @override
  String get premiumInvitePending => '正在處理你的邀請，請稍後用同一個邀請碼再試一次。';

  @override
  String get premiumInviteRateLimited => '嘗試次數過多，請稍後再試。';

  @override
  String get premiumInviteUnavailable => '暫時無法兌換邀請碼，請稍後再試。';

  @override
  String get premiumRestoreEmpty => '找不到有效的訂閱。';

  @override
  String premiumQuota(int limit) {
    return '今日 AI 次數已用完（$limit 次），明天再來。';
  }

  @override
  String get premiumRateLimit => '請求過於頻繁，請稍後再試。';

  @override
  String get premiumAiDisclaimer => 'AI 建議僅供參考，非醫療建議。';

  @override
  String get actorBodyLabel => '托馬斯形象';

  @override
  String get actorBodyOriginal => '卡通教練';

  @override
  String get actorBodyTraining => '訓練人台';

  @override
  String get actorBodyShadow => '夜影';

  @override
  String get actorBodyChrome => '銀翼';

  @override
  String get actorBodyStreet => '街頭';

  @override
  String get actorBodyRobot => '機甲';

  @override
  String get actorBodyCyber => '賽博銀';

  @override
  String get appName => 'Flare 托馬斯';

  @override
  String get flareStraightLegs => '托馬斯（雙腿伸直）';

  @override
  String get tagline => '看懂動作，練好每一步';

  @override
  String get watch => '動作';

  @override
  String get library => '訓練';

  @override
  String get path => '路徑';

  @override
  String get progress => '記錄';

  @override
  String get settings => '設置';

  @override
  String get motionBrand => 'Flare · 托馬斯助理';

  @override
  String get more => '更多';

  @override
  String get timeline => '動作時間軸';

  @override
  String get phaseLabel => '動作階段';

  @override
  String get viewLabel => '鏡頭';

  @override
  String get switchToMuscles => '切換到直立肌群人體';

  @override
  String get switchToMotion => '切換到托馬斯動作';

  @override
  String get fullLoop => '完整循環 · 8 個階段';

  @override
  String get practiceLoop => '循環當前階段';

  @override
  String get restoreLoop => '恢復整圈';

  @override
  String get play => '播放';

  @override
  String get pause => '暫停';

  @override
  String get resume => '繼續';

  @override
  String get resetView => '復位鏡頭';

  @override
  String get front => '正面';

  @override
  String get back => '背面';

  @override
  String get goBack => '返回';

  @override
  String get side => '側面';

  @override
  String get homeGoToTraining => '前往訓練';

  @override
  String get loadingScene => '正在準備 3D 動作…';

  @override
  String get sceneFailed => '3D 暫時無法顯示，請重新打開動作頁';

  @override
  String get retry => '重試';

  @override
  String get muscles => '本階段肌群';

  @override
  String get primary => '主要作用';

  @override
  String get secondary => '協同作用';

  @override
  String get teachingNote => '色區是教學位置示意，不代表肌電、肌力或真實肌肉邊界。';

  @override
  String get deepNote => '深層肌群用斜線表示所在部位。';

  @override
  String get deepMotionNote => '深層肌群高亮表示所在部位。';

  @override
  String get bothSides => '雙側';

  @override
  String get leftSide => '左側';

  @override
  String get rightSide => '右側';

  @override
  String get whyHere => '在這一階段做什么';

  @override
  String get relatedDrills => '針對性訓練';

  @override
  String get sourceNote => '模型與教學位置說明';

  @override
  String get returnToMotion => '返回同一幀';

  @override
  String get addToday => '加入今日訓練';

  @override
  String get addedToday => '已加入今日訓練';

  @override
  String get tierA => 'A 徒手';

  @override
  String get tierB => 'B 居家器材';

  @override
  String get tierC => 'C 健身房';

  @override
  String get all => '全部';

  @override
  String get supportSection => '肩臂支撐';

  @override
  String get coreSection => '核心協調';

  @override
  String get legsSection => '髖腿擺動';

  @override
  String get searchDrills => '搜尋訓練或肌群';

  @override
  String get libraryCount => '51 個訓練 · 17 個肌群';

  @override
  String get noResults => '沒有匹配的訓練，試試其他關鍵詞';

  @override
  String get illustration => '動作示意圖';

  @override
  String get dose => '組次與時間';

  @override
  String get equipment => '器械';

  @override
  String get cues => '動作要點';

  @override
  String get mistake => '常見錯誤';

  @override
  String get drillWhy => '為什么練它';

  @override
  String get safety => '安全提示';

  @override
  String get startTimer => '開始訓練';

  @override
  String get today => '今日訓練';

  @override
  String get todayEmpty => '從肌群詳解或訓練庫加入，組成今天的練習';

  @override
  String get remove => '移出今日訓練';

  @override
  String get clearMuscleFilter => '清除肌群篩選';

  @override
  String get countdown => '準備';

  @override
  String get work => '練習中';

  @override
  String get rest => '組間休息';

  @override
  String get switchSide => '換另一側';

  @override
  String get finished => '本次訓練完成';

  @override
  String get abandoned => '本次已結束';

  @override
  String get paused => '已暫停';

  @override
  String get start => '開始';

  @override
  String get completeSet => '本組完成';

  @override
  String get skipRest => '結束休息';

  @override
  String get addRest => '+15 秒休息';

  @override
  String get saved => '已保存在本機';

  @override
  String get saving => '正在保存…';

  @override
  String get saveFailed => '保存未完成，記錄仍在本次會話中，請重試';

  @override
  String get storageReadFailed => '本地記錄暫時無法讀取，原數據已保留';

  @override
  String get done => '完成';

  @override
  String get manualMode => '按原訓練說明完成，再手動確認本組';

  @override
  String get backgroundPause => '切到后臺時練習會暫停；回來后點繼續';

  @override
  String setsLabel(int current, int total) {
    return '第 $current / $total 組';
  }

  @override
  String countLabel(int count) {
    return '$count 次';
  }

  @override
  String secondsLabel(int seconds) {
    return '$seconds 秒';
  }

  @override
  String stageLabel(int stage) {
    return '階段 $stage';
  }

  @override
  String get courseDraft => '學習路徑草案 · 18 課。課程與自評門檻尚待教練審核，不自動判斷你已掌握動作。';

  @override
  String get locked => '完成前一階段課程與自評后開啟';

  @override
  String get current => '當前階段';

  @override
  String get passed => '已完成';

  @override
  String get lessons => '課程';

  @override
  String get gate => '階段自評';

  @override
  String get selfReport => '自行確認，不是 AI 測評';

  @override
  String get confirmGate => '我已在無痛情況下完成';

  @override
  String get markLesson => '標記本課已練習';

  @override
  String get lessonCompleted => '本課已記錄';

  @override
  String get watchPhases => '觀看相關動作';

  @override
  String get suggestedDrills => '本課練習';

  @override
  String get assessment => '入門自評';

  @override
  String get assessmentNote => '按最近一次實際表現選擇，只用于安排起點。手腕不適從階段 1 開始；結果不是能力或醫療評估。';

  @override
  String get wristTest => '手腕伸展';

  @override
  String get compressionTest => '直腿抬腿';

  @override
  String get supportTest => 'L-sit';

  @override
  String get dipsTest => '受控臂屈伸次數';

  @override
  String get hipTest => '跨坐開胯';

  @override
  String get dipsGrade1 => '0–3 次 · 入門';

  @override
  String get dipsGrade2 => '4–7 次 · 基礎';

  @override
  String get dipsGrade3 => '8–12 次 · 良好';

  @override
  String get dipsGrade4 => '13 次以上 · 優秀';

  @override
  String get grade1 => '尚未完成 / 有不適';

  @override
  String get grade2 => '可以完成基礎練習';

  @override
  String get grade3 => '穩定完成，仍需鞏固';

  @override
  String get grade4 => '輕松完成，準備進階';

  @override
  String get gradeShort1 => '未完成';

  @override
  String get gradeShort2 => '能完成';

  @override
  String get gradeShort3 => '較穩定';

  @override
  String get gradeShort4 => '很輕松';

  @override
  String get dipsShort1 => '0–3';

  @override
  String get dipsShort2 => '4–7';

  @override
  String get dipsShort3 => '8–12';

  @override
  String get dipsShort4 => '13+';

  @override
  String get saveAssessment => '保存自評起點';

  @override
  String get skipAssessment => '從基礎開始';

  @override
  String get assessmentSaved => '自評已保存在本機';

  @override
  String get welcomeTitle => '把一整圈，拆成看得懂的每一步';

  @override
  String get welcomeBody => '旋轉真實 3D，暫停選肌群，再進入對應練習。所有動作、圖示與紀錄都在本機，離線也能使用。';

  @override
  String get welcomeStep1 => '看 · 慢放與八階段';

  @override
  String get welcomeStep2 => '懂 · 同一姿態的肌群作用';

  @override
  String get welcomeStep3 => '練 · 組次計時與本地記錄';

  @override
  String get safetyBody =>
      '先熱身手腕和肩部。按自己的能力練習，出現疼痛或頭暈時停止。初次嘗試全旋時，請在適合的場地由有經驗的人陪同。內容用于動作學習，不作診斷。';

  @override
  String get ackSafety => '我已了解安全提醒';

  @override
  String get enterApp => '進入 3D 動作';

  @override
  String get history => '記錄';

  @override
  String get historyEmpty => '完成一次計時訓練，記錄會留在這里';

  @override
  String get sessionCount => '訓練次數';

  @override
  String get activeMinutes => '練習分鐘';

  @override
  String get lessonCount => '已練課程';

  @override
  String get incomplete => '未完成';

  @override
  String get painFlag => '記錄了不適';

  @override
  String get aboutTitle => '關于 Flare';

  @override
  String get aboutBody =>
      '本地開發版 1.0.0。觀看托馬斯全旋，了解各階段的肌群作用，選擇適合自己的訓練并記錄練習。動作、素材和訓練記錄都可離線使用。';

  @override
  String get privacyTitle => '本地數據與隱私';

  @override
  String get privacyBody =>
      '設置、我的計劃、自評與訓練記錄只保存在當前設備。模型與素材來自 App 安裝包；不向服務器上傳。瀏覽器預覽的數據屬于當前瀏覽器，遷移或重裝前請導出備份。';

  @override
  String get creditsTitle => '模型與素材來源';

  @override
  String get creditsBody =>
      'Snow Rig © Blender Foundation · CC BY 4.0，服飾、材質與動畫已修改。Human Base Meshes · Blender Studio 與社區貢獻者 · CC0。Three.js · MIT。人臺色區是教學面板，不能冒充缺失的 BodyParts3D 解剖網格。訓練圖與品牌圖由用戶提供的素材包提供，發布前需補齊授權核對。';

  @override
  String get speedLabel => '預設速度';

  @override
  String get qualityLabel => '畫面質量';

  @override
  String get balanced => '均衡';

  @override
  String get battery => '省電';

  @override
  String get high => '高清';

  @override
  String get exportBackup => '復制本地備份';

  @override
  String get backupCopied => '備份已復制，請保存到自己的文件';

  @override
  String get contentDraftNote => '訓練為教學建議，圖示不替代逐條動作說明。';

  @override
  String get close => '關閉';

  @override
  String pausedAt(String time) {
    return '暫停于 $time 秒';
  }

  @override
  String phaseHeading(String source, String name) {
    return '$source · $name';
  }

  @override
  String get primaryShort => '主力';

  @override
  String get secondaryShort => '協同';

  @override
  String get together => '一起發力';

  @override
  String get assistMuscles => '協助發力';

  @override
  String get sceneNone => '徒手';

  @override
  String get sceneHome => '居家';

  @override
  String get sceneGym => '健身房';

  @override
  String get sceneNoneHint => '徒手，隨時隨地';

  @override
  String get sceneHomeHint => '彈力帶、啞鈴等居家器材';

  @override
  String get sceneGymHint => '器械和自由重量';

  @override
  String get chooseScene => '選一個訓練場景';

  @override
  String trainGroup(String name) {
    return '練$name';
  }

  @override
  String moreCount(int count) {
    return '+$count';
  }

  @override
  String get deepMotionHint => '深層肌群 · 顏色示意所在部位';

  @override
  String get deepMusclesHint => '深層肌群 · 斜線示意所在部位';

  @override
  String get noDrillForTier => '這個肌群暫無該器械檔的訓練';

  @override
  String get brandEyebrow => 'FLARE';

  @override
  String get welcomeHeadline => '托馬斯全旋';

  @override
  String get welcomeLine => '跟著動作，看懂每一刻哪里在發力。';

  @override
  String get startApp => '開始';

  @override
  String get welcomeFootPrefix => '繼續即表示已閱讀';

  @override
  String get safetySheetEyebrow => '練之前';

  @override
  String get safetySheetTitle => '三件事';

  @override
  String get safetyRule1 => '每次先熱身手腕';

  @override
  String get safetyRule1Note => '先活動手腕和肩胛，再開始訓練';

  @override
  String get safetyRule2 => '刺痛、麻木、頭暈就停';

  @override
  String get safetyRule2Note => '酸可以，痛不行';

  @override
  String get safetyRule3 => '這是動作教學';

  @override
  String get safetyRule3Note => '不能替代教練、醫生或康復治療；初次全旋請有人陪同';

  @override
  String get gotIt => '我知道了';

  @override
  String get startWithAssessment => '先做入門自評';

  @override
  String get libraryHint => '按肌群找動作';

  @override
  String moreProgressHint(int count) {
    return '本周 $count 天';
  }

  @override
  String get playbackSpeed => '播放速度';

  @override
  String phaseMoment(String source) {
    return '$source · 這一刻的主力';
  }

  @override
  String othersInvolved(String names) {
    return '其他參與 · $names';
  }

  @override
  String groupCount(int count) {
    return '等 $count 組';
  }

  @override
  String get allSections => '全部部位';

  @override
  String get search => '搜索';

  @override
  String get closeSearch => '關閉搜索';

  @override
  String get clearSearch => '清空搜索';

  @override
  String get spec => '劑量';

  @override
  String get moreCuesAndSafety => '更多要點、常見錯誤與安全';

  @override
  String get addTodayShort => '加入今日';

  @override
  String get secondsUnit => '秒';

  @override
  String get painStopShort => '不適，停止練習';

  @override
  String get pathTitle => '學習路徑';

  @override
  String continueLesson(String title) {
    return '繼續 · $title';
  }

  @override
  String get allDone => '全部完成';

  @override
  String get confirmStageGates => '待確認 · 本階段過關條件';

  @override
  String get stageGates => '階段自評 · 自行確認';

  @override
  String get weekDays => '本周練習天數';

  @override
  String get streak => '連續天數';

  @override
  String get recent => '最近';

  @override
  String get weekdayLabels => '一,二,三,四,五,六,日';

  @override
  String get todayLabel => '今天';

  @override
  String get completed => '完成';

  @override
  String get playbackGroup => '播放';

  @override
  String get otherGroup => '其他';

  @override
  String get aboutFlare => '關于 Flare';

  @override
  String get aboutHint => '版本、來源與許可、本地數據';

  @override
  String get safetyHint => '練之前的三件事';

  @override
  String get teachingTitle => '教學說明';

  @override
  String get licenses => '開源許可';

  @override
  String minutesShort(int count) {
    return '$count 分鐘';
  }

  @override
  String get lessonPhases => '相關動作階段';

  @override
  String phasesShort(String list) {
    return '階段 $list';
  }

  @override
  String get appearanceGroup => '外觀';

  @override
  String get appearanceLabel => '主題';

  @override
  String get themeSystem => '跟隨系統';

  @override
  String get themeDark => '深色';

  @override
  String get themeLight => '淺色';

  @override
  String get sceneLoading => '正在載入 3D 動作';

  @override
  String get endSessionTitle => '結束這次練習？';

  @override
  String get endSessionBody => '已完成的部分會存為一條未完成記錄。';

  @override
  String get endSessionConfirm => '結束並儲存';

  @override
  String get keepTraining => '繼續練';

  @override
  String get removedFromToday => '已移出今日訓練';

  @override
  String get undo => '撤銷';

  @override
  String get addedTodayToast => '已加入今日訓練';

  @override
  String trainedOn(String day) {
    return '$day，已訓練';
  }

  @override
  String notTrainedOn(String day) {
    return '$day，未訓練';
  }

  @override
  String get drillDemo => '觀看動作示範';

  @override
  String get demoReplay => '重播';

  @override
  String get demoSeek => '播放進度';

  @override
  String get demoSpeed => '示范速度';

  @override
  String get demoFailed => '視頻暫時無法播放，請重試';

  @override
  String get demoPaused => '訓練已暫停，示范也已暫停';

  @override
  String get languageLabel => '語言';

  @override
  String get languageSystem => '跟隨系統';

  @override
  String get languageTitle => 'App 語言';

  @override
  String get sceneAccessibleTitle => 'Flare 托馬斯全旋 3D 動作';

  @override
  String weekDayLabel(String day) {
    return '星期$day';
  }

  @override
  String get syncEffort => '肌群圖';

  @override
  String get muscleMap => '肌群圖';

  @override
  String get phaseMapAccessibility => '隨動作階段同步的肌群正面和背面定位圖';

  @override
  String viewGroup(String group) {
    return '查看$group';
  }

  @override
  String get reviewFirstPhases => '自行回顧 09–11：後撐、移重與側撐是否連貫';

  @override
  String get reviewFullLoop => '自行回顧整圈：換手、開腿與節奏是否連貫';

  @override
  String get wristFlexion => '腕屈';

  @override
  String get wristExtension => '腕伸';

  @override
  String get plansByAngle => '按角度';

  @override
  String get plansByMuscle => '按肌群';

  @override
  String get anglePlanLabel => '角度計畫';

  @override
  String get musclePlanLabel => '肌群計畫';

  @override
  String get angleSupportPlanIntro => '單手撐地、雙腿打開成高 V，練穩這一下的支撐力量';

  @override
  String get deltoidsPlanIntro => '單臂承重、把身體頂在手上方，托馬斯每一圈都靠它';

  @override
  String get planTrainingContent => '訓練內容';

  @override
  String get planMuscleLinkHint => '點肌群看專項計畫';

  @override
  String get planSpecialized => '專項計畫';

  @override
  String planRestSeconds(int seconds) {
    return '休息 $seconds 秒';
  }

  @override
  String get planBodyweightSubstitution => '徒手替換';

  @override
  String get planBodyweightScene => '徒手';

  @override
  String get hubAngle => '角度';

  @override
  String get hubMuscle => '肌群';

  @override
  String hubMinutesFrom(int count) {
    return '$count 分鐘起';
  }

  @override
  String get hubThreeTiers => '三檔';

  @override
  String get hubPrimaryMuscles => '這一刻的主力';

  @override
  String get hubSpecializedPlan => '專項計畫';

  @override
  String get hubSupportTab => '支撐';

  @override
  String get hubCoreTab => '核心';

  @override
  String get hubLegsTab => '腿部';

  @override
  String get hubStillPlanning => '仍在編排';

  @override
  String get hubPlanComingSoon => '專項計畫準備中';

  @override
  String hubViewNamedPlan(String name) {
    return '查看「$name」計畫';
  }

  @override
  String get hubPhase09Caption => '雙手撐地，開腿抬過前方';

  @override
  String get hubPhase10Caption => '從雙手移重到單手';

  @override
  String get hubPhase11Caption => '單手撐起全身側立，支撐肩最吃力。';

  @override
  String get hubPhase12Caption => '身體轉向正面，雙腿剪刀式換位過前。';

  @override
  String get hubPhase13Caption => '雙手在身後撐地，開腿後掃';

  @override
  String get hubPhase14Caption => '換手接重，長腿向後掃';

  @override
  String get hubPhase15Caption => '換側單手撐地，保持高 V';

  @override
  String get hubPhase16Caption => '轉身朝下，雙腿掃過後方';

  @override
  String get planTierBeginner => '初級';

  @override
  String get planTierIntermediate => '中級';

  @override
  String get planTierAdvanced => '高級';

  @override
  String get planVariantBeginner => '入門';

  @override
  String get planVariantPro => '專業';

  @override
  String get planActiveMuscles => '發力肌群';

  @override
  String get planExercises => '動作';

  @override
  String planDosePerSide(String dose) {
    return '$dose · 每側';
  }

  @override
  String get planTierSummary => '初級 · 中級 · 高級';

  @override
  String get plans => '計畫';

  @override
  String get plansHint => '專項練習與我的計畫';

  @override
  String get plansLastSession => '上次練到';

  @override
  String get plansContinue => '繼續';

  @override
  String get plansToday => '今天';

  @override
  String get plansYesterday => '昨天';

  @override
  String plansFinishedCount(int completed, int total) {
    return '$completed/$total 個動作';
  }

  @override
  String get plansNewCompactHint => '組合常練動作';

  @override
  String get plansNewEmptyHint => '把常練的動作組合起來';

  @override
  String get plansAnglesTitle => '托馬斯難點角度';

  @override
  String get plansAnglesDescription => '一圈裡最吃力的幾下，先把它們練穩';

  @override
  String get plansMusclesTitle => '補短板肌群';

  @override
  String get plansMusclesDescription => '托馬斯裡負荷最大、最容易受傷的部位';

  @override
  String plansSeeAll(int count) {
    return '全部 $count 個';
  }

  @override
  String get plansOneHandSupport => '單手支撐';

  @override
  String get plansTwoHandSupport => '雙手支撐';

  @override
  String get plansThreeLevels => '3 檔';

  @override
  String get plansAiTitle => 'AI 自訂';

  @override
  String get plansAiHint => '說出場地、時長和想練的部位，安排一份專項計畫';

  @override
  String get plansAiUnavailable => '尚未接入 AI';

  @override
  String get plansReady => '成套訓練';

  @override
  String get plansMine => '我的計畫';

  @override
  String get planNew => '新增計畫';

  @override
  String get planNewHint => '把常練的動作組合起來，下次一鍵開始';

  @override
  String planMeta(int count, int minutes) {
    return '$count 個動作 · 約 $minutes 分鐘';
  }

  @override
  String get planStart => '開始訓練';

  @override
  String get planSaveAsMine => '存為我的計畫';

  @override
  String get premiumCopyRoutine => '複製計畫';

  @override
  String get planSaved => '已存到我的計畫';

  @override
  String get planEdit => '編輯';

  @override
  String get planDelete => '刪除計畫';

  @override
  String get planDeleted => '已刪除計畫';

  @override
  String get planNameHint => '計畫名稱';

  @override
  String get planDefaultName => '我的訓練';

  @override
  String get planAddDrills => '新增動作';

  @override
  String get planEmptyDrills => '還沒有動作，先新增幾個';

  @override
  String get planSave => '儲存';

  @override
  String get planAddTo => '加入計畫';

  @override
  String planAddedTo(String name) {
    return '已加入「$name」';
  }

  @override
  String get planNewWith => '新增計畫並加入';

  @override
  String get planNext => '下一個';

  @override
  String get planSkip => '略過';

  @override
  String get planAllDone => '這一套練完了';

  @override
  String get pickerSearchHint => '搜尋動作';

  @override
  String pickerResultsCount(int count) {
    return '共 $count 個動作';
  }

  @override
  String get pickerNoResults => '沒有找到相關動作';

  @override
  String pickerPrimaryMuscles(String muscles) {
    return '主練：$muscles';
  }

  @override
  String get pickerTitle => '選擇動作';

  @override
  String pickerSelected(int count) {
    return '已選 $count 個';
  }

  @override
  String get planReorderHint => '拖動右側把手調整順序';

  @override
  String get planRemoveDrill => '移出計畫';

  @override
  String get presetWarmup => '熱身啟動';

  @override
  String get presetWarmupLine => '手腕和肩胛先醒過來，每次練前做';

  @override
  String get presetSupport => '肩臂支撐';

  @override
  String get presetSupportLine => '撐得住、撐得穩';

  @override
  String get presetCore => '核心摺疊';

  @override
  String get presetCoreLine => '髖抬得起，腿收得進';

  @override
  String get presetLegs => '腿部繞環';

  @override
  String get presetLegsLine => '腿打得開、甩得圓';

  @override
  String get presetSide => '側撐換手';

  @override
  String get presetSideLine => '側撐穩，換手不塌肩';

  @override
  String get presetFlare => '托馬斯全鏈';

  @override
  String get presetFlareLine => '一次練到托馬斯的主力肌群';

  @override
  String get planUpNext => '接下來';

  @override
  String planDrillCount(int count) {
    return '$count 個動作';
  }

  @override
  String get settingsHint => '外觀、播放與畫質';

  @override
  String get planRunEnded => '本輪訓練已結束';

  @override
  String get trainerSoundOn => '開啟語音和提示音';

  @override
  String get trainerSoundOff => '關閉語音和提示音';

  @override
  String get filterAction => '篩選';

  @override
  String get filterReset => '重設';

  @override
  String filterShowCount(int count) {
    return '顯示 $count 個動作';
  }

  @override
  String get filterScene => '場景';

  @override
  String get filterSection => '部位';

  @override
  String get pickerAdded => '已加入';

  @override
  String get recordsStreakUnit => '天連續訓練';

  @override
  String get recordsSessions => '累計次數';

  @override
  String get recordsMinutes => '累計分鐘';

  @override
  String get recordsDays => '訓練天數';

  @override
  String get recordsThisWeek => '本週';

  @override
  String get recordsHeatmap => '近 16 週';

  @override
  String get recordsMilestones => '里程碑';

  @override
  String milestoneDays(int count) {
    return '連續 $count 天';
  }

  @override
  String milestoneLeft(int count) {
    return '還差 $count 天';
  }

  @override
  String milestoneEarned(String date) {
    return '$date 達成';
  }

  @override
  String get milestoneLocked => '未解鎖';

  @override
  String milestoneUnlocked(int count) {
    return '解鎖里程碑：連續 $count 天';
  }

  @override
  String get recordsEmptyTitle => '還沒有訓練記錄';

  @override
  String get recordsEmptyAction => '去練第一個動作';

  @override
  String get heatLess => '少';

  @override
  String get heatMore => '多';

  @override
  String pickerAddCount(int count) {
    return '新增 $count 個動作';
  }

  @override
  String libraryDose(int sets, String amount) {
    return '$sets 組 × $amount';
  }

  @override
  String get planEquipmentNeeded => '需要：';

  @override
  String planEquipmentNameForId(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'mat': '瑜伽墊',
      'chair': '椅子',
      'band': '彈力帶',
      'dumbbell': '啞鈴',
      'wall': '牆',
      'cable': '滑輪訓練機',
      'block': '瑜伽磚',
      'pullup_bar': '單槓',
      'parallettes': '伏地挺身架',
      'dip_bars': '雙槓',
      'slider': '滑盤',
      'rings': '吊環',
      'landmine': '地雷管',
      'swiss_ball': '健身球',
      'roman_chair': '羅馬椅',
      'kettlebell': '壺鈴',
      'reverse_hyper': '反向挺身機',
      'ghd': '臀腿訓練器',
      'hip_abductor_machine': '髖外展機',
      'leg_extension_machine': '腿屈伸機',
      'foam_roller': '滾筒',
      'towel': '毛巾',
      'doorframe': '門框',
      'bench': '訓練椅',
      'barbell': '槓鈴',
      'clamp_pad': '夾墊',
      'door_anchor': '門錨',
      'ankle_strap': '腳踝綁帶',
      'countertop': '穩固檯面',
      'ab_wheel': '健腹輪',
      'stable_table': '穩固桌子',
      'sofa_bed_anchor': '穩固沙發或床的固定點',
      'stairs': '台階',
      'table': '桌子或檯面',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get warmupCooldownHeading => '練前練後';

  @override
  String get preWorkoutWarmup => '練前熱身';

  @override
  String get warmupStretch => '練前伸展';

  @override
  String get warmupActivation => '肌群啟動';

  @override
  String get noWarmupDrills => '目前沒有可用的熱身動作';

  @override
  String get postWorkoutStretch => '練後';

  @override
  String preWorkoutWarmupPrompt(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '還沒熱身？先做 $minutesString 分鐘';
  }

  @override
  String planCirclesInBothDirections(int count) {
    return '每側順逆各 $count 圈';
  }

  @override
  String get planCircleClockwise => '順時針';

  @override
  String get planCircleCounterclockwise => '逆時針';

  @override
  String planPeakHold(int seconds) {
    return '頂峰停 $seconds 秒';
  }

  @override
  String get continuePostWorkoutStretch => '接著做練後';

  @override
  String get cooldownPlanCardSubtitle => '初／中／高 · 徒手';

  @override
  String get cooldownStrengtheningHeading => 'A 專項補強';

  @override
  String get cooldownStretchHeading => 'B 全身伸展';

  @override
  String get skipCooldownStrengthening => '跳過補強，直接全身伸展';

  @override
  String get cooldownStrengtheningAdvice => '建議每週 2–3 次、隔天做；當天已練上肢力量或手腕發痠請直接跳過';

  @override
  String cooldownStrengtheningRounds(int rounds) {
    return '$rounds 輪';
  }

  @override
  String cooldownStrengtheningRest(int seconds, int roundSeconds) {
    return '動作間休息 $seconds 秒 · 輪間休息 $roundSeconds 秒';
  }

  @override
  String cooldownSecondsRange(int min, int max) {
    return '$min–$max 秒';
  }

  @override
  String cooldownRepsRange(int min, int max) {
    return '$min–$max 次';
  }

  @override
  String cooldownRepsPerPosition(int reps) {
    return '各 $reps 次';
  }

  @override
  String cooldownPnfSeconds(int seconds) {
    return 'PNF $seconds 秒';
  }

  @override
  String bodyweightPlanMinutes(int minutes) {
    return '$minutes 分鐘 · 徒手';
  }

  @override
  String get temporaryPlanDemo => '臨時示範';
}
