// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get premiumPreviewBadge => 'FLARE PRO';

  @override
  String get premiumPreviewSubscribe => 'Flare Pro 잠금 해제';

  @override
  String get premiumPreviewFooter => '운동, 기록, 맞춤 계획을 모두 이용할 수 있어요.';

  @override
  String get premiumPreviewBenefitStreak => '연속 운동 일수';

  @override
  String get premiumPreviewBenefitMilestones => '달성 기록';

  @override
  String get premiumPreviewBenefitDuration => '운동 시간';

  @override
  String get premiumPreviewBenefitActions => '동작 선택';

  @override
  String get premiumPreviewBenefitSets => '세트 수 조절';

  @override
  String get premiumPreviewBenefitSaves => '무제한 저장';

  @override
  String get premiumPreviewBenefitVoice => '음성 타이머';

  @override
  String get premiumPreviewBenefitDemos => '동작 시범';

  @override
  String get premiumPreviewBenefitLogging => '자동 기록';

  @override
  String get premiumPreviewRecordsTitle => '모든 운동을 기록하세요';

  @override
  String get premiumPreviewRecordsHighlight => '모든';

  @override
  String get premiumPreviewRecordsDescription =>
      '운동 시간, 연속 운동 일수, 달성 기록이 자동 저장되어 진도를 한눈에 볼 수 있어요.';

  @override
  String get premiumPreviewPlanEditorTitle => '나만의 계획을 만드세요';

  @override
  String get premiumPreviewPlanEditorHighlight => '나만의';

  @override
  String get premiumPreviewPlanEditorDescription =>
      '운동을 고르고 세트 수를 조절해 나만의 계획으로 저장하세요.';

  @override
  String get premiumPreviewTrainingTitle => '따라 하세요, 모든 세트가 기록돼요';

  @override
  String get premiumPreviewTrainingHighlight => '모든 세트';

  @override
  String get premiumPreviewTrainingDescription =>
      '음성 타이머와 동작 시범을 따라 운동하세요. 끝나면 자동으로 기록됩니다.';

  @override
  String premiumConditionalTrial(int days) {
    return '자격 충족 시 $days일 무료 체험';
  }

  @override
  String premiumSubscribeAt(String price) {
    return '$price에 구독하기';
  }

  @override
  String premiumTrialOffer(int days) {
    return '$days일 무료 체험';
  }

  @override
  String premiumPlanSummary(int count) {
    return '토마스 플레어의 모든 구간을 위한 운동 계획 $count개';
  }

  @override
  String get premiumAngleCount => '주요 각도';

  @override
  String get premiumMuscleCount => '근육군';

  @override
  String get premiumLevelCount => '난이도';

  @override
  String get premiumVoiceTitle => '음성 안내 및 3D 시범';

  @override
  String get premiumVoiceDescription => '반복 횟수, 방향 전환, 휴식 안내';

  @override
  String get premiumCustomDescription => '자주 하는 동작으로 나만의 계획 만들기';

  @override
  String get premiumPerYear => '/년';

  @override
  String get premiumPerMonth => '/월';

  @override
  String premiumStoreOffline(String store) {
    return '$store에 연결할 수 없습니다. 스토어에 표시된 가격이 적용됩니다.';
  }

  @override
  String premiumStoreRetryFailed(String store) {
    return '아직 $store에 연결할 수 없습니다. 잠시 후 다시 시도하세요.';
  }

  @override
  String premiumTrialRenewal(String price, String store) {
    return '무료 체험 종료 후 $price에 자동 갱신됩니다. $store에서 언제든지 해지할 수 있습니다.';
  }

  @override
  String premiumPaidRenewal(String price, String store) {
    return '$price에 자동 갱신됩니다. $store에서 언제든지 해지할 수 있습니다.';
  }

  @override
  String premiumStoreRenewal(String store) {
    return '구독은 자동 갱신됩니다. $store에서 해지할 수 있습니다.';
  }

  @override
  String get premiumTitle => 'Flare Premium 이용하기';

  @override
  String get premiumSubtitle => '나만의 운동을 만들어 보세요';

  @override
  String get premiumAiCoach => '모든 운동 계획을 언제든 시작';

  @override
  String get premiumAiPlans => '각도별·근육군별 3단계 운동 계획';

  @override
  String get premiumCustomWorkouts => '맞춤 운동 무제한 생성';

  @override
  String get premiumMonthly => '월간';

  @override
  String get premiumYearly => '연간';

  @override
  String premiumMonthlyEstimate(String price) {
    return '월 약 $price';
  }

  @override
  String premiumSavings(int percent) {
    return '$percent% 절약';
  }

  @override
  String premiumTrial(int days) {
    return '$days일 무료 체험 시작';
  }

  @override
  String get premiumSubscribe => '구독하기';

  @override
  String get premiumDisclosure =>
      '구독은 자동으로 갱신됩니다. Google Play에서 언제든 취소할 수 있습니다. 체험이 끝나기 전에 취소하면 요금이 청구되지 않습니다.';

  @override
  String get premiumRestore => '구매 복원';

  @override
  String get premiumTerms => '서비스 약관';

  @override
  String get premiumPrivacy => '개인정보 처리방침';

  @override
  String get premiumStatus => 'Flare Premium';

  @override
  String get premiumActive => '멤버십 활성화됨';

  @override
  String get premiumInactive => '활성 멤버십 없음';

  @override
  String get premiumManage => '구독 관리';

  @override
  String get premiumUnavailable => '스토어에 연결할 수 없습니다. 다시 시도하세요.';

  @override
  String get premiumInviteEntry => '초대 코드 입력';

  @override
  String get premiumInviteRedeem => '등록';

  @override
  String premiumInviteActive(String date) {
    return '초대 체험 · $date에 만료';
  }

  @override
  String get premiumInviteFree => '무료 이용은 자동으로 종료되며 갱신되지 않습니다.';

  @override
  String get premiumInviteInvalid => '이 초대 코드를 사용할 수 없습니다.';

  @override
  String get premiumInviteAlreadyUsed => '이미 등록한 초대 코드입니다.';

  @override
  String get premiumInvitePending => '초대를 처리하고 있습니다. 잠시 후 같은 코드로 다시 시도하세요.';

  @override
  String get premiumInviteRateLimited => '시도 횟수가 너무 많습니다. 나중에 다시 시도하세요.';

  @override
  String get premiumInviteUnavailable => '현재 초대 코드를 등록할 수 없습니다. 나중에 다시 시도하세요.';

  @override
  String get premiumRestoreEmpty => '활성 구독을 찾을 수 없습니다.';

  @override
  String premiumQuota(int limit) {
    return '오늘의 AI 요청 $limit회를 모두 사용했습니다. 내일 다시 이용하세요.';
  }

  @override
  String get premiumRateLimit => '요청이 너무 많습니다. 잠시 후 다시 시도하세요.';

  @override
  String get premiumAiDisclaimer => 'AI 제안은 참고용이며 의학적 조언이 아닙니다.';

  @override
  String get actorBodyLabel => '토마스 캐릭터';

  @override
  String get actorBodyOriginal => '카툰 코치';

  @override
  String get actorBodyTraining => '훈련 마네킹';

  @override
  String get actorBodyShadow => '밤 그림자';

  @override
  String get actorBodyChrome => '은빛 날개';

  @override
  String get actorBodyStreet => '스트리트';

  @override
  String get actorBodyRobot => '메카';

  @override
  String get actorBodyCyber => '사이버 실버';

  @override
  String get appName => 'Flare 토마스';

  @override
  String get flareStraightLegs => '토마스 (두 다리 펴기)';

  @override
  String get tagline => '동작을 이해하고 한 단계씩 연습하세요';

  @override
  String get watch => '동작';

  @override
  String get library => '훈련';

  @override
  String get path => '학습 경로';

  @override
  String get progress => '기록';

  @override
  String get settings => '설정';

  @override
  String get motionBrand => 'Flare · 토마스 도우미';

  @override
  String get more => '더 보기';

  @override
  String get timeline => '동작 타임라인';

  @override
  String get phaseLabel => '동작 단계';

  @override
  String get viewLabel => '시점';

  @override
  String get switchToMuscles => '서 있는 근육 모델 보기';

  @override
  String get switchToMotion => '움직이는 토마스 보기';

  @override
  String get fullLoop => '전체 동작 · 8단계';

  @override
  String get practiceLoop => '현재 단계 반복';

  @override
  String get restoreLoop => '전체 동작으로 복원';

  @override
  String get play => '재생';

  @override
  String get pause => '일시정지';

  @override
  String get resume => '계속하기';

  @override
  String get resetView => '시점 초기화';

  @override
  String get front => '정면';

  @override
  String get back => '후면';

  @override
  String get goBack => '뒤로';

  @override
  String get side => '측면';

  @override
  String get homeGoToTraining => '훈련으로 이동';

  @override
  String get loadingScene => '3D 동작 준비 중…';

  @override
  String get sceneFailed => '3D 화면을 일시적으로 표시할 수 없습니다. 동작 화면을 다시 여세요.';

  @override
  String get retry => '다시 시도';

  @override
  String get muscles => '이 단계의 근육';

  @override
  String get primary => '주요 역할';

  @override
  String get secondary => '보조 역할';

  @override
  String get teachingNote =>
      '색상 영역은 교육용 위치 표시입니다. 근전도 활동, 근력 또는 정확한 근육 경계를 나타내지 않습니다.';

  @override
  String get deepNote => '빗금은 심부 근육의 위치를 표시합니다.';

  @override
  String get deepMotionNote => '강조 표시는 심부 근육의 위치를 나타냅니다.';

  @override
  String get bothSides => '양쪽';

  @override
  String get leftSide => '왼쪽';

  @override
  String get rightSide => '오른쪽';

  @override
  String get whyHere => '이 단계에서의 역할';

  @override
  String get relatedDrills => '관련 운동';

  @override
  String get sourceNote => '모델 및 교육용 위치 안내';

  @override
  String get returnToMotion => '같은 프레임으로 돌아가기';

  @override
  String get addToday => '오늘의 훈련에 추가';

  @override
  String get addedToday => '오늘의 훈련에 추가됨';

  @override
  String get tierA => 'A 맨몸';

  @override
  String get tierB => 'B 홈트 기구';

  @override
  String get tierC => 'C 헬스장';

  @override
  String get all => '전체';

  @override
  String get supportSection => '어깨와 팔 지지';

  @override
  String get coreSection => '코어 협응';

  @override
  String get legsSection => '엉덩이와 다리 스윙';

  @override
  String get searchDrills => '운동·근육 검색';

  @override
  String get libraryCount => '운동 51개 · 근육군 17개';

  @override
  String get noResults => '일치하는 운동이 없습니다. 다른 검색어를 입력해 보세요.';

  @override
  String get illustration => '운동 시범';

  @override
  String get dose => '세트와 시간';

  @override
  String get equipment => '기구';

  @override
  String get cues => '동작 팁';

  @override
  String get mistake => '자주 하는 실수';

  @override
  String get drillWhy => '이 운동을 하는 이유';

  @override
  String get safety => '안전 안내';

  @override
  String get startTimer => '훈련 시작';

  @override
  String get today => '오늘의 훈련';

  @override
  String get todayEmpty => '근육 상세 정보나 운동 목록에서 추가해 오늘의 훈련을 구성하세요';

  @override
  String get remove => '오늘의 훈련에서 삭제';

  @override
  String get clearMuscleFilter => '근육 필터 지우기';

  @override
  String get countdown => '준비하세요';

  @override
  String get work => '훈련 중';

  @override
  String get rest => '세트 간 휴식';

  @override
  String get switchSide => '반대쪽으로 전환';

  @override
  String get finished => '훈련 완료';

  @override
  String get abandoned => '세션 종료';

  @override
  String get paused => '일시정지됨';

  @override
  String get start => '시작';

  @override
  String get completeSet => '세트 완료';

  @override
  String get skipRest => '휴식 종료';

  @override
  String get addRest => '+15초 휴식';

  @override
  String get saved => '이 기기에 저장됨';

  @override
  String get saving => '저장 중…';

  @override
  String get saveFailed => '저장을 완료하지 못했습니다. 현재 세션은 남아 있으니 다시 시도하세요.';

  @override
  String get storageReadFailed => '로컬 기록을 일시적으로 읽을 수 없습니다. 기존 데이터는 보존되었습니다.';

  @override
  String get done => '완료';

  @override
  String get manualMode => '운동 안내에 따라 진행한 뒤 세트를 직접 완료 처리하세요';

  @override
  String get backgroundPause => '앱이 백그라운드로 이동하면 훈련이 일시정지됩니다. 돌아와서 계속하기를 누르세요.';

  @override
  String setsLabel(int current, int total) {
    return '$current/$total세트';
  }

  @override
  String countLabel(int count) {
    return '$count회';
  }

  @override
  String secondsLabel(int seconds) {
    return '$seconds초';
  }

  @override
  String stageLabel(int stage) {
    return '$stage단계';
  }

  @override
  String get courseDraft =>
      '학습 경로 초안 · 18개 레슨. 레슨과 자기평가 기준은 코치 검토 전입니다. 완료했다고 동작을 익혔다고 자동 판정하지 않습니다.';

  @override
  String get locked => '이전 단계의 레슨과 자기평가를 완료하면 열립니다';

  @override
  String get current => '현재 단계';

  @override
  String get passed => '완료';

  @override
  String get lessons => '레슨';

  @override
  String get gate => '단계 자기평가';

  @override
  String get selfReport => '본인 응답이며 AI 평가는 아닙니다';

  @override
  String get confirmGate => '통증 없이 완료했습니다';

  @override
  String get markLesson => '레슨을 연습 완료로 표시';

  @override
  String get lessonCompleted => '연습 기록됨';

  @override
  String get watchPhases => '관련 동작 보기';

  @override
  String get suggestedDrills => '이 레슨의 운동';

  @override
  String get assessment => '시작 전 자기평가';

  @override
  String get assessmentNote =>
      '가장 최근 실제 수행 결과에 따라 선택하세요. 시작 지점을 정하기 위한 용도입니다. 손목이 불편하면 1단계부터 시작하세요. 능력이나 건강 상태를 평가하는 검사가 아닙니다.';

  @override
  String get wristTest => '손목 신전';

  @override
  String get compressionTest => '다리 펴고 들어 올리기';

  @override
  String get supportTest => 'L-싯';

  @override
  String get dipsTest => '컨트롤 딥스 횟수';

  @override
  String get hipTest => '스트래들 고관절 열기';

  @override
  String get dipsGrade1 => '0~3회 · 입문';

  @override
  String get dipsGrade2 => '4~7회 · 기초';

  @override
  String get dipsGrade3 => '8~12회 · 양호';

  @override
  String get dipsGrade4 => '13회 이상 · 우수';

  @override
  String get grade1 => '미완료 / 불편함 있음';

  @override
  String get grade2 => '기본 운동 수행 가능';

  @override
  String get grade3 => '안정적으로 수행하지만 더 연습이 필요함';

  @override
  String get grade4 => '편하게 수행하며 다음 단계로 진행할 준비가 됨';

  @override
  String get gradeShort1 => '아직';

  @override
  String get gradeShort2 => '가능';

  @override
  String get gradeShort3 => '안정적';

  @override
  String get gradeShort4 => '수월함';

  @override
  String get dipsShort1 => '0~3';

  @override
  String get dipsShort2 => '4~7';

  @override
  String get dipsShort3 => '8~12';

  @override
  String get dipsShort4 => '13+';

  @override
  String get saveAssessment => '자기평가 시작 단계 저장';

  @override
  String get skipAssessment => '기초부터 시작';

  @override
  String get assessmentSaved => '자기평가가 이 기기에 저장됨';

  @override
  String get welcomeTitle => '한 바퀴 동작을 이해하기 쉬운 단계로 나누세요';

  @override
  String get welcomeBody =>
      '실제 3D 모델을 돌려 보고, 일시정지해 근육을 선택한 뒤 관련 운동을 확인하세요. 동작, 그림, 기록은 이 기기에 저장되며 오프라인에서도 사용할 수 있습니다.';

  @override
  String get welcomeStep1 => '보기 · 슬로 모션과 8단계';

  @override
  String get welcomeStep2 => '이해하기 · 각 자세에서 근육의 역할';

  @override
  String get welcomeStep3 => '훈련하기 · 세트, 타이머, 로컬 기록';

  @override
  String get safetyBody =>
      '먼저 손목과 어깨를 준비운동하세요. 자신의 능력에 맞춰 훈련하고 통증이나 어지럼증이 생기면 멈추세요. 처음 한 바퀴를 시도할 때는 적절한 장소를 고르고 경험자의 도움을 받으세요. 이 콘텐츠는 동작 학습용이며 진단을 제공하지 않습니다.';

  @override
  String get ackSafety => '안전 안내를 확인했습니다';

  @override
  String get enterApp => '3D 동작 열기';

  @override
  String get history => '기록';

  @override
  String get historyEmpty => '시간 측정 훈련을 완료하면 여기에 표시됩니다';

  @override
  String get sessionCount => '훈련 횟수';

  @override
  String get activeMinutes => '훈련 시간(분)';

  @override
  String get lessonCount => '연습한 레슨';

  @override
  String get incomplete => '미완료';

  @override
  String get painFlag => '불편함 기록됨';

  @override
  String get aboutTitle => 'Flare 소개';

  @override
  String get aboutBody =>
      '로컬 개발 버전 1.0.0. 토마스 플레어 동작을 보고 단계별 근육의 역할을 이해하고, 알맞은 운동을 선택해 연습을 기록하세요. 동작, 미디어, 훈련 기록은 오프라인에서 사용할 수 있습니다.';

  @override
  String get privacyTitle => '로컬 데이터 및 개인정보';

  @override
  String get privacyBody =>
      '설정, 내 플랜, 자기평가, 훈련 기록은 이 기기에만 저장됩니다. 모델과 미디어는 앱에 포함되어 있으며 서버로 업로드되지 않습니다. 브라우저 미리보기 데이터는 해당 브라우저에 저장됩니다. 기기를 옮기거나 앱을 다시 설치하기 전에 백업을 내보내세요.';

  @override
  String get creditsTitle => '모델 및 미디어 출처';

  @override
  String get creditsBody =>
      'Snow Rig © Blender Foundation · CC BY 4.0; 의상, 재질, 애니메이션 수정. Human Base Meshes · Blender Studio 및 커뮤니티 기여자 · CC0. Three.js · MIT. 인체 모형의 색상 영역은 교육용 패널이며 누락된 BodyParts3D 해부 메시를 대신하지 않습니다. 운동과 브랜드 이미지는 사용자가 제공했으며 출시 전에 라이선스를 확인해야 합니다.';

  @override
  String get speedLabel => '기본 속도';

  @override
  String get qualityLabel => '화질';

  @override
  String get balanced => '균형';

  @override
  String get battery => '배터리 절약';

  @override
  String get high => '높음';

  @override
  String get exportBackup => '로컬 백업 복사';

  @override
  String get backupCopied => '백업을 복사했습니다. 원하는 파일에 저장하세요.';

  @override
  String get contentDraftNote => '운동은 교육용 제안입니다. 그림은 각 운동의 설명을 대신하지 않습니다.';

  @override
  String get close => '닫기';

  @override
  String pausedAt(String time) {
    return '$time초에서 일시정지';
  }

  @override
  String phaseHeading(String source, String name) {
    return '$source · $name';
  }

  @override
  String get primaryShort => '주요';

  @override
  String get secondaryShort => '보조';

  @override
  String get together => '함께 작용';

  @override
  String get assistMuscles => '보조 근육';

  @override
  String get sceneNone => '기구 없이';

  @override
  String get sceneHome => '집에서';

  @override
  String get sceneGym => '헬스장';

  @override
  String get sceneNoneHint => '맨몸 운동, 어디서나';

  @override
  String get sceneHomeHint => '저항 밴드, 덤벨 등 홈트 기구';

  @override
  String get sceneGymHint => '머신과 프리웨이트';

  @override
  String get chooseScene => '훈련 환경 선택';

  @override
  String trainGroup(String name) {
    return '$name 운동';
  }

  @override
  String moreCount(int count) {
    return '+$count';
  }

  @override
  String get deepMotionHint => '심부 근육 · 색상은 위치를 표시합니다';

  @override
  String get deepMusclesHint => '심부 근육 · 빗금은 위치를 표시합니다';

  @override
  String get noDrillForTier => '이 기구 수준에서는 해당 근육 운동을 찾을 수 없습니다';

  @override
  String get brandEyebrow => 'FLARE';

  @override
  String get welcomeHeadline => '토마스 플레어';

  @override
  String get welcomeLine => '동작을 따라가며 순간마다 어떤 근육이 쓰이는지 확인하세요.';

  @override
  String get startApp => '시작하기';

  @override
  String get welcomeFootPrefix => '계속하면 다음 내용을 읽었음을 확인하게 됩니다';

  @override
  String get safetySheetEyebrow => '훈련 전';

  @override
  String get safetySheetTitle => '세 가지 안내';

  @override
  String get safetyRule1 => '먼저 손목을 준비운동하세요';

  @override
  String get safetyRule1Note => '훈련을 시작하기 전에 손목과 견갑골을 움직여 주세요.';

  @override
  String get safetyRule2 => '찌르는 통증, 저림, 어지럼증이 있으면 멈추세요';

  @override
  String get safetyRule2Note => '근육의 힘듦은 괜찮지만 통증은 안 됩니다';

  @override
  String get safetyRule3 => '이 콘텐츠는 동작을 가르칩니다';

  @override
  String get safetyRule3Note =>
      '코치, 의사 또는 재활 치료를 대신하지 않습니다. 처음 한 바퀴를 할 때는 누군가 곁에 있도록 하세요.';

  @override
  String get gotIt => '확인';

  @override
  String get startWithAssessment => '자기평가부터 시작';

  @override
  String get libraryHint => '근육군별 운동 찾기';

  @override
  String moreProgressHint(int count) {
    return '이번 주 $count일';
  }

  @override
  String get playbackSpeed => '재생 속도';

  @override
  String phaseMoment(String source) {
    return '$source · 이 순간의 주요 근육';
  }

  @override
  String othersInvolved(String names) {
    return '함께 쓰이는 근육 · $names';
  }

  @override
  String groupCount(int count) {
    return '외 $count개 그룹';
  }

  @override
  String get allSections => '모든 부위';

  @override
  String get search => '검색';

  @override
  String get closeSearch => '검색 닫기';

  @override
  String get clearSearch => '검색 지우기';

  @override
  String get spec => '운동량';

  @override
  String get moreCuesAndSafety => '추가 팁, 자주 하는 실수, 안전 안내';

  @override
  String get addTodayShort => '오늘 추가';

  @override
  String get secondsUnit => '초';

  @override
  String get painStopShort => '불편하면 운동을 멈추세요';

  @override
  String get pathTitle => '학습 경로';

  @override
  String continueLesson(String title) {
    return '계속 · $title';
  }

  @override
  String get allDone => '모두 완료';

  @override
  String get confirmStageGates => '확인 필요 · 단계 조건';

  @override
  String get stageGates => '단계 자기평가 · 본인 응답';

  @override
  String get weekDays => '이번 주 훈련 일수';

  @override
  String get streak => '연속 일수';

  @override
  String get recent => '최근';

  @override
  String get weekdayLabels => '월,화,수,목,금,토,일';

  @override
  String get todayLabel => '오늘';

  @override
  String get completed => '완료';

  @override
  String get playbackGroup => '재생';

  @override
  String get otherGroup => '기타';

  @override
  String get aboutFlare => 'Flare 소개';

  @override
  String get aboutHint => '버전, 출처와 라이선스, 로컬 데이터';

  @override
  String get safetyHint => '훈련 전 알아둘 세 가지';

  @override
  String get teachingTitle => '교육 안내';

  @override
  String get licenses => '오픈소스 라이선스';

  @override
  String minutesShort(int count) {
    return '$count분';
  }

  @override
  String get lessonPhases => '관련 동작 단계';

  @override
  String phasesShort(String list) {
    return '단계 $list';
  }

  @override
  String get appearanceGroup => '화면';

  @override
  String get appearanceLabel => '테마';

  @override
  String get themeSystem => '시스템';

  @override
  String get themeDark => '어두운 테마';

  @override
  String get themeLight => '밝은 테마';

  @override
  String get sceneLoading => '3D 동작 불러오는 중';

  @override
  String get endSessionTitle => '이 세션을 종료할까요?';

  @override
  String get endSessionBody => '완료한 부분은 미완료 기록으로 저장됩니다.';

  @override
  String get endSessionConfirm => '종료 후 저장';

  @override
  String get keepTraining => '훈련 계속하기';

  @override
  String get removedFromToday => '오늘의 훈련에서 삭제됨';

  @override
  String get undo => '실행 취소';

  @override
  String get addedTodayToast => '오늘의 훈련에 추가됨';

  @override
  String trainedOn(String day) {
    return '훈련함 · $day';
  }

  @override
  String notTrainedOn(String day) {
    return '훈련하지 않음 · $day';
  }

  @override
  String get drillDemo => '운동 시범 보기';

  @override
  String get demoReplay => '다시 재생';

  @override
  String get demoSeek => '재생 위치';

  @override
  String get demoSpeed => '시범 속도';

  @override
  String get demoFailed => '동영상을 일시적으로 재생할 수 없습니다. 다시 시도하세요.';

  @override
  String get demoPaused => '훈련이 일시정지되어 시범도 멈췄습니다';

  @override
  String get languageLabel => '언어';

  @override
  String get languageSystem => '시스템 설정 따르기';

  @override
  String get languageTitle => '앱 언어';

  @override
  String get sceneAccessibleTitle => 'Flare 토마스 플레어 3D 동작';

  @override
  String weekDayLabel(String day) {
    return '$day요일';
  }

  @override
  String get syncEffort => '근육 지도';

  @override
  String get muscleMap => '근육 지도';

  @override
  String get phaseMapAccessibility => '동작 단계에 맞춰 동기화되는 근육 정면 및 후면 위치 지도';

  @override
  String viewGroup(String group) {
    return '$group 보기';
  }

  @override
  String get reviewFirstPhases =>
      '09~11단계를 스스로 돌아보세요: 후방 지지, 체중 이동, 측면 지지가 자연스럽게 이어지나요?';

  @override
  String get reviewFullLoop =>
      '전체 동작을 스스로 돌아보세요: 손 바꾸기, 다리 벌리기, 리듬이 자연스럽게 이어지나요?';

  @override
  String get wristFlexion => '손목 굴곡';

  @override
  String get wristExtension => '손목 신전';

  @override
  String get plansByAngle => '각도별';

  @override
  String get plansByMuscle => '근육군별';

  @override
  String get anglePlanLabel => '각도별 계획';

  @override
  String get musclePlanLabel => '근육군별 계획';

  @override
  String get angleSupportPlanIntro =>
      '한 손을 짚고 다리를 높은 V자로 벌려요. 이 자세를 버틸 힘을 길러요.';

  @override
  String get deltoidsPlanIntro => '한쪽 팔로 손 위에 몸을 지탱해요. 플레어의 매 회전마다 삼각근이 움직여요.';

  @override
  String get planTrainingContent => '운동 구성';

  @override
  String get planMuscleLinkHint => '근육을 눌러 맞춤 계획 보기';

  @override
  String get planSpecialized => '집중 계획';

  @override
  String planRestSeconds(int seconds) {
    return '$seconds초 휴식';
  }

  @override
  String get planBodyweightSubstitution => '맨몸 대체 동작';

  @override
  String get planBodyweightScene => '맨몸';

  @override
  String get hubAngle => '각도';

  @override
  String get hubMuscle => '근육군';

  @override
  String hubMinutesFrom(int count) {
    return '$count분부터';
  }

  @override
  String get hubThreeTiers => '세 단계';

  @override
  String get hubPrimaryMuscles => '이 단계의 주요 근육';

  @override
  String get hubSpecializedPlan => '집중 훈련 계획';

  @override
  String get hubSupportTab => '지지';

  @override
  String get hubCoreTab => '코어';

  @override
  String get hubLegsTab => '다리';

  @override
  String get hubStillPlanning => '준비 중';

  @override
  String get hubPlanComingSoon => '집중 훈련 계획 준비 중';

  @override
  String hubViewNamedPlan(String name) {
    return '‘$name’ 계획 보기';
  }

  @override
  String get hubPhase09Caption => '두 손을 짚고 벌린 다리를 앞으로 들어 올리세요.';

  @override
  String get hubPhase10Caption => '양손에서 한 손으로 체중을 옮기세요.';

  @override
  String get hubPhase11Caption =>
      '한 손으로 몸 전체를 옆으로 지탱하세요. 지지하는 어깨에 가장 큰 힘이 듭니다.';

  @override
  String get hubPhase12Caption => '몸을 정면으로 돌리고, 두 다리를 앞에서 가위처럼 교차해 바꾸세요.';

  @override
  String get hubPhase13Caption => '양손을 뒤에 짚고 벌린 다리를 뒤로 휘두르세요.';

  @override
  String get hubPhase14Caption => '지지 손을 바꾸고 편 다리를 뒤로 휘두르세요.';

  @override
  String get hubPhase15Caption => '반대쪽 손으로 지탱하며 높은 V자를 유지하세요.';

  @override
  String get hubPhase16Caption => '몸을 엎드리는 쪽으로 돌려 다리를 뒤로 보내세요.';

  @override
  String get planTierBeginner => '초급';

  @override
  String get planTierIntermediate => '중급';

  @override
  String get planTierAdvanced => '고급';

  @override
  String get planVariantBeginner => '입문';

  @override
  String get planVariantPro => '프로';

  @override
  String get planActiveMuscles => '사용하는 근육';

  @override
  String get planExercises => '운동 동작';

  @override
  String planDosePerSide(String dose) {
    return '$dose · 한쪽당';
  }

  @override
  String get planTierSummary => '초급 · 중급 · 고급';

  @override
  String get plans => '플랜';

  @override
  String get plansHint => '집중 훈련과 내 계획';

  @override
  String get plansLastSession => '마지막 훈련';

  @override
  String get plansContinue => '계속하기';

  @override
  String get plansToday => '오늘';

  @override
  String get plansYesterday => '어제';

  @override
  String plansFinishedCount(int completed, int total) {
    return '$completed/$total개 동작';
  }

  @override
  String get plansNewCompactHint => '자주 하는 동작 조합';

  @override
  String get plansNewEmptyHint => '자주 하는 동작을 묶어 보세요';

  @override
  String get plansAnglesTitle => '플레어의 어려운 각도';

  @override
  String get plansAnglesDescription => '한 바퀴에서 가장 힘든 구간을 안정적으로 연습하세요.';

  @override
  String get plansMusclesTitle => '강화할 근육';

  @override
  String get plansMusclesDescription => '플레어 중 가장 큰 부하를 받는 부위입니다.';

  @override
  String plansSeeAll(int count) {
    return '전체 $count개';
  }

  @override
  String get plansOneHandSupport => '한 손 지지';

  @override
  String get plansTwoHandSupport => '두 손 지지';

  @override
  String get plansThreeLevels => '3단계';

  @override
  String get plansAiTitle => 'AI 계획';

  @override
  String get plansAiHint => '장소, 시간, 강화할 근육을 선택하세요.';

  @override
  String get plansAiUnavailable => 'AI를 사용할 수 없습니다';

  @override
  String get plansReady => '추천 세트';

  @override
  String get plansMine => '내 플랜';

  @override
  String get planNew => '새 플랜';

  @override
  String get planNewHint => '자주 하는 동작을 묶어 다음엔 한 번에 시작';

  @override
  String planMeta(int count, int minutes) {
    return '$count개 동작 · 약 $minutes분';
  }

  @override
  String get planStart => '시작';

  @override
  String get planSaveAsMine => '내 플랜으로 저장';

  @override
  String get premiumCopyRoutine => '플랜 복사';

  @override
  String get planSaved => '내 플랜에 저장했어요';

  @override
  String get planEdit => '편집';

  @override
  String get planDelete => '플랜 삭제';

  @override
  String get planDeleted => '플랜을 삭제했어요';

  @override
  String get planNameHint => '플랜 이름';

  @override
  String get planDefaultName => '내 운동';

  @override
  String get planAddDrills => '동작 추가';

  @override
  String get planEmptyDrills => '아직 동작이 없어요. 몇 개 추가해 보세요';

  @override
  String get planSave => '저장';

  @override
  String get planAddTo => '플랜에 추가';

  @override
  String planAddedTo(String name) {
    return '“$name”에 추가했어요';
  }

  @override
  String get planNewWith => '새 플랜에 추가';

  @override
  String get planNext => '다음';

  @override
  String get planSkip => '건너뛰기';

  @override
  String get planAllDone => '이 세트를 끝냈어요';

  @override
  String get pickerSearchHint => '동작 검색';

  @override
  String pickerResultsCount(int count) {
    return '총 $count개 동작';
  }

  @override
  String get pickerNoResults => '일치하는 동작이 없습니다';

  @override
  String pickerPrimaryMuscles(String muscles) {
    return '주로 쓰는 근육: $muscles';
  }

  @override
  String get pickerTitle => '동작 선택';

  @override
  String pickerSelected(int count) {
    return '$count개 선택됨';
  }

  @override
  String get planReorderHint => '핸들을 끌어 순서 변경';

  @override
  String get planRemoveDrill => '플랜에서 빼기';

  @override
  String get presetWarmup => '워밍업';

  @override
  String get presetWarmupLine => '매번 시작 전에 손목과 견갑골 깨우기';

  @override
  String get presetSupport => '팔 지지';

  @override
  String get presetSupportLine => '바닥을 버티고 안정적으로';

  @override
  String get presetCore => '코어 접기';

  @override
  String get presetCoreLine => '골반을 들고 다리를 접어 넣기';

  @override
  String get presetLegs => '다리 회전';

  @override
  String get presetLegsLine => '다리를 벌려 크게 돌리기';

  @override
  String get presetSide => '사이드 지지';

  @override
  String get presetSideLine => '사이드 플랭크 안정, 손 바꿀 때 어깨 처짐 없이';

  @override
  String get presetFlare => '플레어 전체';

  @override
  String get presetFlareLine => '플레어 주요 근육군을 한 세트로';

  @override
  String get planUpNext => '다음 동작';

  @override
  String planDrillCount(int count) {
    return '$count개 동작';
  }

  @override
  String get settingsHint => '화면, 재생, 화질';

  @override
  String get planRunEnded => '이번 운동이 종료되었습니다';

  @override
  String get trainerSoundOn => '음성 및 효과음 켜기';

  @override
  String get trainerSoundOff => '음성 및 효과음 끄기';

  @override
  String get filterAction => '필터';

  @override
  String get filterReset => '초기화';

  @override
  String filterShowCount(int count) {
    return '동작 $count개 보기';
  }

  @override
  String get filterScene => '환경';

  @override
  String get filterSection => '부위';

  @override
  String get pickerAdded => '추가됨';

  @override
  String get recordsStreakUnit => '일 연속';

  @override
  String get recordsSessions => '누적 횟수';

  @override
  String get recordsMinutes => '누적 시간(분)';

  @override
  String get recordsDays => '훈련 일수';

  @override
  String get recordsThisWeek => '이번 주';

  @override
  String get recordsHeatmap => '최근 16주';

  @override
  String get recordsMilestones => '마일스톤';

  @override
  String milestoneDays(int count) {
    return '$count일 연속';
  }

  @override
  String milestoneLeft(int count) {
    return '$count일 남음';
  }

  @override
  String milestoneEarned(String date) {
    return '$date 달성';
  }

  @override
  String get milestoneLocked => '잠김';

  @override
  String milestoneUnlocked(int count) {
    return '마일스톤 달성: $count일 연속';
  }

  @override
  String get recordsEmptyTitle => '아직 훈련 기록이 없습니다';

  @override
  String get recordsEmptyAction => '첫 동작 해 보기';

  @override
  String get heatLess => '적음';

  @override
  String get heatMore => '많음';

  @override
  String pickerAddCount(int count) {
    return '동작 $count개 추가';
  }

  @override
  String libraryDose(int sets, String amount) {
    return '$sets 세트 × $amount';
  }

  @override
  String get planEquipmentNeeded => '준비물:';

  @override
  String planEquipmentNameForId(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'mat': '운동 매트',
      'chair': '의자',
      'band': '저항 밴드',
      'dumbbell': '덤벨',
      'wall': '벽',
      'cable': '케이블 머신',
      'block': '요가 블록',
      'pullup_bar': '턱걸이 바',
      'parallettes': '푸시업 바',
      'dip_bars': '딥스 바',
      'slider': '슬라이딩 디스크',
      'rings': '체조 링',
      'landmine': '랜드마인 거치대',
      'swiss_ball': '짐볼',
      'roman_chair': '로만 체어',
      'kettlebell': '케틀벨',
      'reverse_hyper': '리버스 하이퍼 머신',
      'ghd': '둔근·햄스트링 운동대',
      'hip_abductor_machine': '엉덩관절 벌림 머신',
      'leg_extension_machine': '레그 익스텐션 머신',
      'foam_roller': '폼 롤러',
      'towel': '수건',
      'doorframe': '문틀',
      'bench': '웨이트 벤치',
      'barbell': '바벨',
      'clamp_pad': '작은 패드',
      'door_anchor': '도어 앵커',
      'ankle_strap': '발목 스트랩',
      'countertop': '튼튼한 조리대',
      'ab_wheel': '복근 롤러',
      'stable_table': '튼튼한 테이블',
      'sofa_bed_anchor': '튼튼한 소파나 침대의 고정 지점',
      'stairs': '계단',
      'table': '테이블 또는 조리대',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get warmupCooldownHeading => '운동 전후';

  @override
  String get preWorkoutWarmup => '운동 전 워밍업';

  @override
  String get warmupStretch => '운동 전 스트레칭';

  @override
  String get warmupActivation => '근육 활성화';

  @override
  String get noWarmupDrills => '아직 이용할 수 있는 워밍업 동작이 없습니다';

  @override
  String get postWorkoutStretch => '운동 후';

  @override
  String preWorkoutWarmupPrompt(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '아직 몸을 풀지 않았다면 $minutesString분 ';
  }

  @override
  String planCirclesInBothDirections(int count) {
    return '양쪽 각각 방향마다 $count회';
  }

  @override
  String get planCircleClockwise => '시계 방향';

  @override
  String get planCircleCounterclockwise => '반시계 방향';

  @override
  String planPeakHold(int seconds) {
    return '정점에서 $seconds초 유지';
  }

  @override
  String get continuePostWorkoutStretch => '이어서 운동 후 루틴 시작';

  @override
  String get cooldownPlanCardSubtitle => '3단계 · 맨몸';

  @override
  String get cooldownStrengtheningHeading => 'A 집중 강화';

  @override
  String get cooldownStretchHeading => 'B 전신 스트레칭';

  @override
  String get skipCooldownStrengthening => '강화를 건너뛰고 전신 스트레칭으로';

  @override
  String get cooldownStrengtheningAdvice =>
      '하루씩 쉬면서 주 2~3회 하는 것을 권장합니다. 당일에 상체 근력 운동을 했거나 손목이 뻐근하면 강화를 건너뛰세요.';

  @override
  String cooldownStrengtheningRounds(int rounds) {
    return '$rounds라운드';
  }

  @override
  String cooldownStrengtheningRest(int seconds, int roundSeconds) {
    return '동작 사이 $seconds초 휴식 · 라운드 사이 $roundSeconds초 휴식';
  }

  @override
  String cooldownSecondsRange(int min, int max) {
    return '$min~$max초';
  }

  @override
  String cooldownRepsRange(int min, int max) {
    return '$min~$max회';
  }

  @override
  String cooldownRepsPerPosition(int reps) {
    return '자세마다 $reps회';
  }

  @override
  String cooldownPnfSeconds(int seconds) {
    return 'PNF $seconds초';
  }

  @override
  String bodyweightPlanMinutes(int minutes) {
    return '$minutes분 · 맨몸';
  }

  @override
  String get temporaryPlanDemo => '임시 시범';
}
