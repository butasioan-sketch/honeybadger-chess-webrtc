// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get onboardingSkip => 'Пропустити';

  @override
  String get onboardingNext => 'Далі';

  @override
  String get onboardingStart => 'Почнімо';

  @override
  String get onboarding1Title => 'Шахи з характером';

  @override
  String get onboarding1Body =>
      'Грайте проти Медоїда (комп\'ютера) або вдвох на одному пристрої – у пласкому вигляді згори або у вигляді столу.';

  @override
  String get onboarding2Title => 'З пристрою на пристрій';

  @override
  String get onboarding2Body =>
      'Онлайн-партія та приватна кімната працюють напряму між двома пристроями (WebRTC, наскрізне шифрування) – без сервера, без облікового запису. Ви обмінюєтеся кодом і підтверджуєте короткий код безпеки. Після цього ходи, повідомлення, зображення, PDF, аудіо та відео передаються лише між вами двома.';

  @override
  String get onboarding3Title => 'Таємне послання в партії';

  @override
  String get onboarding3Body =>
      'За допомогою пароля повідомлення можна перетворити на цілком звичайну шахову партію – ходи і є повідомленням. Це теж не месенджер: послідовність ходів потрібно передати самостійно.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Білі';

  @override
  String get sideBlack => 'Чорні';

  @override
  String get newGame => 'Нова гра';

  @override
  String get backToMenu => 'До меню';

  @override
  String get gameOverTitle => 'Гру завершено';

  @override
  String checkmateWins(String winner) {
    return 'Мат! Перемогли $winner.';
  }

  @override
  String get resultStalemate => 'Пат – нічия.';

  @override
  String get resultThreefold => 'Нічия через триразове повторення позиції.';

  @override
  String get resultInsufficientMaterial => 'Нічия – недостатньо матеріалу.';

  @override
  String get resultDraw => 'Нічия.';

  @override
  String get statusCheckmate => 'Мат';

  @override
  String get statusDraw => 'Нічия';

  @override
  String get statusComputerThinking => 'Комп\'ютер думає …';

  @override
  String statusToMove(String side) {
    return 'Хід: $side';
  }

  @override
  String statusToMoveCheck(String side) {
    return 'Хід: $side  –  шах!';
  }

  @override
  String get boardViewTop => 'Вигляд згори';

  @override
  String get boardViewTable => 'Вигляд столу';

  @override
  String get undoMove => 'Скасувати хід';

  @override
  String get difficulty => 'Складність';

  @override
  String get difficultyEasy => 'Легкий';

  @override
  String get difficultyMedium => 'Середній';

  @override
  String get difficultyHard => 'Складний';

  @override
  String gameYouPlayWhite(String level) {
    return 'Ви граєте білими (внизу) · Рівень: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Гра вдвох на одному пристрої';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'білий король',
      'queen': 'білий ферзь',
      'rook': 'біла тура',
      'bishop': 'білий слон',
      'knight': 'білий кінь',
      'pawn': 'білий пішак',
      'other': 'біла фігура',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'чорний король',
      'queen': 'чорний ферзь',
      'rook': 'чорна тура',
      'bishop': 'чорний слон',
      'knight': 'чорний кінь',
      'pawn': 'чорний пішак',
      'other': 'чорна фігура',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'порожньо';

  @override
  String get squareSelected => 'вибрано';

  @override
  String get squareMovePossible => 'хід можливий';

  @override
  String get squareCapturePossible => 'можна побити';

  @override
  String get squareLastMove => 'останній хід';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Повернути дошку ліворуч';

  @override
  String get boardRotateReset => 'Вирівняти дошку';

  @override
  String get boardRotateRight => 'Повернути дошку праворуч';

  @override
  String get cipherTitle => 'Таємне послання';

  @override
  String get cipherHelpTooltip => 'Що це?';

  @override
  String get cipherTabEncode => 'Зашифрувати';

  @override
  String get cipherTabDecode => 'Розшифрувати';

  @override
  String get cipherHelpTitle => 'Ходи і є повідомленням';

  @override
  String get cipherHelpBody1 =>
      'Це не месенджер. Тут немає серверів, доставки чи контактів – лише послідовність ходів, яку ви самі копіюєте й якось передаєте іншій людині (чат, e-mail, записка – як завгодно). Хто бачить ходи, не знаючи пароля, бачить лише цілком звичайну шахову партію.';

  @override
  String get cipherHelpBody2 =>
      'Найнадійніше працюють короткі повідомлення (приблизно до ~200 символів) – у довших повідомленнях випадковий шлях дошкою може передчасно закінчитися матом/патом, і тоді спроба автоматично повторюється.';

  @override
  String get cipherHelpWarning =>
      'Пароль утрачено = повідомлення втрачено назавжди. Відновлення немає, функції «Забули пароль?» теж немає.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Пароль закороткий (щонайменше $min символів).';
  }

  @override
  String get cipherMovesCopied => 'Ходи скопійовано';

  @override
  String get cipherEncodeIntro =>
      'Зашифруйте текст паролем – результат виглядає як звичайна шахова партія. Найнадійніше працюють короткі повідомлення (приблизно до ~200 символів): у довших повідомленнях випадковий шлях дошкою може передчасно закінчитися матом/патом.';

  @override
  String get cipherMessageLabel => 'Повідомлення';

  @override
  String get passwordLabel => 'Пароль';

  @override
  String get cipherEncodeButton => 'Зашифрувати й показати як партію';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count півходу',
      many: '$count півходів',
      few: '$count півходи',
      one: '$count півхід',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Копіювати ходи';

  @override
  String get cipherPlayback => 'Відтворення:';

  @override
  String cipherLengthOk(int length) {
    return 'Символів: $length – у надійному діапазоні.';
  }

  @override
  String cipherLengthRisky(int length) {
    return 'Символів: $length – може спрацювати, повторні спроби стають імовірнішими.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return 'Символів: $length – значно більше за рекомендоване.';
  }

  @override
  String get cipherNoValidMoves =>
      'У введеному тексті не знайдено допустимих ходів.';

  @override
  String get cipherDecodeIntro =>
      'Вставте ходи (із вкладки «Зашифрувати») і пароль, щоб отримати повідомлення назад.';

  @override
  String get cipherPasteMovesLabel => 'Вставити ходи';

  @override
  String get cipherDecodeButton => 'Розшифрувати повідомлення';

  @override
  String get cipherDecodedMessage => 'Розшифроване повідомлення:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Хід $ply / $total';
  }

  @override
  String get cipherPause => 'Пауза';

  @override
  String get cipherPlay => 'Відтворити';

  @override
  String get cipherStopReset => 'Стоп і скидання';

  @override
  String get cipherSpeedFast => 'Швидко';

  @override
  String get cipherSpeedNormal => 'Звичайно';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Повідомлення задовге для візуального шифру (межа: $limit півходів). Використайте коротше повідомлення або коротший пароль.';
  }

  @override
  String get cipherErrorTerminal =>
      'Посеред кодування шифр дійшов до кінцевої позиції (мат/пат). Змініть повідомлення або пароль.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Недопустимий або неможливий у цьому місці послідовності хід: «$move».';
  }

  @override
  String get cipherErrorUnknown => 'Невідома помилка під час кодування шифру.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Забагато ходів для візуального шифру (межа: $limit півходів).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Це не допустима послідовність ходів шифру (заголовок відсутній або неправильний).';

  @override
  String get cipherErrorCorrupt =>
      'Пошкоджені дані шифру (довжина не збігається із заголовком).';

  @override
  String get cipherErrorWrongPassword =>
      'Неправильний пароль або пошкоджені дані.';

  @override
  String get connNotConnected => 'Ще не під\'єднано';

  @override
  String get connDisconnected => 'З\'єднання розірвано';

  @override
  String connChatFriend(String text) {
    return 'Друг:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Я:  $text';
  }

  @override
  String get connNotDecryptable => '[не вдалося розшифрувати]';

  @override
  String get connConnectedE2e => 'Під\'єднано, наскрізне шифрування.';

  @override
  String get connConnectedNoKey => 'Під\'єднано (немає ключа!).';

  @override
  String get connCreatingInvite => 'Створюється запрошення …';

  @override
  String get connInviteReady =>
      'Код запрошення готовий. Надішліть його другові.';

  @override
  String get connConnecting => 'Під\'єднання …';

  @override
  String get connKeysExchanged => 'Ключі обміняно, під\'єднання …';

  @override
  String get connErrorAnswerInvalid => 'Помилка: неправильний код відповіді';

  @override
  String get connCreatingAnswer => 'Створюється відповідь …';

  @override
  String get connAnswerReady => 'Код відповіді готовий. Надішліть його назад.';

  @override
  String get connErrorInviteInvalid => 'Помилка: неправильний код запрошення';

  @override
  String get codeCopied => 'Код скопійовано';

  @override
  String get connAbortedMismatch =>
      'З\'єднання перервано – код безпеки не збігся.';

  @override
  String get connTitle => 'Онлайн-зв\'язок (із шифруванням)';

  @override
  String get connStartChess => 'ПОЧАТИ ПАРТІЮ';

  @override
  String get fingerprintCompareTitle => 'Порівняйте код безпеки';

  @override
  String get fingerprintCompareBody =>
      'Прочитайте цей код другові – особисто або іншим каналом, ніж той, яким надіслано код запрошення. З\'єднання захищене від атаки «людина посередині», лише якщо обидві сторони бачать однаковий код.';

  @override
  String get fingerprintNoMatch => 'НЕ збігається';

  @override
  String get fingerprintMatch => 'Збігається';

  @override
  String get connRoleIntro =>
      'Один запрошує, інший приєднується. Ключі передаються всередині коду – від рукостискання все зашифровано наскрізним шифруванням.';

  @override
  String get connInviteButton => 'Запросити (створити код)';

  @override
  String get connJoinButton => 'Приєднатися (ввести код)';

  @override
  String get copyCode => 'Копіювати код';

  @override
  String get connCodeNetworkInfo =>
      'Цей код містить не лише ключ, а й мережеву інформацію (зокрема локальні IP-адреси вашого пристрою) і використовує для встановлення з\'єднання публічний STUN-сервер Google (stun.l.google.com). Діліться ним лише з людиною, з якою справді хочете грати.';

  @override
  String get connHostStep1 => '1. Надішліть цей код запрошення другові:';

  @override
  String get connHostStep2 => '2. Вставте сюди код відповіді від друга:';

  @override
  String get connPasteAnswerHint => 'Вставте код відповіді …';

  @override
  String get connConnectButton => 'Під\'єднати';

  @override
  String get connGuestStep1 => '1. Вставте код запрошення від друга:';

  @override
  String get connPasteInviteHint => 'Вставте код запрошення …';

  @override
  String get connCreateAnswerButton => 'Створити відповідь';

  @override
  String get connGuestStep2 => '2. Надішліть цей код відповіді назад другові:';

  @override
  String get connTestChat => 'Зашифрований тестовий чат:';

  @override
  String get messageHint => 'Повідомлення …';

  @override
  String get send => 'Надіслати';

  @override
  String get connWireCiphertext =>
      'Ось що НАСПРАВДІ пройшло лінією (шифротекст):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'З\'єднання розірвано: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Суперник здався – ви перемогли!';

  @override
  String get onlineConnectionLost => 'З\'єднання із суперником втрачено.';

  @override
  String get onlineResignQuestion => 'Здатися?';

  @override
  String get onlineResignConfirm => 'Ви справді хочете здати партію?';

  @override
  String get cancel => 'Скасувати';

  @override
  String get onlineResign => 'Здатися';

  @override
  String get onlineYouResigned => 'Ви здалися.';

  @override
  String get back => 'Назад';

  @override
  String get onlineCheckmateWin => 'Мат – ви перемогли!';

  @override
  String get onlineCheckmateLose => 'Мат – ви програли.';

  @override
  String get onlineDrawResult => 'Нічия.';

  @override
  String get onlineStatusConnectionLost => 'З\'єднання втрачено';

  @override
  String get onlineYourTurn => 'Ваш хід';

  @override
  String get onlineOpponentsTurn => 'Хід суперника';

  @override
  String get onlineYourTurnCheck => 'Ваш хід  –  шах!';

  @override
  String get onlineOpponentsTurnCheck => 'Хід суперника  –  шах!';

  @override
  String onlineTitle(String side) {
    return 'Онлайн-шахи ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Приватна кімната (повідомлення й файли)';

  @override
  String get onlineFooter =>
      'Зашифрована партія – кожен хід передається з наскрізним шифруванням.';

  @override
  String get lineErrorFlood => 'інша сторона надсилає забагато одночасно';

  @override
  String get lineErrorUndecryptable => 'не вдалося розшифрувати повідомлення';

  @override
  String get lineErrorSendFailed => 'помилка надсилання';

  @override
  String get roomErrorEvicted => 'Видалено з пам\'яті (забагато файлів)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Не більше $max символів.';
  }

  @override
  String get roomErrorNotSent => 'Не надіслано';

  @override
  String get roomErrorMaxFileSize => 'Не більше 100 МБ на файл.';

  @override
  String get roomErrorTooManyTransfers =>
      'Зараз передається забагато файлів – зачекайте, поки вони надійдуть.';

  @override
  String get roomErrorTransferAborted => 'Передавання перервано';

  @override
  String get roomErrorCancelled => 'Скасовано';

  @override
  String get roomErrorCancelledBySender => 'Скасовано відправником';

  @override
  String get roomErrorWrongOrder => 'Частини в неправильному порядку';

  @override
  String get roomErrorCorrupt => 'Пошкоджені дані';

  @override
  String get roomErrorWrongLength => 'Частина неправильної довжини';

  @override
  String get roomErrorTornOff => 'Передавання обірвалося';

  @override
  String get roomErrorIncomplete => 'Файл неповний';

  @override
  String get roomErrorChecksum =>
      'Неправильна контрольна сума – файл відхилено';

  @override
  String voiceFileName(String time) {
    return 'Голосове-повідомлення-$time';
  }

  @override
  String get roomFriend => 'Друг';

  @override
  String get roomYou => 'Ви';

  @override
  String get roomRecordingDiscarded => 'Запис видалено.';

  @override
  String get roomRecordingDiscardedOffline =>
      'З\'єднання немає – запис видалено.';

  @override
  String get roomNoMicrophone =>
      'Немає мікрофона: дозвольте доступ до мікрофона (у браузері: значок замка поруч з адресою).';

  @override
  String get roomRecordingTooShort =>
      'Запис закороткий або нечитабельний – нічого не надіслано.';

  @override
  String get roomVoiceNotSent => 'Голосове повідомлення не надіслано.';

  @override
  String roomFileTooBig(String name) {
    return '$name: більше 100 МБ – не надіслано.';
  }

  @override
  String get roomFileNotSent => 'Файл не надіслано.';

  @override
  String get roomFileUnreadable => 'Не вдалося прочитати файл.';

  @override
  String get roomTitle => 'Приватна кімната';

  @override
  String get roomSubtitle => 'Наскрізне шифрування · без сервера';

  @override
  String get roomSaveFailed => 'Зберегти неможливо.';

  @override
  String get roomEmptyTitle => 'Лише ви вдвох';

  @override
  String get roomEmptyBody =>
      'Повідомлення, зображення, голосові записи, PDF і відео йдуть напряму з пристрою на пристрій – зашифровано, без сервера, без облікового запису. Нічого ніде не зберігається: коли ви закриваєте кімнату, історія зникає.';

  @override
  String get roomSendFileTooltip =>
      'Надіслати файл (зображення, PDF, аудіо, відео …)';

  @override
  String get roomMessageHint => 'Повідомлення';

  @override
  String get roomRecordVoiceTooltip => 'Записати голосове повідомлення';

  @override
  String get roomDiscardRecordingTooltip => 'Видалити запис';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Триває запис, $minutes хв $seconds с';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'Залишилося $seconds с';
  }

  @override
  String get roomRecordingRunning => 'Триває запис …';

  @override
  String get roomSendVoiceTooltip => 'Надіслати голосове повідомлення';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Файл $name, $size';
  }

  @override
  String get roomDelivered => 'доставлено';

  @override
  String get roomSent => 'надіслано';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Зберегти';

  @override
  String get roomNoPreview =>
      'Немає попереднього перегляду (зображення завелике або формат невідомий) – збережіть, щоб переглянути.';

  @override
  String get roomImageCannotShow => 'Зображення неможливо показати тут';

  @override
  String get shareMessage =>
      'Honey Badger Chess – шахи проти комп\'ютера, вдвох на одному пристрої або онлайн напряму з пристрою на пристрій, без облікового запису:';

  @override
  String get shareOpenFailed =>
      'Не вдалося відкрити – можна скопіювати посилання.';

  @override
  String get shareMenuUnavailable =>
      'Меню «Поділитися» недоступне – можна скопіювати посилання.';

  @override
  String get linkCopied => 'Посилання скопійовано';

  @override
  String get shareTitle => 'Поділитися Honey Badger Chess';

  @override
  String get shareIntro =>
      'Надішліть застосунок друзям – або дайте їм відсканувати QR-код. Вибраний застосунок відкриється лише після того, як ви торкнетеся.';

  @override
  String get shareMoreApps => 'Інші застосунки (меню «Поділитися»)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok і Telegram не мають власного посилання для надсилання. Вони з\'являються в меню «Поділитися», лише якщо встановлені на пристрої.';

  @override
  String get copyLink => 'Копіювати посилання';

  @override
  String get shareQrHint =>
      'Відскануйте камерою телефона, щоб відкрити застосунок.\nQR-код створюється на вашому пристрої.';

  @override
  String qrCodeSemantics(String data) {
    return 'QR-код: $data';
  }

  @override
  String get getOnPhoneTitle => 'Встановити на телефон';

  @override
  String get getOnPhoneHint => 'Застосунок для Android або на iPhone';

  @override
  String get androidDownload => 'Завантажити застосунок для Android';

  @override
  String get androidInstallHelp =>
      'Відкрийте файл і натисніть «Установити». Android один раз запитає, чи можна браузеру встановлювати застосунки, – це нормально для застосунків не з Play Store. Без облікового запису, без реклами.';

  @override
  String get androidOld32bit => 'Старіший телефон (32 біт)? Візьміть цю версію';

  @override
  String get allVersionsChecksums => 'Усі версії + контрольні суми (SHA-256)';

  @override
  String get iosHeading => 'iPhone & iPad';

  @override
  String get iosInstallHelp =>
      'Відкрийте цю сторінку в Safari → значок «Поширити» (квадрат зі стрілкою) → «На початковий екран». Після цього застосунок запускається як звичайний, без адресного рядка.';

  @override
  String get noDownloadHeading => 'Без завантаження (будь-який телефон)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: меню ⋮ → «Установити додаток» або «Додати на головний екран».';

  @override
  String get laptopToPhoneHeading => 'З ноутбука на телефон';

  @override
  String get scanWithCamera => 'Відскануйте камерою телефона:';

  @override
  String qrToAppAddress(String url) {
    return 'QR-код з адресою застосунку $url';
  }

  @override
  String get legalTitle => 'Правове';

  @override
  String get legalPrivacy => 'Політика конфіденційності';

  @override
  String get legalImprint => 'Вихідні дані (Impressum)';

  @override
  String get legalLicenses => 'Ліцензії open source';

  @override
  String get legalGermanBinding =>
      'Цей текст доступний лише німецькою мовою. Юридично обов\'язковою є німецька версія.';

  @override
  String get languageTitle => 'Мова';

  @override
  String get languageDevice => 'Мова пристрою';

  @override
  String get languageSearchHint => 'Пошук мови …';

  @override
  String get languageNoMatch => 'Мову не знайдено';

  @override
  String get supportTitle => 'Підтримати Honey Badger Chess';

  @override
  String get supportBody =>
      'Застосунок безкоштовний і без реклами. Онлайн-партії йдуть напряму між пристроями. Якщо ви все ж хочете щось залишити, можна зробити добровільний внесок через PayPal:';

  @override
  String get copyFailedSelectLink =>
      'Скопіювати неможливо – виділіть посилання';

  @override
  String get startVsBadger => 'Проти Медоїда';

  @override
  String get startVsBadgerHint => 'Проти комп\'ютера · 3 рівні';

  @override
  String get startTwoPlayers => 'Удвох';

  @override
  String get startTwoPlayersHint => 'Один пристрій, ходи по черзі';

  @override
  String get startOnline => 'Онлайн – напряму';

  @override
  String get startOnlineHint => 'Без сервера й акаунта, наскрізне шифрування';

  @override
  String get startCipherHint => 'Сховати текст у шаховій партії';

  @override
  String get startShare => 'Поділитися';

  @override
  String get startSupport => 'Підтримати';

  @override
  String get themeDark => 'Темна';

  @override
  String get themeLight => 'Світла';

  @override
  String get soundOn => 'Звук увімк.';

  @override
  String get soundOff => 'Звук вимк.';

  @override
  String get startTagline => 'Шахи з характером. З пристрою на пристрій.';

  @override
  String get logoSemantics => 'Логотип: медоїд на тлі шахового коня';

  @override
  String updateTitel(String version) {
    return 'Доступна нова версія $version';
  }

  @override
  String get updateText =>
      'Браузер завантажить файл. Потім відкрийте його й торкніться «Установити».';

  @override
  String get updateJetzt => 'Оновити зараз';

  @override
  String get updateSpaeter => 'Пізніше';

  @override
  String get onlineWaitingPeer => 'Очікування застосунку суперника …';

  @override
  String get onlineStatusUpdateBoth => 'Обом потрібно оновити застосунок';

  @override
  String get onlineUpdateBothTitle => 'Різні версії застосунку';

  @override
  String get onlineUpdateBothBody =>
      'Інший застосунок має старішу або новішу версію. Щоб не виникло хибних ходів, партія не розпочинається. Обом потрібно оновити застосунок і підключитися знову.';

  @override
  String get onlineDesync =>
      'Дошки на двох пристроях більше не збігаються. Партію завершено, щоб не виникло хибних ходів.';

  @override
  String get onlineMoreActions => 'Інші дії';

  @override
  String get onlineOfferDraw => 'Запропонувати нічию';

  @override
  String get onlineDrawOfferPending =>
      'Нічию запропоновано – чекаємо відповіді …';

  @override
  String get onlineDrawOfferTitle => 'Пропозиція нічиєї';

  @override
  String get onlineDrawOfferBody => 'Суперник пропонує нічию. Прийняти?';

  @override
  String get onlineAccept => 'Прийняти';

  @override
  String get onlineDecline => 'Відхилити';

  @override
  String get onlineDrawAgreed => 'Нічия за згодою.';

  @override
  String get onlineDrawDeclined => 'Вашу пропозицію нічиєї відхилено.';

  @override
  String get onlineRequestUndo => 'Попросити повернути хід';

  @override
  String get onlineUndoPending =>
      'Запит на повернення ходу – чекаємо відповіді …';

  @override
  String get onlineUndoRequestTitle => 'Повернення ходу';

  @override
  String get onlineUndoRequestBody =>
      'Суперник хоче повернути свій останній хід. Згодні?';

  @override
  String get onlineUndoDone => 'Хід скасовано.';

  @override
  String get onlineUndoDeclined => 'Ваше прохання повернути хід відхилено.';

  @override
  String get onlineOfferExpired => 'Пропозиція більше не діє.';

  @override
  String get promotionTitle => 'Перетворити на …';

  @override
  String get aiColorChoice => 'Вибрати колір';

  @override
  String get aiColorWhite => 'Грати білими';

  @override
  String get aiColorBlack => 'Грати чорними';

  @override
  String get aiColorRandom => 'Випадковий колір';

  @override
  String gameYouPlayBlack(String level) {
    return 'Ви граєте чорними (внизу) · Рівень: $level';
  }

  @override
  String get shareCode => 'Поділитися кодом';

  @override
  String announceMove(String piece, String square) {
    return '$piece на $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece б\'є на $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: коротка рокіровка';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: довга рокіровка';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, перетворення на фігуру: $piece';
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
    return '$move. Пат – нічия.';
  }

  @override
  String get connHelpTitle => 'Як підключитися';

  @override
  String get connHelpStep1 =>
      '1. Одна людина запрошує й надсилає іншій свій код запрошення, наприклад через «Поділитися» або копіювання.';

  @override
  String get connHelpStep2 =>
      '2. Інша людина приєднується, вставляє код і надсилає назад код відповіді.';

  @override
  String get connHelpStep3 =>
      '3. Той, хто запросив, вставляє код відповіді й підключається.';

  @override
  String get connHelpStep4 =>
      '4. Обоє порівнюють код безпеки, найкраще телефоном або особисто. Підтверджуйте, лише якщо він однаковий.';

  @override
  String get connHelpNetwork =>
      'Варто знати: для встановлення з\'єднання застосунок використовує сервіс STUN від Google. Він бачить ваші IP-адреси, але не ходи й не повідомлення. У деяких мережах (наприклад, корпоративних або мобільних) з\'єднання не встановлюється; тоді часто допомагає інша мережа, наприклад Wi-Fi замість мобільного інтернету.';

  @override
  String get close => 'Закрити';
}
