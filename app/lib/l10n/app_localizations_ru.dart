// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get premiumPreviewBadge => 'FLARE PRO';

  @override
  String get premiumPreviewSubscribe => 'Открыть Flare Pro';

  @override
  String get premiumPreviewFooter =>
      'Тренировки, история и персональные планы доступны после подписки.';

  @override
  String get premiumPreviewBenefitStreak => 'Дни подряд';

  @override
  String get premiumPreviewBenefitMilestones => 'Достижения';

  @override
  String get premiumPreviewBenefitDuration => 'Время тренировки';

  @override
  String get premiumPreviewBenefitActions => 'Выбор упражнений';

  @override
  String get premiumPreviewBenefitSets => 'Настройка подходов';

  @override
  String get premiumPreviewBenefitSaves => 'Планы без ограничений';

  @override
  String get premiumPreviewBenefitVoice => 'Голосовой таймер';

  @override
  String get premiumPreviewBenefitDemos => 'Показ упражнений';

  @override
  String get premiumPreviewBenefitLogging => 'Автозапись';

  @override
  String get premiumPreviewRecordsTitle => 'Записывайте каждую тренировку';

  @override
  String get premiumPreviewRecordsHighlight => 'каждую';

  @override
  String get premiumPreviewRecordsDescription =>
      'Длительность, дни подряд и достижения сохраняются автоматически, чтобы прогресс был виден сразу.';

  @override
  String get premiumPreviewPlanEditorTitle => 'Создайте свой план';

  @override
  String get premiumPreviewPlanEditorHighlight => 'свой';

  @override
  String get premiumPreviewPlanEditorDescription =>
      'Выбирайте упражнения, настраивайте подходы и сохраняйте свой план тренировок.';

  @override
  String get premiumPreviewTrainingTitle =>
      'Тренируйтесь по подсказкам, каждый подход важен';

  @override
  String get premiumPreviewTrainingHighlight => 'каждый подход';

  @override
  String get premiumPreviewTrainingDescription =>
      'Следуйте голосовым подсказкам и демонстрациям упражнений. В конце тренировка сохранится автоматически.';

  @override
  String premiumConditionalTrial(int days) {
    return 'При наличии права — $days дн. бесплатно';
  }

  @override
  String premiumSubscribeAt(String price) {
    return 'Подписаться за $price';
  }

  @override
  String premiumTrialOffer(int days) {
    return 'Бесплатный пробный период: $days дн.';
  }

  @override
  String premiumPlanSummary(int count) {
    return '$count трен. планов для всех фаз флэра';
  }

  @override
  String get premiumAngleCount => 'Ключевые углы';

  @override
  String get premiumMuscleCount => 'Группы мышц';

  @override
  String get premiumLevelCount => 'Уровни';

  @override
  String get premiumVoiceTitle => 'Голосовые подсказки и 3D-демонстрации';

  @override
  String get premiumVoiceDescription =>
      'Подсказки о повторах, смене стороны и отдыхе';

  @override
  String get premiumCustomDescription =>
      'Составьте план из привычных упражнений';

  @override
  String get premiumPerYear => '/год';

  @override
  String get premiumPerMonth => '/мес.';

  @override
  String premiumStoreOffline(String store) {
    return 'Не удалось подключиться к $store. Действуют цены магазина.';
  }

  @override
  String premiumStoreRetryFailed(String store) {
    return 'Подключиться к $store по-прежнему не удаётся. Повторите попытку позже.';
  }

  @override
  String premiumTrialRenewal(String price, String store) {
    return 'После пробного периода подписка продлится за $price. Отменить можно в любое время в $store.';
  }

  @override
  String premiumPaidRenewal(String price, String store) {
    return 'Подписка продлится за $price. Отменить можно в любое время в $store.';
  }

  @override
  String premiumStoreRenewal(String store) {
    return 'Подписка продлевается автоматически. Отменить можно в $store.';
  }

  @override
  String get premiumTitle => 'Откройте Flare Premium';

  @override
  String get premiumSubtitle => 'Создайте свою тренировку';

  @override
  String get premiumAiCoach =>
      'Начинайте любую тренировку по плану в любое время';

  @override
  String get premiumAiPlans =>
      'Планы по углу и группе мышц на трёх уровнях сложности';

  @override
  String get premiumCustomWorkouts => 'Неограниченное число своих тренировок';

  @override
  String get premiumMonthly => 'На месяц';

  @override
  String get premiumYearly => 'На год';

  @override
  String premiumMonthlyEstimate(String price) {
    return 'Около $price в месяц';
  }

  @override
  String premiumSavings(int percent) {
    return 'Экономия $percent%';
  }

  @override
  String premiumTrial(int days) {
    return 'Бесплатная пробная версия на $days дн.';
  }

  @override
  String get premiumSubscribe => 'Подписаться';

  @override
  String get premiumDisclosure =>
      'Подписка продлевается автоматически. Её можно отменить в Google Play в любое время. Если отменить подписку до конца пробного периода, плата не будет списана.';

  @override
  String get premiumRestore => 'Восстановить покупки';

  @override
  String get premiumTerms => 'Условия использования';

  @override
  String get premiumPrivacy => 'Политика конфиденциальности';

  @override
  String get premiumStatus => 'Flare Premium';

  @override
  String get premiumActive => 'Подписка активна';

  @override
  String get premiumInactive => 'Нет активной подписки';

  @override
  String get premiumManage => 'Управлять подпиской';

  @override
  String get premiumUnavailable => 'Магазин недоступен. Попробуйте ещё раз.';

  @override
  String get premiumInviteEntry => 'Введите код приглашения';

  @override
  String get premiumInviteRedeem => 'Активировать';

  @override
  String premiumInviteActive(String date) {
    return 'Пробный доступ по приглашению · Истекает $date';
  }

  @override
  String get premiumInviteFree =>
      'Бесплатный доступ прекращается автоматически и не продлевается.';

  @override
  String get premiumInviteInvalid =>
      'Не удалось использовать этот код приглашения.';

  @override
  String get premiumInviteAlreadyUsed =>
      'Вы уже активировали этот код приглашения.';

  @override
  String get premiumInvitePending =>
      'Ваше приглашение обрабатывается. Через некоторое время попробуйте ввести тот же код снова.';

  @override
  String get premiumInviteRateLimited =>
      'Слишком много попыток. Повторите попытку позже.';

  @override
  String get premiumInviteUnavailable =>
      'Активация кодов приглашения временно недоступна. Повторите попытку позже.';

  @override
  String get premiumRestoreEmpty => 'Активная подписка не найдена.';

  @override
  String premiumQuota(int limit) {
    return 'Лимит запросов к ИИ на сегодня исчерпан ($limit). Возвращайтесь завтра.';
  }

  @override
  String get premiumRateLimit =>
      'Слишком много запросов. Повторите попытку чуть позже.';

  @override
  String get premiumAiDisclaimer =>
      'Рекомендации ИИ носят справочный характер и не являются медицинской консультацией.';

  @override
  String get actorBodyLabel => 'Персонаж Томаса';

  @override
  String get actorBodyOriginal => 'Тренер';

  @override
  String get actorBodyTraining => 'Манекен';

  @override
  String get actorBodyShadow => 'Тень';

  @override
  String get actorBodyChrome => 'Серебряное крыло';

  @override
  String get actorBodyStreet => 'Уличный';

  @override
  String get actorBodyRobot => 'Меха';

  @override
  String get actorBodyCyber => 'Киберсеребро';

  @override
  String get appName => 'Flare Томас';

  @override
  String get flareStraightLegs => 'Flare (прямые ноги)';

  @override
  String get tagline => 'Поймите движение. Тренируйте каждый этап.';

  @override
  String get watch => 'Движение';

  @override
  String get library => 'Тренировки';

  @override
  String get path => 'Путь';

  @override
  String get progress => 'Записи';

  @override
  String get settings => 'Настройки';

  @override
  String get motionBrand => 'Flare · помощник Томаса';

  @override
  String get more => 'Ещё';

  @override
  String get timeline => 'Шкала движения';

  @override
  String get phaseLabel => 'Фаза движения';

  @override
  String get viewLabel => 'Вид';

  @override
  String get switchToMuscles => 'Показать стоящую модель мышц';

  @override
  String get switchToMotion => 'Показать движение Томаса';

  @override
  String get fullLoop => 'Полный цикл · 8 фаз';

  @override
  String get practiceLoop => 'Повторять эту фазу';

  @override
  String get restoreLoop => 'Восстановить полный цикл';

  @override
  String get play => 'Воспроизвести';

  @override
  String get pause => 'Пауза';

  @override
  String get resume => 'Продолжить';

  @override
  String get resetView => 'Сбросить вид';

  @override
  String get front => 'Спереди';

  @override
  String get back => 'Сзади';

  @override
  String get goBack => 'Назад';

  @override
  String get side => 'Сбоку';

  @override
  String get homeGoToTraining => 'К тренировке';

  @override
  String get loadingScene => 'Подготовка 3D-движения…';

  @override
  String get sceneFailed =>
      '3D-просмотр временно недоступен. Откройте страницу движения ещё раз.';

  @override
  String get retry => 'Повторить';

  @override
  String get muscles => 'Мышцы в этой фазе';

  @override
  String get primary => 'Основная роль';

  @override
  String get secondary => 'Вспомогательная роль';

  @override
  String get teachingNote =>
      'Цветные области показывают учебные зоны. Они не обозначают активность ЭМГ, силу мышц или точные границы мышц.';

  @override
  String get deepNote => 'Штриховка показывает расположение глубоких мышц.';

  @override
  String get deepMotionNote =>
      'Подсветка показывает расположение глубокой мышцы.';

  @override
  String get bothSides => 'С обеих сторон';

  @override
  String get leftSide => 'Слева';

  @override
  String get rightSide => 'Справа';

  @override
  String get whyHere => 'Роль в этой фазе';

  @override
  String get relatedDrills => 'Целевые упражнения';

  @override
  String get sourceNote => 'О модели и учебных зонах';

  @override
  String get returnToMotion => 'Вернуться к тому же кадру';

  @override
  String get addToday => 'Добавить в сегодняшнюю тренировку';

  @override
  String get addedToday => 'Добавлено в сегодняшнюю тренировку';

  @override
  String get tierA => 'A С весом тела';

  @override
  String get tierB => 'B Домашний инвентарь';

  @override
  String get tierC => 'C Тренажёрный зал';

  @override
  String get all => 'Все';

  @override
  String get supportSection => 'Опора плеч и рук';

  @override
  String get coreSection => 'Координация корпуса';

  @override
  String get legsSection => 'Мах ногами и движение бёдер';

  @override
  String get searchDrills => 'Поиск упражнений и мышц';

  @override
  String get libraryCount => '51 упражнение · 17 групп мышц';

  @override
  String get noResults =>
      'Подходящих упражнений нет. Попробуйте другой запрос.';

  @override
  String get illustration => 'Демонстрация упражнения';

  @override
  String get dose => 'Подходы и время';

  @override
  String get equipment => 'Инвентарь';

  @override
  String get cues => 'Техника выполнения';

  @override
  String get mistake => 'Типичные ошибки';

  @override
  String get drillWhy => 'Зачем это упражнение';

  @override
  String get safety => 'Безопасность';

  @override
  String get startTimer => 'Начать тренировку';

  @override
  String get today => 'Тренировка на сегодня';

  @override
  String get todayEmpty =>
      'Добавьте упражнения из описания мышц или библиотеки, чтобы составить тренировку на сегодня';

  @override
  String get remove => 'Убрать из сегодняшней тренировки';

  @override
  String get clearMuscleFilter => 'Сбросить фильтр мышц';

  @override
  String get countdown => 'Приготовьтесь';

  @override
  String get work => 'Тренировка';

  @override
  String get rest => 'Отдых между подходами';

  @override
  String get switchSide => 'Сменить сторону';

  @override
  String get finished => 'Тренировка завершена';

  @override
  String get abandoned => 'Занятие завершено';

  @override
  String get paused => 'На паузе';

  @override
  String get start => 'Начать';

  @override
  String get completeSet => 'Завершить подход';

  @override
  String get skipRest => 'Закончить отдых';

  @override
  String get addRest => '+15 с отдыха';

  @override
  String get saved => 'Сохранено на этом устройстве';

  @override
  String get saving => 'Сохранение…';

  @override
  String get saveFailed =>
      'Не удалось завершить сохранение. Занятие пока доступно; попробуйте ещё раз.';

  @override
  String get storageReadFailed =>
      'Локальные записи временно недоступны. Исходные данные сохранены.';

  @override
  String get done => 'Готово';

  @override
  String get manualMode =>
      'Выполняйте упражнение по инструкции и вручную отмечайте завершение каждого подхода';

  @override
  String get backgroundPause =>
      'При переходе приложения в фон тренировка приостанавливается. Нажмите «Продолжить», когда вернётесь.';

  @override
  String setsLabel(int current, int total) {
    return 'Подход $current из $total';
  }

  @override
  String countLabel(int count) {
    return '$count повторений';
  }

  @override
  String secondsLabel(int seconds) {
    return '$seconds с';
  }

  @override
  String stageLabel(int stage) {
    return 'Этап $stage';
  }

  @override
  String get courseDraft =>
      'Черновик учебного плана · 18 уроков. Тренеру ещё предстоит проверить уроки и пороги самооценки; завершение не означает автоматически, что вы освоили движение.';

  @override
  String get locked => 'Откроется после уроков и самооценки предыдущего этапа';

  @override
  String get current => 'Текущий этап';

  @override
  String get passed => 'Завершён';

  @override
  String get lessons => 'Уроки';

  @override
  String get gate => 'Самооценка этапа';

  @override
  String get selfReport => 'Самооценка пользователя; не оценка ИИ';

  @override
  String get confirmGate => 'Я выполнил упражнение без боли';

  @override
  String get markLesson => 'Отметить урок как выполненный на практике';

  @override
  String get lessonCompleted => 'Практика записана';

  @override
  String get watchPhases => 'Посмотреть связанное движение';

  @override
  String get suggestedDrills => 'Упражнения к уроку';

  @override
  String get assessment => 'Начальная самооценка';

  @override
  String get assessmentNote =>
      'Выберите вариант по своему последнему реальному результату. Это нужно только для выбора начального уровня. При дискомфорте в запястье начните с этапа 1. Это не оценка способностей и не медицинская оценка.';

  @override
  String get wristTest => 'Разгибание запястья';

  @override
  String get compressionTest => 'Подъём прямой ноги';

  @override
  String get supportTest => 'L-sit';

  @override
  String get dipsTest => 'Отжимания на брусьях с контролем';

  @override
  String get hipTest => 'Раскрытие бёдер в шпагате';

  @override
  String get dipsGrade1 => '0–3 повторения · Начальный';

  @override
  String get dipsGrade2 => '4–7 повторений · Базовый';

  @override
  String get dipsGrade3 => '8–12 повторений · Хорошо';

  @override
  String get dipsGrade4 => '13 и более · Отлично';

  @override
  String get grade1 => 'Не выполнено / дискомфорт';

  @override
  String get grade2 => 'Может выполнять базовые упражнения';

  @override
  String get grade3 => 'Выполняет стабильно, нужно закрепить';

  @override
  String get grade4 => 'Выполняет легко, готов двигаться дальше';

  @override
  String get gradeShort1 => 'Пока нет';

  @override
  String get gradeShort2 => 'Получается';

  @override
  String get gradeShort3 => 'Стабильно';

  @override
  String get gradeShort4 => 'Легко';

  @override
  String get dipsShort1 => '0–3';

  @override
  String get dipsShort2 => '4–7';

  @override
  String get dipsShort3 => '8–12';

  @override
  String get dipsShort4 => '13+';

  @override
  String get saveAssessment => 'Сохранить выбранный начальный уровень';

  @override
  String get skipAssessment => 'Начать с основ';

  @override
  String get assessmentSaved => 'Самооценка сохранена на этом устройстве';

  @override
  String get welcomeTitle => 'Разберите полный круг на понятные этапы';

  @override
  String get welcomeBody =>
      'Поворачивайте настоящую 3D-модель, ставьте её на паузу, выбирайте мышцы и переходите к подходящему упражнению. Движение, иллюстрации и записи хранятся на устройстве и доступны офлайн.';

  @override
  String get welcomeStep1 => 'Смотрите · Замедление и восемь фаз';

  @override
  String get welcomeStep2 => 'Понимайте · Роль мышц в каждой позе';

  @override
  String get welcomeStep3 =>
      'Тренируйтесь · Подходы, таймеры и локальные записи';

  @override
  String get safetyBody =>
      'Сначала разогрейте запястья и плечи. Тренируйтесь по своим возможностям и остановитесь при боли или головокружении. Для первого полного круга выберите подходящее место и попросите опытного человека быть рядом. Это учебные материалы о движении, они не ставят диагноз.';

  @override
  String get ackSafety => 'Я понял рекомендации по безопасности';

  @override
  String get enterApp => 'Открыть 3D-движение';

  @override
  String get history => 'Записи';

  @override
  String get historyEmpty =>
      'Завершите тренировку с таймером, чтобы увидеть её здесь';

  @override
  String get sessionCount => 'Тренировки';

  @override
  String get activeMinutes => 'Минут тренировки';

  @override
  String get lessonCount => 'Уроки на практике';

  @override
  String get incomplete => 'Не завершено';

  @override
  String get painFlag => 'Отмечен дискомфорт';

  @override
  String get aboutTitle => 'О Flare';

  @override
  String get aboutBody =>
      'Локальная версия для разработки 1.0.0. Посмотрите Thomas flare, узнайте о роли мышц в каждой фазе, выберите подходящие упражнения и записывайте тренировки. Движение, материалы и записи доступны офлайн.';

  @override
  String get privacyTitle => 'Локальные данные и конфиденциальность';

  @override
  String get privacyBody =>
      'Настройки, ваши планы, самооценки и записи хранятся только на этом устройстве. Модели и материалы входят в приложение; на сервер ничего не загружается. Данные браузерного предпросмотра принадлежат этому браузеру. Перед переносом или переустановкой экспортируйте резервную копию.';

  @override
  String get creditsTitle => 'Источники моделей и материалов';

  @override
  String get creditsBody =>
      'Snow Rig © Blender Foundation · CC BY 4.0; одежда, материалы и анимация изменены. Human Base Meshes · Blender Studio и участники сообщества · CC0. Three.js · MIT. Цветные области манекена — учебные панели, они не заменяют отсутствующие анатомические сетки BodyParts3D. Изображения упражнений и бренда предоставлены пользователем; перед выпуском ещё нужно проверить лицензии.';

  @override
  String get speedLabel => 'Скорость по умолчанию';

  @override
  String get qualityLabel => 'Качество изображения';

  @override
  String get balanced => 'Сбалансированное';

  @override
  String get battery => 'Экономия заряда';

  @override
  String get high => 'Высокое';

  @override
  String get exportBackup => 'Скопировать локальную резервную копию';

  @override
  String get backupCopied => 'Копия создана. Сохраните её в нужный файл.';

  @override
  String get contentDraftNote =>
      'Упражнения — это учебные рекомендации. Иллюстрации не заменяют инструкции к каждому упражнению.';

  @override
  String get close => 'Закрыть';

  @override
  String pausedAt(String time) {
    return 'Пауза на отметке $time с';
  }

  @override
  String phaseHeading(String source, String name) {
    return '$source · $name';
  }

  @override
  String get primaryShort => 'Основные';

  @override
  String get secondaryShort => 'Помощь';

  @override
  String get together => 'Работают вместе';

  @override
  String get assistMuscles => 'Вспомогательные мышцы';

  @override
  String get sceneNone => 'Без инвентаря';

  @override
  String get sceneHome => 'Дома';

  @override
  String get sceneGym => 'В зале';

  @override
  String get sceneNoneHint => 'С весом тела, где угодно';

  @override
  String get sceneHomeHint => 'Резинки, гантели и другой домашний инвентарь';

  @override
  String get sceneGymHint => 'Тренажёры и свободные веса';

  @override
  String get chooseScene => 'Выберите условия тренировки';

  @override
  String trainGroup(String name) {
    return 'Тренируй $name';
  }

  @override
  String moreCount(int count) {
    return '+$count';
  }

  @override
  String get deepMotionHint => 'Глубокая мышца · цвет отмечает её расположение';

  @override
  String get deepMusclesHint =>
      'Глубокая мышца · штриховка отмечает её расположение';

  @override
  String get noDrillForTier =>
      'Для этой мышцы нет упражнений с таким уровнем инвентаря';

  @override
  String get brandEyebrow => 'FLARE';

  @override
  String get welcomeHeadline => 'Thomas flare';

  @override
  String get welcomeLine =>
      'Следите за движением и смотрите, какие мышцы работают в каждый момент.';

  @override
  String get startApp => 'Начать';

  @override
  String get welcomeFootPrefix =>
      'Продолжая, вы подтверждаете, что ознакомились с';

  @override
  String get safetySheetEyebrow => 'Перед тренировкой';

  @override
  String get safetySheetTitle => 'Три важных правила';

  @override
  String get safetyRule1 => 'Сначала разогрейте запястья';

  @override
  String get safetyRule1Note =>
      'Разомните запястья и лопатки перед тренировкой.';

  @override
  String get safetyRule2 =>
      'Остановитесь при резкой боли, онемении или головокружении';

  @override
  String get safetyRule2Note => 'Мышечное усилие допустимо, боль — нет';

  @override
  String get safetyRule3 => 'Это обучение движениям';

  @override
  String get safetyRule3Note =>
      'Материалы не заменяют тренера, врача или реабилитацию. Для первого полного круга попросите кого-нибудь быть рядом.';

  @override
  String get gotIt => 'Понятно';

  @override
  String get startWithAssessment => 'Начать с самооценки';

  @override
  String get libraryHint => 'Найти упражнения по группе мышц';

  @override
  String moreProgressHint(int count) {
    return '$count дн. на этой неделе';
  }

  @override
  String get playbackSpeed => 'Скорость воспроизведения';

  @override
  String phaseMoment(String source) {
    return '$source · основные мышцы в этот момент';
  }

  @override
  String othersInvolved(String names) {
    return 'Также участвуют · $names';
  }

  @override
  String groupCount(int count) {
    return 'и ещё групп: $count';
  }

  @override
  String get allSections => 'Все области';

  @override
  String get search => 'Поиск';

  @override
  String get closeSearch => 'Закрыть поиск';

  @override
  String get clearSearch => 'Очистить поиск';

  @override
  String get spec => 'Дозировка';

  @override
  String get moreCuesAndSafety =>
      'Дополнительные подсказки, ошибки и безопасность';

  @override
  String get addTodayShort => 'Добавить сегодня';

  @override
  String get secondsUnit => 'с';

  @override
  String get painStopShort => 'При дискомфорте остановитесь';

  @override
  String get pathTitle => 'Учебный план';

  @override
  String continueLesson(String title) {
    return 'Продолжить · $title';
  }

  @override
  String get allDone => 'Всё завершено';

  @override
  String get confirmStageGates => 'Нужно подтвердить · требования этапа';

  @override
  String get stageGates => 'Самооценка этапа · самостоятельно';

  @override
  String get weekDays => 'Дней тренировок на этой неделе';

  @override
  String get streak => 'Дней подряд';

  @override
  String get recent => 'Недавние';

  @override
  String get weekdayLabels => 'пн,вт,ср,чт,пт,сб,вс';

  @override
  String get todayLabel => 'Сегодня';

  @override
  String get completed => 'Завершено';

  @override
  String get playbackGroup => 'Воспроизведение';

  @override
  String get otherGroup => 'Другое';

  @override
  String get aboutFlare => 'О Flare';

  @override
  String get aboutHint => 'Версия, источники и лицензии, локальные данные';

  @override
  String get safetyHint => 'Три правила перед тренировкой';

  @override
  String get teachingTitle => 'Учебные пояснения';

  @override
  String get licenses => 'Лицензии с открытым исходным кодом';

  @override
  String minutesShort(int count) {
    return '$count мин';
  }

  @override
  String get lessonPhases => 'Связанные фазы движения';

  @override
  String phasesShort(String list) {
    return 'Фазы $list';
  }

  @override
  String get appearanceGroup => 'Внешний вид';

  @override
  String get appearanceLabel => 'Тема';

  @override
  String get themeSystem => 'Системная';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get themeLight => 'Светлая';

  @override
  String get sceneLoading => 'Загрузка 3D-движения';

  @override
  String get endSessionTitle => 'Завершить это занятие?';

  @override
  String get endSessionBody =>
      'Выполненная часть сохранится как незавершённая запись.';

  @override
  String get endSessionConfirm => 'Завершить и сохранить';

  @override
  String get keepTraining => 'Продолжить тренировку';

  @override
  String get removedFromToday => 'Убрано из сегодняшней тренировки';

  @override
  String get undo => 'Отменить';

  @override
  String get addedTodayToast => 'Добавлено в сегодняшнюю тренировку';

  @override
  String trainedOn(String day) {
    return 'Тренировка была · $day';
  }

  @override
  String notTrainedOn(String day) {
    return 'Тренировки не было · $day';
  }

  @override
  String get drillDemo => 'Посмотреть демонстрацию упражнения';

  @override
  String get demoReplay => 'Повторить';

  @override
  String get demoSeek => 'Позиция воспроизведения';

  @override
  String get demoSpeed => 'Скорость демонстрации';

  @override
  String get demoFailed => 'Видео временно недоступно. Попробуйте ещё раз.';

  @override
  String get demoPaused => 'Тренировка приостановлена; демонстрация тоже';

  @override
  String get languageLabel => 'Язык';

  @override
  String get languageSystem => 'Как в системе';

  @override
  String get languageTitle => 'Язык приложения';

  @override
  String get sceneAccessibleTitle => '3D-движение Thomas flare от Flare';

  @override
  String weekDayLabel(String day) {
    return 'День недели $day';
  }

  @override
  String get syncEffort => 'Карта мышц';

  @override
  String get muscleMap => 'Карта мышц';

  @override
  String get phaseMapAccessibility =>
      'Карты мышц спереди и сзади синхронизированы с фазой движения';

  @override
  String viewGroup(String group) {
    return 'Просмотреть: $group';
  }

  @override
  String get reviewFirstPhases =>
      'Самостоятельно проверьте фазы 09–11: плавно ли связаны задняя опора, перенос веса и боковая опора?';

  @override
  String get reviewFullLoop =>
      'Самостоятельно проверьте полный цикл: плавно ли связаны смена рук, разведение ног и ритм?';

  @override
  String get wristFlexion => 'Сгибание запястья';

  @override
  String get wristExtension => 'Разгибание запястья';

  @override
  String get plansByAngle => 'По углу';

  @override
  String get plansByMuscle => 'По группе мышц';

  @override
  String get anglePlanLabel => 'План по углу';

  @override
  String get musclePlanLabel => 'План на мышцы';

  @override
  String get angleSupportPlanIntro =>
      'Одна рука на полу, ноги высоко буквой V. Укрепляй эту опору.';

  @override
  String get deltoidsPlanIntro =>
      'Держи корпус над одной рукой. Дельты работают в каждом обороте флэра.';

  @override
  String get planTrainingContent => 'Тренировка';

  @override
  String get planMuscleLinkHint => 'Нажми на мышцу, чтобы открыть план';

  @override
  String get planSpecialized => 'Целевой план';

  @override
  String planRestSeconds(int seconds) {
    return 'Отдых $seconds с';
  }

  @override
  String get planBodyweightSubstitution => 'Замена без инвентаря';

  @override
  String get planBodyweightScene => 'Без инвентаря';

  @override
  String get hubAngle => 'Угол';

  @override
  String get hubMuscle => 'Мышцы';

  @override
  String hubMinutesFrom(int count) {
    return 'От $count мин';
  }

  @override
  String get hubThreeTiers => 'Три уровня';

  @override
  String get hubPrimaryMuscles => 'Основные мышцы на этой фазе';

  @override
  String get hubSpecializedPlan => 'Целевой план';

  @override
  String get hubSupportTab => 'Опора';

  @override
  String get hubCoreTab => 'Кор';

  @override
  String get hubLegsTab => 'Ноги';

  @override
  String get hubStillPlanning => 'В разработке';

  @override
  String get hubPlanComingSoon => 'Целевой план в разработке';

  @override
  String hubViewNamedPlan(String name) {
    return 'Посмотреть план «$name»';
  }

  @override
  String get hubPhase09Caption =>
      'Обопритесь на обе руки и поднимите разведённые ноги перед собой.';

  @override
  String get hubPhase10Caption => 'Перенесите вес с обеих рук на одну.';

  @override
  String get hubPhase11Caption =>
      'Удерживайте тело боком на одной руке. Больше всего работает опорное плечо.';

  @override
  String get hubPhase12Caption =>
      'Повернитесь вперёд и поменяйте положение ног перед собой движением «ножницы».';

  @override
  String get hubPhase13Caption =>
      'Поставьте руки за корпусом и махните разведёнными ногами назад.';

  @override
  String get hubPhase14Caption =>
      'Смените опорную руку и махните прямыми ногами назад.';

  @override
  String get hubPhase15Caption =>
      'Обопритесь на другую руку, удерживая ноги высоко буквой V.';

  @override
  String get hubPhase16Caption =>
      'Повернитесь лицом вниз и проведите ноги сзади.';

  @override
  String get planTierBeginner => 'Начальный';

  @override
  String get planTierIntermediate => 'Средний';

  @override
  String get planTierAdvanced => 'Продвинутый';

  @override
  String get planVariantBeginner => 'Начальный';

  @override
  String get planVariantPro => 'Профи';

  @override
  String get planActiveMuscles => 'Работающие мышцы';

  @override
  String get planExercises => 'Упражнения';

  @override
  String planDosePerSide(String dose) {
    return '$dose · на каждую сторону';
  }

  @override
  String get planTierSummary => 'Начальный · Средний · Продвинутый';

  @override
  String get plans => 'Планы';

  @override
  String get plansHint => 'Целевые тренировки и ваши планы';

  @override
  String get plansLastSession => 'Последняя тренировка';

  @override
  String get plansContinue => 'Продолжить';

  @override
  String get plansToday => 'Сегодня';

  @override
  String get plansYesterday => 'Вчера';

  @override
  String plansFinishedCount(int completed, int total) {
    return '$completed/$total упражнений';
  }

  @override
  String get plansNewCompactHint => 'Объединяйте привычные упражнения';

  @override
  String get plansNewEmptyHint =>
      'Соберите упражнения, которые делаете чаще всего';

  @override
  String get plansAnglesTitle => 'Сложные положения во флэре';

  @override
  String get plansAnglesDescription =>
      'Укрепляйте опору в самых трудных фазах оборота.';

  @override
  String get plansMusclesTitle => 'Группы мышц для укрепления';

  @override
  String get plansMusclesDescription =>
      'Участки с наибольшей нагрузкой при флэре.';

  @override
  String plansSeeAll(int count) {
    return 'Все $count';
  }

  @override
  String get plansOneHandSupport => 'Опора на одну руку';

  @override
  String get plansTwoHandSupport => 'Опора на две руки';

  @override
  String get plansThreeLevels => '3 уровня';

  @override
  String get plansAiTitle => 'План с ИИ';

  @override
  String get plansAiHint => 'Выберите место, длительность и группу мышц.';

  @override
  String get plansAiUnavailable => 'ИИ недоступен';

  @override
  String get plansReady => 'Готовые комплексы';

  @override
  String get plansMine => 'Мои планы';

  @override
  String get planNew => 'Новый план';

  @override
  String get planNewHint =>
      'Соберите любимые упражнения и запускайте одним касанием';

  @override
  String planMeta(int count, int minutes) {
    return '$count упражн. · около $minutes мин';
  }

  @override
  String get planStart => 'Начать';

  @override
  String get planSaveAsMine => 'Сохранить как мой план';

  @override
  String get premiumCopyRoutine => 'Скопировать план';

  @override
  String get planSaved => 'Сохранено в «Мои планы»';

  @override
  String get planEdit => 'Изменить';

  @override
  String get planDelete => 'Удалить план';

  @override
  String get planDeleted => 'План удалён';

  @override
  String get planNameHint => 'Название плана';

  @override
  String get planDefaultName => 'Моя тренировка';

  @override
  String get planAddDrills => 'Добавить упражнения';

  @override
  String get planEmptyDrills => 'Упражнений пока нет. Добавьте несколько';

  @override
  String get planSave => 'Сохранить';

  @override
  String get planAddTo => 'Добавить в план';

  @override
  String planAddedTo(String name) {
    return 'Добавлено в «$name»';
  }

  @override
  String get planNewWith => 'Новый план с этим упражнением';

  @override
  String get planNext => 'Далее';

  @override
  String get planSkip => 'Пропустить';

  @override
  String get planAllDone => 'Комплекс выполнен';

  @override
  String get pickerSearchHint => 'Поиск упражнений';

  @override
  String pickerResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Всего $count упражнения',
      many: 'Всего $count упражнений',
      few: 'Всего $count упражнения',
      one: 'Всего $count упражнение',
    );
    return '$_temp0';
  }

  @override
  String get pickerNoResults => 'Подходящие упражнения не найдены';

  @override
  String pickerPrimaryMuscles(String muscles) {
    return 'Основные мышцы: $muscles';
  }

  @override
  String get pickerTitle => 'Выбор упражнений';

  @override
  String pickerSelected(int count) {
    return 'Выбрано: $count';
  }

  @override
  String get planReorderHint => 'Перетащите за ручку, чтобы изменить порядок';

  @override
  String get planRemoveDrill => 'Убрать из плана';

  @override
  String get presetWarmup => 'Разминка';

  @override
  String get presetWarmupLine =>
      'Разбудите запястья и лопатки перед каждой тренировкой';

  @override
  String get presetSupport => 'Опора на руки';

  @override
  String get presetSupportLine => 'Держите пол, оставайтесь стабильны';

  @override
  String get presetCore => 'Складка корпуса';

  @override
  String get presetCoreLine => 'Поднимите таз, подтяните ноги';

  @override
  String get presetLegs => 'Круги ногами';

  @override
  String get presetLegsLine => 'Раскройте ноги и вращайте широко';

  @override
  String get presetSide => 'Боковая опора';

  @override
  String get presetSideLine =>
      'Устойчивая боковая планка, плечо не проседает при смене';

  @override
  String get presetFlare => 'Вся цепь флэра';

  @override
  String get presetFlareLine =>
      'Все основные группы мышц флэра за один комплекс';

  @override
  String get planUpNext => 'Далее';

  @override
  String planDrillCount(int count) {
    return '$count упражн.';
  }

  @override
  String get settingsHint => 'Оформление, воспроизведение, качество';

  @override
  String get planRunEnded => 'Тренировка завершена';

  @override
  String get trainerSoundOn => 'Включить голос и звуки';

  @override
  String get trainerSoundOff => 'Выключить голос и звуки';

  @override
  String get filterAction => 'Фильтр';

  @override
  String get filterReset => 'Сбросить';

  @override
  String filterShowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Показать $count упражнения',
      many: 'Показать $count упражнений',
      few: 'Показать $count упражнения',
      one: 'Показать $count упражнение',
    );
    return '$_temp0';
  }

  @override
  String get filterScene => 'Условия';

  @override
  String get filterSection => 'Область';

  @override
  String get pickerAdded => 'Добавлено';

  @override
  String get recordsStreakUnit => 'дн. подряд';

  @override
  String get recordsSessions => 'Занятия';

  @override
  String get recordsMinutes => 'Минуты';

  @override
  String get recordsDays => 'Дни тренировок';

  @override
  String get recordsThisWeek => 'Эта неделя';

  @override
  String get recordsHeatmap => 'Последние 16 недель';

  @override
  String get recordsMilestones => 'Достижения';

  @override
  String milestoneDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня подряд',
      many: '$count дней подряд',
      few: '$count дня подряд',
      one: '$count день подряд',
    );
    return '$_temp0';
  }

  @override
  String milestoneLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count дня',
      many: 'Осталось $count дней',
      few: 'Осталось $count дня',
      one: 'Остался $count день',
    );
    return '$_temp0';
  }

  @override
  String milestoneEarned(String date) {
    return 'Получено $date';
  }

  @override
  String get milestoneLocked => 'Закрыто';

  @override
  String milestoneUnlocked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Новое достижение: $count дня подряд',
      many: 'Новое достижение: $count дней подряд',
      few: 'Новое достижение: $count дня подряд',
      one: 'Новое достижение: $count день подряд',
    );
    return '$_temp0';
  }

  @override
  String get recordsEmptyTitle => 'Занятий пока нет';

  @override
  String get recordsEmptyAction => 'Начать первое упражнение';

  @override
  String get heatLess => 'Меньше';

  @override
  String get heatMore => 'Больше';

  @override
  String pickerAddCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Добавить $count упражнения',
      many: 'Добавить $count упражнений',
      few: 'Добавить $count упражнения',
      one: 'Добавить $count упражнение',
    );
    return '$_temp0';
  }

  @override
  String libraryDose(int sets, String amount) {
    return '$sets подхода × $amount';
  }

  @override
  String get planEquipmentNeeded => 'Понадобится:';

  @override
  String planEquipmentNameForId(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'mat': 'Коврик',
      'chair': 'Стул',
      'band': 'Эластичная лента',
      'dumbbell': 'Гантель',
      'wall': 'Стена',
      'cable': 'Блочный тренажёр',
      'block': 'Блок для йоги',
      'pullup_bar': 'Турник',
      'parallettes': 'Низкие паралетсы',
      'dip_bars': 'Брусья',
      'slider': 'Диски для скольжения',
      'rings': 'Гимнастические кольца',
      'landmine': 'Шарнир для штанги',
      'swiss_ball': 'Фитбол',
      'roman_chair': 'Римский стул',
      'kettlebell': 'Гиря',
      'reverse_hyper': 'Тренажёр для обратной гиперэкстензии',
      'ghd': 'Тренажёр для ягодиц и задней поверхности бедра',
      'hip_abductor_machine': 'Тренажёр для отведения бедра',
      'leg_extension_machine': 'Тренажёр для разгибания ног',
      'foam_roller': 'Массажный ролик',
      'towel': 'Полотенце',
      'doorframe': 'Дверная рама',
      'bench': 'Тренировочная скамья',
      'barbell': 'Штанга',
      'clamp_pad': 'Маленькая подушка',
      'door_anchor': 'Дверной анкер',
      'ankle_strap': 'Манжета для щиколотки',
      'countertop': 'Прочная столешница',
      'ab_wheel': 'Ролик для пресса',
      'stable_table': 'Устойчивый стол',
      'sofa_bed_anchor': 'Точка крепления на устойчивом диване или кровати',
      'stairs': 'Лестница',
      'table': 'Стол или столешница',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get warmupCooldownHeading => 'До и после тренировки';

  @override
  String get preWorkoutWarmup => 'Разминка';

  @override
  String get warmupStretch => 'Растяжка перед тренировкой';

  @override
  String get warmupActivation => 'Активация мышц';

  @override
  String get noWarmupDrills => 'Упражнения для разминки пока недоступны';

  @override
  String get postWorkoutStretch => 'После тренировки';

  @override
  String preWorkoutWarmupPrompt(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return 'Ещё не разогрелись? $minutesString мин · ';
  }

  @override
  String planCirclesInBothDirections(int count) {
    return 'По $count круга в каждом направлении на сторону';
  }

  @override
  String get planCircleClockwise => 'По часовой стрелке';

  @override
  String get planCircleCounterclockwise => 'Против часовой стрелки';

  @override
  String planPeakHold(int seconds) {
    return 'Задержитесь вверху на $seconds с';
  }

  @override
  String get continuePostWorkoutStretch =>
      'Перейти к упражнениям после тренировки';

  @override
  String get cooldownPlanCardSubtitle => '3 уровня · Без инвентаря';

  @override
  String get cooldownStrengtheningHeading => 'A Целевое укрепление';

  @override
  String get cooldownStretchHeading => 'B Растяжка всего тела';

  @override
  String get skipCooldownStrengthening =>
      'Пропустить укрепление и перейти к растяжке';

  @override
  String get cooldownStrengtheningAdvice =>
      'Выполняйте 2–3 раза в неделю через день. Пропустите укрепление, если сегодня уже тренировали верхнюю часть тела или у вас болят запястья.';

  @override
  String cooldownStrengtheningRounds(int rounds) {
    return '$rounds круга';
  }

  @override
  String cooldownStrengtheningRest(int seconds, int roundSeconds) {
    return '$seconds с между упражнениями · $roundSeconds с между кругами';
  }

  @override
  String cooldownSecondsRange(int min, int max) {
    return '$min–$max с';
  }

  @override
  String cooldownRepsRange(int min, int max) {
    return '$min–$max повт.';
  }

  @override
  String cooldownRepsPerPosition(int reps) {
    return 'По $reps повт.';
  }

  @override
  String cooldownPnfSeconds(int seconds) {
    return '$seconds с ПНФ';
  }

  @override
  String bodyweightPlanMinutes(int minutes) {
    return '$minutes мин · Без инвентаря';
  }

  @override
  String get temporaryPlanDemo => 'Временный показ';
}
