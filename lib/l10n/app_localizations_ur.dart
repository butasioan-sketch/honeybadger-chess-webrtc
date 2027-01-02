// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get onboardingSkip => 'چھوڑیں';

  @override
  String get onboardingNext => 'آگے';

  @override
  String get onboardingStart => 'شروع کریں';

  @override
  String get onboarding1Title => 'دانتوں والی شطرنج';

  @override
  String get onboarding1Body =>
      'بجو (کمپیوٹر) کے خلاف کھیلیں یا دو افراد ایک ڈیوائس پر – اوپر سے سیدھے منظر میں یا میز کے منظر میں۔';

  @override
  String get onboarding2Title => 'براہِ راست ڈیوائس سے ڈیوائس';

  @override
  String get onboarding2Body =>
      'آن لائن بازی اور نجی کمرہ براہِ راست دو ڈیوائسز کے درمیان چلتے ہیں (WebRTC، اینڈ ٹو اینڈ انکرپٹڈ) – نہ سرور، نہ اکاؤنٹ۔ آپ ایک کوڈ کا تبادلہ کرتے ہیں اور ایک مختصر سیکیورٹی کوڈ کی تصدیق کرتے ہیں۔ اس کے بعد چالیں، پیغامات، تصاویر، PDF، آڈیو اور ویڈیوز صرف آپ دونوں کے درمیان آتے جاتے ہیں۔';

  @override
  String get onboarding3Title => 'بازی میں خفیہ پیغام';

  @override
  String get onboarding3Body =>
      'ایک پیغام کو پاس ورڈ کے ذریعے بالکل عام شطرنج کی بازی میں بدلا جا سکتا ہے – چالیں ہی پیغام ہیں۔ یہ بھی میسنجر نہیں ہے: چالوں کا سلسلہ آپ کو خود آگے بھیجنا ہوگا۔';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'سفید';

  @override
  String get sideBlack => 'سیاہ';

  @override
  String get newGame => 'نئی بازی';

  @override
  String get backToMenu => 'مینو پر واپس';

  @override
  String get gameOverTitle => 'بازی ختم';

  @override
  String checkmateWins(String winner) {
    return 'شہ مات! $winner جیت گیا۔';
  }

  @override
  String get resultStalemate => 'اسٹیل میٹ – بازی برابر۔';

  @override
  String get resultThreefold => 'پوزیشن تین بار دہرانے سے بازی برابر۔';

  @override
  String get resultInsufficientMaterial => 'بازی برابر – ناکافی مہرے۔';

  @override
  String get resultDraw => 'بازی برابر۔';

  @override
  String get statusCheckmate => 'شہ مات';

  @override
  String get statusDraw => 'برابر';

  @override
  String get statusComputerThinking => 'کمپیوٹر سوچ رہا ہے …';

  @override
  String statusToMove(String side) {
    return '$side کی چال';
  }

  @override
  String statusToMoveCheck(String side) {
    return '$side کی چال  –  شہ!';
  }

  @override
  String get boardViewTop => 'اوپر سے منظر';

  @override
  String get boardViewTable => 'میز کا منظر';

  @override
  String get undoMove => 'چال واپس لیں';

  @override
  String get difficulty => 'مشکل کی سطح';

  @override
  String get difficultyEasy => 'آسان';

  @override
  String get difficultyMedium => 'درمیانہ';

  @override
  String get difficultyHard => 'مشکل';

  @override
  String gameYouPlayWhite(String level) {
    return 'آپ سفید سے کھیل رہے ہیں (نیچے) · سطح: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'ایک ڈیوائس پر دو کھلاڑیوں کی بازی';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'سفید بادشاہ',
      'queen': 'سفید وزیر',
      'rook': 'سفید رخ',
      'bishop': 'سفید فیل',
      'knight': 'سفید گھوڑا',
      'pawn': 'سفید پیادہ',
      'other': 'سفید مہرہ',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'سیاہ بادشاہ',
      'queen': 'سیاہ وزیر',
      'rook': 'سیاہ رخ',
      'bishop': 'سیاہ فیل',
      'knight': 'سیاہ گھوڑا',
      'pawn': 'سیاہ پیادہ',
      'other': 'سیاہ مہرہ',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'خالی';

  @override
  String get squareSelected => 'منتخب';

  @override
  String get squareMovePossible => 'چال ممکن';

  @override
  String get squareCapturePossible => 'مارنا ممکن';

  @override
  String get squareLastMove => 'آخری چال';

  @override
  String get listSeparator => '، ';

  @override
  String get boardRotateLeft => 'بساط بائیں گھمائیں';

  @override
  String get boardRotateReset => 'بساط سیدھی کریں';

  @override
  String get boardRotateRight => 'بساط دائیں گھمائیں';

  @override
  String get cipherTitle => 'خفیہ پیغام';

  @override
  String get cipherHelpTooltip => 'یہ کیا ہے؟';

  @override
  String get cipherTabEncode => 'انکرپٹ کریں';

  @override
  String get cipherTabDecode => 'ڈیکرپٹ کریں';

  @override
  String get cipherHelpTitle => 'چالیں ہی پیغام ہیں';

  @override
  String get cipherHelpBody1 =>
      'یہ میسنجر نہیں ہے۔ نہ سرور ہیں، نہ ترسیل، نہ رابطے – بس چالوں کا ایک سلسلہ جسے آپ خود کاپی کرتے ہیں اور کسی بھی طرح دوسرے شخص تک پہنچاتے ہیں (چیٹ، ای میل، کاغذ کا پرزہ، جو بھی آپ چاہیں)۔ جو پاس ورڈ جانے بغیر چالیں دیکھے، اسے صرف ایک بالکل عام شطرنج کی بازی نظر آتی ہے۔';

  @override
  String get cipherHelpBody2 =>
      'مختصر پیغامات (تقریباً ~200 حروف تک) سب سے زیادہ قابلِ اعتماد ہیں – لمبے پیغامات میں بساط پر بے ترتیب راستہ وقت سے پہلے مات/اسٹیل میٹ پر ختم ہو سکتا ہے، اور پھر خود بخود دوبارہ کوشش کی جاتی ہے۔';

  @override
  String get cipherHelpWarning =>
      'پاس ورڈ گم = پیغام ہمیشہ کے لیے گم۔ کوئی بحالی نہیں، کوئی “پاس ورڈ بھول گئے” کا راستہ نہیں۔';

  @override
  String cipherPasswordTooShort(int min) {
    return 'پاس ورڈ بہت مختصر ہے (کم از کم $min حروف)۔';
  }

  @override
  String get cipherMovesCopied => 'چالیں کاپی ہو گئیں';

  @override
  String get cipherEncodeIntro =>
      'متن کو پاس ورڈ سے انکرپٹ کریں – نتیجہ ایک عام شطرنج کی بازی جیسا لگتا ہے۔ مختصر پیغامات (تقریباً ~200 حروف تک) سب سے قابلِ اعتماد طریقے سے کام کرتے ہیں: لمبے پیغامات میں بساط پر بے ترتیب راستہ وقت سے پہلے مات/اسٹیل میٹ پر ختم ہو سکتا ہے۔';

  @override
  String get cipherMessageLabel => 'پیغام';

  @override
  String get passwordLabel => 'پاس ورڈ';

  @override
  String get cipherEncodeButton => 'انکرپٹ کریں اور بازی کی شکل میں دکھائیں';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آدھی چالیں',
      one: '$count آدھی چال',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'چالیں کاپی کریں';

  @override
  String get cipherPlayback => 'دوبارہ چلائیں:';

  @override
  String cipherLengthOk(int length) {
    return '$length حروف – قابلِ اعتماد حد میں۔';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length حروف – کام کر سکتا ہے، دوبارہ کوشش کا امکان بڑھ جاتا ہے۔';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length حروف – تجویز کردہ حد سے بہت زیادہ۔';
  }

  @override
  String get cipherNoValidMoves => 'اندراج میں کوئی درست چال نہیں ملی۔';

  @override
  String get cipherDecodeIntro =>
      'پیغام واپس حاصل کرنے کے لیے چالیں (انکرپٹ ٹیب سے) اور پاس ورڈ پیسٹ کریں۔';

  @override
  String get cipherPasteMovesLabel => 'چالیں پیسٹ کریں';

  @override
  String get cipherDecodeButton => 'پیغام ڈیکرپٹ کریں';

  @override
  String get cipherDecodedMessage => 'ڈیکرپٹ شدہ پیغام:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'چال $ply / $total';
  }

  @override
  String get cipherPause => 'روکیں';

  @override
  String get cipherPlay => 'چلائیں';

  @override
  String get cipherStopReset => 'بند کریں اور ری سیٹ';

  @override
  String get cipherSpeedFast => 'تیز';

  @override
  String get cipherSpeedNormal => 'عام';

  @override
  String cipherErrorTooLong(int limit) {
    return 'بصری سائفر کے لیے پیغام بہت لمبا ہے (حد: $limit آدھی چالیں)۔ براہِ کرم مختصر پیغام یا مختصر پاس ورڈ استعمال کریں۔';
  }

  @override
  String get cipherErrorTerminal =>
      'کوڈنگ کے درمیان سائفر ایک اختتامی پوزیشن (مات/اسٹیل میٹ) پر پہنچ گیا۔ براہِ کرم پیغام یا پاس ورڈ تبدیل کریں۔';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'سلسلے میں اس جگہ غلط یا ناممکن چال: “$move”۔';
  }

  @override
  String get cipherErrorUnknown => 'سائفر کوڈنگ میں نامعلوم خرابی۔';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'بصری سائفر کے لیے بہت زیادہ چالیں (حد: $limit آدھی چالیں)۔';
  }

  @override
  String get cipherErrorNoHeader =>
      'سائفر کی درست چالوں کا سلسلہ نہیں (ہیڈر موجود نہیں یا غلط ہے)۔';

  @override
  String get cipherErrorCorrupt =>
      'خراب سائفر ڈیٹا (لمبائی ہیڈر سے مطابقت نہیں رکھتی)۔';

  @override
  String get cipherErrorWrongPassword => 'غلط پاس ورڈ یا خراب ڈیٹا۔';

  @override
  String get connNotConnected => 'ابھی منسلک نہیں';

  @override
  String get connDisconnected => 'کنکشن منقطع';

  @override
  String connChatFriend(String text) {
    return 'دوست:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'میں:  $text';
  }

  @override
  String get connNotDecryptable => '[ڈیکرپٹ نہیں ہو سکا]';

  @override
  String get connConnectedE2e => 'منسلک اور اینڈ ٹو اینڈ انکرپٹڈ۔';

  @override
  String get connConnectedNoKey => 'منسلک (کوئی کلید نہیں!)۔';

  @override
  String get connCreatingInvite => 'دعوت بنائی جا رہی ہے …';

  @override
  String get connInviteReady => 'دعوتی کوڈ تیار ہے۔ اسے اپنے دوست کو بھیجیں۔';

  @override
  String get connConnecting => 'منسلک ہو رہا ہے …';

  @override
  String get connKeysExchanged => 'کلیدوں کا تبادلہ ہو گیا، منسلک ہو رہا ہے …';

  @override
  String get connErrorAnswerInvalid => 'خرابی: جوابی کوڈ غلط ہے';

  @override
  String get connCreatingAnswer => 'جواب بنایا جا رہا ہے …';

  @override
  String get connAnswerReady => 'جوابی کوڈ تیار ہے۔ اسے واپس بھیجیں۔';

  @override
  String get connErrorInviteInvalid => 'خرابی: دعوتی کوڈ غلط ہے';

  @override
  String get codeCopied => 'کوڈ کاپی ہو گیا';

  @override
  String get connAbortedMismatch =>
      'کنکشن منسوخ – سیکیورٹی کوڈ میل نہیں کھایا۔';

  @override
  String get connTitle => 'آن لائن جڑیں (انکرپٹڈ)';

  @override
  String get connStartChess => 'شطرنج شروع کریں';

  @override
  String get fingerprintCompareTitle => 'سیکیورٹی کوڈ کا موازنہ کریں';

  @override
  String get fingerprintCompareBody =>
      'یہ کوڈ اپنے دوست کو پڑھ کر سنائیں – آمنے سامنے یا دعوتی کوڈ والے ذریعے کے علاوہ کسی اور ذریعے سے۔ صرف اس صورت میں جب دونوں طرف ایک ہی کوڈ نظر آئے، کنکشن درمیانی آدمی کے حملے سے محفوظ ہے۔';

  @override
  String get fingerprintNoMatch => 'میل نہیں کھاتا';

  @override
  String get fingerprintMatch => 'میل کھاتا ہے';

  @override
  String get connRoleIntro =>
      'ایک دعوت دیتا ہے، دوسرا شامل ہوتا ہے۔ کلیدیں کوڈ کے اندر سفر کرتی ہیں – ہینڈ شیک سے آگے سب کچھ اینڈ ٹو اینڈ انکرپٹڈ ہے۔';

  @override
  String get connInviteButton => 'دعوت دیں (کوڈ بنائیں)';

  @override
  String get connJoinButton => 'شامل ہوں (کوڈ درج کریں)';

  @override
  String get copyCode => 'کوڈ کاپی کریں';

  @override
  String get connCodeNetworkInfo =>
      'اس کوڈ میں صرف کلید ہی نہیں بلکہ نیٹ ورک کی معلومات (بشمول آپ کی ڈیوائس کے مقامی IP ایڈریس) بھی ہیں، اور یہ کنکشن قائم کرنے کے لیے Google کا ایک عوامی STUN سرور (stun.l.google.com) استعمال کرتا ہے۔ اسے صرف اسی شخص کے ساتھ شیئر کریں جس کے ساتھ آپ واقعی کھیلنا چاہتے ہیں۔';

  @override
  String get connHostStep1 => '1. یہ دعوتی کوڈ اپنے دوست کو بھیجیں:';

  @override
  String get connHostStep2 => '2. اپنے دوست کا جوابی کوڈ یہاں پیسٹ کریں:';

  @override
  String get connPasteAnswerHint => 'جوابی کوڈ پیسٹ کریں …';

  @override
  String get connConnectButton => 'جڑیں';

  @override
  String get connGuestStep1 => '1. اپنے دوست کا دعوتی کوڈ پیسٹ کریں:';

  @override
  String get connPasteInviteHint => 'دعوتی کوڈ پیسٹ کریں …';

  @override
  String get connCreateAnswerButton => 'جواب بنائیں';

  @override
  String get connGuestStep2 => '2. یہ جوابی کوڈ اپنے دوست کو واپس بھیجیں:';

  @override
  String get connTestChat => 'انکرپٹڈ ٹیسٹ چیٹ:';

  @override
  String get messageHint => 'پیغام …';

  @override
  String get send => 'بھیجیں';

  @override
  String get connWireCiphertext =>
      'یہ وہ ہے جو واقعی لائن پر گیا (سائفر ٹیکسٹ):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'کنکشن منقطع: $reason۔';
  }

  @override
  String get onlineOpponentResigned => 'آپ کے حریف نے ہار مان لی – آپ جیت گئے!';

  @override
  String get onlineConnectionLost => 'حریف سے کنکشن ٹوٹ گیا۔';

  @override
  String get onlineResignQuestion => 'ہار مان لیں؟';

  @override
  String get onlineResignConfirm =>
      'کیا آپ واقعی بازی سے دستبردار ہونا چاہتے ہیں؟';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get onlineResign => 'ہار مانیں';

  @override
  String get onlineYouResigned => 'آپ نے ہار مان لی۔';

  @override
  String get back => 'واپس';

  @override
  String get onlineCheckmateWin => 'شہ مات – آپ جیت گئے!';

  @override
  String get onlineCheckmateLose => 'شہ مات – آپ ہار گئے۔';

  @override
  String get onlineDrawResult => 'بازی برابر۔';

  @override
  String get onlineStatusConnectionLost => 'کنکشن ٹوٹ گیا';

  @override
  String get onlineYourTurn => 'آپ کی چال';

  @override
  String get onlineOpponentsTurn => 'حریف کی چال';

  @override
  String get onlineYourTurnCheck => 'آپ کی چال  –  شہ!';

  @override
  String get onlineOpponentsTurnCheck => 'حریف کی چال  –  شہ!';

  @override
  String onlineTitle(String side) {
    return 'آن لائن شطرنج ($side)';
  }

  @override
  String get onlineRoomTooltip => 'نجی کمرہ (پیغامات اور فائلیں)';

  @override
  String get onlineFooter =>
      'انکرپٹڈ بازی – ہر چال اینڈ ٹو اینڈ انکرپٹڈ ہو کر لائن پر جاتی ہے۔';

  @override
  String get lineErrorFlood => 'دوسری طرف ایک ساتھ بہت زیادہ بھیج رہی ہے';

  @override
  String get lineErrorUndecryptable => 'ایک پیغام ڈیکرپٹ نہیں ہو سکا';

  @override
  String get lineErrorSendFailed => 'بھیجنا ناکام رہا';

  @override
  String get roomErrorEvicted => 'میموری سے ہٹا دیا گیا (بہت زیادہ فائلیں)';

  @override
  String roomErrorMaxChars(int max) {
    return 'زیادہ سے زیادہ $max حروف۔';
  }

  @override
  String get roomErrorNotSent => 'نہیں بھیجا گیا';

  @override
  String get roomErrorMaxFileSize => 'فی فائل زیادہ سے زیادہ 100 MB۔';

  @override
  String get roomErrorTooManyTransfers =>
      'اس وقت بہت زیادہ فائلیں منتقل ہو رہی ہیں – براہِ کرم ان کے پہنچنے تک انتظار کریں۔';

  @override
  String get roomErrorTransferAborted => 'منتقلی منسوخ';

  @override
  String get roomErrorCancelled => 'منسوخ';

  @override
  String get roomErrorCancelledBySender => 'بھیجنے والے نے منسوخ کیا';

  @override
  String get roomErrorWrongOrder => 'حصے غلط ترتیب میں';

  @override
  String get roomErrorCorrupt => 'خراب ڈیٹا';

  @override
  String get roomErrorWrongLength => 'حصے کی لمبائی غلط ہے';

  @override
  String get roomErrorTornOff => 'منتقلی ٹوٹ گئی';

  @override
  String get roomErrorIncomplete => 'فائل نامکمل';

  @override
  String get roomErrorChecksum => 'چیک سم غلط – فائل رد کر دی گئی';

  @override
  String voiceFileName(String time) {
    return 'صوتی-پیغام-$time';
  }

  @override
  String get roomFriend => 'دوست';

  @override
  String get roomYou => 'آپ';

  @override
  String get roomRecordingDiscarded => 'ریکارڈنگ رد کر دی گئی۔';

  @override
  String get roomRecordingDiscardedOffline =>
      'کنکشن ختم – ریکارڈنگ رد کر دی گئی۔';

  @override
  String get roomNoMicrophone =>
      'مائیکروفون نہیں: براہِ کرم مائیکروفون تک رسائی کی اجازت دیں (براؤزر: ایڈریس کے ساتھ تالے کا نشان)۔';

  @override
  String get roomRecordingTooShort =>
      'ریکارڈنگ بہت مختصر یا ناقابلِ پڑھائی ہے – کچھ نہیں بھیجا گیا۔';

  @override
  String get roomVoiceNotSent => 'صوتی پیغام نہیں بھیجا گیا۔';

  @override
  String roomFileTooBig(String name) {
    return '$name: 100 MB سے بڑی – نہیں بھیجی گئی۔';
  }

  @override
  String get roomFileNotSent => 'فائل نہیں بھیجی گئی۔';

  @override
  String get roomFileUnreadable => 'فائل پڑھی نہیں جا سکی۔';

  @override
  String get roomTitle => 'نجی کمرہ';

  @override
  String get roomSubtitle => 'اینڈ ٹو اینڈ انکرپٹڈ · سرور کے بغیر';

  @override
  String get roomSaveFailed => 'محفوظ کرنا ممکن نہیں۔';

  @override
  String get roomEmptyTitle => 'صرف آپ دونوں';

  @override
  String get roomEmptyBody =>
      'پیغامات، تصاویر، صوتی ریکارڈنگز، PDF اور ویڈیوز براہِ راست ڈیوائس سے ڈیوائس جاتے ہیں – انکرپٹڈ، سرور کے بغیر، اکاؤنٹ کے بغیر۔ کچھ بھی کہیں محفوظ نہیں ہوتا: جب آپ کمرہ بند کرتے ہیں تو تاریخچہ ختم ہو جاتا ہے۔';

  @override
  String get roomSendFileTooltip => 'فائل بھیجیں (تصویر، PDF، آڈیو، ویڈیو …)';

  @override
  String get roomMessageHint => 'پیغام';

  @override
  String get roomRecordVoiceTooltip => 'صوتی پیغام ریکارڈ کریں';

  @override
  String get roomDiscardRecordingTooltip => 'ریکارڈنگ رد کریں';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'ریکارڈنگ جاری ہے، $minutes منٹ $seconds سیکنڈ';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return '$seconds سیکنڈ باقی';
  }

  @override
  String get roomRecordingRunning => 'ریکارڈنگ جاری ہے …';

  @override
  String get roomSendVoiceTooltip => 'صوتی پیغام بھیجیں';

  @override
  String roomFileSemantics(String name, String size) {
    return 'فائل $name، $size';
  }

  @override
  String get roomDelivered => 'پہنچ گیا';

  @override
  String get roomSent => 'بھیج دیا گیا';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender، $time: $content';
  }

  @override
  String get save => 'محفوظ کریں';

  @override
  String get roomNoPreview =>
      'کوئی پیش منظر نہیں (تصویر بہت بڑی ہے یا فارمیٹ نامعلوم ہے) – دیکھنے کے لیے محفوظ کریں۔';

  @override
  String get roomImageCannotShow => 'تصویر یہاں دکھائی نہیں جا سکتی';

  @override
  String get shareMessage =>
      'Honey Badger Chess – کمپیوٹر کے خلاف شطرنج، دو افراد ایک ڈیوائس پر، یا آن لائن براہِ راست ڈیوائس سے ڈیوائس، اکاؤنٹ کے بغیر:';

  @override
  String get shareOpenFailed =>
      'کھولا نہیں جا سکا – لنک کاپی کرنا کام کرتا ہے۔';

  @override
  String get shareMenuUnavailable =>
      'شیئر مینو دستیاب نہیں – لنک کاپی کرنا کام کرتا ہے۔';

  @override
  String get linkCopied => 'لنک کاپی ہو گیا';

  @override
  String get shareTitle => 'Honey Badger Chess شیئر کریں';

  @override
  String get shareIntro =>
      'ایپ دوستوں کو بھیجیں – یا انہیں QR کوڈ اسکین کرنے دیں۔ منتخب ایپ تبھی کھلتی ہے جب آپ ٹیپ کریں۔';

  @override
  String get shareMoreApps => 'مزید ایپس (شیئر مینو)';

  @override
  String get shareNoLinkApps =>
      'Instagram، TikTok اور Telegram کا اپنا کوئی شیئر لنک نہیں ہے۔ یہ صرف اسی صورت میں شیئر مینو میں نظر آتی ہیں جب ڈیوائس پر انسٹال ہوں۔';

  @override
  String get copyLink => 'لنک کاپی کریں';

  @override
  String get shareQrHint =>
      'ایپ کھولنے کے لیے فون کے کیمرے سے اسکین کریں۔\nQR کوڈ آپ کی ڈیوائس پر بنتا ہے۔';

  @override
  String qrCodeSemantics(String data) {
    return 'QR کوڈ: $data';
  }

  @override
  String get getOnPhoneTitle => 'فون پر حاصل کریں';

  @override
  String get getOnPhoneHint => 'Android ایپ یا iPhone پر ایپ کے طور پر';

  @override
  String get androidDownload => 'Android ایپ ڈاؤن لوڈ کریں';

  @override
  String get androidInstallHelp =>
      'فائل کھولیں، پھر “انسٹال کریں” پر ٹیپ کریں۔ Android ایک بار پوچھتا ہے کہ کیا براؤزر ایپس انسٹال کر سکتا ہے – Play Store سے باہر کی ایپس کے لیے یہ معمول کی بات ہے۔ نہ اکاؤنٹ، نہ اشتہارات۔';

  @override
  String get androidOld32bit => 'پرانا فون (32 بٹ)؟ یہ ورژن استعمال کریں';

  @override
  String get allVersionsChecksums => 'تمام ورژن + چیک سمز (SHA-256)';

  @override
  String get iosHeading => 'iPhone & iPad';

  @override
  String get iosInstallHelp =>
      'یہ صفحہ Safari میں کھولیں ← شیئر کا نشان (تیر والا مربع) ← “ہوم اسکرین میں شامل کریں”۔ اس کے بعد ایپ ایڈریس بار کے بغیر عام ایپ کی طرح کھلتی ہے۔';

  @override
  String get noDownloadHeading => 'ڈاؤن لوڈ کے بغیر (ہر فون)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: مینو ⋮ ← “ایپ انسٹال کریں” یا “ہوم اسکرین میں شامل کریں”۔';

  @override
  String get laptopToPhoneHeading => 'لیپ ٹاپ سے فون پر';

  @override
  String get scanWithCamera => 'فون کے کیمرے سے اسکین کریں:';

  @override
  String qrToAppAddress(String url) {
    return 'ایپ کے ایڈریس $url کا QR کوڈ';
  }

  @override
  String get legalTitle => 'قانونی';

  @override
  String get legalPrivacy => 'رازداری کی پالیسی';

  @override
  String get legalImprint => 'ناشر کی معلومات (Impressum)';

  @override
  String get legalLicenses => 'اوپن سورس لائسنس';

  @override
  String get legalGermanBinding =>
      'یہ متن صرف جرمن زبان میں دستیاب ہے۔ قانونی طور پر جرمن ورژن ہی پابند ہے۔';

  @override
  String get languageTitle => 'زبان';

  @override
  String get languageDevice => 'ڈیوائس کی زبان';

  @override
  String get languageSearchHint => 'زبان تلاش کریں …';

  @override
  String get languageNoMatch => 'کوئی زبان نہیں ملی';

  @override
  String get supportTitle => 'Honey Badger Chess کی مدد کریں';

  @override
  String get supportBody =>
      'یہ ایپ مفت ہے اور اشتہارات کے بغیر ہے۔ آن لائن بازیاں براہِ راست ڈیوائسز کے درمیان چلتی ہیں۔ اگر آپ پھر بھی کچھ دینا چاہیں تو PayPal کے ذریعے رضاکارانہ عطیہ دے سکتے ہیں:';

  @override
  String get copyFailedSelectLink =>
      'کاپی ممکن نہیں – براہِ کرم لنک منتخب کریں';

  @override
  String get startVsBadger => 'بجو کے خلاف';

  @override
  String get startVsBadgerHint => 'کمپیوٹر کے خلاف · 3 سطحیں';

  @override
  String get startTwoPlayers => 'دو کھلاڑی';

  @override
  String get startTwoPlayersHint => 'ایک ڈیوائس، باری باری چالیں';

  @override
  String get startOnline => 'آن لائن – ڈائریکٹ';

  @override
  String get startOnlineHint => 'سرور اور اکاؤنٹ کے بغیر، اینڈ ٹو اینڈ انکرپٹڈ';

  @override
  String get startCipherHint => 'متن کو شطرنج کی بازی میں چھپائیں';

  @override
  String get startShare => 'شیئر کریں';

  @override
  String get startSupport => 'مدد کریں';

  @override
  String get themeDark => 'گہرا';

  @override
  String get themeLight => 'ہلکا';

  @override
  String get soundOn => 'آواز آن';

  @override
  String get soundOff => 'آواز بند';

  @override
  String get startTagline => 'دانتوں والی شطرنج۔ براہِ راست ڈیوائس سے ڈیوائس۔';

  @override
  String get logoSemantics => 'لوگو: شطرنج کے گھوڑے کے سامنے شہد خور بجو';

  @override
  String updateTitel(String version) {
    return 'نیا ورژن $version دستیاب ہے';
  }

  @override
  String get updateText =>
      'براؤزر فائل ڈاؤن لوڈ کرے گا۔ پھر اسے کھولیں اور ”انسٹال کریں“ پر ٹیپ کریں۔';

  @override
  String get updateJetzt => 'ابھی اپ ڈیٹ کریں';

  @override
  String get updateSpaeter => 'بعد میں';

  @override
  String get onlineWaitingPeer => 'حریف کی ایپ کا انتظار ہے …';

  @override
  String get onlineStatusUpdateBoth => 'براہ کرم دونوں ایپ اپ ڈیٹ کریں';

  @override
  String get onlineUpdateBothTitle => 'ایپ کے مختلف ورژن';

  @override
  String get onlineUpdateBothBody =>
      'دوسری ایپ کا ورژن پرانا یا نیا ہے۔ غلط چالوں سے بچنے کے لیے کھیل شروع نہیں ہوگا۔ براہ کرم دونوں ایپ اپ ڈیٹ کریں اور دوبارہ جڑیں۔';

  @override
  String get onlineDesync =>
      'دونوں بساطیں اب ایک جیسی نہیں رہیں۔ غلط چالوں سے بچنے کے لیے بازی ختم کر دی گئی۔';

  @override
  String get onlineMoreActions => 'مزید اقدامات';

  @override
  String get onlineOfferDraw => 'برابری کی پیشکش کریں';

  @override
  String get onlineDrawOfferPending =>
      'برابری کی پیشکش کی گئی – جواب کا انتظار …';

  @override
  String get onlineDrawOfferTitle => 'برابری کی پیشکش';

  @override
  String get onlineDrawOfferBody =>
      'آپ کا حریف برابری کی پیشکش کر رہا ہے۔ قبول کریں؟';

  @override
  String get onlineAccept => 'قبول کریں';

  @override
  String get onlineDecline => 'مسترد کریں';

  @override
  String get onlineDrawAgreed => 'باہمی رضامندی سے بازی برابر۔';

  @override
  String get onlineDrawDeclined => 'آپ کی برابری کی پیشکش مسترد کر دی گئی۔';

  @override
  String get onlineRequestUndo => 'چال واپس لینے کی درخواست کریں';

  @override
  String get onlineUndoPending => 'درخواست بھیج دی گئی – جواب کا انتظار …';

  @override
  String get onlineUndoRequestTitle => 'چال کی واپسی';

  @override
  String get onlineUndoRequestBody =>
      'آپ کا حریف اپنی آخری چال واپس لینا چاہتا ہے۔ کیا آپ متفق ہیں؟';

  @override
  String get onlineUndoDone => 'چال واپس لے لی گئی۔';

  @override
  String get onlineUndoDeclined =>
      'چال واپس لینے کی آپ کی درخواست مسترد کر دی گئی۔';

  @override
  String get onlineOfferExpired => 'یہ پیشکش اب لاگو نہیں۔';

  @override
  String get promotionTitle => 'اس مہرے میں تبدیل کریں …';

  @override
  String get aiColorChoice => 'رنگ منتخب کریں';

  @override
  String get aiColorWhite => 'سفید سے کھیلیں';

  @override
  String get aiColorBlack => 'سیاہ سے کھیلیں';

  @override
  String get aiColorRandom => 'بے ترتیب رنگ';

  @override
  String gameYouPlayBlack(String level) {
    return 'آپ سیاہ سے کھیل رہے ہیں (نیچے) · سطح: $level';
  }

  @override
  String get shareCode => 'کوڈ شیئر کریں';

  @override
  String announceMove(String piece, String square) {
    return '$piece: $square پر';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece: $square پر مہرہ لیا';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: چھوٹی کاسلنگ';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: لمبی کاسلنگ';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move، ترقی: $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move۔ شہ!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move۔ شہ مات۔';
  }

  @override
  String announceStalemate(String move) {
    return '$move۔ اسٹیل میٹ – بازی برابر۔';
  }

  @override
  String get connHelpTitle => 'کنکشن کیسے بنائیں';

  @override
  String get connHelpStep1 =>
      '1. ایک شخص دعوت دیتا ہے اور اپنا دعوتی کوڈ دوسرے کو بھیجتا ہے، مثلاً شیئر یا کاپی کے ذریعے۔';

  @override
  String get connHelpStep2 =>
      '2. دوسرا شخص شامل ہوتا ہے، کوڈ پیسٹ کرتا ہے اور جوابی کوڈ واپس بھیجتا ہے۔';

  @override
  String get connHelpStep3 =>
      '3. دعوت دینے والا شخص جوابی کوڈ پیسٹ کرتا ہے اور کنیکٹ کرتا ہے۔';

  @override
  String get connHelpStep4 =>
      '4. دونوں سیکیورٹی کوڈ کا موازنہ کریں، بہتر ہے فون پر یا بالمشافہ۔ صرف اسی صورت میں تصدیق کریں جب وہ ایک جیسا ہو۔';

  @override
  String get connHelpNetwork =>
      'جاننا مفید ہے: کنکشن قائم کرنے کے لیے ایپ Google کی STUN سروس استعمال کرتی ہے۔ یہ سروس آپ کے IP ایڈریس دیکھتی ہے، لیکن چالیں یا پیغامات نہیں۔ کچھ نیٹ ورکس (مثلاً دفتری یا موبائل نیٹ ورکس) میں کنکشن نہیں بنتا؛ ایسے میں اکثر کوئی دوسرا نیٹ ورک مدد کرتا ہے، مثلاً موبائل ڈیٹا کے بجائے Wi-Fi۔';

  @override
  String get close => 'بند کریں';
}
