// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Serbian (`sr`).
class AppLocalizationsSr extends AppLocalizations {
  AppLocalizationsSr([String locale = 'sr']) : super(locale);

  @override
  String get onboardingSkip => 'Прескочи';

  @override
  String get onboardingNext => 'Даље';

  @override
  String get onboardingStart => 'Кренимо';

  @override
  String get onboarding1Title => 'Шах са зубима';

  @override
  String get onboarding1Body =>
      'Играј против Јазавца (рачунара) или у двоје на једном уређају – равно одозго или у приказу стола.';

  @override
  String get onboarding2Title => 'Директно са уређаја на уређај';

  @override
  String get onboarding2Body =>
      'Онлајн партија и приватна соба иду директно између два уређаја (WebRTC, end-to-end шифровано) – без сервера, без налога. Размените код и потврдите кратки безбедносни код. Након тога потези, поруке, слике, PDF-ови, аудио и видео снимци иду само између вас двоје.';

  @override
  String get onboarding3Title => 'Тајна порука у партији';

  @override
  String get onboarding3Body =>
      'Поруку можеш лозинком да претвориш у сасвим обичну шаховску партију – потези су порука. Ни ово није месинџер: низ потеза мораш сам да проследиш.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Бели';

  @override
  String get sideBlack => 'Црни';

  @override
  String get newGame => 'Нова партија';

  @override
  String get backToMenu => 'Назад у мени';

  @override
  String get gameOverTitle => 'Крај партије';

  @override
  String checkmateWins(String winner) {
    return 'Шах-мат! $winner побеђује.';
  }

  @override
  String get resultStalemate => 'Пат – реми.';

  @override
  String get resultThreefold => 'Реми троструким понављањем позиције.';

  @override
  String get resultInsufficientMaterial => 'Реми – недовољно материјала.';

  @override
  String get resultDraw => 'Реми.';

  @override
  String get statusCheckmate => 'Шах-мат';

  @override
  String get statusDraw => 'Реми';

  @override
  String get statusComputerThinking => 'Рачунар размишља …';

  @override
  String statusToMove(String side) {
    return '$side је на потезу';
  }

  @override
  String statusToMoveCheck(String side) {
    return '$side је на потезу  –  шах!';
  }

  @override
  String get boardViewTop => 'Поглед одозго';

  @override
  String get boardViewTable => 'Приказ стола';

  @override
  String get undoMove => 'Опозови потез';

  @override
  String get difficulty => 'Тежина';

  @override
  String get difficultyEasy => 'Лако';

  @override
  String get difficultyMedium => 'Средње';

  @override
  String get difficultyHard => 'Тешко';

  @override
  String gameYouPlayWhite(String level) {
    return 'Играш белим фигурама (доле) · Ниво: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Партија у двоје на једном уређају';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'бели краљ',
      'queen': 'бела дама',
      'rook': 'бели топ',
      'bishop': 'бели ловац',
      'knight': 'бели скакач',
      'pawn': 'бели пешак',
      'other': 'бела фигура',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'црни краљ',
      'queen': 'црна дама',
      'rook': 'црни топ',
      'bishop': 'црни ловац',
      'knight': 'црни скакач',
      'pawn': 'црни пешак',
      'other': 'црна фигура',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'празно';

  @override
  String get squareSelected => 'изабрано';

  @override
  String get squareMovePossible => 'потез могућ';

  @override
  String get squareCapturePossible => 'узимање могуће';

  @override
  String get squareLastMove => 'последњи потез';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Окрени таблу улево';

  @override
  String get boardRotateReset => 'Исправи таблу';

  @override
  String get boardRotateRight => 'Окрени таблу удесно';

  @override
  String get cipherTitle => 'Тајна порука';

  @override
  String get cipherHelpTooltip => 'Шта је ово?';

  @override
  String get cipherTabEncode => 'Шифруј';

  @override
  String get cipherTabDecode => 'Дешифруј';

  @override
  String get cipherHelpTitle => 'Потези су порука';

  @override
  String get cipherHelpBody1 =>
      'Ово није месинџер. Нема сервера, нема испоруке, нема контаката – само низ потеза који сам копираш и некако доставиш другој особи (чет, имејл, папирић, како год желиш). Ко види потезе, а не зна лозинку, види само обичну шаховску партију.';

  @override
  String get cipherHelpBody2 =>
      'Кратке поруке (отприлике до ~200 знакова) најпоузданије су – код дужих порука насумична путања по табли може прерано да се заврши матом/патом и тада се аутоматски покушава поново.';

  @override
  String get cipherHelpWarning =>
      'Изгубљена лозинка = порука заувек изгубљена. Нема опоравка ни опције „Заборављена лозинка“.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Лозинка је прекратка (најмање $min знакова).';
  }

  @override
  String get cipherMovesCopied => 'Потези копирани';

  @override
  String get cipherEncodeIntro =>
      'Шифруј текст лозинком – резултат изгледа као обична шаховска партија. Кратке поруке (отприлике до ~200 знакова) раде најпоузданије: код дужих порука насумична путања по табли може прерано да се заврши матом/патом.';

  @override
  String get cipherMessageLabel => 'Порука';

  @override
  String get passwordLabel => 'Лозинка';

  @override
  String get cipherEncodeButton => 'Шифруј и прикажи као партију';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count полупотеза',
      few: '$count полупотеза',
      one: '$count полупотез',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Копирај потезе';

  @override
  String get cipherPlayback => 'Репродукција:';

  @override
  String cipherLengthOk(int length) {
    return '$length знакова – у поузданом опсегу.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length знакова – може да успе, поновни покушаји су вероватнији.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length знакова – знатно изнад препорученог опсега.';
  }

  @override
  String get cipherNoValidMoves => 'У уносу нису пронађени важећи потези.';

  @override
  String get cipherDecodeIntro =>
      'Налепи потезе (са картице Шифруј) и лозинку да добијеш поруку назад.';

  @override
  String get cipherPasteMovesLabel => 'Налепи потезе';

  @override
  String get cipherDecodeButton => 'Дешифруј поруку';

  @override
  String get cipherDecodedMessage => 'Дешифрована порука:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Потез $ply / $total';
  }

  @override
  String get cipherPause => 'Пауза';

  @override
  String get cipherPlay => 'Пусти';

  @override
  String get cipherStopReset => 'Заустави и врати';

  @override
  String get cipherSpeedFast => 'Брзо';

  @override
  String get cipherSpeedNormal => 'Нормално';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Порука је предугачка за визуелну шифру (ограничење: $limit полупотеза). Користи краћу поруку или краћу лозинку.';
  }

  @override
  String get cipherErrorTerminal =>
      'Шифра је усред кодирања дошла у завршну позицију (мат/пат). Промени поруку или лозинку.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Неважећи или немогућ потез на овом месту у низу: „$move“.';
  }

  @override
  String get cipherErrorUnknown => 'Непозната грешка при кодирању шифре.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Превише потеза за визуелну шифру (ограничење: $limit полупотеза).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Није важећи низ потеза шифре (заглавље недостаје или је погрешно).';

  @override
  String get cipherErrorCorrupt =>
      'Оштећени подаци шифре (дужина не одговара заглављу).';

  @override
  String get cipherErrorWrongPassword =>
      'Погрешна лозинка или оштећени подаци.';

  @override
  String get connNotConnected => 'Још није повезано';

  @override
  String get connDisconnected => 'Веза је прекинута';

  @override
  String connChatFriend(String text) {
    return 'Пријатељ:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Ја:  $text';
  }

  @override
  String get connNotDecryptable => '[није могуће дешифровати]';

  @override
  String get connConnectedE2e => 'Повезано и end-to-end шифровано.';

  @override
  String get connConnectedNoKey => 'Повезано (без кључа!).';

  @override
  String get connCreatingInvite => 'Прављење позивнице …';

  @override
  String get connInviteReady =>
      'Код позивнице је спреман. Пошаљи га пријатељу.';

  @override
  String get connConnecting => 'Повезивање …';

  @override
  String get connKeysExchanged => 'Кључеви размењени, повезивање …';

  @override
  String get connErrorAnswerInvalid => 'Грешка: код одговора није важећи';

  @override
  String get connCreatingAnswer => 'Прављење одговора …';

  @override
  String get connAnswerReady => 'Код одговора је спреман. Пошаљи га назад.';

  @override
  String get connErrorInviteInvalid => 'Грешка: код позивнице није важећи';

  @override
  String get codeCopied => 'Код копиран';

  @override
  String get connAbortedMismatch =>
      'Веза је отказана – безбедносни код се није подударао.';

  @override
  String get connTitle => 'Повежи се онлајн (шифровано)';

  @override
  String get connStartChess => 'ПОКРЕНИ ШАХ';

  @override
  String get fingerprintCompareTitle => 'Упореди безбедносни код';

  @override
  String get fingerprintCompareBody =>
      'Прочитај овај код пријатељу – уживо или другим каналом, не оним којим шаљеш код позивнице. Само ако обе стране виде исти код, веза је заштићена од напада „човек у средини“ (man-in-the-middle).';

  @override
  String get fingerprintNoMatch => 'НЕ подудара се';

  @override
  String get fingerprintMatch => 'Подудара се';

  @override
  String get connRoleIntro =>
      'Једна особа позива, друга се придружује. Кључеви путују унутар кода – од руковања надаље све је end-to-end шифровано.';

  @override
  String get connInviteButton => 'Позови (направи код)';

  @override
  String get connJoinButton => 'Придружи се (унеси код)';

  @override
  String get copyCode => 'Копирај код';

  @override
  String get connCodeNetworkInfo =>
      'Овај код садржи и мрежне податке (укључујући локалне IP адресе твог уређаја) и за успостављање везе користи јавни Google STUN сервер (stun.l.google.com) – не само кључ. Дели га само са особом са којом заиста желиш да играш.';

  @override
  String get connHostStep1 => '1. Пошаљи овај код позивнице пријатељу:';

  @override
  String get connHostStep2 => '2. Овде налепи пријатељев код одговора:';

  @override
  String get connPasteAnswerHint => 'Налепи код одговора …';

  @override
  String get connConnectButton => 'Повежи';

  @override
  String get connGuestStep1 => '1. Налепи пријатељев код позивнице:';

  @override
  String get connPasteInviteHint => 'Налепи код позивнице …';

  @override
  String get connCreateAnswerButton => 'Направи одговор';

  @override
  String get connGuestStep2 => '2. Пошаљи овај код одговора назад пријатељу:';

  @override
  String get connTestChat => 'Шифровани пробни чет:';

  @override
  String get messageHint => 'Порука …';

  @override
  String get send => 'Пошаљи';

  @override
  String get connWireCiphertext =>
      'Ово је ЗАИСТА прошло кроз везу (шифровани текст):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Веза је прекинута: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Противник је предао – победио си!';

  @override
  String get onlineConnectionLost => 'Веза са противником је прекинута.';

  @override
  String get onlineResignQuestion => 'Предати?';

  @override
  String get onlineResignConfirm => 'Да ли заиста желиш да предаш партију?';

  @override
  String get cancel => 'Откажи';

  @override
  String get onlineResign => 'Предај';

  @override
  String get onlineYouResigned => 'Предао си.';

  @override
  String get back => 'Назад';

  @override
  String get onlineCheckmateWin => 'Шах-мат – победио си!';

  @override
  String get onlineCheckmateLose => 'Шах-мат – изгубио си.';

  @override
  String get onlineDrawResult => 'Реми.';

  @override
  String get onlineStatusConnectionLost => 'Веза је прекинута';

  @override
  String get onlineYourTurn => 'Ти си на потезу';

  @override
  String get onlineOpponentsTurn => 'Противник је на потезу';

  @override
  String get onlineYourTurnCheck => 'Ти си на потезу  –  шах!';

  @override
  String get onlineOpponentsTurnCheck => 'Противник је на потезу  –  шах!';

  @override
  String onlineTitle(String side) {
    return 'Онлајн шах ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Приватна соба (поруке и датотеке)';

  @override
  String get onlineFooter =>
      'Шифрована партија – сваки потез иде кроз везу end-to-end шифрован.';

  @override
  String get lineErrorFlood => 'друга страна шаље превише одједном';

  @override
  String get lineErrorUndecryptable => 'поруку није било могуће дешифровати';

  @override
  String get lineErrorSendFailed => 'слање није успело';

  @override
  String get roomErrorEvicted => 'Уклоњено из меморије (превише датотека)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Највише $max знакова.';
  }

  @override
  String get roomErrorNotSent => 'Није послато';

  @override
  String get roomErrorMaxFileSize => 'Највише 100 MB по датотеци.';

  @override
  String get roomErrorTooManyTransfers =>
      'Тренутно се преноси превише датотека – сачекај да стигну.';

  @override
  String get roomErrorTransferAborted => 'Пренос прекинут';

  @override
  String get roomErrorCancelled => 'Отказано';

  @override
  String get roomErrorCancelledBySender => 'Пошиљалац је отказао';

  @override
  String get roomErrorWrongOrder => 'Делови погрешним редоследом';

  @override
  String get roomErrorCorrupt => 'Оштећени подаци';

  @override
  String get roomErrorWrongLength => 'Део има погрешну дужину';

  @override
  String get roomErrorTornOff => 'Пренос се нагло прекинуо';

  @override
  String get roomErrorIncomplete => 'Датотека непотпуна';

  @override
  String get roomErrorChecksum => 'Погрешан контролни збир – датотека одбачена';

  @override
  String voiceFileName(String time) {
    return 'Гласовна-порука-$time';
  }

  @override
  String get roomFriend => 'Пријатељ';

  @override
  String get roomYou => 'Ти';

  @override
  String get roomRecordingDiscarded => 'Снимак одбачен.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Веза је нестала – снимак одбачен.';

  @override
  String get roomNoMicrophone =>
      'Нема микрофона: дозволи приступ микрофону (прегледач: икона катанца поред адресе).';

  @override
  String get roomRecordingTooShort =>
      'Снимак је прекратак или нечитљив – ништа није послато.';

  @override
  String get roomVoiceNotSent => 'Гласовна порука није послата.';

  @override
  String roomFileTooBig(String name) {
    return '$name: веће од 100 MB – није послато.';
  }

  @override
  String get roomFileNotSent => 'Датотека није послата.';

  @override
  String get roomFileUnreadable => 'Датотеку није било могуће прочитати.';

  @override
  String get roomTitle => 'Приватна соба';

  @override
  String get roomSubtitle => 'End-to-end шифровано · без сервера';

  @override
  String get roomSaveFailed => 'Чување није могуће.';

  @override
  String get roomEmptyTitle => 'Само вас двоје';

  @override
  String get roomEmptyBody =>
      'Поруке, слике, гласовни снимци, PDF-ови и видео снимци иду директно са уређаја на уређај – шифровано, без сервера, без налога. Ништа се нигде не чува: чим затворите собу, историја нестаје.';

  @override
  String get roomSendFileTooltip =>
      'Пошаљи датотеку (слика, PDF, аудио, видео …)';

  @override
  String get roomMessageHint => 'Порука';

  @override
  String get roomRecordVoiceTooltip => 'Сними гласовну поруку';

  @override
  String get roomDiscardRecordingTooltip => 'Одбаци снимак';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Снимање, $minutes мин $seconds с';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'Још $seconds с';
  }

  @override
  String get roomRecordingRunning => 'Снимање …';

  @override
  String get roomSendVoiceTooltip => 'Пошаљи гласовну поруку';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Датотека $name, $size';
  }

  @override
  String get roomDelivered => 'испоручено';

  @override
  String get roomSent => 'послато';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Сачувај';

  @override
  String get roomNoPreview =>
      'Нема прегледа (слика је превелика или непознат формат) – сачувај је да би је видео.';

  @override
  String get roomImageCannotShow => 'Слика не може да се прикаже овде';

  @override
  String get shareMessage =>
      'Honey Badger Chess – шах против рачунара, у двоје на једном уређају или онлајн директно са уређаја на уређај, без налога:';

  @override
  String get shareOpenFailed =>
      'Није могло да се отвори – копирање линка ради.';

  @override
  String get shareMenuUnavailable =>
      'Мени за дељење није доступан – копирање линка ради.';

  @override
  String get linkCopied => 'Линк копиран';

  @override
  String get shareTitle => 'Подели Honey Badger Chess';

  @override
  String get shareIntro =>
      'Пошаљи апликацију пријатељима – или нека скенирају QR код. Изабрана апликација се отвара тек када додирнеш.';

  @override
  String get shareMoreApps => 'Још апликација (дељење)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok и Telegram немају сопствени линк за дељење. У менију за дељење се појављују само ако су инсталирани на уређају.';

  @override
  String get copyLink => 'Копирај линк';

  @override
  String get shareQrHint =>
      'Скенирај камером телефона да отвориш апликацију.\nQR код настаје на твом уређају.';

  @override
  String qrCodeSemantics(String data) {
    return 'QR код: $data';
  }

  @override
  String get getOnPhoneTitle => 'На телефон';

  @override
  String get getOnPhoneHint => 'Апликација за Android или за iPhone';

  @override
  String get androidDownload => 'Преузми Android апликацију';

  @override
  String get androidInstallHelp =>
      'Отвори датотеку, па додирни „Инсталирај“. Android једном пита да ли прегледач сме да инсталира апликације – то је нормално за апликације ван Play продавнице. Без налога, без реклама.';

  @override
  String get androidOld32bit =>
      'Старији телефон (32-битни)? Користи ову верзију';

  @override
  String get allVersionsChecksums =>
      'Све верзије + контролни збирови (SHA-256)';

  @override
  String get iosHeading => 'iPhone и iPad';

  @override
  String get iosInstallHelp =>
      'Отвори ову страницу у Safari-ју → икона Дели (квадрат са стрелицом) → „Додај на почетни екран“. Апликација се тада покреће као обична апликација, без траке за адресу.';

  @override
  String get noDownloadHeading => 'Без преузимања (сваки телефон)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: мени ⋮ → „Инсталирај апликацију“ или „Додај на почетни екран“.';

  @override
  String get laptopToPhoneHeading => 'Са лаптопа на телефон';

  @override
  String get scanWithCamera => 'Скенирај камером телефона:';

  @override
  String qrToAppAddress(String url) {
    return 'QR код за адресу апликације $url';
  }

  @override
  String get legalTitle => 'Правно';

  @override
  String get legalPrivacy => 'Политика приватности';

  @override
  String get legalImprint => 'Правне информације (Impressum)';

  @override
  String get legalLicenses => 'Лиценце отвореног кода';

  @override
  String get legalGermanBinding =>
      'Овај текст је доступан само на немачком. Правно обавезујућа је немачка верзија.';

  @override
  String get languageTitle => 'Језик';

  @override
  String get languageDevice => 'Језик уређаја';

  @override
  String get languageSearchHint => 'Претражи језик …';

  @override
  String get languageNoMatch => 'Језик није пронађен';

  @override
  String get supportTitle => 'Подржи Honey Badger Chess';

  @override
  String get supportBody =>
      'Апликација је бесплатна и нема реклама. Онлајн партије иду директно између уређаја. Ако ипак желиш нешто да оставиш, можеш дати добровољну донацију преко PayPal-а:';

  @override
  String get copyFailedSelectLink => 'Копирање није могуће – означи линк';

  @override
  String get startVsBadger => 'Против Јазавца';

  @override
  String get startVsBadgerHint => 'Против рачунара · 3 нивоа';

  @override
  String get startTwoPlayers => 'Два играча';

  @override
  String get startTwoPlayersHint => 'Један уређај, наизменично';

  @override
  String get startOnline => 'Онлајн – директно';

  @override
  String get startOnlineHint => 'Без сервера и налога, end-to-end шифровано';

  @override
  String get startCipherHint => 'Сакриј текст у шаховску партију';

  @override
  String get startShare => 'Подели';

  @override
  String get startSupport => 'Подржи';

  @override
  String get themeDark => 'Тамно';

  @override
  String get themeLight => 'Светло';

  @override
  String get soundOn => 'Звук укљ.';

  @override
  String get soundOff => 'Звук искљ.';

  @override
  String get startTagline => 'Шах са зубима. Директно са уређаја на уређај.';

  @override
  String get logoSemantics => 'Лого: медојед испред шаховског скакача';

  @override
  String updateTitel(String version) {
    return 'Доступна је нова верзија $version';
  }

  @override
  String get updateText =>
      'Прегледач преузима датотеку. Затим је отвори и додирни „Инсталирај”.';

  @override
  String get updateJetzt => 'Ажурирај сада';

  @override
  String get updateSpaeter => 'Касније';

  @override
  String get onlineWaitingPeer => 'Чека се апликација противника …';

  @override
  String get onlineStatusUpdateBoth => 'Обоје ажурирајте апликацију';

  @override
  String get onlineUpdateBothTitle => 'Различите верзије апликације';

  @override
  String get onlineUpdateBothBody =>
      'Друга апликација има старију или новију верзију. Да не би настали погрешни потези, партија се не игра. Обоје ажурирајте апликацију и поново се повежите.';

  @override
  String get onlineDesync =>
      'Две табле се више не подударају. Партија је завршена да не би настали погрешни потези.';

  @override
  String get onlineMoreActions => 'Још радњи';

  @override
  String get onlineOfferDraw => 'Понуди реми';

  @override
  String get onlineDrawOfferPending => 'Реми понуђен – чека се одговор …';

  @override
  String get onlineDrawOfferTitle => 'Понуда ремија';

  @override
  String get onlineDrawOfferBody => 'Противник ти нуди реми. Прихваташ?';

  @override
  String get onlineAccept => 'Прихвати';

  @override
  String get onlineDecline => 'Одбиј';

  @override
  String get onlineDrawAgreed => 'Реми договорен.';

  @override
  String get onlineDrawDeclined => 'Твоја понуда ремија је одбијена.';

  @override
  String get onlineRequestUndo => 'Затражи враћање потеза';

  @override
  String get onlineUndoPending =>
      'Захтев за враћање потеза – чека се одговор …';

  @override
  String get onlineUndoRequestTitle => 'Враћање потеза';

  @override
  String get onlineUndoRequestBody =>
      'Противник жели да врати свој последњи потез. Слажеш ли се?';

  @override
  String get onlineUndoDone => 'Потез враћен.';

  @override
  String get onlineUndoDeclined => 'Твој захтев за враћање потеза је одбијен.';

  @override
  String get onlineOfferExpired => 'Понуда више не важи.';

  @override
  String get promotionTitle => 'Промоција у …';

  @override
  String get aiColorChoice => 'Изабери боју';

  @override
  String get aiColorWhite => 'Играј белим';

  @override
  String get aiColorBlack => 'Играј црним';

  @override
  String get aiColorRandom => 'Насумична боја';

  @override
  String gameYouPlayBlack(String level) {
    return 'Играш црним фигурама (доле) · Ниво: $level';
  }

  @override
  String get shareCode => 'Подели код';

  @override
  String announceMove(String piece, String square) {
    return '$piece на $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece узима на $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: мала рокада';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: велика рокада';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, промоција у фигуру: $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Шах!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Шах-мат.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Пат – реми.';
  }

  @override
  String get connHelpTitle => 'Како да се повежеш';

  @override
  String get connHelpStep1 =>
      '1. Једна особа позива и шаље другој свој код позивнице, на пример преко Подели или Копирај.';

  @override
  String get connHelpStep2 =>
      '2. Друга особа се придружује, налепи код и шаље назад код одговора.';

  @override
  String get connHelpStep3 =>
      '3. Особа која позива налепи код одговора и повеже се.';

  @override
  String get connHelpStep4 =>
      '4. Обоје упоредите безбедносни код, најбоље телефоном или лично. Потврдите само ако је исти.';

  @override
  String get connHelpNetwork =>
      'Добро је знати: за успостављање везе апликација користи STUN услугу компаније Google. Она при томе види ваше IP адресе, али не и потезе или поруке. У неким мрежама (нпр. пословним или мобилним) веза се не успоставља; тада често помаже друга мрежа, на пример Wi-Fi уместо мобилне мреже.';

  @override
  String get close => 'Затвори';
}
