// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get onboardingSkip => 'Пропусни';

  @override
  String get onboardingNext => 'Напред';

  @override
  String get onboardingStart => 'Да започваме';

  @override
  String get onboarding1Title => 'Шах със захапка';

  @override
  String get onboarding1Body =>
      'Играй срещу Язовеца (компютъра) или двама на едно устройство – плоско отгоре или като изглед на маса.';

  @override
  String get onboarding2Title => 'От устройство до устройство';

  @override
  String get onboarding2Body =>
      'Онлайн партията и частната стая вървят директно между две устройства (WebRTC, криптирани от край до край) – без сървър, без профил. Разменяте си код и потвърждавате кратък код за сигурност. След това ходовете, съобщенията, снимките, PDF файловете, аудиото и видеоклиповете се движат само между вас двамата.';

  @override
  String get onboarding3Title => 'Тайно послание в партията';

  @override
  String get onboarding3Body =>
      'Съобщение може с парола да се превърне в съвсем обикновена шахматна партия – ходовете са съобщението. И това не е месинджър: трябва сам да предадеш поредицата от ходове.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Белите';

  @override
  String get sideBlack => 'Черните';

  @override
  String get newGame => 'Нова партия';

  @override
  String get backToMenu => 'Към менюто';

  @override
  String get gameOverTitle => 'Край на партията';

  @override
  String checkmateWins(String winner) {
    return 'Мат! $winner печелят.';
  }

  @override
  String get resultStalemate => 'Пат – реми.';

  @override
  String get resultThreefold => 'Реми чрез трикратно повторение на позицията.';

  @override
  String get resultInsufficientMaterial => 'Реми – недостатъчен материал.';

  @override
  String get resultDraw => 'Реми.';

  @override
  String get statusCheckmate => 'Мат';

  @override
  String get statusDraw => 'Реми';

  @override
  String get statusComputerThinking => 'Компютърът мисли …';

  @override
  String statusToMove(String side) {
    return '$side са на ход';
  }

  @override
  String statusToMoveCheck(String side) {
    return '$side са на ход  –  шах!';
  }

  @override
  String get boardViewTop => 'Изглед отгоре';

  @override
  String get boardViewTable => 'Изглед на маса';

  @override
  String get undoMove => 'Върни хода';

  @override
  String get difficulty => 'Трудност';

  @override
  String get difficultyEasy => 'Лесно';

  @override
  String get difficultyMedium => 'Средно';

  @override
  String get difficultyHard => 'Трудно';

  @override
  String gameYouPlayWhite(String level) {
    return 'Играеш с белите (долу) · Ниво: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Игра за двама на едно устройство';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'бял цар',
      'queen': 'бяла дама',
      'rook': 'бял топ',
      'bishop': 'бял офицер',
      'knight': 'бял кон',
      'pawn': 'бяла пешка',
      'other': 'бяла фигура',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'черен цар',
      'queen': 'черна дама',
      'rook': 'черен топ',
      'bishop': 'черен офицер',
      'knight': 'черен кон',
      'pawn': 'черна пешка',
      'other': 'черна фигура',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'празно';

  @override
  String get squareSelected => 'избрано';

  @override
  String get squareMovePossible => 'възможен ход';

  @override
  String get squareCapturePossible => 'възможно вземане';

  @override
  String get squareLastMove => 'последен ход';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Завърти дъската наляво';

  @override
  String get boardRotateReset => 'Изправи дъската';

  @override
  String get boardRotateRight => 'Завърти дъската надясно';

  @override
  String get cipherTitle => 'Тайно послание';

  @override
  String get cipherHelpTooltip => 'Какво е това?';

  @override
  String get cipherTabEncode => 'Криптиране';

  @override
  String get cipherTabDecode => 'Декриптиране';

  @override
  String get cipherHelpTitle => 'Ходовете са съобщението';

  @override
  String get cipherHelpBody1 =>
      'Това не е месинджър. Няма сървъри, няма доставка, няма контакти – само поредица от ходове, която копираш сам и по някакъв начин предаваш на другия (чат, имейл, листче, както искаш). Който види ходовете, без да знае паролата, вижда само обикновена шахматна партия.';

  @override
  String get cipherHelpBody2 =>
      'Кратките съобщения (приблизително до ~200 знака) са най-надеждни – при по-дълги съобщения случайният път по дъската може да завърши преждевременно с мат/пат и тогава се опитва отново автоматично.';

  @override
  String get cipherHelpWarning =>
      'Загубена парола = съобщение, загубено завинаги. Няма възстановяване и няма опция „Забравена парола“.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Паролата е твърде кратка (поне $min знака).';
  }

  @override
  String get cipherMovesCopied => 'Ходовете са копирани';

  @override
  String get cipherEncodeIntro =>
      'Криптирай текст с парола – резултатът изглежда като обикновена шахматна партия. Кратките съобщения (приблизително до ~200 знака) работят най-надеждно: при по-дълги съобщения случайният път по дъската може да завърши преждевременно с мат/пат.';

  @override
  String get cipherMessageLabel => 'Съобщение';

  @override
  String get passwordLabel => 'Парола';

  @override
  String get cipherEncodeButton => 'Криптирай и покажи като партия';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count полухода',
      one: '$count полуход',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Копирай ходовете';

  @override
  String get cipherPlayback => 'Възпроизвеждане:';

  @override
  String cipherLengthOk(int length) {
    return '$length знака – в надеждния диапазон.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length знака – може да проработи, повторните опити стават по-вероятни.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length знака – доста над препоръчания диапазон.';
  }

  @override
  String get cipherNoValidMoves => 'Във въведения текст няма валидни ходове.';

  @override
  String get cipherDecodeIntro =>
      'Постави ходовете (от раздела Криптиране) и паролата, за да получиш съобщението обратно.';

  @override
  String get cipherPasteMovesLabel => 'Постави ходовете';

  @override
  String get cipherDecodeButton => 'Декриптирай съобщението';

  @override
  String get cipherDecodedMessage => 'Декриптирано съобщение:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Ход $ply / $total';
  }

  @override
  String get cipherPause => 'Пауза';

  @override
  String get cipherPlay => 'Пусни';

  @override
  String get cipherStopReset => 'Спри и нулирай';

  @override
  String get cipherSpeedFast => 'Бързо';

  @override
  String get cipherSpeedNormal => 'Нормално';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Съобщението е твърде дълго за визуалния шифър (лимит: $limit полухода). Използвай по-кратко съобщение или по-кратка парола.';
  }

  @override
  String get cipherErrorTerminal =>
      'По време на кодирането шифърът стигна до крайна позиция (мат/пат). Промени съобщението или паролата.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Невалиден или невъзможен ход на това място в поредицата: „$move“.';
  }

  @override
  String get cipherErrorUnknown =>
      'Неизвестна грешка при кодирането на шифъра.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Твърде много ходове за визуалния шифър (лимит: $limit полухода).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Това не е валидна шифрована поредица от ходове (липсва или е грешна заглавната част).';

  @override
  String get cipherErrorCorrupt =>
      'Повредени шифровани данни (дължината не отговаря на заглавната част).';

  @override
  String get cipherErrorWrongPassword => 'Грешна парола или повредени данни.';

  @override
  String get connNotConnected => 'Още няма връзка';

  @override
  String get connDisconnected => 'Връзката е прекъсната';

  @override
  String connChatFriend(String text) {
    return 'Приятел:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Аз:  $text';
  }

  @override
  String get connNotDecryptable => '[не може да се декриптира]';

  @override
  String get connConnectedE2e => 'Свързани и криптирани от край до край.';

  @override
  String get connConnectedNoKey => 'Свързани (без ключ!).';

  @override
  String get connCreatingInvite => 'Създава се покана …';

  @override
  String get connInviteReady =>
      'Кодът за покана е готов. Изпрати го на приятеля си.';

  @override
  String get connConnecting => 'Свързване …';

  @override
  String get connKeysExchanged => 'Ключовете са разменени, свързване …';

  @override
  String get connErrorAnswerInvalid => 'Грешка: невалиден код за отговор';

  @override
  String get connCreatingAnswer => 'Създава се отговор …';

  @override
  String get connAnswerReady => 'Кодът за отговор е готов. Изпрати го обратно.';

  @override
  String get connErrorInviteInvalid => 'Грешка: невалиден код за покана';

  @override
  String get codeCopied => 'Кодът е копиран';

  @override
  String get connAbortedMismatch =>
      'Връзката е прекратена – кодът за сигурност не съвпадна.';

  @override
  String get connTitle => 'Онлайн връзка (криптирана)';

  @override
  String get connStartChess => 'ЗАПОЧНИ ШАХ';

  @override
  String get fingerprintCompareTitle => 'Сравни кода за сигурност';

  @override
  String get fingerprintCompareBody =>
      'Прочети този код на приятеля си – лично или по друг канал, различен от този за кода за покана. Само ако и двете страни виждат един и същ код, връзката е защитена от атака „човек по средата“.';

  @override
  String get fingerprintNoMatch => 'НЕ съвпада';

  @override
  String get fingerprintMatch => 'Съвпада';

  @override
  String get connRoleIntro =>
      'Единият кани, другият се присъединява. Ключовете пътуват в кода – от ръкостискането нататък всичко е криптирано от край до край.';

  @override
  String get connInviteButton => 'Покани (създай код)';

  @override
  String get connJoinButton => 'Присъедини се (въведи код)';

  @override
  String get copyCode => 'Копирай кода';

  @override
  String get connCodeNetworkInfo =>
      'Този код съдържа и мрежова информация (включително локалните IP адреси на устройството ти) и използва публичен STUN сървър на Google (stun.l.google.com) за изграждане на връзката – не само ключа. Споделяй го само с човека, с когото наистина искаш да играеш.';

  @override
  String get connHostStep1 => '1. Изпрати този код за покана на приятеля си:';

  @override
  String get connHostStep2 => '2. Постави тук кода за отговор на приятеля си:';

  @override
  String get connPasteAnswerHint => 'Постави кода за отговор …';

  @override
  String get connConnectButton => 'Свържи';

  @override
  String get connGuestStep1 => '1. Постави кода за покана на приятеля си:';

  @override
  String get connPasteInviteHint => 'Постави кода за покана …';

  @override
  String get connCreateAnswerButton => 'Създай отговор';

  @override
  String get connGuestStep2 =>
      '2. Изпрати този код за отговор обратно на приятеля си:';

  @override
  String get connTestChat => 'Криптиран тестов чат:';

  @override
  String get messageHint => 'Съобщение …';

  @override
  String get send => 'Изпрати';

  @override
  String get connWireCiphertext =>
      'Ето какво НАИСТИНА мина по линията (шифриран текст):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Връзката е прекъсната: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Противникът се предаде – ти печелиш!';

  @override
  String get onlineConnectionLost => 'Връзката с противника е прекъсната.';

  @override
  String get onlineResignQuestion => 'Да се предадеш?';

  @override
  String get onlineResignConfirm => 'Наистина ли искаш да се предадеш?';

  @override
  String get cancel => 'Отказ';

  @override
  String get onlineResign => 'Предай се';

  @override
  String get onlineYouResigned => 'Ти се предаде.';

  @override
  String get back => 'Назад';

  @override
  String get onlineCheckmateWin => 'Мат – ти печелиш!';

  @override
  String get onlineCheckmateLose => 'Мат – ти губиш.';

  @override
  String get onlineDrawResult => 'Реми.';

  @override
  String get onlineStatusConnectionLost => 'Връзката е прекъсната';

  @override
  String get onlineYourTurn => 'Твой ход';

  @override
  String get onlineOpponentsTurn => 'Ход на противника';

  @override
  String get onlineYourTurnCheck => 'Твой ход  –  шах!';

  @override
  String get onlineOpponentsTurnCheck => 'Ход на противника  –  шах!';

  @override
  String onlineTitle(String side) {
    return 'Онлайн шах ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Частна стая (съобщения и файлове)';

  @override
  String get onlineFooter =>
      'Криптирана партия – всеки ход минава по линията криптиран от край до край.';

  @override
  String get lineErrorFlood => 'другата страна изпраща твърде много наведнъж';

  @override
  String get lineErrorUndecryptable => 'съобщение не можа да се декриптира';

  @override
  String get lineErrorSendFailed => 'изпращането не успя';

  @override
  String get roomErrorEvicted => 'Премахнато от паметта (твърде много файлове)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Най-много $max знака.';
  }

  @override
  String get roomErrorNotSent => 'Не е изпратено';

  @override
  String get roomErrorMaxFileSize => 'Най-много 100 MB на файл.';

  @override
  String get roomErrorTooManyTransfers =>
      'В момента се прехвърлят твърде много файлове – изчакай, докато пристигнат.';

  @override
  String get roomErrorTransferAborted => 'Прехвърлянето е прекратено';

  @override
  String get roomErrorCancelled => 'Отменено';

  @override
  String get roomErrorCancelledBySender => 'Отменено от подателя';

  @override
  String get roomErrorWrongOrder => 'Части в грешен ред';

  @override
  String get roomErrorCorrupt => 'Повредени данни';

  @override
  String get roomErrorWrongLength => 'Частта е с грешна дължина';

  @override
  String get roomErrorTornOff => 'Прехвърлянето е прекъснато';

  @override
  String get roomErrorIncomplete => 'Файлът е непълен';

  @override
  String get roomErrorChecksum => 'Грешна контролна сума – файлът е отхвърлен';

  @override
  String voiceFileName(String time) {
    return 'Гласово-съобщение-$time';
  }

  @override
  String get roomFriend => 'Приятел';

  @override
  String get roomYou => 'Ти';

  @override
  String get roomRecordingDiscarded => 'Записът е отхвърлен.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Няма връзка – записът е отхвърлен.';

  @override
  String get roomNoMicrophone =>
      'Няма микрофон: разреши достъпа до микрофона (в браузъра: иконата с катинар до адреса).';

  @override
  String get roomRecordingTooShort =>
      'Записът е твърде кратък или нечетим – нищо не е изпратено.';

  @override
  String get roomVoiceNotSent => 'Гласовото съобщение не е изпратено.';

  @override
  String roomFileTooBig(String name) {
    return '$name: по-голям от 100 MB – не е изпратен.';
  }

  @override
  String get roomFileNotSent => 'Файлът не е изпратен.';

  @override
  String get roomFileUnreadable => 'Файлът не можа да бъде прочетен.';

  @override
  String get roomTitle => 'Частна стая';

  @override
  String get roomSubtitle => 'Криптирано от край до край · без сървър';

  @override
  String get roomSaveFailed => 'Запазването не е възможно.';

  @override
  String get roomEmptyTitle => 'Само вие двамата';

  @override
  String get roomEmptyBody =>
      'Съобщения, снимки, гласови записи, PDF файлове и видеоклипове отиват директно от устройство до устройство – криптирани, без сървър, без профил. Нищо не се съхранява никъде: щом затворите стаята, историята изчезва.';

  @override
  String get roomSendFileTooltip =>
      'Изпрати файл (снимка, PDF, аудио, видео …)';

  @override
  String get roomMessageHint => 'Съобщение';

  @override
  String get roomRecordVoiceTooltip => 'Запиши гласово съобщение';

  @override
  String get roomDiscardRecordingTooltip => 'Отхвърли записа';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Запис, $minutes минути $seconds секунди';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'остават $seconds с';
  }

  @override
  String get roomRecordingRunning => 'Запис …';

  @override
  String get roomSendVoiceTooltip => 'Изпрати гласовото съобщение';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Файл $name, $size';
  }

  @override
  String get roomDelivered => 'доставено';

  @override
  String get roomSent => 'изпратено';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Запази';

  @override
  String get roomNoPreview =>
      'Няма преглед (снимката е твърде голяма или форматът е непознат) – запази я, за да я видиш.';

  @override
  String get roomImageCannotShow => 'Снимката не може да бъде показана тук';

  @override
  String get shareMessage =>
      'Honey Badger Chess – шах срещу компютъра, двама на едно устройство или онлайн директно от устройство до устройство, без профил:';

  @override
  String get shareOpenFailed =>
      'Не можа да се отвори – копирането на връзката работи.';

  @override
  String get shareMenuUnavailable =>
      'Менюто за споделяне не е налично – копирането на връзката работи.';

  @override
  String get linkCopied => 'Връзката е копирана';

  @override
  String get shareTitle => 'Сподели Honey Badger Chess';

  @override
  String get shareIntro =>
      'Изпрати приложението на приятели – или ги остави да сканират QR кода. Избраното приложение се отваря едва когато докоснеш.';

  @override
  String get shareMoreApps => 'Още приложения (меню за споделяне)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok и Telegram нямат собствена връзка за споделяне. Те се появяват в менюто за споделяне само ако са инсталирани на устройството.';

  @override
  String get copyLink => 'Копирай връзката';

  @override
  String get shareQrHint =>
      'Сканирай с камерата на телефона, за да отвориш приложението.\nQR кодът се създава на твоето устройство.';

  @override
  String qrCodeSemantics(String data) {
    return 'QR код: $data';
  }

  @override
  String get getOnPhoneTitle => 'Вземи го на телефона';

  @override
  String get getOnPhoneHint => 'Android приложение или приложение на iPhone';

  @override
  String get androidDownload => 'Изтегли приложението за Android';

  @override
  String get androidInstallHelp =>
      'Отвори файла, после докосни „Инсталиране“. Android пита веднъж дали браузърът може да инсталира приложения – това е нормално за приложения извън Play Store. Без профил, без реклами.';

  @override
  String get androidOld32bit =>
      'По-стар телефон (32-битов)? Използвай тази версия';

  @override
  String get allVersionsChecksums => 'Всички версии + контролни суми (SHA-256)';

  @override
  String get iosHeading => 'iPhone и iPad';

  @override
  String get iosInstallHelp =>
      'Отвори тази страница в Safari → иконата за споделяне (квадрат със стрелка) → „Добавяне към началния екран“. След това приложението се стартира като нормално приложение, без адресна лента.';

  @override
  String get noDownloadHeading => 'Без изтегляне (всеки телефон)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: меню ⋮ → „Инсталиране на приложението“ или „Добавяне към началния екран“.';

  @override
  String get laptopToPhoneHeading => 'От лаптопа към телефона';

  @override
  String get scanWithCamera => 'Сканирай с камерата на телефона:';

  @override
  String qrToAppAddress(String url) {
    return 'QR код за адреса на приложението $url';
  }

  @override
  String get legalTitle => 'Правни';

  @override
  String get legalPrivacy => 'Политика за поверителност';

  @override
  String get legalImprint => 'Данни за доставчика (Impressum)';

  @override
  String get legalLicenses => 'Лицензи за отворен код';

  @override
  String get legalGermanBinding =>
      'Този текст е наличен само на немски език. Правно обвързваща е немската версия.';

  @override
  String get languageTitle => 'Език';

  @override
  String get languageDevice => 'Език на устройството';

  @override
  String get languageSearchHint => 'Търси език …';

  @override
  String get languageNoMatch => 'Няма намерен език';

  @override
  String get supportTitle => 'Подкрепи Honey Badger Chess';

  @override
  String get supportBody =>
      'Приложението е безплатно и без реклами. Онлайн партиите вървят директно между устройствата. Ако все пак искаш да оставиш нещо, можеш да направиш доброволно дарение чрез PayPal:';

  @override
  String get copyFailedSelectLink =>
      'Копирането не е възможно – маркирай връзката';

  @override
  String get startVsBadger => 'Срещу Язовеца';

  @override
  String get startVsBadgerHint => 'Срещу компютъра · 3 нива';

  @override
  String get startTwoPlayers => 'Двама играчи';

  @override
  String get startTwoPlayersHint => 'Едно устройство, на смени';

  @override
  String get startOnline => 'Онлайн – директно';

  @override
  String get startOnlineHint =>
      'Без сървър и профил, криптирано от край до край';

  @override
  String get startCipherHint => 'Скрий текст като шахматна партия';

  @override
  String get startShare => 'Сподели';

  @override
  String get startSupport => 'Подкрепи';

  @override
  String get themeDark => 'Тъмна';

  @override
  String get themeLight => 'Светла';

  @override
  String get soundOn => 'Звук вкл.';

  @override
  String get soundOff => 'Звук изкл.';

  @override
  String get startTagline => 'Шах със захапка. От устройство до устройство.';

  @override
  String get logoSemantics => 'Лого: медояд пред шахматен кон';

  @override
  String updateTitel(String version) {
    return 'Налична е нова версия $version';
  }

  @override
  String get updateText =>
      'Браузърът изтегля файла. След това го отвори и докосни „Инсталиране“.';

  @override
  String get updateJetzt => 'Обнови сега';

  @override
  String get updateSpaeter => 'По-късно';

  @override
  String get onlineWaitingPeer => 'Изчакване на приложението на противника…';

  @override
  String get onlineStatusUpdateBoth => 'Моля, и двамата обновете приложението';

  @override
  String get onlineUpdateBothTitle => 'Различни версии на приложението';

  @override
  String get onlineUpdateBothBody =>
      'Другото приложение е с по-стара или по-нова версия. За да няма грешни ходове, партията не започва. Моля, и двамата обновете приложението и се свържете отново.';

  @override
  String get onlineDesync =>
      'Двете дъски вече не съвпадат. Партията е прекратена, за да няма грешни ходове.';

  @override
  String get onlineMoreActions => 'Още действия';

  @override
  String get onlineOfferDraw => 'Предложи реми';

  @override
  String get onlineDrawOfferPending => 'Предложено реми – чака се отговор…';

  @override
  String get onlineDrawOfferTitle => 'Предложение за реми';

  @override
  String get onlineDrawOfferBody => 'Противникът предлага реми. Приемаш ли?';

  @override
  String get onlineAccept => 'Приеми';

  @override
  String get onlineDecline => 'Откажи';

  @override
  String get onlineDrawAgreed => 'Договорено реми.';

  @override
  String get onlineDrawDeclined => 'Предложението ти за реми е отхвърлено.';

  @override
  String get onlineRequestUndo => 'Поискай връщане на ход';

  @override
  String get onlineUndoPending => 'Поискано връщане – чака се отговор…';

  @override
  String get onlineUndoRequestTitle => 'Връщане на ход';

  @override
  String get onlineUndoRequestBody =>
      'Противникът иска да върне последния си ход. Съгласен ли си?';

  @override
  String get onlineUndoDone => 'Ходът е върнат.';

  @override
  String get onlineUndoDeclined => 'Молбата ти за връщане на ход е отхвърлена.';

  @override
  String get onlineOfferExpired => 'Предложението вече не е валидно.';

  @override
  String get promotionTitle => 'Произвеждане в…';

  @override
  String get aiColorChoice => 'Избери цвят';

  @override
  String get aiColorWhite => 'Играй с белите';

  @override
  String get aiColorBlack => 'Играй с черните';

  @override
  String get aiColorRandom => 'Случаен цвят';

  @override
  String gameYouPlayBlack(String level) {
    return 'Играеш с черните (долу) · Ниво: $level';
  }

  @override
  String get shareCode => 'Сподели кода';

  @override
  String announceMove(String piece, String square) {
    return '$piece на $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece взима на $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: малка рокада';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: голяма рокада';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, произвеждане в $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Шах!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Мат.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Пат – реми.';
  }

  @override
  String get connHelpTitle => 'Как да се свържеш';

  @override
  String get connHelpStep1 =>
      '1. Единият кани и изпраща своя код за покана на другия, например чрез споделяне или копиране.';

  @override
  String get connHelpStep2 =>
      '2. Другият се присъединява, поставя кода и изпраща обратно кода за отговор.';

  @override
  String get connHelpStep3 =>
      '3. Поканилият поставя кода за отговор и се свързва.';

  @override
  String get connHelpStep4 =>
      '4. Двамата сравняват кода за сигурност – най-добре по телефона или лично. Потвърдете само ако е еднакъв.';

  @override
  String get connHelpNetwork =>
      'Добре е да знаеш: За изграждане на връзката приложението използва STUN услугата на Google. Тя вижда IP адресите ви, но не и ходовете или съобщенията. В някои мрежи (напр. фирмени или мобилни) не може да се осъществи връзка; тогава често помага друга мрежа, например Wi-Fi вместо мобилни данни.';

  @override
  String get close => 'Затвори';
}
