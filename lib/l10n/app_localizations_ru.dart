// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Pixel Nonogram';

  @override
  String get commonCancel => 'Отмена';

  @override
  String get commonRetry => 'Повторить';

  @override
  String get commonSave => 'Сохранить';

  @override
  String nonogramDashboardContinueLevel(int level) {
    return 'Уровень $level';
  }

  @override
  String get nonogramDashboardProgressSectionTitle => 'Ваш прогресс';

  @override
  String get nonogramDashboardStatCompleted => 'Решено';

  @override
  String get nonogramGuideIntro =>
      'Японские кроссворды (нонограммы) — логические головоломки с простыми правилами и непростыми решениями. Цель — открыть скрытую картинку, закрашивая клетки по числам сбоку от сетки.';

  @override
  String get nonogramGuideMethodDivisionDesc =>
      'Если соединение двух закрашенных кусков даст блок больше самого большого числа, клетка между ними пустая. Отметьте её крестиком, чтобы разделить их.';

  @override
  String get nonogramGuideMethodDivisionTitle => '5. Разделение';

  @override
  String get nonogramGuideMethodDoublePositioningDesc =>
      'Иногда закрашенная клетка может принадлежать только одному или двум числам. Переберите варианты: клетки, пустые во всех вариантах, отмечайте крестиком.';

  @override
  String get nonogramGuideMethodDoublePositioningTitle =>
      '6. Двойное позиционирование';

  @override
  String get nonogramGuideMethodInaccessibilityDesc =>
      'Клетки, до которых не может дотянуться ни один блок, пустые. Поставьте каждый блок в крайние положения вокруг закрашенных клеток; всё, что за пределами, отмечайте крестиком.';

  @override
  String get nonogramGuideMethodInaccessibilityTitle => '3. Недоступность';

  @override
  String get nonogramGuideMethodNotFitDesc =>
      'Промежуток между крестиками (или между крестиком и краем), который короче любого числа, способного туда попасть, не вместит блок: отметьте его крестиками.';

  @override
  String get nonogramGuideMethodNotFitTitle => '4. Не помещается';

  @override
  String get nonogramGuideMethodSuperpositionMultiDesc =>
      'Если чисел несколько, сдвиньте всю группу влево (с одной пустой клеткой между блоками), затем вправо. Если один и тот же блок закрывает клетку в обоих положениях, она закрашена. Быстрый способ: сложите числа и промежутки — остаток показывает, насколько может сдвинуться каждый блок.';

  @override
  String get nonogramGuideMethodSuperpositionMultiTitle =>
      'Наложение (несколько чисел)';

  @override
  String get nonogramGuideMethodSuperpositionSimpleDesc =>
      'Если число больше половины линии, часть его клеток закрашена всегда. Представьте блок, сдвинутый до упора влево, а потом вправо: клетки, закрытые в обоих случаях, точно закрашены. Пример: 7 в 10 клетках всегда закрашивает 4 средние.';

  @override
  String get nonogramGuideMethodSuperpositionSimpleTitle =>
      'Наложение (одно число)';

  @override
  String get nonogramGuideMethodWallPushingDesc =>
      'Закрашенная клетка у края ограничивает положение своего блока. Блок не может выйти за край, поэтому тянется от него. Пример: 5, и 4-я клетка закрашена: даже прижатый к левому краю, блок всё равно закрывает 5-ю клетку.';

  @override
  String get nonogramGuideMethodWallPushingTitle => '2. Отталкивание от края';

  @override
  String get nonogramGuideRuleDesc =>
      'Каждое число обозначает один непрерывный блок закрашенных клеток в этой строке или столбце. Если чисел несколько, это отдельные блоки, и между соседними блоками должна быть хотя бы одна пустая клетка. Например, 3 1 означает блок из 3 закрашенных клеток, затем хотя бы 1 пустую клетку, затем блок из 1 закрашенной клетки.';

  @override
  String get nonogramGuideRuleTitle => 'Главное правило: что значат числа';

  @override
  String get nonogramGuideTitle => 'Приёмы решения нонограмм';

  @override
  String nonogramHistoryCompletedOn(String date) {
    return 'Решено $date';
  }

  @override
  String get nonogramHistoryDetailNotFound => 'Сведения об уровне не найдены.';

  @override
  String get nonogramHistoryEmpty => 'Пока нет решённых уровней.';

  @override
  String nonogramHistoryLevel(int n) {
    return 'Уровень $n';
  }

  @override
  String get nonogramHistoryTitle => 'Результаты';

  @override
  String get nonogramPlayActionNextLevelFixed => 'Следующий уровень';

  @override
  String get nonogramPlayActionShowClues => 'Показать числа';

  @override
  String nonogramPlayCompletionMessage(int level) {
    return 'Поздравляем! Вы прошли уровень $level.';
  }

  @override
  String get nonogramPlayCompletionTitle => 'Головоломка решена!';

  @override
  String nonogramPlayDurationFormat(int minutes, int seconds) {
    return '$minutes мин $seconds с';
  }

  @override
  String nonogramPlayHintLabel(int count) {
    return 'Подсказка ($count)';
  }

  @override
  String get nonogramPlayNoNextLevelToast => 'Следующего уровня пока нет.';

  @override
  String get nonogramPlayPageTitle => 'Нонограмма';

  @override
  String get nonogramSettingsTitle => 'Настройки';

  @override
  String get nonogramDashboardContinueNext => 'Следующий уровень';

  @override
  String get nonogramDashboardPlay => 'Играть';

  @override
  String get nonogramDashboardResumeAction => 'Продолжить';

  @override
  String get nonogramDashboardInProgressBadge => 'Начато';

  @override
  String nonogramDashboardDifficulty(String value) {
    return 'Сложность $value';
  }

  @override
  String nonogramDashboardSolvedOfTotal(int completed, int total) {
    return 'Решено: $completed из $total';
  }

  @override
  String get nonogramDashboardStatFastest => 'Лучшее время';

  @override
  String get nonogramDashboardStatTotalTime => 'Общее время';

  @override
  String get nonogramDashboardRecentTitle => 'Недавно решённые';

  @override
  String get nonogramDashboardSeeAll => 'Все';

  @override
  String get nonogramDashboardRecentEmpty =>
      'Решите первую головоломку, чтобы начать собирать коллекцию картинок.';

  @override
  String get nonogramDashboardAllDoneTitle => 'Все головоломки решены!';

  @override
  String nonogramDashboardAllDoneDesc(int total) {
    return 'Вы решили все головоломки ($total). Новые появятся в следующем обновлении.';
  }

  @override
  String nonogramDurationHoursMinutes(int hours, int minutes) {
    return '$hours ч $minutes мин';
  }

  @override
  String nonogramHistoryBestTime(String time) {
    return 'Рекорд $time';
  }

  @override
  String get nonogramPlayActionDashboard => 'На главную';

  @override
  String get appThemeTitle => 'Оформление';

  @override
  String get appThemeLight => 'Светлое';

  @override
  String get appThemeDark => 'Тёмное';

  @override
  String get nonogramPlayModeFill => 'Режим закрашивания';

  @override
  String get nonogramPlayModeMark => 'Режим крестиков';

  @override
  String get nonogramSettingsRestart => 'Начать уровень заново';

  @override
  String get nonogramSettingsRestartConfirmTitle => 'Начать уровень заново?';

  @override
  String get nonogramSettingsRestartConfirmMessage =>
      'Все закрашенные и отмеченные вами клетки будут очищены. Клетки со звёздочкой (открытые подсказкой или волшебной палочкой) сохранятся.';

  @override
  String get commonClose => 'Закрыть';

  @override
  String get nonogramSettingsRestartConfirm => 'Заново';

  @override
  String get nonogramTutorialTitle => 'Руководство для новичков';

  @override
  String get nonogramTutorialSkip => 'Пропустить';

  @override
  String get nonogramTutorialWelcomeTitle =>
      'Добро пожаловать в Pixel Nonogram!';

  @override
  String get nonogramTutorialWelcome =>
      'Давайте разберём основные правила на маленькой головоломке 5×5.';

  @override
  String get nonogramTutorialInfoFree => 'Бесплатно: все уровни открыты.';

  @override
  String get nonogramTutorialInfoAds =>
      'Можно посмотреть рекламу (по желанию), чтобы получить дополнительные подсказки и волшебные палочки. Иногда реклама показывается между уровнями.';

  @override
  String get nonogramTutorialInfoPremium =>
      'Разовая покупка отключает рекламу между уровнями и даёт подсказки и палочки на день при каждой отметке.';

  @override
  String get nonogramTutorialStart => 'Начать';

  @override
  String get nonogramTutorialSwitchToFill =>
      'Головоломки решают, закрашивая клетки. Нажмите кнопку внизу, чтобы включить режим закрашивания.';

  @override
  String get nonogramTutorialClueIsCount =>
      'Число показывает, сколько клеток в строке закрашено. В этой строке 5 — закрасьте их все!';

  @override
  String get nonogramTutorialDragNote =>
      'Совет: проведите пальцем по строке, чтобы закрасить её за один раз.';

  @override
  String get nonogramTutorialEdgeCell =>
      'Последняя клетка уже закрашена. Блок из 4 должен её включать, поэтому разместить его можно только одним способом: закрасьте 3 клетки слева от неё.';

  @override
  String get nonogramTutorialMultipleClues =>
      'Несколько чисел — несколько блоков, между которыми хотя бы одна пустая клетка. 2 2 помещается в эти 5 клеток только одним способом.';

  @override
  String get nonogramTutorialClueOrder =>
      'Порядок тоже важен: 3 1 значит, что сначала идёт блок из 3, а потом блок из 1.';

  @override
  String get nonogramTutorialColumns =>
      'У столбцов тоже есть числа, они читаются сверху вниз. Включите режим крестиков, чтобы отметить клетки, которые должны остаться пустыми.';

  @override
  String get nonogramTutorialMarkEmpty =>
      'В столбцах с ✓ уже закрашены все нужные клетки. Отметьте их оставшиеся пустые клетки крестиком.';

  @override
  String get nonogramTutorialOneCellLeft =>
      'Для 1 в последней строке осталось только одно место. Вернитесь в режим закрашивания.';

  @override
  String get nonogramTutorialFinish =>
      'Закрасьте последнюю клетку, чтобы решить головоломку!';

  @override
  String get nonogramTutorialDoneTitle => 'Отлично!';

  @override
  String get nonogramTutorialDone =>
      'Всё готово! В больших головоломках перетаскивайте поле двумя пальцами (или из пустого места вокруг сетки); приложение напомнит об этом в первой большой головоломке.';

  @override
  String get nonogramTutorialShowTechniques => 'Посмотреть приёмы решения';

  @override
  String get nonogramTutorialPlay => 'Начать игру';

  @override
  String get nonogramGuideTutorialCardTitle => 'Учитесь, играя';

  @override
  String get nonogramGuideTutorialCardDesc =>
      'Правила, управление и основные приёмы решения — шаг за шагом, прямо в игре.';

  @override
  String get nonogramGuideRoutineTitle => 'С чего начать';

  @override
  String get nonogramGuideRoutineTip1 =>
      'Начинайте с больших чисел. Если число больше половины линии, часть его клеток уже известна (см. приём 1 ниже).';

  @override
  String get nonogramGuideRoutineTip2 =>
      'Сначала решайте простые линии: 0 значит, что вся линия пустая, а если сумма чисел плюс по одному промежутку между ними равна длине линии, расстановка только одна.';

  @override
  String get nonogramGuideRoutineTip3 =>
      'Отмечайте крестиком клетки, которые точно пустые. Крестик так же полезен, как закрашенная клетка.';

  @override
  String get nonogramGuideRoutineTip4 =>
      'Чередуйте строки и столбцы. Каждая решённая клетка — новая подсказка для пересекающей её линии.';

  @override
  String get nonogramGuideRoutineTip5 =>
      'Никогда не угадывайте. Если застряли, найдите линию с наименьшим числом неизвестных клеток или возьмите подсказку.';

  @override
  String nonogramGuideExample(int number) {
    return 'Пример $number';
  }

  @override
  String get nonogramGuideExampleSingle => 'Пример';

  @override
  String get nonogramGuideLegendTitle => 'Как читать схемы';

  @override
  String get nonogramGuideLegendFilled => 'Закрашенная клетка';

  @override
  String get nonogramGuideLegendTrial => 'Пробное положение блока';

  @override
  String get nonogramGuideLegendCross => 'Пустая клетка (X)';

  @override
  String get nonogramGuideLegendResult => 'Что из этого следует';

  @override
  String get nonogramGuideMethodLineDoneTitle => 'Готовые линии';

  @override
  String get nonogramGuideMethodLineDoneDesc =>
      'Когда все блоки линии на месте, остальные её клетки пустые: отметьте их крестиком. Линия с числом 0 пуста с самого начала.';

  @override
  String get nonogramPlayInfoHide => 'Скрыть сведения об уровне';

  @override
  String get nonogramPlayWandLabel => 'Волшебная палочка';

  @override
  String get nonogramPlayUndo => 'Отменить';

  @override
  String get nonogramPlayDragTip =>
      'Проведите пальцем по клеткам, чтобы закрасить несколько сразу.';

  @override
  String get nonogramPlayWandSelectPrompt =>
      'Нажмите на числа строки или столбца, который нужно открыть';

  @override
  String get nonogramPlayWandRowSolved =>
      'Эта строка уже верна. Выберите другую строку или столбец.';

  @override
  String get nonogramPlayWandColSolved =>
      'Этот столбец уже верен. Выберите другую строку или столбец.';

  @override
  String get nonogramSettingsControlsGuide => 'Управление';

  @override
  String get nonogramCoachSkip => 'Пропустить';

  @override
  String get nonogramCoachNext => 'Далее';

  @override
  String get nonogramCoachDone => 'Понятно';

  @override
  String nonogramCoachStep(int current, int total) {
    return '$current/$total';
  }

  @override
  String get nonogramCoachHintTitle => 'Подсказка';

  @override
  String get nonogramCoachHintBody =>
      'Закрашивает за вас 5 верных клеток (те, что должны быть закрашены, но ещё не закрашены), выбранных случайно по всему полю. Они отмечаются звёздочкой: их нельзя изменить, и они сохраняются даже при перезапуске. На каждую головоломку — 3 подсказки.';

  @override
  String get nonogramCoachWandTitle => 'Волшебная палочка';

  @override
  String get nonogramCoachWandBody =>
      'Нажмите на палочку, а затем на числа любой строки или столбца: ответ для всей линии откроется и будет отмечен звёздочкой, которая сохранится даже при перезапуске. На каждую головоломку — 1 палочка.';

  @override
  String get nonogramCoachModeTitle => 'Закрасить или X';

  @override
  String get nonogramCoachModeBody =>
      'Выберите, что делает нажатие: закрашивает клетку или ставит крестик, чтобы запомнить, что она пустая. Нажмите кнопку, чтобы переключиться.';

  @override
  String get nonogramCoachDragTitle => 'Проведите, чтобы закрасить несколько';

  @override
  String get nonogramCoachDragBody =>
      'Поставьте палец на клетку и проведите по другим: все клетки на пути закрасятся (или отметятся крестиком в режиме X) за один раз. Если начать с закрашенной клетки, клетки на пути очистятся.';

  @override
  String get nonogramCoachLongPressTitle =>
      'Удерживайте для обратного действия';

  @override
  String get nonogramCoachLongPressBody =>
      'Удерживайте клетку, чтобы сделать обратное текущему режиму: крестик при закрашивании, закрашивание при отметке. Короткая вибрация означает, что готово и можно отпустить.';

  @override
  String get nonogramCoachRotateTitle => 'Альбомный режим';

  @override
  String get nonogramCoachRotateBody =>
      'Нажмите, чтобы повернуть поле горизонтально — удобно для широких головоломок; кнопки переместятся по бокам. Нажмите ещё раз, чтобы вернуть вертикальный режим.';

  @override
  String get nonogramCoachScrollTitle => 'Перемещение по большим головоломкам';

  @override
  String get nonogramCoachScrollBody =>
      'Большие головоломки не помещаются на экран: перетаскивайте поле двумя пальцами или из пустого места вокруг сетки. Проведите по числам, чтобы увидеть скрытые (число «+N» в углу показывает, сколько их).';

  @override
  String get nonogramTutorialRulesDoneTitle => 'Правила вы знаете!';

  @override
  String get nonogramTutorialRulesDone =>
      'Теперь потренируемся с управлением и помощниками на другой головоломке: быстрое закрашивание проведением, отметка удержанием, подсказки и волшебная палочка.';

  @override
  String get nonogramTutorialContinue => 'Продолжить';

  @override
  String get nonogramTutorialLater => 'Позже, просто играть';

  @override
  String get nonogramTutorialDragRow =>
      'Совет: проведите пальцем по клеткам, чтобы закрасить их одним движением. В верхней строке 5 — проведите по всей строке!';

  @override
  String get nonogramTutorialLongPressMark =>
      '1 1 1 ровно помещается в эти 5 клеток, значит 2-я и 4-я клетки должны быть пустыми. Режим менять не нужно: удерживайте каждую из них, чтобы поставить крестик. Короткая вибрация означает, что готово.';

  @override
  String get nonogramTutorialUseHint =>
      'Застряли? Нажмите кнопку «Подсказка», и приложение закрасит 5 верных клеток в случайных местах. На каждую головоломку — 3 подсказки.';

  @override
  String get nonogramTutorialActivateWand =>
      'Подсказка закрасила 5 клеток со звёздочкой: они заблокированы и сохраняются даже при перезапуске. Чтобы открыть целиком любую строку или столбец на ваш выбор, используйте волшебную палочку: нажмите на кнопку палочки.';

  @override
  String get nonogramTutorialPickWandLine =>
      'Теперь нажмите на числа нижней строки, чтобы открыть её. На каждую головоломку — 1 палочка.';

  @override
  String get nonogramTutorialFinishTools =>
      'Закрасьте оставшиеся клетки, чтобы закончить. Проведите вниз по столбцу, чтобы закрашивать быстрее.';

  @override
  String get nonogramTutorialToolsDoneTitle => 'Управление освоено!';

  @override
  String get nonogramTutorialToolsDone =>
      'Настоящие головоломки больше, и большинство линий не решить с первого взгляда. Дальше изучим приёмы решения на поле 8×8.';

  @override
  String get nonogramTutorialOverlapSingle =>
      'Сначала ищите большие числа. Блок 6 помещается в эти 8 клеток 3 способами, и каждый по очереди мигает. Клетки, горящие при любом способе, точно закрашены: закрасьте 4 в жёлтой рамке.';

  @override
  String get nonogramTutorialOverlapMulti =>
      'С несколькими числами так же: для 3 3 нужно минимум 7 клеток (3 + промежуток + 3), поэтому способов всего 3. Закрасьте клетки, горящие во всех трёх.';

  @override
  String get nonogramTutorialFullRow =>
      '8 в 8 клетках: вся строка закрашена. Проведите по ней пальцем.';

  @override
  String get nonogramTutorialZeroRow =>
      '0 значит, что в строке нет ни одной закрашенной клетки. Переключитесь в режим X.';

  @override
  String get nonogramTutorialMarkZeroRow =>
      'Отметьте всю нижнюю строку крестиками. Крестики важны: они показывают столбцам, где блоков быть не может.';

  @override
  String get nonogramTutorialOutOfReach =>
      'Теперь столбцы. Столбец 2 — один блок из 3, который должен накрыть 2 закрашенные клетки, поэтому способов всего 2. Клетки, которые ни разу не загораются, недосягаемы: отметьте их крестиком, и так же в столбце 7.';

  @override
  String get nonogramTutorialBackToFill =>
      'Посмотрите на столбец 3: ему нужно 7. Вернитесь в режим закрашивания.';

  @override
  String get nonogramTutorialExactSpace =>
      'Крестик внизу оставляет ровно 7 клеток для числа 7, так что закрасьте их все. Со столбцом 6 то же самое.';

  @override
  String get nonogramTutorialFinishTechniques =>
      'Вот и весь порядок: решите что можно в строках, потом в столбцах, и повторяйте. Дорисуйте гриб сами!';

  @override
  String get nonogramPlayHintNothingToFill =>
      'Все клетки, которые нужно закрасить, уже закрашены. Проверьте, нет ли лишних закрашенных клеток.';

  @override
  String get settingsSound => 'Звук';

  @override
  String get settingsLicenses => 'Лицензии';

  @override
  String get meMoreGames => 'Другие игры от chauvb.dev';

  @override
  String get licensesTitle => 'Лицензии';

  @override
  String get licensesLevelArtHeading => 'Головоломки';

  @override
  String get licensesLevelArtIntro =>
      'Головоломки взяты из этих источников. Наборы иконок уменьшены, переведены в чёрно-белый вид и отредактированы, чтобы каждая головоломка имела решение; коллекции нонограмм используются без изменений.';

  @override
  String get licensesFontHeading => 'Шрифт';

  @override
  String get licensesSoftwareButton => 'Лицензии открытого ПО';

  @override
  String licensesBy(String author) {
    return 'Автор: $author';
  }

  @override
  String licensesLevelCount(int count) {
    return 'Головоломок: $count';
  }

  @override
  String get adRewardNotReady =>
      'Реклама ещё не готова. Попробуйте снова через несколько минут.';

  @override
  String get settingsAdPrivacy => 'Конфиденциальность рекламы';

  @override
  String get ratingTitle => 'Нравится Pixel Nonogram?';

  @override
  String get ratingMessage => 'Нажмите на звезду, чтобы оценить игру.';

  @override
  String get ratingLater => 'Позже';

  @override
  String get ratingSubmit => 'Отправить';

  @override
  String get ratingThanks => 'Спасибо за отзыв! Мы продолжим улучшать игру.';

  @override
  String ratingStarLabel(int count) {
    return 'Звёзд: $count';
  }

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get settingsLanguageSystem => 'Язык устройства';

  @override
  String get premiumTitle => 'Играть без рекламы';

  @override
  String get premiumBenefitNoAds => 'Больше никакой рекламы между уровнями';

  @override
  String get premiumBenefitDaily =>
      '2 подсказки и 1 волшебная палочка в каждый день отметки';

  @override
  String premiumBuy(String price) {
    return 'Купить · $price';
  }

  @override
  String get premiumOneTime => 'Разовый платёж через Google Play';

  @override
  String get premiumActiveTitle => 'Пакет без рекламы активен';

  @override
  String get premiumActiveDaily =>
      'Отмечайтесь каждый день, чтобы получать 2 подсказки и 1 волшебную палочку на этот день.';

  @override
  String get premiumPurchased => 'Спасибо! Реклама между уровнями отключена.';

  @override
  String get premiumPending =>
      'Платёж ожидает обработки. Пакет включится, как только он пройдёт.';

  @override
  String get premiumFailed => 'Покупка не удалась. Попробуйте ещё раз.';

  @override
  String get checkInTitle => 'Ежедневная отметка';

  @override
  String get checkInAction => 'Отметиться';

  @override
  String get checkInCheckedIn => 'Вы отметились!';

  @override
  String checkInReceived(String rewards) {
    return 'Вы получили: $rewards.';
  }

  @override
  String rewardHints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count подсказки',
      many: '$count подсказок',
      few: '$count подсказки',
      one: '$count подсказка',
    );
    return '$_temp0';
  }

  @override
  String rewardWands(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count волшебной палочки',
      many: '$count волшебных палочек',
      few: '$count волшебные палочки',
      one: '$count волшебная палочка',
    );
    return '$_temp0';
  }

  @override
  String rewardTodayOnly(String reward) {
    return '$reward (только сегодня)';
  }

  @override
  String get navHome => 'Главная';

  @override
  String get navMe => 'Я';

  @override
  String get meHelp => 'Помощь';

  @override
  String get meMore => 'Ещё';

  @override
  String get checkInTodayButton => 'Отметиться сегодня';

  @override
  String get checkInGiftToday => 'Сегодня подарок!';

  @override
  String get checkInGiftCollect => 'Забрать';

  @override
  String get checkInGiftDouble => 'Забрать x2';

  @override
  String checkInStreakTitle(int count) {
    return 'Серия: $count дн.';
  }

  @override
  String checkInStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дней',
      few: '$count дня',
      one: '$count день',
    );
    return '$_temp0';
  }

  @override
  String checkInStreakMakeUp(int missed, String days) {
    String _temp0 = intl.Intl.pluralLogic(
      missed,
      locale: localeName,
      other: '$missed пропущенных дней',
      few: '$missed пропущенных дня',
      one: '$missed пропущенный день',
    );
    return 'Восполните $_temp0, чтобы серия выросла до $days';
  }

  @override
  String get checkInStreakKeepGoing =>
      'Отмечайтесь каждый день, чтобы не прерывать серию';

  @override
  String get checkInStreakAllDone =>
      'Все подарки за серию в этом месяце получены!';

  @override
  String checkInStreakDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ещё $count дней до подарка',
      few: 'Ещё $count дня до подарка',
      one: 'Ещё $count день до подарка',
    );
    return '$_temp0';
  }

  @override
  String get checkInLegendChecked => 'Отмечено';

  @override
  String get checkInLegendMissed => 'Пропущено';

  @override
  String get checkInLegendFuture => 'Впереди';

  @override
  String checkInGiftStreak(int count) {
    return 'Подарок за серию $count дн.';
  }

  @override
  String checkInMakeUpTitle(String date) {
    return 'Восполнить $date?';
  }

  @override
  String get checkInMakeUpBody =>
      'Посмотрите короткую рекламу, чтобы восполнить этот день. Серия снова соединится.';

  @override
  String get checkInMakeUpWatch => 'Смотреть рекламу';

  @override
  String checkInMadeUp(String date) {
    return '$date восполнено';
  }

  @override
  String dashboardDailyReminder(String rewards, String time) {
    return 'У вас осталось $rewards, срок действия истекает через $time. Используйте сейчас, чтобы ничего не пропало.';
  }

  @override
  String get premiumViewBenefits => 'Смотреть преимущества';

  @override
  String get premiumBenefitsTitle => 'Преимущества набора';

  @override
  String get premiumBenefitsTagline =>
      'Купите один раз, чтобы убрать рекламу между уровнями и каждый день получать награды-помощники — навсегда на вашем аккаунте.';

  @override
  String get premiumBenefitsOneTime => 'разовая покупка';

  @override
  String get premiumWhatYouGet => 'Что вы получаете';

  @override
  String get premiumPerkNoAdsTitle => 'Без рекламы между уровнями';

  @override
  String get premiumPerkNoAdsBody =>
      'Больше никакой полноэкранной рекламы между головоломками. Переходите с уровня на уровень без пауз.';

  @override
  String get premiumPerkDailyTitle => 'Ежедневные награды за отметку';

  @override
  String get premiumPerkDailyBody =>
      'Каждая отметка даёт вам 2 дополнительные подсказки и 1 волшебную палочку на этот день — помимо обычных наград за рубежи.';

  @override
  String get premiumItemsTitle => 'Что делают помощники';

  @override
  String get powerUpHintName => 'Подсказка';

  @override
  String get powerUpHintTagline => 'Открывает одну верную клетку на ваш выбор';

  @override
  String get powerUpHintDesc =>
      'Нажмите на лампочку и выберите место, в котором сомневаетесь. Приложение заполнит одну верную клетку (закрашенную или отмеченную пустой), чтобы помочь вам продолжить.';

  @override
  String get powerUpWandName => 'Волшебная палочка';

  @override
  String get powerUpWandTagline => 'Решает целую строку или столбец';

  @override
  String get powerUpWandDesc =>
      'Нажмите на палочку, чтобы включить режим выбора, затем нажмите на числа-подсказки строки или столбца. Приложение откроет всю эту строку или столбец. Сильнее подсказки для одной клетки.';

  @override
  String get powerUpStatesTitle => 'Значок показывает тип использования';

  @override
  String get powerUpStatesLead =>
      'Число в углу — это общее количество оставшихся использований. Использование с ограниченным сроком делает значок золотым с маленькими часами:';

  @override
  String get powerUpTimeLimited => 'Ограниченный срок';

  @override
  String get powerUpTimeLimitedDesc =>
      'Золотой значок с часами. Из ежедневной награды набора за отметку. Истекает в конце дня.';

  @override
  String get powerUpPermanent => 'Бессрочные';

  @override
  String get powerUpPermanentDesc =>
      'Обычный значок с синим бейджем. Использования за рубежи и стартовые. Никогда не истекают.';

  @override
  String get powerUpSpendOrderTitle => 'Какие использования тратятся первыми?';

  @override
  String get powerUpSpendOrderHeading =>
      'Сначала тратятся использования с ограниченным сроком';

  @override
  String get powerUpSpendOrderBody =>
      'Ежедневные использования истекают в конце дня, поэтому подсказка или палочка сначала тратит ежедневные использования и берётся за бессрочные только после того, как ежедневные закончатся. Ничего не пропадает.';

  @override
  String get powerUpSpendDaily => 'Ежедневные использования';

  @override
  String get powerUpSpendPermanent => 'Бессрочные использования';

  @override
  String get premiumBenefitsFootnote =>
      'Ежедневные использования не переносятся на следующий день. Награды за рубежи — это бессрочные использования, и они накапливаются как обычно.';

  @override
  String dashboardDailyReminderBoth(String hints, String wands) {
    return '$hints и $wands';
  }

  @override
  String get playClockPause => 'Приостановить таймер';

  @override
  String get playClockResume => 'Продолжить';

  @override
  String get playClockPausedTitle => 'Пауза';

  @override
  String get playClockPausedBody =>
      'Пока таймер на паузе, поле скрыто. Таймер также останавливается сам, когда вы выходите из головоломки или закрываете приложение.';

  @override
  String get settingsShowClock => 'Показывать таймер';

  @override
  String nonogramFinaleTitle(int total) {
    return 'Вы решили все головоломки ($total)!';
  }

  @override
  String get nonogramFinaleSubtitle => 'Все доступные картинки готовы.';

  @override
  String nonogramFinaleCollectionCaption(int total) {
    return 'Ваша коллекция: $total картинок';
  }

  @override
  String nonogramFinaleTotalTime(String time) {
    return 'Всего $time';
  }

  @override
  String nonogramFinaleBestTime(String time) {
    return 'Лучшее $time';
  }

  @override
  String get nonogramFinaleComingSoonTitle => 'Новые головоломки уже в пути';

  @override
  String get nonogramFinaleComingSoonDesc =>
      'Новые головоломки появятся в следующих обновлениях. Обновите приложение, когда выйдет новая версия, чтобы продолжить игру.';

  @override
  String get nonogramFinaleViewCollection => 'Открыть коллекцию';

  @override
  String get createTitle => 'Создать';

  @override
  String get createSubtitle => 'Придумывайте уровни и делитесь ими с друзьями';

  @override
  String get createNewLevel => 'Новый уровень';

  @override
  String get createScanQr => 'Сканировать QR';

  @override
  String createTabMine(int count) {
    return 'Мои ($count)';
  }

  @override
  String createTabReceived(int count) {
    return 'Полученные ($count)';
  }

  @override
  String get createStatusDraft => 'Черновик';

  @override
  String get createStatusChecked => 'Проверен';

  @override
  String get createStatusNew => 'Новый';

  @override
  String get createStatusPlaying => 'В процессе';

  @override
  String get createStatusSolved => 'Решён';

  @override
  String get createNoRewardsNote =>
      'Созданные уровни не дают наград и не учитываются в прогрессе уровней.';

  @override
  String get createEmptyMine =>
      'Пока нет уровней. Нажмите «Новый уровень», чтобы нарисовать.';

  @override
  String get createEmptyReceived =>
      'Пока пусто. Отсканируйте QR-код друга, чтобы сыграть его уровень.';

  @override
  String createDeleteTitle(String title) {
    return 'Удалить «$title»?';
  }

  @override
  String get createDeleteBody =>
      'Уровень будет удалён с телефона без возможности восстановления.';

  @override
  String get createDeleteAction => 'Удалить';

  @override
  String get createShareAction => 'Поделиться';

  @override
  String get createEditorNewTitle => 'Новый уровень';

  @override
  String get createShrinkHint =>
      'При сохранении уровень сожмётся до размера рисунка.';

  @override
  String get createHideHint => 'Скрыть подсказку';

  @override
  String get createDraftSaved => 'Черновик сохранён';

  @override
  String get createSaveDraft => 'Сохранить черновик';

  @override
  String get createToolPen => 'Рисовать';

  @override
  String get createClearAll => 'Стереть всё';

  @override
  String get createToolMove => 'Двигать';

  @override
  String get createUndo => 'Отменить';

  @override
  String get createRedo => 'Повторить';

  @override
  String get createCheckAction => 'Проверить';

  @override
  String get createGuideAction => 'Подсказки';

  @override
  String get createGuidePenTitle => 'Рисовать';

  @override
  String get createGuidePenBody =>
      'Нажмите или проведите, чтобы закрасить клетки. Если начать с закрашенной клетки, пройденные клетки сотрутся.';

  @override
  String get createGuideMoveTitle => 'Двигать';

  @override
  String get createGuideMoveBody =>
      'Выберите руку и ведите одним пальцем, чтобы сдвинуть холст. Двумя пальцами двигать можно всегда; сведите их, чтобы изменить масштаб.';

  @override
  String get createGuideEditTitle => 'Стереть и отменить';

  @override
  String get createGuideEditBody =>
      'Ластик стирает весь рисунок за один шаг. «Отменить» возвращает штрихи по одному, даже после стирания; «Повторить» идёт вперёд.';

  @override
  String get createGuideNameTitle => 'Название уровня';

  @override
  String get createGuideNameBody =>
      'Нажмите на название, чтобы задать или изменить название уровня и своё имя.';

  @override
  String get createGuideCheckTitle => 'Проверить';

  @override
  String get createGuideCheckBody =>
      'Решает уровень логикой строк и столбцов. Клетки, которые друзьям пришлось бы угадывать, обводятся жёлтым: закрепите несколько или измените рисунок.';

  @override
  String get createGuideSaveTitle => 'Сохранить и поделиться';

  @override
  String get createGuideSaveBody =>
      'Сохраните черновик, чтобы дорисовать позже. «Поделиться» проверит и сохранит уровень и создаст QR-код для друзей. При сохранении уровень сожмётся до рисунка.';

  @override
  String get createCheckPassed => 'Решается логикой. Можно делиться!';

  @override
  String get createGuessCheckTitle => 'Здесь друзьям пришлось бы угадывать';

  @override
  String get createPinCells => 'Закрепить клетки';

  @override
  String get createChecking => 'Проверка уровня';

  @override
  String get createCheckingDetail => 'Решение логикой строк и столбцов';

  @override
  String get createEmptyCanvas => 'Сначала нарисуйте что-нибудь.';

  @override
  String createIssueTooSmall(int min) {
    return 'Рисунок должен быть не меньше $min клеток в ширину и высоту.';
  }

  @override
  String createIssueTooLarge(int max) {
    return 'Рисунок может быть не больше $max × $max клеток.';
  }

  @override
  String createGuessCount(int count) {
    return 'Клеток, требующих угадывания: $count';
  }

  @override
  String get createGuessTitle =>
      'Пока нельзя поделиться: друзьям пришлось бы угадывать';

  @override
  String createGuessBody(int count) {
    return 'Клетки с жёлтой рамкой нельзя вывести из подсказок строк и столбцов. Закрепите клетки ($count) для игроков и продолжайте, или измените рисунок в этом месте.';
  }

  @override
  String get createGuessLegend => 'Нужно угадывать';

  @override
  String get createPinLegend => 'Будет закреплена';

  @override
  String get createPinAndContinue => 'Закрепить и продолжить';

  @override
  String get createEditPicture => 'Изменить рисунок';

  @override
  String createPinLimit(int max) {
    return 'Для этого уровня можно закрепить не больше $max клеток.';
  }

  @override
  String get createCannotPin =>
      'Даже с закреплёнными клетками этот рисунок потребует угадывания. Попробуйте его упростить.';

  @override
  String get createLeaveTitle => 'Выйти без сохранения?';

  @override
  String get createLeaveBody => 'Несохранённые изменения будут потеряны.';

  @override
  String get createLeaveAction => 'Выйти';

  @override
  String get createNameTitle => 'Назовите уровень';

  @override
  String get createNameDescription =>
      'Друзья увидят это название при сканировании QR-кода.';

  @override
  String get createNameLevel => 'Название уровня';

  @override
  String get createNameLevelHint => 'напр. Мой кот';

  @override
  String get createNameRequired => 'Обязательно';

  @override
  String get createNameMissing => 'Введите название, чтобы сохранить';

  @override
  String get createNameAuthor => 'Ваше имя';

  @override
  String get createNameAuthorHint => 'Необязательно';

  @override
  String get createNameAuthorNote => 'Запомним на следующий раз';

  @override
  String get createShareTitle => 'Поделиться уровнем';

  @override
  String get createShareSaved => 'Проверен и сохранён в ваших уровнях';

  @override
  String createBy(String name) {
    return 'автор: $name';
  }

  @override
  String get createShareHowTo =>
      'Друзья открывают Pixel Nonogram › Создать › Сканировать QR, чтобы играть. Можно сканировать этот экран или сохранённое изображение.';

  @override
  String get createSaveQrImage => 'Сохранить QR-код';

  @override
  String get createQrSaved => 'QR-код сохранён в фото';

  @override
  String get createQrSaveFailed =>
      'Не удалось сохранить изображение. Проверьте доступ к фото в настройках.';

  @override
  String get createDone => 'Готово';

  @override
  String get createScanTitle => 'Сканировать QR уровня';

  @override
  String get createScanHint =>
      'Наведите камеру на QR-код уровня. Коды на экране другого телефона тоже подойдут.';

  @override
  String get createPickImage => 'Выбрать QR-код из фото';

  @override
  String get createFlash => 'Фонарик';

  @override
  String get createScanNoCode => 'На этом изображении нет QR-кода.';

  @override
  String get createScanNotLevel => 'Этот QR-код — не уровень Pixel Nonogram.';

  @override
  String get createScanUpdate =>
      'Для этого уровня нужна более новая версия приложения.';

  @override
  String get createScanBroken =>
      'Код повреждён. Попросите друга поделиться им ещё раз.';

  @override
  String get createScanInvalid =>
      'Этот уровень нарушает правила и не может быть сыгран.';

  @override
  String get createScanOwn => 'Это ваш собственный уровень.';

  @override
  String get createScanNoCamera =>
      'Камера недоступна. Разрешите доступ к камере в настройках или выберите QR-код из фото.';

  @override
  String createReceivedFrom(String name) {
    return '$name прислал(а) вам уровень';
  }

  @override
  String get createReceivedAnon => 'Вы получили уровень';

  @override
  String get createAlreadyReceived => 'У вас уже есть этот уровень.';

  @override
  String get createPlayNow => 'Играть сейчас';

  @override
  String get createLater => 'Позже (сохранено в «Полученных»)';

  @override
  String get createLevelGeneric => 'Созданный уровень';

  @override
  String createLevelBy(String name) {
    return 'Автор: $name';
  }

  @override
  String get createSolvedMessage =>
      'Отлично! Вы решили этот созданный уровень.';

  @override
  String get createBackToHub => 'Назад в «Создать»';
}
