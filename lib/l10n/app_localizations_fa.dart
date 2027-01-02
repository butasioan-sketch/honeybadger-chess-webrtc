// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get onboardingSkip => 'رد شدن';

  @override
  String get onboardingNext => 'بعدی';

  @override
  String get onboardingStart => 'شروع کنیم';

  @override
  String get onboarding1Title => 'شطرنج با نیش';

  @override
  String get onboarding1Body =>
      'در برابر گورکن (رایانه) بازی کنید یا دو نفره روی یک دستگاه – به‌صورت تخت از بالا یا با نمای میز.';

  @override
  String get onboarding2Title => 'مستقیم از دستگاه به دستگاه';

  @override
  String get onboarding2Body =>
      'بازی آنلاین و اتاق خصوصی مستقیماً بین دو دستگاه اجرا می‌شوند (WebRTC، رمزگذاری سرتاسری) – بدون سرور، بدون حساب کاربری. شما یک کد رد و بدل می‌کنید و یک کد امنیتی کوتاه را تأیید می‌کنید. پس از آن حرکت‌ها، پیام‌ها، تصاویر، فایل‌های PDF، صدا و ویدیو فقط میان شما دو نفر جابه‌جا می‌شوند.';

  @override
  String get onboarding3Title => 'پیام مخفی در بازی';

  @override
  String get onboarding3Body =>
      'یک پیام را می‌توان با یک رمز عبور به یک بازی شطرنج کاملاً عادی تبدیل کرد – حرکت‌ها خودِ پیام هستند. این هم پیام‌رسان نیست: باید دنبالهٔ حرکت‌ها را خودتان منتقل کنید.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'سفید';

  @override
  String get sideBlack => 'سیاه';

  @override
  String get newGame => 'بازی جدید';

  @override
  String get backToMenu => 'بازگشت به منو';

  @override
  String get gameOverTitle => 'بازی تمام شد';

  @override
  String checkmateWins(String winner) {
    return 'کیش و مات! $winner برنده شد.';
  }

  @override
  String get resultStalemate => 'پات – مساوی.';

  @override
  String get resultThreefold => 'مساوی با تکرار سه‌بارهٔ وضعیت.';

  @override
  String get resultInsufficientMaterial => 'مساوی – مهرهٔ کافی نیست.';

  @override
  String get resultDraw => 'مساوی.';

  @override
  String get statusCheckmate => 'کیش و مات';

  @override
  String get statusDraw => 'مساوی';

  @override
  String get statusComputerThinking => 'رایانه در حال فکر کردن …';

  @override
  String statusToMove(String side) {
    return 'نوبت $side';
  }

  @override
  String statusToMoveCheck(String side) {
    return 'نوبت $side  –  کیش!';
  }

  @override
  String get boardViewTop => 'نمای بالا';

  @override
  String get boardViewTable => 'نمای میز';

  @override
  String get undoMove => 'برگرداندن حرکت';

  @override
  String get difficulty => 'سختی';

  @override
  String get difficultyEasy => 'آسان';

  @override
  String get difficultyMedium => 'متوسط';

  @override
  String get difficultyHard => 'سخت';

  @override
  String gameYouPlayWhite(String level) {
    return 'شما با سفید بازی می‌کنید (پایین) · سطح: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'بازی دو نفره روی یک دستگاه';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'شاه سفید',
      'queen': 'وزیر سفید',
      'rook': 'رخ سفید',
      'bishop': 'فیل سفید',
      'knight': 'اسب سفید',
      'pawn': 'سرباز سفید',
      'other': 'مهرهٔ سفید',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'شاه سیاه',
      'queen': 'وزیر سیاه',
      'rook': 'رخ سیاه',
      'bishop': 'فیل سیاه',
      'knight': 'اسب سیاه',
      'pawn': 'سرباز سیاه',
      'other': 'مهرهٔ سیاه',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'خالی';

  @override
  String get squareSelected => 'انتخاب‌شده';

  @override
  String get squareMovePossible => 'حرکت ممکن';

  @override
  String get squareCapturePossible => 'زدن ممکن';

  @override
  String get squareLastMove => 'آخرین حرکت';

  @override
  String get listSeparator => '، ';

  @override
  String get boardRotateLeft => 'چرخاندن صفحه به چپ';

  @override
  String get boardRotateReset => 'صاف کردن صفحه';

  @override
  String get boardRotateRight => 'چرخاندن صفحه به راست';

  @override
  String get cipherTitle => 'پیام مخفی';

  @override
  String get cipherHelpTooltip => 'این چیست؟';

  @override
  String get cipherTabEncode => 'رمزگذاری';

  @override
  String get cipherTabDecode => 'رمزگشایی';

  @override
  String get cipherHelpTitle => 'حرکت‌ها خودِ پیام هستند';

  @override
  String get cipherHelpBody1 =>
      'این پیام‌رسان نیست. هیچ سروری، تحویلی یا مخاطبی وجود ندارد – فقط دنباله‌ای از حرکت‌ها که خودتان کپی می‌کنید و به هر شکلی به طرف مقابل می‌رسانید (چت، ایمیل، یک تکه کاغذ، هر طور که بخواهید). کسی که حرکت‌ها را بدون دانستن رمز عبور ببیند، فقط یک بازی شطرنج کاملاً عادی می‌بیند.';

  @override
  String get cipherHelpBody2 =>
      'پیام‌های کوتاه (تقریباً تا ~۲۰۰ نویسه) مطمئن‌ترین هستند – در پیام‌های طولانی‌تر مسیر تصادفی روی صفحه ممکن است زودتر با مات/پات تمام شود و در این صورت به‌طور خودکار دوباره امتحان می‌شود.';

  @override
  String get cipherHelpWarning =>
      'رمز عبور از دست برود = پیام برای همیشه از دست رفته است. هیچ بازیابی و هیچ گزینهٔ «فراموشی رمز عبور» وجود ندارد.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'رمز عبور خیلی کوتاه است (دست‌کم $min نویسه).';
  }

  @override
  String get cipherMovesCopied => 'حرکت‌ها کپی شدند';

  @override
  String get cipherEncodeIntro =>
      'متن را با یک رمز عبور رمزگذاری کنید – نتیجه شبیه یک بازی شطرنج عادی است. پیام‌های کوتاه (تقریباً تا ~۲۰۰ نویسه) مطمئن‌تر کار می‌کنند: در پیام‌های طولانی‌تر مسیر تصادفی روی صفحه ممکن است زودتر با مات/پات تمام شود.';

  @override
  String get cipherMessageLabel => 'پیام';

  @override
  String get passwordLabel => 'رمز عبور';

  @override
  String get cipherEncodeButton => 'رمزگذاری و نمایش به‌صورت بازی شطرنج';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نیم‌حرکت',
      one: '$count نیم‌حرکت',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'کپی حرکت‌ها';

  @override
  String get cipherPlayback => 'پخش:';

  @override
  String cipherLengthOk(int length) {
    return '$length نویسه – در محدودهٔ مطمئن.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length نویسه – ممکن است کار کند، احتمال تلاش دوباره بیشتر می‌شود.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length نویسه – بسیار بیشتر از محدودهٔ پیشنهادی.';
  }

  @override
  String get cipherNoValidMoves => 'هیچ حرکت معتبری در ورودی پیدا نشد.';

  @override
  String get cipherDecodeIntro =>
      'حرکت‌ها (از زبانهٔ رمزگذاری) و رمز عبور را جای‌گذاری کنید تا پیام را دوباره به دست آورید.';

  @override
  String get cipherPasteMovesLabel => 'جای‌گذاری حرکت‌ها';

  @override
  String get cipherDecodeButton => 'رمزگشایی پیام';

  @override
  String get cipherDecodedMessage => 'پیام رمزگشایی‌شده:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'حرکت $ply / $total';
  }

  @override
  String get cipherPause => 'مکث';

  @override
  String get cipherPlay => 'پخش';

  @override
  String get cipherStopReset => 'توقف و بازنشانی';

  @override
  String get cipherSpeedFast => 'سریع';

  @override
  String get cipherSpeedNormal => 'عادی';

  @override
  String cipherErrorTooLong(int limit) {
    return 'پیام برای رمز تصویری بیش از حد طولانی است (حد: $limit نیم‌حرکت). لطفاً از پیام کوتاه‌تر یا رمز عبور کوتاه‌تر استفاده کنید.';
  }

  @override
  String get cipherErrorTerminal =>
      'رمز در میانهٔ رمزنگاری به یک وضعیت پایانی (مات/پات) رسید. لطفاً پیام یا رمز عبور را تغییر دهید.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'حرکت نامعتبر یا ناممکن در این نقطه از دنباله: «$move».';
  }

  @override
  String get cipherErrorUnknown => 'خطای ناشناخته هنگام رمزنگاری.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'حرکت‌ها برای رمز تصویری بیش از حد زیادند (حد: $limit نیم‌حرکت).';
  }

  @override
  String get cipherErrorNoHeader =>
      'دنبالهٔ حرکت رمز معتبر نیست (سرآیند وجود ندارد یا نادرست است).';

  @override
  String get cipherErrorCorrupt =>
      'دادهٔ رمز آسیب دیده است (طول با سرآیند مطابقت ندارد).';

  @override
  String get cipherErrorWrongPassword => 'رمز عبور نادرست یا دادهٔ آسیب‌دیده.';

  @override
  String get connNotConnected => 'هنوز وصل نیست';

  @override
  String get connDisconnected => 'اتصال قطع شد';

  @override
  String connChatFriend(String text) {
    return 'دوست:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'من:  $text';
  }

  @override
  String get connNotDecryptable => '[رمزگشایی ممکن نیست]';

  @override
  String get connConnectedE2e => 'وصل شد و رمزگذاری سرتاسری است.';

  @override
  String get connConnectedNoKey => 'وصل شد (بدون کلید!).';

  @override
  String get connCreatingInvite => 'در حال ساخت دعوت‌نامه …';

  @override
  String get connInviteReady =>
      'کد دعوت آماده است. آن را برای دوستتان بفرستید.';

  @override
  String get connConnecting => 'در حال اتصال …';

  @override
  String get connKeysExchanged => 'کلیدها مبادله شدند، در حال اتصال …';

  @override
  String get connErrorAnswerInvalid => 'خطا: کد پاسخ نامعتبر است';

  @override
  String get connCreatingAnswer => 'در حال ساخت پاسخ …';

  @override
  String get connAnswerReady => 'کد پاسخ آماده است. آن را برگردانید.';

  @override
  String get connErrorInviteInvalid => 'خطا: کد دعوت نامعتبر است';

  @override
  String get codeCopied => 'کد کپی شد';

  @override
  String get connAbortedMismatch => 'اتصال لغو شد – کد امنیتی مطابقت نداشت.';

  @override
  String get connTitle => 'اتصال آنلاین (رمزگذاری‌شده)';

  @override
  String get connStartChess => 'شروع شطرنج';

  @override
  String get fingerprintCompareTitle => 'مقایسهٔ کد امنیتی';

  @override
  String get fingerprintCompareBody =>
      'این کد را برای دوستتان بخوانید – حضوری یا از راهی غیر از راهی که کد دعوت را فرستادید. فقط اگر هر دو طرف همان کد را ببینند، اتصال در برابر حملهٔ مرد میانی امن است.';

  @override
  String get fingerprintNoMatch => 'مطابقت ندارد';

  @override
  String get fingerprintMatch => 'مطابقت دارد';

  @override
  String get connRoleIntro =>
      'یکی دعوت می‌کند، دیگری می‌پیوندد. کلیدها داخل کد منتقل می‌شوند – از لحظهٔ دست‌دادن به بعد همه‌چیز رمزگذاری سرتاسری دارد.';

  @override
  String get connInviteButton => 'دعوت (ساخت کد)';

  @override
  String get connJoinButton => 'پیوستن (وارد کردن کد)';

  @override
  String get copyCode => 'کپی کد';

  @override
  String get connCodeNetworkInfo =>
      'این کد فقط کلید را در بر ندارد، بلکه اطلاعات شبکه (از جمله نشانی‌های IP محلی دستگاه شما) را هم دارد و برای برقراری اتصال از یک سرور STUN عمومی Google (stun.l.google.com) استفاده می‌کند. آن را فقط با کسی به اشتراک بگذارید که واقعاً می‌خواهید با او بازی کنید.';

  @override
  String get connHostStep1 => '1. این کد دعوت را برای دوستتان بفرستید:';

  @override
  String get connHostStep2 => '2. کد پاسخ دوستتان را اینجا جای‌گذاری کنید:';

  @override
  String get connPasteAnswerHint => 'کد پاسخ را جای‌گذاری کنید …';

  @override
  String get connConnectButton => 'اتصال';

  @override
  String get connGuestStep1 => '1. کد دعوت دوستتان را جای‌گذاری کنید:';

  @override
  String get connPasteInviteHint => 'کد دعوت را جای‌گذاری کنید …';

  @override
  String get connCreateAnswerButton => 'ساخت پاسخ';

  @override
  String get connGuestStep2 => '2. این کد پاسخ را برای دوستتان برگردانید:';

  @override
  String get connTestChat => 'چت آزمایشی رمزگذاری‌شده:';

  @override
  String get messageHint => 'پیام …';

  @override
  String get send => 'ارسال';

  @override
  String get connWireCiphertext =>
      'این همان چیزی است که واقعاً از خط عبور کرد (متن رمزشده):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'اتصال قطع شد: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'حریف شما تسلیم شد – شما بردید!';

  @override
  String get onlineConnectionLost => 'اتصال با حریف قطع شد.';

  @override
  String get onlineResignQuestion => 'تسلیم؟';

  @override
  String get onlineResignConfirm => 'واقعاً می‌خواهید بازی را واگذار کنید؟';

  @override
  String get cancel => 'لغو';

  @override
  String get onlineResign => 'تسلیم';

  @override
  String get onlineYouResigned => 'شما تسلیم شدید.';

  @override
  String get back => 'بازگشت';

  @override
  String get onlineCheckmateWin => 'کیش و مات – شما بردید!';

  @override
  String get onlineCheckmateLose => 'کیش و مات – شما باختید.';

  @override
  String get onlineDrawResult => 'مساوی.';

  @override
  String get onlineStatusConnectionLost => 'اتصال قطع شد';

  @override
  String get onlineYourTurn => 'نوبت شماست';

  @override
  String get onlineOpponentsTurn => 'نوبت حریف است';

  @override
  String get onlineYourTurnCheck => 'نوبت شماست  –  کیش!';

  @override
  String get onlineOpponentsTurnCheck => 'نوبت حریف است  –  کیش!';

  @override
  String onlineTitle(String side) {
    return 'شطرنج آنلاین ($side)';
  }

  @override
  String get onlineRoomTooltip => 'اتاق خصوصی (پیام‌ها و فایل‌ها)';

  @override
  String get onlineFooter =>
      'بازی رمزگذاری‌شده – هر حرکت با رمزگذاری سرتاسری از خط عبور می‌کند.';

  @override
  String get lineErrorFlood => 'طرف مقابل در یک لحظه بیش از حد می‌فرستد';

  @override
  String get lineErrorUndecryptable => 'یک پیام رمزگشایی نشد';

  @override
  String get lineErrorSendFailed => 'ارسال ناموفق بود';

  @override
  String get roomErrorEvicted => 'از حافظه حذف شد (فایل‌های بیش از حد)';

  @override
  String roomErrorMaxChars(int max) {
    return 'حداکثر $max نویسه.';
  }

  @override
  String get roomErrorNotSent => 'ارسال نشد';

  @override
  String get roomErrorMaxFileSize => 'حداکثر ۱۰۰ مگابایت برای هر فایل.';

  @override
  String get roomErrorTooManyTransfers =>
      'اکنون فایل‌های زیادی در حال انتقال‌اند – لطفاً صبر کنید تا برسند.';

  @override
  String get roomErrorTransferAborted => 'انتقال لغو شد';

  @override
  String get roomErrorCancelled => 'لغو شد';

  @override
  String get roomErrorCancelledBySender => 'فرستنده لغو کرد';

  @override
  String get roomErrorWrongOrder => 'بخش‌ها به ترتیب نادرست';

  @override
  String get roomErrorCorrupt => 'دادهٔ آسیب‌دیده';

  @override
  String get roomErrorWrongLength => 'طول بخش نادرست است';

  @override
  String get roomErrorTornOff => 'انتقال قطع شد';

  @override
  String get roomErrorIncomplete => 'فایل ناقص است';

  @override
  String get roomErrorChecksum => 'جمع آزمایی نادرست – فایل کنار گذاشته شد';

  @override
  String voiceFileName(String time) {
    return 'پیام-صوتی-$time';
  }

  @override
  String get roomFriend => 'دوست';

  @override
  String get roomYou => 'شما';

  @override
  String get roomRecordingDiscarded => 'ضبط کنار گذاشته شد.';

  @override
  String get roomRecordingDiscardedOffline =>
      'اتصال قطع است – ضبط کنار گذاشته شد.';

  @override
  String get roomNoMicrophone =>
      'میکروفون در دسترس نیست: لطفاً دسترسی به میکروفون را مجاز کنید (مرورگر: نماد قفل کنار نشانی).';

  @override
  String get roomRecordingTooShort =>
      'ضبط خیلی کوتاه یا ناخوانا است – چیزی ارسال نشد.';

  @override
  String get roomVoiceNotSent => 'پیام صوتی ارسال نشد.';

  @override
  String roomFileTooBig(String name) {
    return '$name: بزرگ‌تر از ۱۰۰ مگابایت – ارسال نشد.';
  }

  @override
  String get roomFileNotSent => 'فایل ارسال نشد.';

  @override
  String get roomFileUnreadable => 'فایل خوانده نشد.';

  @override
  String get roomTitle => 'اتاق خصوصی';

  @override
  String get roomSubtitle => 'رمزگذاری سرتاسری · بدون سرور';

  @override
  String get roomSaveFailed => 'ذخیره ممکن نیست.';

  @override
  String get roomEmptyTitle => 'فقط شما دو نفر';

  @override
  String get roomEmptyBody =>
      'پیام‌ها، تصاویر، ضبط‌های صوتی، فایل‌های PDF و ویدیوها مستقیماً از دستگاه به دستگاه می‌روند – رمزگذاری‌شده، بدون سرور، بدون حساب کاربری. هیچ چیز هیچ‌جا ذخیره نمی‌شود: وقتی اتاق را ببندید، تاریخچه از بین می‌رود.';

  @override
  String get roomSendFileTooltip => 'ارسال فایل (تصویر، PDF، صدا، ویدیو …)';

  @override
  String get roomMessageHint => 'پیام';

  @override
  String get roomRecordVoiceTooltip => 'ضبط پیام صوتی';

  @override
  String get roomDiscardRecordingTooltip => 'کنار گذاشتن ضبط';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'در حال ضبط، $minutes دقیقه $seconds ثانیه';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return '$seconds ثانیه مانده';
  }

  @override
  String get roomRecordingRunning => 'در حال ضبط …';

  @override
  String get roomSendVoiceTooltip => 'ارسال پیام صوتی';

  @override
  String roomFileSemantics(String name, String size) {
    return 'فایل $name، $size';
  }

  @override
  String get roomDelivered => 'رسید';

  @override
  String get roomSent => 'ارسال شد';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender، $time: $content';
  }

  @override
  String get save => 'ذخیره';

  @override
  String get roomNoPreview =>
      'پیش‌نمایش در دسترس نیست (تصویر خیلی بزرگ است یا قالب ناشناخته است) – برای دیدن، آن را ذخیره کنید.';

  @override
  String get roomImageCannotShow => 'تصویر اینجا قابل نمایش نیست';

  @override
  String get shareMessage =>
      'Honey Badger Chess – شطرنج در برابر رایانه، دو نفره روی یک دستگاه یا آنلاین مستقیماً از دستگاه به دستگاه، بدون حساب کاربری:';

  @override
  String get shareOpenFailed => 'باز نشد – کپی کردن پیوند کار می‌کند.';

  @override
  String get shareMenuUnavailable =>
      'منوی هم‌رسانی در دسترس نیست – کپی کردن پیوند کار می‌کند.';

  @override
  String get linkCopied => 'پیوند کپی شد';

  @override
  String get shareTitle => 'هم‌رسانی Honey Badger Chess';

  @override
  String get shareIntro =>
      'برنامه را برای دوستانتان بفرستید – یا بگذارید کد QR را اسکن کنند. برنامهٔ انتخاب‌شده فقط وقتی باز می‌شود که شما ضربه بزنید.';

  @override
  String get shareMoreApps => 'برنامه‌های دیگر (منوی هم‌رسانی)';

  @override
  String get shareNoLinkApps =>
      'Instagram، TikTok و Telegram پیوند هم‌رسانی مخصوص خود را ندارند. آن‌ها فقط وقتی در منوی هم‌رسانی دیده می‌شوند که روی دستگاه نصب باشند.';

  @override
  String get copyLink => 'کپی پیوند';

  @override
  String get shareQrHint =>
      'برای باز کردن برنامه با دوربین گوشی اسکن کنید.\nکد QR روی دستگاه شما ساخته می‌شود.';

  @override
  String qrCodeSemantics(String data) {
    return 'کد QR: $data';
  }

  @override
  String get getOnPhoneTitle => 'نصب روی گوشی';

  @override
  String get getOnPhoneHint => 'برنامهٔ Android یا به‌صورت برنامه روی iPhone';

  @override
  String get androidDownload => 'دانلود برنامهٔ Android';

  @override
  String get androidInstallHelp =>
      'فایل را باز کنید، سپس روی «نصب» ضربه بزنید. Android یک بار می‌پرسد که آیا مرورگر اجازهٔ نصب برنامه دارد – این برای برنامه‌های خارج از Play Store عادی است. بدون حساب کاربری، بدون تبلیغات.';

  @override
  String get androidOld32bit =>
      'گوشی قدیمی‌تر (۳۲ بیتی)؟ از این نسخه استفاده کنید';

  @override
  String get allVersionsChecksums => 'همهٔ نسخه‌ها + جمع‌های آزمایی (SHA-256)';

  @override
  String get iosHeading => 'iPhone & iPad';

  @override
  String get iosInstallHelp =>
      'این صفحه را در Safari باز کنید ← نماد هم‌رسانی (مربع با پیکان) ← «افزودن به صفحهٔ اصلی». پس از آن برنامه مانند یک برنامهٔ عادی، بدون نوار نشانی، اجرا می‌شود.';

  @override
  String get noDownloadHeading => 'بدون دانلود (هر گوشی)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: منوی ⋮ ← «نصب برنامه» یا «افزودن به صفحه اصلی».';

  @override
  String get laptopToPhoneHeading => 'از لپ‌تاپ به گوشی';

  @override
  String get scanWithCamera => 'با دوربین گوشی اسکن کنید:';

  @override
  String qrToAppAddress(String url) {
    return 'کد QR برای نشانی برنامه $url';
  }

  @override
  String get legalTitle => 'حقوقی';

  @override
  String get legalPrivacy => 'حریم خصوصی';

  @override
  String get legalImprint => 'شناسنامهٔ ناشر (Impressum)';

  @override
  String get legalLicenses => 'مجوزهای متن‌باز';

  @override
  String get legalGermanBinding =>
      'این متن فقط به زبان آلمانی موجود است. نسخهٔ آلمانی از نظر حقوقی الزام‌آور است.';

  @override
  String get languageTitle => 'زبان';

  @override
  String get languageDevice => 'زبان دستگاه';

  @override
  String get languageSearchHint => 'جست‌وجوی زبان …';

  @override
  String get languageNoMatch => 'زبانی پیدا نشد';

  @override
  String get supportTitle => 'حمایت از Honey Badger Chess';

  @override
  String get supportBody =>
      'این برنامه رایگان و بدون تبلیغات است. بازی‌های آنلاین مستقیماً بین دستگاه‌ها اجرا می‌شوند. اگر با این حال مایلید چیزی به جا بگذارید، می‌توانید از طریق PayPal داوطلبانه کمک مالی کنید:';

  @override
  String get copyFailedSelectLink =>
      'کپی ممکن نیست – لطفاً پیوند را انتخاب کنید';

  @override
  String get startVsBadger => 'در برابر گورکن';

  @override
  String get startVsBadgerHint => 'در برابر رایانه · ۳ سطح';

  @override
  String get startTwoPlayers => 'دو نفره';

  @override
  String get startTwoPlayersHint => 'یک دستگاه، به نوبت حرکت کنید';

  @override
  String get startOnline => 'آنلاین – مستقیم';

  @override
  String get startOnlineHint => 'بدون سرور و حساب، رمزگذاری سرتاسری';

  @override
  String get startCipherHint => 'پنهان کردن متن در بازی شطرنج';

  @override
  String get startShare => 'هم‌رسانی';

  @override
  String get startSupport => 'حمایت';

  @override
  String get themeDark => 'تیره';

  @override
  String get themeLight => 'روشن';

  @override
  String get soundOn => 'صدا روشن';

  @override
  String get soundOff => 'صدا خاموش';

  @override
  String get startTagline => 'شطرنج با نیش. مستقیم از دستگاه به دستگاه.';

  @override
  String get logoSemantics => 'لوگو: گورکن عسل‌خوار جلوی اسب شطرنج';

  @override
  String updateTitel(String version) {
    return 'نسخهٔ جدید $version آماده است';
  }

  @override
  String get updateText =>
      'مرورگر فایل را دانلود می‌کند. سپس آن را باز کنید و روی «نصب» بزنید.';

  @override
  String get updateJetzt => 'همین حالا به‌روزرسانی شود';

  @override
  String get updateSpaeter => 'بعداً';

  @override
  String get onlineWaitingPeer => 'در انتظار برنامهٔ حریف…';

  @override
  String get onlineStatusUpdateBoth => 'لطفاً هر دو برنامه را به‌روز کنید';

  @override
  String get onlineUpdateBothTitle => 'نسخه‌های متفاوت برنامه';

  @override
  String get onlineUpdateBothBody =>
      'برنامهٔ طرف مقابل نسخهٔ قدیمی‌تر یا جدیدتری دارد. برای جلوگیری از حرکت‌های نادرست، بازی انجام نمی‌شود. لطفاً هر دو برنامه را به‌روز کنید و دوباره وصل شوید.';

  @override
  String get onlineDesync =>
      'دو صفحه دیگر با هم یکسان نیستند. بازی برای جلوگیری از حرکت‌های نادرست پایان یافت.';

  @override
  String get onlineMoreActions => 'گزینه‌های بیشتر';

  @override
  String get onlineOfferDraw => 'پیشنهاد مساوی';

  @override
  String get onlineDrawOfferPending => 'مساوی پیشنهاد شد – در انتظار پاسخ…';

  @override
  String get onlineDrawOfferTitle => 'پیشنهاد تساوی';

  @override
  String get onlineDrawOfferBody => 'حریف شما پیشنهاد مساوی می‌دهد. می‌پذیرید؟';

  @override
  String get onlineAccept => 'پذیرفتن';

  @override
  String get onlineDecline => 'رد کردن';

  @override
  String get onlineDrawAgreed => 'مساوی با توافق.';

  @override
  String get onlineDrawDeclined => 'پیشنهاد مساوی شما رد شد.';

  @override
  String get onlineRequestUndo => 'درخواست برگرداندن حرکت';

  @override
  String get onlineUndoPending => 'درخواست فرستاده شد – در انتظار پاسخ…';

  @override
  String get onlineUndoRequestTitle => 'برگرداندن حرکت';

  @override
  String get onlineUndoRequestBody =>
      'حریف شما می‌خواهد آخرین حرکتش را برگرداند. موافقید؟';

  @override
  String get onlineUndoDone => 'حرکت برگردانده شد.';

  @override
  String get onlineUndoDeclined => 'درخواست شما برای برگرداندن حرکت رد شد.';

  @override
  String get onlineOfferExpired => 'این پیشنهاد دیگر معتبر نیست.';

  @override
  String get promotionTitle => 'ارتقا به…';

  @override
  String get aiColorChoice => 'انتخاب رنگ';

  @override
  String get aiColorWhite => 'بازی با سفید';

  @override
  String get aiColorBlack => 'بازی با سیاه';

  @override
  String get aiColorRandom => 'رنگ تصادفی';

  @override
  String gameYouPlayBlack(String level) {
    return 'شما با سیاه بازی می‌کنید (پایین) · سطح: $level';
  }

  @override
  String get shareCode => 'هم‌رسانی کد';

  @override
  String announceMove(String piece, String square) {
    return '$piece به $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece در $square می‌زند';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: قلعهٔ کوتاه';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: قلعهٔ بلند';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move، ارتقا به $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. کیش!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. کیش و مات.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. پات – مساوی.';
  }

  @override
  String get connHelpTitle => 'روش اتصال';

  @override
  String get connHelpStep1 =>
      '1. یک نفر دعوت می‌کند و کد دعوتش را برای دیگری می‌فرستد، مثلاً با هم‌رسانی یا کپی.';

  @override
  String get connHelpStep2 =>
      '2. نفر دوم می‌پیوندد، کد را جای‌گذاری می‌کند و کد پاسخ را برمی‌گرداند.';

  @override
  String get connHelpStep3 =>
      '3. دعوت‌کننده کد پاسخ را جای‌گذاری می‌کند و وصل می‌شود.';

  @override
  String get connHelpStep4 =>
      '4. هر دو کد امنیتی را مقایسه کنید، بهتر است تلفنی یا حضوری. فقط اگر یکسان بود، تأیید کنید.';

  @override
  String get connHelpNetwork =>
      'خوب است بدانید: برنامه برای برقراری اتصال از سرویس STUN شرکت Google استفاده می‌کند. این سرویس نشانی‌های IP شما را می‌بیند، اما حرکت‌ها یا پیام‌ها را نه. در برخی شبکه‌ها (مثلاً شبکه‌های شرکتی یا اینترنت همراه) اتصال برقرار نمی‌شود؛ در این صورت اغلب یک شبکهٔ دیگر کمک می‌کند، مثلاً Wi-Fi به‌جای اینترنت همراه.';

  @override
  String get close => 'بستن';
}
