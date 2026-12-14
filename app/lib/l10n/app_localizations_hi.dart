// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get premiumPreviewBadge => 'FLARE PRO';

  @override
  String get premiumPreviewSubscribe => 'Flare Pro अनलॉक करें';

  @override
  String get premiumPreviewFooter =>
      'कसरत, इतिहास और अपनी योजनाओं का इस्तेमाल करें।';

  @override
  String get premiumPreviewBenefitStreak => 'लगातार दिन';

  @override
  String get premiumPreviewBenefitMilestones => 'उपलब्धियाँ';

  @override
  String get premiumPreviewBenefitDuration => 'कसरत का समय';

  @override
  String get premiumPreviewBenefitActions => 'व्यायाम चुनें';

  @override
  String get premiumPreviewBenefitSets => 'मनचाहे सेट';

  @override
  String get premiumPreviewBenefitSaves => 'असीमित योजनाएँ';

  @override
  String get premiumPreviewBenefitVoice => 'वॉइस टाइमर';

  @override
  String get premiumPreviewBenefitDemos => 'व्यायाम प्रदर्शन';

  @override
  String get premiumPreviewBenefitLogging => 'अपने आप रिकॉर्ड';

  @override
  String get premiumPreviewRecordsTitle => 'हर कसरत दर्ज करें';

  @override
  String get premiumPreviewRecordsHighlight => 'हर';

  @override
  String get premiumPreviewRecordsDescription =>
      'कसरत का समय, लगातार अभ्यास के दिन और उपलब्धियाँ अपने आप सहेजें और प्रगति एक नज़र में देखें।';

  @override
  String get premiumPreviewPlanEditorTitle => 'अपनी योजना खुद बनाएँ';

  @override
  String get premiumPreviewPlanEditorHighlight => 'खुद';

  @override
  String get premiumPreviewPlanEditorDescription =>
      'व्यायाम चुनें, सेट बदलें और अपनी प्रशिक्षण योजना सहेजें।';

  @override
  String get premiumPreviewTrainingTitle =>
      'साथ में कसरत करें, हर सेट मायने रखता है';

  @override
  String get premiumPreviewTrainingHighlight => 'हर सेट';

  @override
  String get premiumPreviewTrainingDescription =>
      'आवाज़ से समय का संकेत और व्यायाम का प्रदर्शन पाएँ। कसरत पूरी होते ही दर्ज हो जाती है।';

  @override
  String premiumConditionalTrial(int days) {
    return 'पात्र होने पर $days दिनों की मुफ़्त आज़माइश';
  }

  @override
  String premiumSubscribeAt(String price) {
    return '$price में सदस्यता लें';
  }

  @override
  String premiumTrialOffer(int days) {
    return '$days दिनों की मुफ़्त आज़माइश';
  }

  @override
  String premiumPlanSummary(int count) {
    return 'फ़्लेयर के हर चरण के लिए $count प्लान';
  }

  @override
  String get premiumAngleCount => 'मुख्य कोण';

  @override
  String get premiumMuscleCount => 'मांसपेशी समूह';

  @override
  String get premiumLevelCount => 'कठिनाई स्तर';

  @override
  String get premiumVoiceTitle => 'आवाज़ में निर्देश और 3D डेमो';

  @override
  String get premiumVoiceDescription =>
      'दोहराव, करवट बदलने और आराम के लिए संकेत';

  @override
  String get premiumCustomDescription => 'अपने नियमित व्यायामों का प्लान बनाएँ';

  @override
  String get premiumPerYear => '/साल';

  @override
  String get premiumPerMonth => '/महीना';

  @override
  String premiumStoreOffline(String store) {
    return '$store से कनेक्ट नहीं हो सका। स्टोर की कीमतें लागू होंगी।';
  }

  @override
  String premiumStoreRetryFailed(String store) {
    return 'अब भी $store से कनेक्ट नहीं हो सका। बाद में फिर कोशिश करें।';
  }

  @override
  String premiumTrialRenewal(String price, String store) {
    return 'आज़माइश के बाद $price पर सदस्यता रिन्यू होगी। $store में कभी भी रद्द करें।';
  }

  @override
  String premiumPaidRenewal(String price, String store) {
    return 'सदस्यता $price पर रिन्यू होगी। $store में कभी भी रद्द करें।';
  }

  @override
  String premiumStoreRenewal(String store) {
    return 'सदस्यता अपने आप रिन्यू होगी। $store में रद्द करें।';
  }

  @override
  String get premiumTitle => 'Flare Premium अनलॉक करें';

  @override
  String get premiumSubtitle => 'अपनी पसंद की ट्रेनिंग बनाएँ';

  @override
  String get premiumAiCoach => 'कोई भी ट्रेनिंग प्लान कभी भी शुरू करें';

  @override
  String get premiumAiPlans =>
      'कोण और मांसपेशी समूह के अनुसार तीन स्तरों के प्लान';

  @override
  String get premiumCustomWorkouts => 'अनलिमिटेड कस्टम वर्कआउट';

  @override
  String get premiumMonthly => 'मासिक';

  @override
  String get premiumYearly => 'वार्षिक';

  @override
  String premiumMonthlyEstimate(String price) {
    return 'लगभग $price/महीना';
  }

  @override
  String premiumSavings(int percent) {
    return '$percent% बचाएँ';
  }

  @override
  String premiumTrial(int days) {
    return '$days दिनों की मुफ़्त आज़माइश शुरू करें';
  }

  @override
  String get premiumSubscribe => 'सदस्यता लें';

  @override
  String get premiumDisclosure =>
      'सदस्यता अपने आप नवीनीकृत होती है। Google Play में कभी भी रद्द करें। आज़माइश खत्म होने से पहले रद्द करने पर कोई शुल्क नहीं लगेगा।';

  @override
  String get premiumRestore => 'खरीदारी बहाल करें';

  @override
  String get premiumTerms => 'सेवा की शर्तें';

  @override
  String get premiumPrivacy => 'निजता नीति';

  @override
  String get premiumStatus => 'Flare Premium';

  @override
  String get premiumActive => 'सदस्यता सक्रिय है';

  @override
  String get premiumInactive => 'कोई सक्रिय सदस्यता नहीं';

  @override
  String get premiumManage => 'सदस्यता प्रबंधित करें';

  @override
  String get premiumUnavailable => 'स्टोर उपलब्ध नहीं है। फिर कोशिश करें।';

  @override
  String get premiumInviteEntry => 'आमंत्रण कोड डालें';

  @override
  String get premiumInviteRedeem => 'रिडीम करें';

  @override
  String premiumInviteActive(String date) {
    return 'आमंत्रण वाला ट्रायल · $date को समाप्त होगा';
  }

  @override
  String get premiumInviteFree =>
      'मुफ़्त ऐक्सेस अपने आप खत्म हो जाता है और उसका नवीनीकरण नहीं होता।';

  @override
  String get premiumInviteInvalid => 'इस आमंत्रण कोड का इस्तेमाल नहीं हो सका।';

  @override
  String get premiumInviteAlreadyUsed =>
      'आप इस आमंत्रण कोड को पहले ही रिडीम कर चुके हैं।';

  @override
  String get premiumInvitePending =>
      'आपके आमंत्रण पर कार्रवाई हो रही है। थोड़ी देर बाद इसी कोड से फिर कोशिश करें।';

  @override
  String get premiumInviteRateLimited =>
      'बहुत ज़्यादा कोशिशें की गई हैं। बाद में फिर कोशिश करें।';

  @override
  String get premiumInviteUnavailable =>
      'फ़िलहाल आमंत्रण कोड रिडीम नहीं किए जा सकते। बाद में फिर कोशिश करें।';

  @override
  String get premiumRestoreEmpty => 'कोई सक्रिय सदस्यता नहीं मिली।';

  @override
  String premiumQuota(int limit) {
    return 'आज के सभी $limit AI अनुरोध इस्तेमाल हो गए हैं। कल फिर आएँ।';
  }

  @override
  String get premiumRateLimit =>
      'बहुत ज़्यादा अनुरोध हैं। थोड़ी देर बाद कोशिश करें।';

  @override
  String get premiumAiDisclaimer =>
      'AI के सुझाव केवल संदर्भ के लिए हैं, चिकित्सीय सलाह नहीं।';

  @override
  String get actorBodyLabel => 'थॉमस पात्र';

  @override
  String get actorBodyOriginal => 'कार्टून कोच';

  @override
  String get actorBodyTraining => 'प्रशिक्षण मॉडल';

  @override
  String get actorBodyShadow => 'रात की छाया';

  @override
  String get actorBodyChrome => 'रजत पंख';

  @override
  String get actorBodyStreet => 'स्ट्रीट';

  @override
  String get actorBodyRobot => 'मेका';

  @override
  String get actorBodyCyber => 'साइबर सिल्वर';

  @override
  String get appName => 'Flare थॉमस';

  @override
  String get flareStraightLegs => 'फ्लेयर (दोनों पैर सीधे)';

  @override
  String get tagline => 'हर चरण को समझें और अभ्यास करें।';

  @override
  String get watch => 'गतिविधि';

  @override
  String get library => 'अभ्यास';

  @override
  String get path => 'सीखने का मार्ग';

  @override
  String get progress => 'रिकॉर्ड';

  @override
  String get settings => 'सेटिंग';

  @override
  String get motionBrand => 'Flare · थॉमस सहायक';

  @override
  String get more => 'और';

  @override
  String get timeline => 'गतिविधि समयरेखा';

  @override
  String get phaseLabel => 'गतिविधि चरण';

  @override
  String get viewLabel => 'दृश्य';

  @override
  String get switchToMuscles => 'खड़े मांसपेशी मॉडल पर जाएँ';

  @override
  String get switchToMotion => 'थॉमस की गतिविधि पर जाएँ';

  @override
  String get fullLoop => 'पूरा चक्र · 8 चरण';

  @override
  String get practiceLoop => 'इस चरण को दोहराएँ';

  @override
  String get restoreLoop => 'पूरा चक्र बहाल करें';

  @override
  String get play => 'चलाएँ';

  @override
  String get pause => 'रोकें';

  @override
  String get resume => 'जारी रखें';

  @override
  String get resetView => 'दृश्य रीसेट करें';

  @override
  String get front => 'सामने';

  @override
  String get back => 'पीछे';

  @override
  String get goBack => 'वापस';

  @override
  String get side => 'बगल';

  @override
  String get homeGoToTraining => 'ट्रेनिंग पर जाएँ';

  @override
  String get loadingScene => '3D गतिविधि तैयार हो रही है…';

  @override
  String get sceneFailed =>
      '3D दृश्य अभी उपलब्ध नहीं है। गतिविधि पृष्ठ फिर खोलें।';

  @override
  String get retry => 'फिर प्रयास करें';

  @override
  String get muscles => 'इस चरण की मांसपेशियाँ';

  @override
  String get primary => 'मुख्य भूमिका';

  @override
  String get secondary => 'सहायक भूमिका';

  @override
  String get teachingNote =>
      'रंगीन क्षेत्र सीखने के लिए स्थान दिखाते हैं। वे EMG गतिविधि, मांसपेशियों की ताकत या उनकी सटीक सीमाएँ नहीं दर्शाते।';

  @override
  String get deepNote => 'धारीदार भाग गहरी मांसपेशियों का स्थान दिखाता है।';

  @override
  String get deepMotionNote => 'हाइलाइट गहरी मांसपेशी का स्थान दिखाता है।';

  @override
  String get bothSides => 'दोनों ओर';

  @override
  String get leftSide => 'बाईं ओर';

  @override
  String get rightSide => 'दाईं ओर';

  @override
  String get whyHere => 'इस चरण में भूमिका';

  @override
  String get relatedDrills => 'लक्षित अभ्यास';

  @override
  String get sourceNote => 'मॉडल और सीखने के लिए दिखाए स्थानों के बारे में';

  @override
  String get returnToMotion => 'उसी फ़्रेम पर लौटें';

  @override
  String get addToday => 'आज के अभ्यास में जोड़ें';

  @override
  String get addedToday => 'आज के अभ्यास में जोड़ा गया';

  @override
  String get tierA => 'A शरीर के वजन से';

  @override
  String get tierB => 'B घर के उपकरण';

  @override
  String get tierC => 'C जिम';

  @override
  String get all => 'सभी';

  @override
  String get supportSection => 'कंधे और बाँह का सहारा';

  @override
  String get coreSection => 'कोर समन्वय';

  @override
  String get legsSection => 'कूल्हे और पैरों का झूलना';

  @override
  String get searchDrills => 'अभ्यास या मांसपेशियाँ खोजें';

  @override
  String get libraryCount => '51 अभ्यास · 17 मांसपेशी समूह';

  @override
  String get noResults => 'मेल खाने वाले अभ्यास नहीं मिले। कोई और शब्द खोजें।';

  @override
  String get illustration => 'अभ्यास का प्रदर्शन';

  @override
  String get dose => 'सेट और समय';

  @override
  String get equipment => 'उपकरण';

  @override
  String get cues => 'तकनीक के संकेत';

  @override
  String get mistake => 'आम गलतियाँ';

  @override
  String get drillWhy => 'यह अभ्यास क्यों करें';

  @override
  String get safety => 'सुरक्षा';

  @override
  String get startTimer => 'अभ्यास शुरू करें';

  @override
  String get today => 'आज का अभ्यास';

  @override
  String get todayEmpty =>
      'आज का अभ्यास बनाने के लिए मांसपेशी विवरण या सूची से अभ्यास जोड़ें';

  @override
  String get remove => 'आज के अभ्यास से हटाएँ';

  @override
  String get clearMuscleFilter => 'मांसपेशी फ़िल्टर हटाएँ';

  @override
  String get countdown => 'तैयार हो जाएँ';

  @override
  String get work => 'अभ्यास जारी';

  @override
  String get rest => 'सेट के बीच आराम';

  @override
  String get switchSide => 'दूसरी ओर जाएँ';

  @override
  String get finished => 'अभ्यास पूरा';

  @override
  String get abandoned => 'सत्र समाप्त';

  @override
  String get paused => 'रुका हुआ';

  @override
  String get start => 'शुरू करें';

  @override
  String get completeSet => 'सेट पूरा करें';

  @override
  String get skipRest => 'आराम समाप्त करें';

  @override
  String get addRest => '+15 सेकंड आराम';

  @override
  String get saved => 'इस डिवाइस पर सहेजा गया';

  @override
  String get saving => 'सहेज रहे हैं…';

  @override
  String get saveFailed =>
      'सहेजना पूरा नहीं हुआ। यह सत्र अभी उपलब्ध है; फिर प्रयास करें।';

  @override
  String get storageReadFailed =>
      'स्थानीय रिकॉर्ड अभी पढ़े नहीं जा सकते। आपका मूल डेटा सुरक्षित है।';

  @override
  String get done => 'हो गया';

  @override
  String get manualMode =>
      'अभ्यास के निर्देशों का पालन करें, फिर हर सेट को स्वयं पूरा चिह्नित करें';

  @override
  String get backgroundPause =>
      'ऐप पृष्ठभूमि में जाने पर अभ्यास रुक जाता है। लौटकर जारी रखें पर टैप करें।';

  @override
  String setsLabel(int current, int total) {
    return 'सेट $current / $total';
  }

  @override
  String countLabel(int count) {
    return '$count दोहराव';
  }

  @override
  String secondsLabel(int seconds) {
    return '$seconds सेकंड';
  }

  @override
  String stageLabel(int stage) {
    return 'चरण $stage';
  }

  @override
  String get courseDraft =>
      'सीखने के मार्ग का मसौदा · 18 पाठ। पाठ और स्व-मूल्यांकन के मानदंडों की प्रशिक्षक से समीक्षा बाकी है; पूरा करने का अर्थ यह नहीं कि आपने गतिविधि में स्वतः महारत हासिल कर ली।';

  @override
  String get locked =>
      'पिछले चरण के पाठ और स्व-मूल्यांकन पूरे करने के बाद खुलेगा';

  @override
  String get current => 'वर्तमान चरण';

  @override
  String get passed => 'पूरा';

  @override
  String get lessons => 'पाठ';

  @override
  String get gate => 'चरण का स्व-मूल्यांकन';

  @override
  String get selfReport => 'स्वयं बताया गया; AI मूल्यांकन नहीं';

  @override
  String get confirmGate => 'मैंने बिना दर्द के पूरा किया';

  @override
  String get markLesson => 'पाठ को अभ्यास किया हुआ चिह्नित करें';

  @override
  String get lessonCompleted => 'अभ्यास दर्ज किया गया';

  @override
  String get watchPhases => 'संबंधित गतिविधि देखें';

  @override
  String get suggestedDrills => 'इस पाठ के अभ्यास';

  @override
  String get assessment => 'शुरुआती स्व-मूल्यांकन';

  @override
  String get assessmentNote =>
      'अपनी हाल की वास्तविक क्षमता के आधार पर चुनें। इसका उपयोग केवल शुरुआती स्तर चुनने के लिए है। कलाई में असहजता हो तो चरण 1 से शुरू करें। यह क्षमता या चिकित्सा का आकलन नहीं है।';

  @override
  String get wristTest => 'कलाई का विस्तार';

  @override
  String get compressionTest => 'सीधा पैर उठाना';

  @override
  String get supportTest => 'L-sit';

  @override
  String get dipsTest => 'नियंत्रित डिप्स';

  @override
  String get hipTest => 'स्ट्रैडल में कूल्हे खोलना';

  @override
  String get dipsGrade1 => '0–3 दोहराव · शुरुआती';

  @override
  String get dipsGrade2 => '4–7 दोहराव · बुनियादी';

  @override
  String get dipsGrade3 => '8–12 दोहराव · अच्छा';

  @override
  String get dipsGrade4 => '13 या अधिक · उत्कृष्ट';

  @override
  String get grade1 => 'पूरा नहीं / असहजता';

  @override
  String get grade2 => 'बुनियादी अभ्यास कर सकते हैं';

  @override
  String get grade3 => 'स्थिर प्रदर्शन; अभी और अभ्यास चाहिए';

  @override
  String get grade4 => 'आसानी से करते हैं; आगे बढ़ने के लिए तैयार';

  @override
  String get gradeShort1 => 'अभी नहीं';

  @override
  String get gradeShort2 => 'कर सकते हैं';

  @override
  String get gradeShort3 => 'स्थिर';

  @override
  String get gradeShort4 => 'आसान';

  @override
  String get dipsShort1 => '0–3';

  @override
  String get dipsShort2 => '4–7';

  @override
  String get dipsShort3 => '8–12';

  @override
  String get dipsShort4 => '13+';

  @override
  String get saveAssessment => 'स्व-मूल्यांकन वाला शुरुआती स्तर सहेजें';

  @override
  String get skipAssessment => 'बुनियादी स्तर से शुरू करें';

  @override
  String get assessmentSaved => 'स्व-मूल्यांकन इस डिवाइस पर सहेजा गया';

  @override
  String get welcomeTitle => 'एक पूरे चक्र को समझने योग्य चरणों में बाँटें';

  @override
  String get welcomeBody =>
      'असली 3D मॉडल को घुमाएँ, रोककर मांसपेशी चुनें और उससे जुड़ा अभ्यास खोलें। गतिविधि, चित्र और रिकॉर्ड इसी डिवाइस पर रहते हैं और ऑफलाइन काम करते हैं।';

  @override
  String get welcomeStep1 => 'देखें · धीमी गति और आठ चरण';

  @override
  String get welcomeStep2 => 'समझें · हर मुद्रा में मांसपेशियों की भूमिका';

  @override
  String get welcomeStep3 => 'अभ्यास करें · सेट, टाइमर और स्थानीय रिकॉर्ड';

  @override
  String get safetyBody =>
      'पहले कलाई और कंधों को गर्म करें। अपनी क्षमता के अनुसार अभ्यास करें और दर्द या चक्कर आने पर रुकें। पहली बार पूरा चक्र करते समय उपयुक्त जगह चुनें और किसी अनुभवी व्यक्ति को साथ रखें। यह सामग्री गतिविधि सिखाती है; निदान नहीं करती।';

  @override
  String get ackSafety => 'मैंने सुरक्षा निर्देश समझ लिए हैं';

  @override
  String get enterApp => '3D गतिविधि खोलें';

  @override
  String get history => 'रिकॉर्ड';

  @override
  String get historyEmpty =>
      'समयबद्ध अभ्यास पूरा करें, उसका रिकॉर्ड यहाँ दिखेगा';

  @override
  String get sessionCount => 'अभ्यास सत्र';

  @override
  String get activeMinutes => 'अभ्यास के मिनट';

  @override
  String get lessonCount => 'अभ्यास किए पाठ';

  @override
  String get incomplete => 'अधूरा';

  @override
  String get painFlag => 'असहजता दर्ज';

  @override
  String get aboutTitle => 'Flare के बारे में';

  @override
  String get aboutBody =>
      'स्थानीय विकास संस्करण 1.0.0। Thomas flare देखें, हर चरण में मांसपेशियों की भूमिका जानें, उपयुक्त अभ्यास चुनें और अभ्यास का रिकॉर्ड रखें। गतिविधि, मीडिया और अभ्यास रिकॉर्ड ऑफलाइन उपलब्ध हैं।';

  @override
  String get privacyTitle => 'स्थानीय डेटा और गोपनीयता';

  @override
  String get privacyBody =>
      'सेटिंग, आपकी योजनाएँ, स्व-मूल्यांकन और अभ्यास रिकॉर्ड केवल इसी डिवाइस पर सहेजे जाते हैं। मॉडल और मीडिया ऐप के साथ आते हैं; कुछ भी सर्वर पर अपलोड नहीं होता। ब्राउज़र पूर्वावलोकन का डेटा उसी ब्राउज़र का है। डिवाइस बदलने या फिर से इंस्टॉल करने से पहले बैकअप निर्यात करें।';

  @override
  String get creditsTitle => 'मॉडल और मीडिया के स्रोत';

  @override
  String get creditsBody =>
      'Snow Rig © Blender Foundation · CC BY 4.0; कपड़े, सामग्री और एनिमेशन में बदलाव किया गया। Human Base Meshes · Blender Studio और समुदाय के योगदानकर्ता · CC0. Three.js · MIT. मॉडल के रंगीन क्षेत्र शिक्षण पैनल हैं; वे अनुपलब्ध BodyParts3D शरीर-रचना मेश का विकल्प नहीं हैं। अभ्यास और ब्रांड की छवियाँ उपयोगकर्ता ने दी हैं; रिलीज़ से पहले लाइसेंस की जाँच बाकी है।';

  @override
  String get speedLabel => 'डिफ़ॉल्ट गति';

  @override
  String get qualityLabel => 'चित्र गुणवत्ता';

  @override
  String get balanced => 'संतुलित';

  @override
  String get battery => 'बैटरी बचाएँ';

  @override
  String get high => 'उच्च';

  @override
  String get exportBackup => 'स्थानीय बैकअप की प्रति बनाएँ';

  @override
  String get backupCopied =>
      'बैकअप कॉपी किया गया। इसे अपनी पसंद की फ़ाइल में सहेजें।';

  @override
  String get contentDraftNote =>
      'अभ्यास सीखने के सुझाव हैं। चित्र हर अभ्यास के निर्देशों का विकल्प नहीं हैं।';

  @override
  String get close => 'बंद करें';

  @override
  String pausedAt(String time) {
    return '$time सेकंड पर रुका';
  }

  @override
  String phaseHeading(String source, String name) {
    return '$source · $name';
  }

  @override
  String get primaryShort => 'मुख्य';

  @override
  String get secondaryShort => 'सहायक';

  @override
  String get together => 'साथ मिलकर';

  @override
  String get assistMuscles => 'सहायक मांसपेशियाँ';

  @override
  String get sceneNone => 'बिना उपकरण';

  @override
  String get sceneHome => 'घर पर';

  @override
  String get sceneGym => 'जिम';

  @override
  String get sceneNoneHint => 'शरीर के वजन से, कहीं भी';

  @override
  String get sceneHomeHint => 'रेज़िस्टेंस बैंड, डम्बल और घर के अन्य उपकरण';

  @override
  String get sceneGymHint => 'मशीन और फ्री वेट';

  @override
  String get chooseScene => 'अभ्यास का परिवेश चुनें';

  @override
  String trainGroup(String name) {
    return 'अभ्यास करें: $name';
  }

  @override
  String moreCount(int count) {
    return '+$count';
  }

  @override
  String get deepMotionHint => 'गहरी मांसपेशी · रंग स्थान दिखाता है';

  @override
  String get deepMusclesHint => 'गहरी मांसपेशी · धारियाँ स्थान दिखाती हैं';

  @override
  String get noDrillForTier =>
      'इस उपकरण स्तर पर इस मांसपेशी के लिए अभ्यास उपलब्ध नहीं हैं';

  @override
  String get brandEyebrow => 'FLARE';

  @override
  String get welcomeHeadline => 'Thomas flare';

  @override
  String get welcomeLine =>
      'गतिविधि देखें और जानें कि हर क्षण कौन-सी मांसपेशियाँ काम करती हैं।';

  @override
  String get startApp => 'शुरू करें';

  @override
  String get welcomeFootPrefix =>
      'आगे बढ़कर आप पुष्टि करते हैं कि आपने पढ़ लिया है';

  @override
  String get safetySheetEyebrow => 'अभ्यास से पहले';

  @override
  String get safetySheetTitle => 'तीन ज़रूरी बातें';

  @override
  String get safetyRule1 => 'पहले कलाई को गर्म करें';

  @override
  String get safetyRule1Note =>
      'अभ्यास शुरू करने से पहले कलाइयों और कंधे की हड्डियों को हिलाएँ।';

  @override
  String get safetyRule2 => 'तेज़ दर्द, सुन्नपन या चक्कर आने पर रुकें';

  @override
  String get safetyRule2Note => 'मांसपेशियों में मेहनत ठीक है, दर्द नहीं';

  @override
  String get safetyRule3 => 'यह गतिविधि सिखाने वाली सामग्री है';

  @override
  String get safetyRule3Note =>
      'यह प्रशिक्षक, डॉक्टर या पुनर्वास उपचार का विकल्प नहीं है। पहली बार पूरा चक्र करते समय किसी को साथ रखें।';

  @override
  String get gotIt => 'समझ गया';

  @override
  String get startWithAssessment => 'स्व-मूल्यांकन से शुरू करें';

  @override
  String get libraryHint => 'मांसपेशी समूह के अनुसार अभ्यास खोजें';

  @override
  String moreProgressHint(int count) {
    return 'इस सप्ताह $count दिन';
  }

  @override
  String get playbackSpeed => 'प्लेबैक गति';

  @override
  String phaseMoment(String source) {
    return '$source · इस क्षण मुख्य मांसपेशियाँ';
  }

  @override
  String othersInvolved(String names) {
    return 'अन्य शामिल · $names';
  }

  @override
  String groupCount(int count) {
    return 'और $count समूह';
  }

  @override
  String get allSections => 'सभी क्षेत्र';

  @override
  String get search => 'खोजें';

  @override
  String get closeSearch => 'खोज बंद करें';

  @override
  String get clearSearch => 'खोज मिटाएँ';

  @override
  String get spec => 'मात्रा';

  @override
  String get moreCuesAndSafety => 'अधिक संकेत, आम गलतियाँ और सुरक्षा';

  @override
  String get addTodayShort => 'आज जोड़ें';

  @override
  String get secondsUnit => 'सेकंड';

  @override
  String get painStopShort => 'असहज लगे तो रुकें';

  @override
  String get pathTitle => 'सीखने का मार्ग';

  @override
  String continueLesson(String title) {
    return 'जारी रखें · $title';
  }

  @override
  String get allDone => 'सब पूरा';

  @override
  String get confirmStageGates => 'पुष्टि बाकी · चरण की शर्तें';

  @override
  String get stageGates => 'चरण का स्व-मूल्यांकन · स्वयं बताया गया';

  @override
  String get weekDays => 'इस सप्ताह अभ्यास के दिन';

  @override
  String get streak => 'लगातार दिन';

  @override
  String get recent => 'हाल के';

  @override
  String get weekdayLabels => 'सोम,मंगल,बुध,गुरु,शुक्र,शनि,रवि';

  @override
  String get todayLabel => 'आज';

  @override
  String get completed => 'पूरा';

  @override
  String get playbackGroup => 'प्लेबैक';

  @override
  String get otherGroup => 'अन्य';

  @override
  String get aboutFlare => 'Flare के बारे में';

  @override
  String get aboutHint => 'संस्करण, स्रोत और लाइसेंस, स्थानीय डेटा';

  @override
  String get safetyHint => 'अभ्यास से पहले की तीन बातें';

  @override
  String get teachingTitle => 'शिक्षण संबंधी जानकारी';

  @override
  String get licenses => 'ओपन-सोर्स लाइसेंस';

  @override
  String minutesShort(int count) {
    return '$count मिनट';
  }

  @override
  String get lessonPhases => 'संबंधित गतिविधि चरण';

  @override
  String phasesShort(String list) {
    return 'चरण $list';
  }

  @override
  String get appearanceGroup => 'दिखावट';

  @override
  String get appearanceLabel => 'थीम';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeDark => 'गहरा';

  @override
  String get themeLight => 'हल्का';

  @override
  String get sceneLoading => '3D गतिविधि लोड हो रही है';

  @override
  String get endSessionTitle => 'यह सत्र समाप्त करें?';

  @override
  String get endSessionBody =>
      'पूरा किया गया भाग अधूरे रिकॉर्ड के रूप में सहेजा जाएगा।';

  @override
  String get endSessionConfirm => 'समाप्त करें और सहेजें';

  @override
  String get keepTraining => 'अभ्यास जारी रखें';

  @override
  String get removedFromToday => 'आज के अभ्यास से हटाया गया';

  @override
  String get undo => 'पूर्ववत करें';

  @override
  String get addedTodayToast => 'आज के अभ्यास में जोड़ा गया';

  @override
  String trainedOn(String day) {
    return 'अभ्यास किया · $day';
  }

  @override
  String notTrainedOn(String day) {
    return 'अभ्यास नहीं किया · $day';
  }

  @override
  String get drillDemo => 'अभ्यास का प्रदर्शन देखें';

  @override
  String get demoReplay => 'फिर चलाएँ';

  @override
  String get demoSeek => 'प्लेबैक स्थिति';

  @override
  String get demoSpeed => 'प्रदर्शन की गति';

  @override
  String get demoFailed => 'वीडियो अभी उपलब्ध नहीं है। फिर प्रयास करें।';

  @override
  String get demoPaused => 'अभ्यास रुका है; प्रदर्शन भी रुका है';

  @override
  String get languageLabel => 'भाषा';

  @override
  String get languageSystem => 'सिस्टम के अनुसार';

  @override
  String get languageTitle => 'ऐप की भाषा';

  @override
  String get sceneAccessibleTitle => 'Flare Thomas flare 3D गतिविधि';

  @override
  String weekDayLabel(String day) {
    return 'सप्ताह का दिन $day';
  }

  @override
  String get syncEffort => 'मांसपेशी मानचित्र';

  @override
  String get muscleMap => 'मांसपेशी मानचित्र';

  @override
  String get phaseMapAccessibility =>
      'गतिविधि चरण के साथ समकालित सामने और पीछे के मांसपेशी मानचित्र';

  @override
  String viewGroup(String group) {
    return '$group देखें';
  }

  @override
  String get reviewFirstPhases =>
      'चरण 09–11 की स्वयं समीक्षा करें: क्या पीछे का सहारा, भार बदलना और बगल का सहारा सहज रूप से जुड़े हैं?';

  @override
  String get reviewFullLoop =>
      'पूरे चक्र की स्वयं समीक्षा करें: क्या हाथ बदलना, पैर खोलना और लय सहज रूप से जुड़े हैं?';

  @override
  String get wristFlexion => 'कलाई मोड़ना';

  @override
  String get wristExtension => 'कलाई का विस्तार';

  @override
  String get plansByAngle => 'कोण के अनुसार';

  @override
  String get plansByMuscle => 'मांसपेशी समूह के अनुसार';

  @override
  String get anglePlanLabel => 'कोण की योजना';

  @override
  String get musclePlanLabel => 'मांसपेशी की योजना';

  @override
  String get angleSupportPlanIntro =>
      'एक हाथ ज़मीन पर रखकर पैरों को ऊँचे V में खोलें। इस सहारे को मज़बूत करें।';

  @override
  String get deltoidsPlanIntro =>
      'एक हाथ पर शरीर को थामें। हर फ्लेयर चक्कर में डेल्टॉइड काम करते हैं।';

  @override
  String get planTrainingContent => 'प्रशिक्षण क्रम';

  @override
  String get planMuscleLinkHint => 'योजना देखने के लिए मांसपेशी पर टैप करें';

  @override
  String get planSpecialized => 'लक्षित योजना';

  @override
  String planRestSeconds(int seconds) {
    return '$seconds सेकंड आराम';
  }

  @override
  String get planBodyweightSubstitution => 'बिना उपकरण वाला विकल्प';

  @override
  String get planBodyweightScene => 'बिना उपकरण';

  @override
  String get hubAngle => 'कोण';

  @override
  String get hubMuscle => 'मांसपेशियाँ';

  @override
  String hubMinutesFrom(int count) {
    return '$count मिनट से';
  }

  @override
  String get hubThreeTiers => 'तीन स्तर';

  @override
  String get hubPrimaryMuscles => 'इस चरण की मुख्य मांसपेशियाँ';

  @override
  String get hubSpecializedPlan => 'लक्षित योजना';

  @override
  String get hubSupportTab => 'सहारा';

  @override
  String get hubCoreTab => 'कोर';

  @override
  String get hubLegsTab => 'पैर';

  @override
  String get hubStillPlanning => 'तैयारी में';

  @override
  String get hubPlanComingSoon => 'लक्षित योजना की तैयारी जारी है';

  @override
  String hubViewNamedPlan(String name) {
    return '“$name” की योजना देखें';
  }

  @override
  String get hubPhase09Caption => 'दोनों हाथों पर टिककर फैले पैर सामने उठाएँ।';

  @override
  String get hubPhase10Caption => 'दोनों हाथों से भार एक हाथ पर ले जाएँ।';

  @override
  String get hubPhase11Caption =>
      'एक हाथ पर पूरे शरीर को बगल की ओर टिकाएँ। सबसे ज़्यादा भार उसी कंधे पर पड़ता है।';

  @override
  String get hubPhase12Caption =>
      'शरीर को सामने की ओर मोड़ें और आगे से पैरों की जगह कैंची की तरह बदलें।';

  @override
  String get hubPhase13Caption =>
      'दोनों हाथ पीछे टिकाएँ और फैले पैर पीछे घुमाएँ।';

  @override
  String get hubPhase14Caption =>
      'सहारा देने वाला हाथ बदलें और सीधे पैर पीछे घुमाएँ।';

  @override
  String get hubPhase15Caption =>
      'दूसरे हाथ पर टिककर पैरों का ऊँचा V बनाए रखें।';

  @override
  String get hubPhase16Caption => 'मुँह नीचे की ओर घुमाएँ और पैर पीछे ले जाएँ।';

  @override
  String get planTierBeginner => 'शुरुआती';

  @override
  String get planTierIntermediate => 'मध्यम';

  @override
  String get planTierAdvanced => 'उन्नत';

  @override
  String get planVariantBeginner => 'शुरुआती';

  @override
  String get planVariantPro => 'प्रो';

  @override
  String get planActiveMuscles => 'सक्रिय मांसपेशियाँ';

  @override
  String get planExercises => 'व्यायाम';

  @override
  String planDosePerSide(String dose) {
    return '$dose · हर तरफ़';
  }

  @override
  String get planTierSummary => 'शुरुआती · मध्यम · उन्नत';

  @override
  String get plans => 'प्लान';

  @override
  String get plansHint => 'लक्षित अभ्यास और आपकी योजनाएँ';

  @override
  String get plansLastSession => 'पिछला सत्र';

  @override
  String get plansContinue => 'जारी रखें';

  @override
  String get plansToday => 'आज';

  @override
  String get plansYesterday => 'कल';

  @override
  String plansFinishedCount(int completed, int total) {
    return '$completed/$total अभ्यास';
  }

  @override
  String get plansNewCompactHint => 'नियमित अभ्यास जोड़ें';

  @override
  String get plansNewEmptyHint => 'अपने सबसे आम अभ्यासों को साथ रखें';

  @override
  String get plansAnglesTitle => 'फ़्लेयर के कठिन कोण';

  @override
  String get plansAnglesDescription =>
      'एक पूरे चक्कर के सबसे कठिन हिस्सों में स्थिरता बनाएँ।';

  @override
  String get plansMusclesTitle => 'मज़बूत करने वाले मांसपेशी समूह';

  @override
  String get plansMusclesDescription =>
      'फ़्लेयर के दौरान सबसे अधिक भार वाले हिस्से।';

  @override
  String plansSeeAll(int count) {
    return 'सभी $count';
  }

  @override
  String get plansOneHandSupport => 'एक हाथ का सहारा';

  @override
  String get plansTwoHandSupport => 'दो हाथों का सहारा';

  @override
  String get plansThreeLevels => '3 स्तर';

  @override
  String get plansAiTitle => 'AI योजना';

  @override
  String get plansAiHint => 'जगह, समय और मांसपेशी समूह चुनें।';

  @override
  String get plansAiUnavailable => 'AI उपलब्ध नहीं है';

  @override
  String get plansReady => 'तैयार सेट';

  @override
  String get plansMine => 'मेरे प्लान';

  @override
  String get planNew => 'नया प्लान';

  @override
  String get planNewHint =>
      'बार-बार किए जाने वाले अभ्यास जोड़ें और एक टैप में शुरू करें';

  @override
  String planMeta(int count, int minutes) {
    return '$count अभ्यास · लगभग $minutes मिनट';
  }

  @override
  String get planStart => 'शुरू करें';

  @override
  String get planSaveAsMine => 'मेरे प्लान में सहेजें';

  @override
  String get premiumCopyRoutine => 'प्लान कॉपी करें';

  @override
  String get planSaved => 'मेरे प्लान में सहेजा गया';

  @override
  String get planEdit => 'संपादित करें';

  @override
  String get planDelete => 'प्लान हटाएँ';

  @override
  String get planDeleted => 'प्लान हटाया गया';

  @override
  String get planNameHint => 'प्लान का नाम';

  @override
  String get planDefaultName => 'मेरा सत्र';

  @override
  String get planAddDrills => 'अभ्यास जोड़ें';

  @override
  String get planEmptyDrills => 'अभी कोई अभ्यास नहीं। कुछ जोड़ें';

  @override
  String get planSave => 'सहेजें';

  @override
  String get planAddTo => 'प्लान में जोड़ें';

  @override
  String planAddedTo(String name) {
    return '“$name” में जोड़ा गया';
  }

  @override
  String get planNewWith => 'इस अभ्यास के साथ नया प्लान';

  @override
  String get planNext => 'अगला';

  @override
  String get planSkip => 'छोड़ें';

  @override
  String get planAllDone => 'सेट पूरा हुआ';

  @override
  String get pickerSearchHint => 'अभ्यास खोजें';

  @override
  String pickerResultsCount(int count) {
    return 'कुल $count अभ्यास';
  }

  @override
  String get pickerNoResults => 'कोई मिलता-जुलता अभ्यास नहीं मिला';

  @override
  String pickerPrimaryMuscles(String muscles) {
    return 'मुख्य मांसपेशियाँ: $muscles';
  }

  @override
  String get pickerTitle => 'अभ्यास चुनें';

  @override
  String pickerSelected(int count) {
    return '$count चुने गए';
  }

  @override
  String get planReorderHint => 'क्रम बदलने के लिए हैंडल खींचें';

  @override
  String get planRemoveDrill => 'प्लान से हटाएँ';

  @override
  String get presetWarmup => 'वार्म-अप';

  @override
  String get presetWarmupLine =>
      'हर सत्र से पहले कलाई और कंधे की हड्डियाँ जगाएँ';

  @override
  String get presetSupport => 'हाथों का सहारा';

  @override
  String get presetSupportLine => 'ज़मीन थामें, स्थिर रहें';

  @override
  String get presetCore => 'कोर कम्प्रेशन';

  @override
  String get presetCoreLine => 'कूल्हे उठाएँ, पैर अंदर मोड़ें';

  @override
  String get presetLegs => 'पैरों के घेरे';

  @override
  String get presetLegsLine => 'पैर खोलें, बड़े घेरे घुमाएँ';

  @override
  String get presetSide => 'साइड सपोर्ट';

  @override
  String get presetSideLine => 'स्थिर साइड प्लैंक, बदलते समय कंधा न झुके';

  @override
  String get presetFlare => 'पूरी फ्लेयर चेन';

  @override
  String get presetFlareLine => 'फ्लेयर के सभी मुख्य मांसपेशी समूह एक सेट में';

  @override
  String get planUpNext => 'आगे';

  @override
  String planDrillCount(int count) {
    return '$count अभ्यास';
  }

  @override
  String get settingsHint => 'रूप, प्लेबैक, गुणवत्ता';

  @override
  String get planRunEnded => 'सत्र समाप्त';

  @override
  String get trainerSoundOn => 'आवाज़ और ध्वनियाँ चालू करें';

  @override
  String get trainerSoundOff => 'आवाज़ और ध्वनियाँ बंद करें';

  @override
  String get filterAction => 'फ़िल्टर';

  @override
  String get filterReset => 'रीसेट';

  @override
  String filterShowCount(int count) {
    return '$count अभ्यास दिखाएँ';
  }

  @override
  String get filterScene => 'परिवेश';

  @override
  String get filterSection => 'क्षेत्र';

  @override
  String get pickerAdded => 'जोड़ा गया';

  @override
  String get recordsStreakUnit => 'दिन लगातार';

  @override
  String get recordsSessions => 'सत्र';

  @override
  String get recordsMinutes => 'मिनट';

  @override
  String get recordsDays => 'अभ्यास के दिन';

  @override
  String get recordsThisWeek => 'इस सप्ताह';

  @override
  String get recordsHeatmap => 'पिछले 16 सप्ताह';

  @override
  String get recordsMilestones => 'उपलब्धियाँ';

  @override
  String milestoneDays(int count) {
    return 'लगातार $count दिन';
  }

  @override
  String milestoneLeft(int count) {
    return '$count दिन बाकी';
  }

  @override
  String milestoneEarned(String date) {
    return '$date को हासिल';
  }

  @override
  String get milestoneLocked => 'लॉक';

  @override
  String milestoneUnlocked(int count) {
    return 'उपलब्धि मिली: लगातार $count दिन';
  }

  @override
  String get recordsEmptyTitle => 'अभी कोई सत्र नहीं';

  @override
  String get recordsEmptyAction => 'पहला अभ्यास करें';

  @override
  String get heatLess => 'कम';

  @override
  String get heatMore => 'ज़्यादा';

  @override
  String pickerAddCount(int count) {
    return '$count अभ्यास जोड़ें';
  }

  @override
  String libraryDose(int sets, String amount) {
    return '$sets सेट × $amount';
  }

  @override
  String get planEquipmentNeeded => 'ज़रूरी सामान:';

  @override
  String planEquipmentNameForId(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'mat': 'व्यायाम मैट',
      'chair': 'कुर्सी',
      'band': 'रेज़िस्टेंस बैंड',
      'dumbbell': 'डम्बल',
      'wall': 'दीवार',
      'cable': 'केबल मशीन',
      'block': 'योग ब्लॉक',
      'pullup_bar': 'पुल-अप बार',
      'parallettes': 'नीचे वाले समानांतर बार',
      'dip_bars': 'डिप बार',
      'slider': 'स्लाइडिंग डिस्क',
      'rings': 'जिमनास्टिक रिंग',
      'landmine': 'लैंडमाइन अटैचमेंट',
      'swiss_ball': 'व्यायाम बॉल',
      'roman_chair': 'रोमन चेयर',
      'kettlebell': 'केटलबेल',
      'reverse_hyper': 'रिवर्स हाइपर मशीन',
      'ghd': 'ग्लूट-हैम ट्रेनर',
      'hip_abductor_machine': 'हिप एबडक्टर मशीन',
      'leg_extension_machine': 'लेग एक्सटेंशन मशीन',
      'foam_roller': 'फोम रोलर',
      'towel': 'तौलिया',
      'doorframe': 'दरवाज़े का फ़्रेम',
      'bench': 'व्यायाम बेंच',
      'barbell': 'बारबेल',
      'clamp_pad': 'छोटा पैड',
      'door_anchor': 'दरवाज़े का एंकर',
      'ankle_strap': 'टखने का स्ट्रैप',
      'countertop': 'मज़बूत काउंटर',
      'ab_wheel': 'एब व्हील',
      'stable_table': 'मज़बूत मेज़',
      'sofa_bed_anchor': 'मज़बूत सोफ़े या बिस्तर पर बाँधने की जगह',
      'stairs': 'सीढ़ियाँ',
      'table': 'मेज़ या काउंटर',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get warmupCooldownHeading => 'कसरत से पहले और बाद में';

  @override
  String get preWorkoutWarmup => 'कसरत से पहले वार्म-अप';

  @override
  String get warmupStretch => 'कसरत से पहले स्ट्रेचिंग';

  @override
  String get warmupActivation => 'मांसपेशियों की सक्रियता';

  @override
  String get noWarmupDrills => 'अभी कोई वार्म-अप व्यायाम उपलब्ध नहीं है';

  @override
  String get postWorkoutStretch => 'कसरत के बाद';

  @override
  String preWorkoutWarmupPrompt(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return 'अभी वार्म-अप नहीं किया? $minutesString मिनट · ';
  }

  @override
  String planCirclesInBothDirections(int count) {
    return 'हर तरफ़, हर दिशा में $count चक्कर';
  }

  @override
  String get planCircleClockwise => 'घड़ी की दिशा में';

  @override
  String get planCircleCounterclockwise => 'घड़ी की विपरीत दिशा में';

  @override
  String planPeakHold(int seconds) {
    return 'ऊपर $seconds सेकंड रुकें';
  }

  @override
  String get continuePostWorkoutStretch => 'कसरत के बाद की दिनचर्या शुरू करें';

  @override
  String get cooldownPlanCardSubtitle => '3 स्तर · शरीर का वज़न';

  @override
  String get cooldownStrengtheningHeading => 'A लक्षित मज़बूती';

  @override
  String get cooldownStretchHeading => 'B पूरे शरीर की स्ट्रेचिंग';

  @override
  String get skipCooldownStrengthening =>
      'मज़बूती वाले व्यायाम छोड़कर सीधे स्ट्रेचिंग करें';

  @override
  String get cooldownStrengtheningAdvice =>
      'इसे हफ़्ते में 2–3 बार एक दिन छोड़कर करें। अगर आज शरीर के ऊपरी हिस्से की ताकत की कसरत कर चुके हैं या कलाइयों में दर्द है, तो मज़बूती वाले व्यायाम छोड़ दें।';

  @override
  String cooldownStrengtheningRounds(int rounds) {
    return '$rounds राउंड';
  }

  @override
  String cooldownStrengtheningRest(int seconds, int roundSeconds) {
    return 'व्यायामों के बीच $seconds सेकंड · राउंड के बीच $roundSeconds सेकंड';
  }

  @override
  String cooldownSecondsRange(int min, int max) {
    return '$min–$max सेकंड';
  }

  @override
  String cooldownRepsRange(int min, int max) {
    return '$min–$max बार';
  }

  @override
  String cooldownRepsPerPosition(int reps) {
    return 'हर मुद्रा में $reps बार';
  }

  @override
  String cooldownPnfSeconds(int seconds) {
    return '$seconds सेकंड PNF';
  }

  @override
  String bodyweightPlanMinutes(int minutes) {
    return '$minutes मिनट · शरीर का वज़न';
  }

  @override
  String get temporaryPlanDemo => 'अस्थायी डेमो';
}
