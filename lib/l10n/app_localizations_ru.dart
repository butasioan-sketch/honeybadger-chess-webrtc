// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get onboardingSkip => 'Пропустить';

  @override
  String get onboardingNext => 'Далее';

  @override
  String get onboardingStart => 'Поехали';

  @override
  String get onboarding1Title => 'Шахматы с характером';

  @override
  String get onboarding1Body =>
      'Играйте против Медоеда (компьютера) или вдвоём на одном устройстве – в плоском виде сверху или в виде стола.';

  @override
  String get onboarding2Title => 'С устройства на устройство';

  @override
  String get onboarding2Body =>
      'Онлайн-партия и приватная комната работают напрямую между двумя устройствами (WebRTC, сквозное шифрование) – без сервера и без аккаунта. Вы обмениваетесь кодом и подтверждаете короткий код безопасности. После этого ходы, сообщения, изображения, PDF, аудио и видео передаются только между вами двумя.';

  @override
  String get onboarding3Title => 'Тайное послание в партии';

  @override
  String get onboarding3Body =>
      'С помощью пароля сообщение можно превратить в совершенно обычную шахматную партию – ходы и есть сообщение. Это тоже не мессенджер: последовательность ходов нужно передать самостоятельно.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Белые';

  @override
  String get sideBlack => 'Чёрные';

  @override
  String get newGame => 'Новая игра';

  @override
  String get backToMenu => 'В меню';

  @override
  String get gameOverTitle => 'Игра окончена';

  @override
  String checkmateWins(String winner) {
    return 'Мат! Победили $winner.';
  }

  @override
  String get resultStalemate => 'Пат – ничья.';

  @override
  String get resultThreefold => 'Ничья из-за троекратного повторения позиции.';

  @override
  String get resultInsufficientMaterial => 'Ничья – недостаточно материала.';

  @override
  String get resultDraw => 'Ничья.';

  @override
  String get statusCheckmate => 'Мат';

  @override
  String get statusDraw => 'Ничья';

  @override
  String get statusComputerThinking => 'Компьютер думает …';

  @override
  String statusToMove(String side) {
    return 'Ход: $side';
  }

  @override
  String statusToMoveCheck(String side) {
    return 'Ход: $side  –  шах!';
  }

  @override
  String get boardViewTop => 'Вид сверху';

  @override
  String get boardViewTable => 'Вид стола';

  @override
  String get undoMove => 'Отменить ход';

  @override
  String get difficulty => 'Сложность';

  @override
  String get difficultyEasy => 'Лёгкий';

  @override
  String get difficultyMedium => 'Средний';

  @override
  String get difficultyHard => 'Сложный';

  @override
  String gameYouPlayWhite(String level) {
    return 'Вы играете белыми (внизу) · Уровень: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Игра вдвоём на одном устройстве';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'белый король',
      'queen': 'белый ферзь',
      'rook': 'белая ладья',
      'bishop': 'белый слон',
      'knight': 'белый конь',
      'pawn': 'белая пешка',
      'other': 'белая фигура',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'чёрный король',
      'queen': 'чёрный ферзь',
      'rook': 'чёрная ладья',
      'bishop': 'чёрный слон',
      'knight': 'чёрный конь',
      'pawn': 'чёрная пешка',
      'other': 'чёрная фигура',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'пусто';

  @override
  String get squareSelected => 'выбрано';

  @override
  String get squareMovePossible => 'ход возможен';

  @override
  String get squareCapturePossible => 'взятие возможно';

  @override
  String get squareLastMove => 'последний ход';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Повернуть доску влево';

  @override
  String get boardRotateReset => 'Выровнять доску';

  @override
  String get boardRotateRight => 'Повернуть доску вправо';

  @override
  String get cipherTitle => 'Тайное послание';

  @override
  String get cipherHelpTooltip => 'Что это?';

  @override
  String get cipherTabEncode => 'Зашифровать';

  @override
  String get cipherTabDecode => 'Расшифровать';

  @override
  String get cipherHelpTitle => 'Ходы и есть сообщение';

  @override
  String get cipherHelpBody1 =>
      'Это не мессенджер. Здесь нет серверов, доставки и контактов – только последовательность ходов, которую вы сами копируете и как-то передаёте другому человеку (чат, e-mail, записка – как угодно). Тот, кто видит ходы, не зная пароля, видит лишь совершенно обычную шахматную партию.';

  @override
  String get cipherHelpBody2 =>
      'Надёжнее всего работают короткие сообщения (примерно до ~200 символов) – при длинных сообщениях случайный путь по доске может досрочно закончиться матом/патом, и тогда попытка автоматически повторяется.';

  @override
  String get cipherHelpWarning =>
      'Пароль утерян = сообщение утеряно навсегда. Восстановления нет, функции «Забыли пароль?» тоже нет.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Пароль слишком короткий (минимум $min символов).';
  }

  @override
  String get cipherMovesCopied => 'Ходы скопированы';

  @override
  String get cipherEncodeIntro =>
      'Зашифруйте текст паролем – результат выглядит как обычная шахматная партия. Надёжнее всего работают короткие сообщения (примерно до ~200 символов): при длинных сообщениях случайный путь по доске может досрочно закончиться матом/патом.';

  @override
  String get cipherMessageLabel => 'Сообщение';

  @override
  String get passwordLabel => 'Пароль';

  @override
  String get cipherEncodeButton => 'Зашифровать и показать как партию';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count полухода',
      many: '$count полуходов',
      few: '$count полухода',
      one: '$count полуход',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Копировать ходы';

  @override
  String get cipherPlayback => 'Воспроизведение:';

  @override
  String cipherLengthOk(int length) {
    return 'Символов: $length – в надёжном диапазоне.';
  }

  @override
  String cipherLengthRisky(int length) {
    return 'Символов: $length – может сработать, повторные попытки становятся вероятнее.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return 'Символов: $length – значительно больше рекомендуемого.';
  }

  @override
  String get cipherNoValidMoves =>
      'Во введённом тексте не найдено допустимых ходов.';

  @override
  String get cipherDecodeIntro =>
      'Вставьте ходы (со вкладки «Зашифровать») и пароль, чтобы получить сообщение обратно.';

  @override
  String get cipherPasteMovesLabel => 'Вставить ходы';

  @override
  String get cipherDecodeButton => 'Расшифровать сообщение';

  @override
  String get cipherDecodedMessage => 'Расшифрованное сообщение:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Ход $ply / $total';
  }

  @override
  String get cipherPause => 'Пауза';

  @override
  String get cipherPlay => 'Воспроизвести';

  @override
  String get cipherStopReset => 'Стоп и сброс';

  @override
  String get cipherSpeedFast => 'Быстро';

  @override
  String get cipherSpeedNormal => 'Обычно';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Сообщение слишком длинное для визуального шифра (предел: $limit полуходов). Используйте более короткое сообщение или более короткий пароль.';
  }

  @override
  String get cipherErrorTerminal =>
      'Посреди кодирования шифр пришёл к конечной позиции (мат/пат). Измените сообщение или пароль.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Недопустимый или невозможный в этом месте последовательности ход: «$move».';
  }

  @override
  String get cipherErrorUnknown => 'Неизвестная ошибка при кодировании шифра.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Слишком много ходов для визуального шифра (предел: $limit полуходов).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Это не допустимая последовательность ходов шифра (заголовок отсутствует или неверен).';

  @override
  String get cipherErrorCorrupt =>
      'Повреждённые данные шифра (длина не совпадает с заголовком).';

  @override
  String get cipherErrorWrongPassword =>
      'Неверный пароль или повреждённые данные.';

  @override
  String get connNotConnected => 'Ещё не подключено';

  @override
  String get connDisconnected => 'Соединение разорвано';

  @override
  String connChatFriend(String text) {
    return 'Друг:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Я:  $text';
  }

  @override
  String get connNotDecryptable => '[не удалось расшифровать]';

  @override
  String get connConnectedE2e => 'Подключено, сквозное шифрование.';

  @override
  String get connConnectedNoKey => 'Подключено (нет ключа!).';

  @override
  String get connCreatingInvite => 'Создаётся приглашение …';

  @override
  String get connInviteReady => 'Код приглашения готов. Отправьте его другу.';

  @override
  String get connConnecting => 'Подключение …';

  @override
  String get connKeysExchanged => 'Ключи обменены, подключение …';

  @override
  String get connErrorAnswerInvalid => 'Ошибка: неверный код ответа';

  @override
  String get connCreatingAnswer => 'Создаётся ответ …';

  @override
  String get connAnswerReady => 'Код ответа готов. Отправьте его обратно.';

  @override
  String get connErrorInviteInvalid => 'Ошибка: неверный код приглашения';

  @override
  String get codeCopied => 'Код скопирован';

  @override
  String get connAbortedMismatch =>
      'Соединение прервано – код безопасности не совпал.';

  @override
  String get connTitle => 'Онлайн-связь (с шифрованием)';

  @override
  String get connStartChess => 'НАЧАТЬ ПАРТИЮ';

  @override
  String get fingerprintCompareTitle => 'Сравните код безопасности';

  @override
  String get fingerprintCompareBody =>
      'Прочитайте этот код другу – лично или по другому каналу, не тому, по которому отправлен код приглашения. Соединение защищено от атаки «человек посередине», только если обе стороны видят один и тот же код.';

  @override
  String get fingerprintNoMatch => 'НЕ совпадает';

  @override
  String get fingerprintMatch => 'Совпадает';

  @override
  String get connRoleIntro =>
      'Один приглашает, другой присоединяется. Ключи передаются внутри кода – начиная с рукопожатия всё зашифровано сквозным шифрованием.';

  @override
  String get connInviteButton => 'Пригласить (создать код)';

  @override
  String get connJoinButton => 'Войти (ввести код)';

  @override
  String get copyCode => 'Копировать код';

  @override
  String get connCodeNetworkInfo =>
      'Этот код содержит не только ключ, но и сетевую информацию (в том числе локальные IP-адреса вашего устройства) и использует для установки соединения публичный STUN-сервер Google (stun.l.google.com). Делитесь им только с тем, с кем действительно хотите играть.';

  @override
  String get connHostStep1 => '1. Отправьте этот код приглашения другу:';

  @override
  String get connHostStep2 => '2. Вставьте сюда код ответа от друга:';

  @override
  String get connPasteAnswerHint => 'Вставьте код ответа …';

  @override
  String get connConnectButton => 'Подключить';

  @override
  String get connGuestStep1 => '1. Вставьте код приглашения от друга:';

  @override
  String get connPasteInviteHint => 'Вставьте код приглашения …';

  @override
  String get connCreateAnswerButton => 'Создать ответ';

  @override
  String get connGuestStep2 => '2. Отправьте этот код ответа обратно другу:';

  @override
  String get connTestChat => 'Зашифрованный тестовый чат:';

  @override
  String get messageHint => 'Сообщение …';

  @override
  String get send => 'Отправить';

  @override
  String get connWireCiphertext =>
      'Вот что НА САМОМ ДЕЛЕ прошло по линии (шифротекст):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Соединение разорвано: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Соперник сдался – вы победили!';

  @override
  String get onlineConnectionLost => 'Соединение с соперником потеряно.';

  @override
  String get onlineResignQuestion => 'Сдаться?';

  @override
  String get onlineResignConfirm => 'Вы действительно хотите сдать партию?';

  @override
  String get cancel => 'Отмена';

  @override
  String get onlineResign => 'Сдаться';

  @override
  String get onlineYouResigned => 'Вы сдались.';

  @override
  String get back => 'Назад';

  @override
  String get onlineCheckmateWin => 'Мат – вы победили!';

  @override
  String get onlineCheckmateLose => 'Мат – вы проиграли.';

  @override
  String get onlineDrawResult => 'Ничья.';

  @override
  String get onlineStatusConnectionLost => 'Соединение потеряно';

  @override
  String get onlineYourTurn => 'Ваш ход';

  @override
  String get onlineOpponentsTurn => 'Ход соперника';

  @override
  String get onlineYourTurnCheck => 'Ваш ход  –  шах!';

  @override
  String get onlineOpponentsTurnCheck => 'Ход соперника  –  шах!';

  @override
  String onlineTitle(String side) {
    return 'Онлайн-шахматы ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Приватная комната (сообщения и файлы)';

  @override
  String get onlineFooter =>
      'Зашифрованная партия – каждый ход передаётся со сквозным шифрованием.';

  @override
  String get lineErrorFlood => 'другая сторона отправляет слишком много за раз';

  @override
  String get lineErrorUndecryptable => 'не удалось расшифровать сообщение';

  @override
  String get lineErrorSendFailed => 'ошибка отправки';

  @override
  String get roomErrorEvicted => 'Удалено из памяти (слишком много файлов)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Не более $max символов.';
  }

  @override
  String get roomErrorNotSent => 'Не отправлено';

  @override
  String get roomErrorMaxFileSize => 'Не более 100 МБ на файл.';

  @override
  String get roomErrorTooManyTransfers =>
      'Сейчас передаётся слишком много файлов – подождите, пока они дойдут.';

  @override
  String get roomErrorTransferAborted => 'Передача прервана';

  @override
  String get roomErrorCancelled => 'Отменено';

  @override
  String get roomErrorCancelledBySender => 'Отменено отправителем';

  @override
  String get roomErrorWrongOrder => 'Части в неправильном порядке';

  @override
  String get roomErrorCorrupt => 'Повреждённые данные';

  @override
  String get roomErrorWrongLength => 'Часть неправильной длины';

  @override
  String get roomErrorTornOff => 'Передача оборвалась';

  @override
  String get roomErrorIncomplete => 'Файл неполный';

  @override
  String get roomErrorChecksum => 'Неверная контрольная сумма – файл отклонён';

  @override
  String voiceFileName(String time) {
    return 'Голосовое-сообщение-$time';
  }

  @override
  String get roomFriend => 'Друг';

  @override
  String get roomYou => 'Вы';

  @override
  String get roomRecordingDiscarded => 'Запись удалена.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Соединения нет – запись удалена.';

  @override
  String get roomNoMicrophone =>
      'Нет микрофона: разрешите доступ к микрофону (в браузере: значок замка рядом с адресом).';

  @override
  String get roomRecordingTooShort =>
      'Запись слишком короткая или нечитаемая – ничего не отправлено.';

  @override
  String get roomVoiceNotSent => 'Голосовое сообщение не отправлено.';

  @override
  String roomFileTooBig(String name) {
    return '$name: больше 100 МБ – не отправлено.';
  }

  @override
  String get roomFileNotSent => 'Файл не отправлен.';

  @override
  String get roomFileUnreadable => 'Не удалось прочитать файл.';

  @override
  String get roomTitle => 'Приватная комната';

  @override
  String get roomSubtitle => 'Сквозное шифрование · без сервера';

  @override
  String get roomSaveFailed => 'Сохранение невозможно.';

  @override
  String get roomEmptyTitle => 'Только вы вдвоём';

  @override
  String get roomEmptyBody =>
      'Сообщения, изображения, голосовые записи, PDF и видео идут напрямую с устройства на устройство – зашифрованно, без сервера, без аккаунта. Ничего нигде не сохраняется: когда вы закрываете комнату, история исчезает.';

  @override
  String get roomSendFileTooltip =>
      'Отправить файл (изображение, PDF, аудио, видео …)';

  @override
  String get roomMessageHint => 'Сообщение';

  @override
  String get roomRecordVoiceTooltip => 'Записать голосовое сообщение';

  @override
  String get roomDiscardRecordingTooltip => 'Удалить запись';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Идёт запись, $minutes мин $seconds с';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'Осталось $seconds с';
  }

  @override
  String get roomRecordingRunning => 'Идёт запись …';

  @override
  String get roomSendVoiceTooltip => 'Отправить голосовое сообщение';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Файл $name, $size';
  }

  @override
  String get roomDelivered => 'доставлено';

  @override
  String get roomSent => 'отправлено';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Сохранить';

  @override
  String get roomNoPreview =>
      'Нет предпросмотра (изображение слишком большое или формат неизвестен) – сохраните, чтобы посмотреть.';

  @override
  String get roomImageCannotShow => 'Изображение не может быть показано здесь';

  @override
  String get shareMessage =>
      'Honey Badger Chess – шахматы против компьютера, вдвоём на одном устройстве или онлайн напрямую с устройства на устройство, без аккаунта:';

  @override
  String get shareOpenFailed =>
      'Не удалось открыть – можно скопировать ссылку.';

  @override
  String get shareMenuUnavailable =>
      'Меню «Поделиться» недоступно – можно скопировать ссылку.';

  @override
  String get linkCopied => 'Ссылка скопирована';

  @override
  String get shareTitle => 'Поделиться Honey Badger Chess';

  @override
  String get shareIntro =>
      'Отправьте приложение друзьям – или дайте им отсканировать QR-код. Выбранное приложение откроется только после нажатия.';

  @override
  String get shareMoreApps => 'Другие приложения (меню «Поделиться»)';

  @override
  String get shareNoLinkApps =>
      'У Instagram, TikTok и Telegram нет собственной ссылки для отправки. Они появляются в меню «Поделиться», только если установлены на устройстве.';

  @override
  String get copyLink => 'Копировать ссылку';

  @override
  String get shareQrHint =>
      'Отсканируйте камерой телефона, чтобы открыть приложение.\nQR-код создаётся на вашем устройстве.';

  @override
  String qrCodeSemantics(String data) {
    return 'QR-код: $data';
  }

  @override
  String get getOnPhoneTitle => 'Установить на телефон';

  @override
  String get getOnPhoneHint => 'Приложение для Android или на iPhone';

  @override
  String get androidDownload => 'Скачать приложение для Android';

  @override
  String get androidInstallHelp =>
      'Откройте файл и нажмите «Установить». Android один раз спросит, можно ли браузеру устанавливать приложения, – это нормально для приложений не из Play Store. Без аккаунта, без рекламы.';

  @override
  String get androidOld32bit => 'Старый телефон (32 бит)? Возьмите эту версию';

  @override
  String get allVersionsChecksums => 'Все версии + контрольные суммы (SHA-256)';

  @override
  String get iosHeading => 'iPhone & iPad';

  @override
  String get iosInstallHelp =>
      'Откройте эту страницу в Safari → значок «Поделиться» (квадрат со стрелкой) → «На экран „Домой“». После этого приложение запускается как обычное, без адресной строки.';

  @override
  String get noDownloadHeading => 'Без скачивания (любой телефон)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: меню ⋮ → «Установить приложение» или «Добавить на главный экран».';

  @override
  String get laptopToPhoneHeading => 'С ноутбука на телефон';

  @override
  String get scanWithCamera => 'Отсканируйте камерой телефона:';

  @override
  String qrToAppAddress(String url) {
    return 'QR-код с адресом приложения $url';
  }

  @override
  String get legalTitle => 'Правовое';

  @override
  String get legalPrivacy => 'Политика конфиденциальности';

  @override
  String get legalImprint => 'Выходные данные (Impressum)';

  @override
  String get legalLicenses => 'Лицензии open source';

  @override
  String get legalGermanBinding =>
      'Этот текст доступен только на немецком языке. Юридически обязательной является немецкая версия.';

  @override
  String get languageTitle => 'Язык';

  @override
  String get languageDevice => 'Язык устройства';

  @override
  String get languageSearchHint => 'Поиск языка …';

  @override
  String get languageNoMatch => 'Язык не найден';

  @override
  String get supportTitle => 'Поддержать Honey Badger Chess';

  @override
  String get supportBody =>
      'Приложение бесплатное и без рекламы. Онлайн-партии идут напрямую между устройствами. Если вы всё же хотите что-то оставить, можно сделать добровольное пожертвование через PayPal:';

  @override
  String get copyFailedSelectLink => 'Копирование невозможно – выделите ссылку';

  @override
  String get startVsBadger => 'Против Медоеда';

  @override
  String get startVsBadgerHint => 'Против компьютера · 3 уровня';

  @override
  String get startTwoPlayers => 'Вдвоём';

  @override
  String get startTwoPlayersHint => 'Одно устройство, ходы по очереди';

  @override
  String get startOnline => 'Онлайн – напрямую';

  @override
  String get startOnlineHint => 'Без сервера и аккаунта, сквозное шифрование';

  @override
  String get startCipherHint => 'Спрятать текст в шахматной партии';

  @override
  String get startShare => 'Поделиться';

  @override
  String get startSupport => 'Поддержать';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get themeLight => 'Светлая';

  @override
  String get soundOn => 'Звук вкл.';

  @override
  String get soundOff => 'Звук выкл.';

  @override
  String get startTagline =>
      'Шахматы с характером. С устройства на устройство.';

  @override
  String get logoSemantics => 'Логотип: медоед на фоне шахматного коня';

  @override
  String updateTitel(String version) {
    return 'Доступна новая версия $version';
  }

  @override
  String get updateText =>
      'Браузер скачает файл. Затем откройте его и нажмите «Установить».';

  @override
  String get updateJetzt => 'Обновить сейчас';

  @override
  String get updateSpaeter => 'Позже';

  @override
  String get onlineWaitingPeer => 'Ожидание приложения соперника …';

  @override
  String get onlineStatusUpdateBoth => 'Обоим нужно обновить приложение';

  @override
  String get onlineUpdateBothTitle => 'Разные версии приложения';

  @override
  String get onlineUpdateBothBody =>
      'У другого приложения более старая или более новая версия. Чтобы не возникло неверных ходов, партия не начинается. Обоим нужно обновить приложение и подключиться заново.';

  @override
  String get onlineDesync =>
      'Доски на двух устройствах больше не совпадают. Партия завершена, чтобы не возникло неверных ходов.';

  @override
  String get onlineMoreActions => 'Другие действия';

  @override
  String get onlineOfferDraw => 'Предложить ничью';

  @override
  String get onlineDrawOfferPending => 'Ничья предложена – ждём ответа …';

  @override
  String get onlineDrawOfferTitle => 'Предложение ничьей';

  @override
  String get onlineDrawOfferBody => 'Соперник предлагает ничью. Принять?';

  @override
  String get onlineAccept => 'Принять';

  @override
  String get onlineDecline => 'Отклонить';

  @override
  String get onlineDrawAgreed => 'Ничья по соглашению.';

  @override
  String get onlineDrawDeclined => 'Ваше предложение ничьей отклонено.';

  @override
  String get onlineRequestUndo => 'Попросить вернуть ход';

  @override
  String get onlineUndoPending => 'Запрошен возврат хода – ждём ответа …';

  @override
  String get onlineUndoRequestTitle => 'Возврат хода';

  @override
  String get onlineUndoRequestBody =>
      'Соперник хочет вернуть свой последний ход. Согласны?';

  @override
  String get onlineUndoDone => 'Ход отменён.';

  @override
  String get onlineUndoDeclined => 'Ваша просьба вернуть ход отклонена.';

  @override
  String get onlineOfferExpired => 'Предложение больше не действует.';

  @override
  String get promotionTitle => 'Превратить в …';

  @override
  String get aiColorChoice => 'Выбрать цвет';

  @override
  String get aiColorWhite => 'Играть белыми';

  @override
  String get aiColorBlack => 'Играть чёрными';

  @override
  String get aiColorRandom => 'Случайный цвет';

  @override
  String gameYouPlayBlack(String level) {
    return 'Вы играете чёрными (внизу) · Уровень: $level';
  }

  @override
  String get shareCode => 'Поделиться кодом';

  @override
  String announceMove(String piece, String square) {
    return '$piece на $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece берёт на $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: короткая рокировка';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: длинная рокировка';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, превращение в фигуру: $piece';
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
    return '$move. Пат – ничья.';
  }

  @override
  String get connHelpTitle => 'Как подключиться';

  @override
  String get connHelpStep1 =>
      '1. Один человек приглашает и отправляет другому свой код приглашения, например через «Поделиться» или копирование.';

  @override
  String get connHelpStep2 =>
      '2. Второй человек присоединяется, вставляет код и отправляет обратно код ответа.';

  @override
  String get connHelpStep3 =>
      '3. Пригласивший вставляет код ответа и подключается.';

  @override
  String get connHelpStep4 =>
      '4. Оба сравнивают код безопасности, лучше всего по телефону или лично. Подтверждайте, только если он совпадает.';

  @override
  String get connHelpNetwork =>
      'Полезно знать: для установки соединения приложение использует сервис STUN от Google. Он видит ваши IP-адреса, но не ходы и не сообщения. В некоторых сетях (например, корпоративных или мобильных) соединение не устанавливается; тогда часто помогает другая сеть, например Wi-Fi вместо мобильного интернета.';

  @override
  String get close => 'Закрыть';
}
