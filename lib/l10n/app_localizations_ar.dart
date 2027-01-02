// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get onboardingSkip => 'تخطٍّ';

  @override
  String get onboardingNext => 'التالي';

  @override
  String get onboardingStart => 'هيا بنا';

  @override
  String get onboarding1Title => 'شطرنج بأنياب';

  @override
  String get onboarding1Body =>
      'العب ضد الغرير (الكمبيوتر) أو مع شخص آخر على جهاز واحد – بعرض مسطح من الأعلى أو بعرض الطاولة.';

  @override
  String get onboarding2Title => 'مباشرةً من جهاز إلى جهاز';

  @override
  String get onboarding2Body =>
      'تعمل المباراة عبر الإنترنت والغرفة الخاصة مباشرةً بين جهازين (WebRTC، بتشفير تام بين الطرفين) – بلا خادم وبلا حساب. تتبادلان رمزًا وتؤكدان رمز أمان قصيرًا. بعد ذلك تنتقل النقلات والرسائل والصور وملفات PDF والمقاطع الصوتية ومقاطع الفيديو بينكما فقط.';

  @override
  String get onboarding3Title => 'رسالة سرية في مباراة';

  @override
  String get onboarding3Body =>
      'يمكن تحويل رسالة باستخدام كلمة مرور إلى مباراة شطرنج عادية تمامًا – النقلات هي الرسالة. وهذا أيضًا ليس تطبيق مراسلة: عليك أن تنقل تسلسل النقلات بنفسك.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'الأبيض';

  @override
  String get sideBlack => 'الأسود';

  @override
  String get newGame => 'مباراة جديدة';

  @override
  String get backToMenu => 'إلى القائمة';

  @override
  String get gameOverTitle => 'انتهت المباراة';

  @override
  String checkmateWins(String winner) {
    return 'كش مات! فاز $winner.';
  }

  @override
  String get resultStalemate => 'جمود – تعادل.';

  @override
  String get resultThreefold => 'تعادل بتكرار الوضع ثلاث مرات.';

  @override
  String get resultInsufficientMaterial => 'تعادل – قطع غير كافية.';

  @override
  String get resultDraw => 'تعادل.';

  @override
  String get statusCheckmate => 'كش مات';

  @override
  String get statusDraw => 'تعادل';

  @override
  String get statusComputerThinking => 'الكمبيوتر يفكر …';

  @override
  String statusToMove(String side) {
    return 'دور $side';
  }

  @override
  String statusToMoveCheck(String side) {
    return 'دور $side  –  كش!';
  }

  @override
  String get boardViewTop => 'عرض من الأعلى';

  @override
  String get boardViewTable => 'عرض الطاولة';

  @override
  String get undoMove => 'التراجع عن النقلة';

  @override
  String get difficulty => 'الصعوبة';

  @override
  String get difficultyEasy => 'سهل';

  @override
  String get difficultyMedium => 'متوسط';

  @override
  String get difficultyHard => 'صعب';

  @override
  String gameYouPlayWhite(String level) {
    return 'أنت تلعب بالأبيض (في الأسفل) · المستوى: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'مباراة محلية للاعبَين';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'شاه أبيض',
      'queen': 'وزير أبيض',
      'rook': 'رخ أبيض',
      'bishop': 'فيل أبيض',
      'knight': 'حصان أبيض',
      'pawn': 'بيدق أبيض',
      'other': 'قطعة بيضاء',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'شاه أسود',
      'queen': 'وزير أسود',
      'rook': 'رخ أسود',
      'bishop': 'فيل أسود',
      'knight': 'حصان أسود',
      'pawn': 'بيدق أسود',
      'other': 'قطعة سوداء',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'فارغ';

  @override
  String get squareSelected => 'محدد';

  @override
  String get squareMovePossible => 'نقلة ممكنة';

  @override
  String get squareCapturePossible => 'أسر ممكن';

  @override
  String get squareLastMove => 'آخر نقلة';

  @override
  String get listSeparator => '، ';

  @override
  String get boardRotateLeft => 'تدوير الرقعة لليسار';

  @override
  String get boardRotateReset => 'تعديل الرقعة';

  @override
  String get boardRotateRight => 'تدوير الرقعة لليمين';

  @override
  String get cipherTitle => 'رسالة سرية';

  @override
  String get cipherHelpTooltip => 'ما هذا؟';

  @override
  String get cipherTabEncode => 'تشفير';

  @override
  String get cipherTabDecode => 'فك التشفير';

  @override
  String get cipherHelpTitle => 'النقلات هي الرسالة';

  @override
  String get cipherHelpBody1 =>
      'هذا ليس تطبيق مراسلة. لا توجد خوادم ولا توصيل ولا جهات اتصال – فقط تسلسل نقلات تنسخه بنفسك وتوصله إلى الشخص الآخر بطريقة ما (دردشة، بريد إلكتروني، ورقة صغيرة، أيًّا كان ما تريدانه). من يرى النقلات دون أن يعرف كلمة المرور لا يرى سوى مباراة شطرنج عادية تمامًا.';

  @override
  String get cipherHelpBody2 =>
      'الرسائل القصيرة (حتى ~200 حرف تقريبًا) هي الأكثر موثوقية – ففي الرسائل الأطول قد ينتهي المسار العشوائي على الرقعة مبكرًا بكش مات/جمود، وعندها تُعاد المحاولة تلقائيًا.';

  @override
  String get cipherHelpWarning =>
      'ضياع كلمة المرور = ضياع الرسالة نهائيًا. لا توجد استعادة ولا خيار «نسيت كلمة المرور».';

  @override
  String cipherPasswordTooShort(int min) {
    return 'كلمة المرور قصيرة جدًا (على الأقل $min حرفًا).';
  }

  @override
  String get cipherMovesCopied => 'تم نسخ النقلات';

  @override
  String get cipherEncodeIntro =>
      'شفّر نصًا بكلمة مرور – تبدو النتيجة كمباراة شطرنج عادية. تعمل الرسائل القصيرة (حتى ~200 حرف تقريبًا) بأعلى موثوقية: ففي الرسائل الأطول قد ينتهي المسار العشوائي على الرقعة مبكرًا بكش مات/جمود.';

  @override
  String get cipherMessageLabel => 'الرسالة';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get cipherEncodeButton => 'تشفير وعرض كمباراة شطرنج';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نصف نقلة',
      many: '$count نصف نقلة',
      few: '$count أنصاف نقلات',
      two: 'نصفا نقلة',
      one: 'نصف نقلة واحدة',
      zero: '$count نصف نقلة',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'نسخ النقلات';

  @override
  String get cipherPlayback => 'إعادة العرض:';

  @override
  String cipherLengthOk(int length) {
    return 'عدد الأحرف: $length – ضمن النطاق الموثوق.';
  }

  @override
  String cipherLengthRisky(int length) {
    return 'عدد الأحرف: $length – قد ينجح، وتزداد احتمالية إعادة المحاولة.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return 'عدد الأحرف: $length – أعلى بكثير من النطاق الموصى به.';
  }

  @override
  String get cipherNoValidMoves => 'لم يتم العثور على نقلات صالحة في الإدخال.';

  @override
  String get cipherDecodeIntro =>
      'الصق النقلات (من تبويب التشفير) وكلمة المرور لاستعادة الرسالة.';

  @override
  String get cipherPasteMovesLabel => 'لصق النقلات';

  @override
  String get cipherDecodeButton => 'فك تشفير الرسالة';

  @override
  String get cipherDecodedMessage => 'الرسالة بعد فك التشفير:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'النقلة $ply / $total';
  }

  @override
  String get cipherPause => 'إيقاف مؤقت';

  @override
  String get cipherPlay => 'تشغيل';

  @override
  String get cipherStopReset => 'إيقاف وإعادة ضبط';

  @override
  String get cipherSpeedFast => 'سريع';

  @override
  String get cipherSpeedNormal => 'عادي';

  @override
  String cipherErrorTooLong(int limit) {
    return 'الرسالة طويلة جدًا بالنسبة إلى الشيفرة المرئية (الحد: $limit نصف نقلة). يُرجى استخدام رسالة أقصر أو كلمة مرور أقصر.';
  }

  @override
  String get cipherErrorTerminal =>
      'وصلت الشيفرة في منتصف الترميز إلى وضع نهائي (كش مات/جمود). يُرجى تغيير الرسالة أو كلمة المرور.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'نقلة غير صالحة أو مستحيلة في هذا الموضع من التسلسل: «$move».';
  }

  @override
  String get cipherErrorUnknown => 'خطأ غير معروف أثناء ترميز الشيفرة.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'نقلات كثيرة جدًا بالنسبة إلى الشيفرة المرئية (الحد: $limit نصف نقلة).';
  }

  @override
  String get cipherErrorNoHeader =>
      'ليس تسلسل نقلات شيفرة صالحًا (الترويسة مفقودة أو خاطئة).';

  @override
  String get cipherErrorCorrupt =>
      'بيانات شيفرة تالفة (الطول لا يطابق الترويسة).';

  @override
  String get cipherErrorWrongPassword => 'كلمة مرور خاطئة أو بيانات تالفة.';

  @override
  String get connNotConnected => 'غير متصل بعد';

  @override
  String get connDisconnected => 'انقطع الاتصال';

  @override
  String connChatFriend(String text) {
    return 'الصديق:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'أنا:  $text';
  }

  @override
  String get connNotDecryptable => '[تعذّر فك التشفير]';

  @override
  String get connConnectedE2e => 'متصل ومشفّر تشفيرًا تامًا بين الطرفين.';

  @override
  String get connConnectedNoKey => 'متصل (بلا مفتاح!).';

  @override
  String get connCreatingInvite => 'جارٍ إنشاء الدعوة …';

  @override
  String get connInviteReady => 'رمز الدعوة جاهز. أرسله إلى صديقك.';

  @override
  String get connConnecting => 'جارٍ الاتصال …';

  @override
  String get connKeysExchanged => 'تم تبادل المفاتيح، جارٍ الاتصال …';

  @override
  String get connErrorAnswerInvalid => 'خطأ: رمز الرد غير صالح';

  @override
  String get connCreatingAnswer => 'جارٍ إنشاء الرد …';

  @override
  String get connAnswerReady => 'رمز الرد جاهز. أعِد إرساله.';

  @override
  String get connErrorInviteInvalid => 'خطأ: رمز الدعوة غير صالح';

  @override
  String get codeCopied => 'تم نسخ الرمز';

  @override
  String get connAbortedMismatch => 'أُلغي الاتصال – رمز الأمان غير متطابق.';

  @override
  String get connTitle => 'اتصال عبر الإنترنت (مشفّر)';

  @override
  String get connStartChess => 'ابدأ الشطرنج';

  @override
  String get fingerprintCompareTitle => 'قارن رمز الأمان';

  @override
  String get fingerprintCompareBody =>
      'اقرأ هذا الرمز لصديقك – شخصيًا أو عبر قناة غير القناة التي أرسلت بها رمز الدعوة. لا يكون الاتصال آمنًا من هجوم الوسيط إلا إذا رأى الطرفان الرمز نفسه.';

  @override
  String get fingerprintNoMatch => 'غير متطابق';

  @override
  String get fingerprintMatch => 'متطابق';

  @override
  String get connRoleIntro =>
      'أحدكما يدعو والآخر ينضم. تنتقل المفاتيح داخل الرمز – ومنذ المصافحة يصبح كل شيء مشفّرًا تشفيرًا تامًا بين الطرفين.';

  @override
  String get connInviteButton => 'دعوة (إنشاء رمز)';

  @override
  String get connJoinButton => 'انضمام (إدخال رمز)';

  @override
  String get copyCode => 'نسخ الرمز';

  @override
  String get connCodeNetworkInfo =>
      'لا يحتوي هذا الرمز على المفتاح فقط، بل يحتوي أيضًا على معلومات الشبكة (منها عناوين IP المحلية لجهازك)، ويستخدم خادم STUN عامًا من Google (stun.l.google.com) لإنشاء الاتصال. لا تشاركه إلا مع الشخص الذي تريد اللعب معه فعلًا.';

  @override
  String get connHostStep1 => '1. أرسل رمز الدعوة هذا إلى صديقك:';

  @override
  String get connHostStep2 => '2. الصق رمز الرد من صديقك هنا:';

  @override
  String get connPasteAnswerHint => 'الصق رمز الرد …';

  @override
  String get connConnectButton => 'اتصال';

  @override
  String get connGuestStep1 => '1. الصق رمز الدعوة من صديقك:';

  @override
  String get connPasteInviteHint => 'الصق رمز الدعوة …';

  @override
  String get connCreateAnswerButton => 'إنشاء رد';

  @override
  String get connGuestStep2 => '2. أرسل رمز الرد هذا إلى صديقك:';

  @override
  String get connTestChat => 'دردشة اختبار مشفّرة:';

  @override
  String get messageHint => 'رسالة …';

  @override
  String get send => 'إرسال';

  @override
  String get connWireCiphertext => 'هذا ما مرّ فعلًا عبر الخط (النص المشفّر):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'انقطع الاتصال: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'استسلم خصمك – لقد فزت!';

  @override
  String get onlineConnectionLost => 'انقطع الاتصال بالخصم.';

  @override
  String get onlineResignQuestion => 'استسلام؟';

  @override
  String get onlineResignConfirm => 'هل تريد حقًا الاستسلام في المباراة؟';

  @override
  String get cancel => 'إلغاء';

  @override
  String get onlineResign => 'استسلام';

  @override
  String get onlineYouResigned => 'لقد استسلمت.';

  @override
  String get back => 'رجوع';

  @override
  String get onlineCheckmateWin => 'كش مات – لقد فزت!';

  @override
  String get onlineCheckmateLose => 'كش مات – لقد خسرت.';

  @override
  String get onlineDrawResult => 'تعادل.';

  @override
  String get onlineStatusConnectionLost => 'انقطع الاتصال';

  @override
  String get onlineYourTurn => 'دورك';

  @override
  String get onlineOpponentsTurn => 'دور الخصم';

  @override
  String get onlineYourTurnCheck => 'دورك  –  كش!';

  @override
  String get onlineOpponentsTurnCheck => 'دور الخصم  –  كش!';

  @override
  String onlineTitle(String side) {
    return 'شطرنج عبر الإنترنت ($side)';
  }

  @override
  String get onlineRoomTooltip => 'الغرفة الخاصة (رسائل وملفات)';

  @override
  String get onlineFooter =>
      'مباراة مشفّرة – كل نقلة تمر عبر الخط بتشفير تام بين الطرفين.';

  @override
  String get lineErrorFlood => 'الطرف الآخر يرسل الكثير دفعة واحدة';

  @override
  String get lineErrorUndecryptable => 'تعذّر فك تشفير رسالة';

  @override
  String get lineErrorSendFailed => 'فشل الإرسال';

  @override
  String get roomErrorEvicted => 'أُزيل من الذاكرة (ملفات كثيرة جدًا)';

  @override
  String roomErrorMaxChars(int max) {
    return '$max حرف كحد أقصى.';
  }

  @override
  String get roomErrorNotSent => 'لم يُرسل';

  @override
  String get roomErrorMaxFileSize => '100 ميغابايت كحد أقصى لكل ملف.';

  @override
  String get roomErrorTooManyTransfers =>
      'يجري الآن نقل ملفات كثيرة جدًا – يُرجى الانتظار حتى تصل.';

  @override
  String get roomErrorTransferAborted => 'أُلغي النقل';

  @override
  String get roomErrorCancelled => 'أُلغي';

  @override
  String get roomErrorCancelledBySender => 'ألغاه المرسل';

  @override
  String get roomErrorWrongOrder => 'أجزاء بترتيب خاطئ';

  @override
  String get roomErrorCorrupt => 'بيانات تالفة';

  @override
  String get roomErrorWrongLength => 'طول الجزء خاطئ';

  @override
  String get roomErrorTornOff => 'انقطع النقل';

  @override
  String get roomErrorIncomplete => 'الملف غير مكتمل';

  @override
  String get roomErrorChecksum => 'المجموع الاختباري خاطئ – تم تجاهل الملف';

  @override
  String voiceFileName(String time) {
    return 'رسالة-صوتية-$time';
  }

  @override
  String get roomFriend => 'الصديق';

  @override
  String get roomYou => 'أنت';

  @override
  String get roomRecordingDiscarded => 'تم تجاهل التسجيل.';

  @override
  String get roomRecordingDiscardedOffline =>
      'انقطع الاتصال – تم تجاهل التسجيل.';

  @override
  String get roomNoMicrophone =>
      'لا يوجد ميكروفون: يُرجى السماح بالوصول إلى الميكروفون (في المتصفح: رمز القفل بجوار العنوان).';

  @override
  String get roomRecordingTooShort =>
      'التسجيل قصير جدًا أو غير مقروء – لم يُرسل شيء.';

  @override
  String get roomVoiceNotSent => 'لم تُرسل الرسالة الصوتية.';

  @override
  String roomFileTooBig(String name) {
    return '$name: أكبر من 100 ميغابايت – لم يُرسل.';
  }

  @override
  String get roomFileNotSent => 'لم يُرسل الملف.';

  @override
  String get roomFileUnreadable => 'تعذّرت قراءة الملف.';

  @override
  String get roomTitle => 'الغرفة الخاصة';

  @override
  String get roomSubtitle => 'مشفّرة بين الطرفين · بلا خادم';

  @override
  String get roomSaveFailed => 'تعذّر الحفظ.';

  @override
  String get roomEmptyTitle => 'أنتما الاثنان فقط';

  @override
  String get roomEmptyBody =>
      'تنتقل الرسائل والصور والتسجيلات الصوتية وملفات PDF ومقاطع الفيديو مباشرةً من جهاز إلى جهاز – مشفّرة، بلا خادم، بلا حساب. لا يُحفظ أي شيء في أي مكان: عندما تغلقان الغرفة يختفي السجل.';

  @override
  String get roomSendFileTooltip => 'إرسال ملف (صورة، PDF، صوت، فيديو …)';

  @override
  String get roomMessageHint => 'رسالة';

  @override
  String get roomRecordVoiceTooltip => 'تسجيل رسالة صوتية';

  @override
  String get roomDiscardRecordingTooltip => 'تجاهل التسجيل';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'التسجيل جارٍ، الدقائق: $minutes، الثواني: $seconds';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'متبقٍّ $seconds ث';
  }

  @override
  String get roomRecordingRunning => 'جارٍ التسجيل …';

  @override
  String get roomSendVoiceTooltip => 'إرسال الرسالة الصوتية';

  @override
  String roomFileSemantics(String name, String size) {
    return 'ملف $name، $size';
  }

  @override
  String get roomDelivered => 'تم التسليم';

  @override
  String get roomSent => 'تم الإرسال';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender، $time: $content';
  }

  @override
  String get save => 'حفظ';

  @override
  String get roomNoPreview =>
      'لا توجد معاينة (الصورة كبيرة جدًا أو التنسيق غير معروف) – احفظها لعرضها.';

  @override
  String get roomImageCannotShow => 'لا يمكن عرض الصورة هنا';

  @override
  String get shareMessage =>
      'Honey Badger Chess – شطرنج ضد الكمبيوتر، أو لشخصين على جهاز واحد، أو عبر الإنترنت مباشرةً من جهاز إلى جهاز، بلا حساب:';

  @override
  String get shareOpenFailed => 'تعذّر الفتح – يمكنك نسخ الرابط.';

  @override
  String get shareMenuUnavailable =>
      'قائمة المشاركة غير متاحة – يمكنك نسخ الرابط.';

  @override
  String get linkCopied => 'تم نسخ الرابط';

  @override
  String get shareTitle => 'مشاركة Honey Badger Chess';

  @override
  String get shareIntro =>
      'أرسل التطبيق إلى أصدقائك – أو دعهم يمسحون رمز QR. لا يُفتح التطبيق المختار إلا عندما تنقر.';

  @override
  String get shareMoreApps => 'تطبيقات أخرى (قائمة المشاركة)';

  @override
  String get shareNoLinkApps =>
      'ليس لدى Instagram وTikTok وTelegram رابط مشاركة خاص بها. لا تظهر في قائمة المشاركة إلا إذا كانت مثبّتة على الجهاز.';

  @override
  String get copyLink => 'نسخ الرابط';

  @override
  String get shareQrHint =>
      'امسح الرمز بكاميرا الهاتف لفتح التطبيق.\nيُنشأ رمز QR على جهازك.';

  @override
  String qrCodeSemantics(String data) {
    return 'رمز QR: $data';
  }

  @override
  String get getOnPhoneTitle => 'ثبّته على هاتفك';

  @override
  String get getOnPhoneHint => 'تطبيق Android أو كتطبيق على iPhone';

  @override
  String get androidDownload => 'تنزيل تطبيق Android';

  @override
  String get androidInstallHelp =>
      'افتح الملف، ثم انقر على «تثبيت». يسأل Android مرة واحدة ما إذا كان يُسمح للمتصفح بتثبيت التطبيقات – وهذا أمر طبيعي للتطبيقات من خارج Play Store. بلا حساب، بلا إعلانات.';

  @override
  String get androidOld32bit => 'هاتف أقدم (32 بت)؟ استخدم هذا الإصدار';

  @override
  String get allVersionsChecksums =>
      'كل الإصدارات + المجاميع الاختبارية (SHA-256)';

  @override
  String get iosHeading => 'iPhone & iPad';

  @override
  String get iosInstallHelp =>
      'افتح هذه الصفحة في Safari ← رمز المشاركة (مربع به سهم) ← «إضافة إلى الشاشة الرئيسية». بعد ذلك يعمل التطبيق كتطبيق عادي، بدون شريط العنوان.';

  @override
  String get noDownloadHeading => 'بدون تنزيل (أي هاتف)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: القائمة ⋮ ← «تثبيت التطبيق» أو «إضافة إلى الشاشة الرئيسية».';

  @override
  String get laptopToPhoneHeading => 'من الكمبيوتر المحمول إلى الهاتف';

  @override
  String get scanWithCamera => 'امسح الرمز بكاميرا الهاتف:';

  @override
  String qrToAppAddress(String url) {
    return 'رمز QR لعنوان التطبيق $url';
  }

  @override
  String get legalTitle => 'قانوني';

  @override
  String get legalPrivacy => 'سياسة الخصوصية';

  @override
  String get legalImprint => 'بيانات الناشر (Impressum)';

  @override
  String get legalLicenses => 'تراخيص المصادر المفتوحة';

  @override
  String get legalGermanBinding =>
      'هذا النص متاح باللغة الألمانية فقط. النسخة الألمانية هي الملزمة قانونًا.';

  @override
  String get languageTitle => 'اللغة';

  @override
  String get languageDevice => 'لغة الجهاز';

  @override
  String get languageSearchHint => 'البحث عن لغة …';

  @override
  String get languageNoMatch => 'لم يتم العثور على لغة';

  @override
  String get supportTitle => 'ادعم Honey Badger Chess';

  @override
  String get supportBody =>
      'التطبيق مجاني وبلا إعلانات. تجري المباريات عبر الإنترنت مباشرةً بين الأجهزة. إذا كنت ترغب مع ذلك في ترك شيء، يمكنك التبرع طوعًا عبر PayPal:';

  @override
  String get copyFailedSelectLink => 'تعذّر النسخ – يُرجى تحديد الرابط';

  @override
  String get startVsBadger => 'ضد الغرير';

  @override
  String get startVsBadgerHint => 'ضد الكمبيوتر · 3 مستويات';

  @override
  String get startTwoPlayers => 'لاعبان';

  @override
  String get startTwoPlayersHint => 'جهاز واحد، بالتناوب';

  @override
  String get startOnline => 'أونلاين – مباشر';

  @override
  String get startOnlineHint => 'بلا خادم وبلا حساب، بتشفير تام بين الطرفين';

  @override
  String get startCipherHint => 'إخفاء نص في مباراة شطرنج';

  @override
  String get startShare => 'مشاركة';

  @override
  String get startSupport => 'دعم';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeLight => 'فاتح';

  @override
  String get soundOn => 'الصوت مفعّل';

  @override
  String get soundOff => 'الصوت متوقف';

  @override
  String get startTagline => 'شطرنج بأنياب. مباشرةً من جهاز إلى جهاز.';

  @override
  String get logoSemantics => 'الشعار: غرير العسل أمام حصان الشطرنج';

  @override
  String updateTitel(String version) {
    return 'إصدار جديد متاح: $version';
  }

  @override
  String get updateText =>
      'يُنزّل المتصفح الملف. بعد ذلك افتحه واضغط على «تثبيت».';

  @override
  String get updateJetzt => 'حدِّث الآن';

  @override
  String get updateSpaeter => 'لاحقًا';

  @override
  String get onlineWaitingPeer => 'في انتظار تطبيق الطرف الآخر…';

  @override
  String get onlineStatusUpdateBoth => 'يُرجى من كليكما تحديث التطبيق';

  @override
  String get onlineUpdateBothTitle => 'إصدارات مختلفة من التطبيق';

  @override
  String get onlineUpdateBothBody =>
      'لدى التطبيق الآخر إصدار أقدم أو أحدث. لن تبدأ المباراة حتى لا تحدث نقلات خاطئة. يُرجى من كليكما تحديث التطبيق ثم الاتصال من جديد.';

  @override
  String get onlineDesync =>
      'لم تعد الرقعتان متطابقتين. أُنهيت المباراة حتى لا تحدث نقلات خاطئة.';

  @override
  String get onlineMoreActions => 'إجراءات أخرى';

  @override
  String get onlineOfferDraw => 'عرض التعادل';

  @override
  String get onlineDrawOfferPending => 'عُرض التعادل – في انتظار الرد…';

  @override
  String get onlineDrawOfferTitle => 'عرض تعادل';

  @override
  String get onlineDrawOfferBody => 'يعرض عليك خصمك التعادل. هل تقبل؟';

  @override
  String get onlineAccept => 'قبول';

  @override
  String get onlineDecline => 'رفض';

  @override
  String get onlineDrawAgreed => 'تم الاتفاق على التعادل.';

  @override
  String get onlineDrawDeclined => 'رُفض عرضك للتعادل.';

  @override
  String get onlineRequestUndo => 'طلب التراجع عن النقلة';

  @override
  String get onlineUndoPending => 'طُلب التراجع – في انتظار الرد…';

  @override
  String get onlineUndoRequestTitle => 'التراجع عن نقلة';

  @override
  String get onlineUndoRequestBody =>
      'يريد خصمك التراجع عن نقلته الأخيرة. هل توافق؟';

  @override
  String get onlineUndoDone => 'تم التراجع عن النقلة.';

  @override
  String get onlineUndoDeclined => 'رُفض طلبك للتراجع عن النقلة.';

  @override
  String get onlineOfferExpired => 'لم يعد العرض ساريًا.';

  @override
  String get promotionTitle => 'ترقية إلى…';

  @override
  String get aiColorChoice => 'اختيار اللون';

  @override
  String get aiColorWhite => 'العب بالأبيض';

  @override
  String get aiColorBlack => 'العب بالأسود';

  @override
  String get aiColorRandom => 'لون عشوائي';

  @override
  String gameYouPlayBlack(String level) {
    return 'أنت تلعب بالأسود (في الأسفل) · المستوى: $level';
  }

  @override
  String get shareCode => 'مشاركة الرمز';

  @override
  String announceMove(String piece, String square) {
    return '$piece إلى $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece يأسر في $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: تبييت قصير';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: تبييت طويل';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move، ترقية إلى $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. كش!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. كش مات.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. جمود – تعادل.';
  }

  @override
  String get connHelpTitle => 'طريقة الاتصال';

  @override
  String get connHelpStep1 =>
      '1. يرسل أحد الطرفين دعوة ويبعث رمز الدعوة إلى الآخر، مثلًا عبر المشاركة أو النسخ.';

  @override
  String get connHelpStep2 =>
      '2. ينضم الطرف الآخر ويلصق الرمز ثم يعيد إرسال رمز الرد.';

  @override
  String get connHelpStep3 => '3. يلصق الطرف الداعي رمز الرد ثم يتصل.';

  @override
  String get connHelpStep4 =>
      '4. يقارن الطرفان رمز الأمان، ويُفضَّل عبر الهاتف أو وجهًا لوجه. لا تؤكِّد إلا إذا كان متطابقًا.';

  @override
  String get connHelpNetwork =>
      'معلومة مفيدة: يستخدم التطبيق خدمة STUN من Google لإنشاء الاتصال. ترى هذه الخدمة عناوين IP الخاصة بكما، لكنها لا ترى النقلات ولا الرسائل. في بعض الشبكات (مثل شبكات الشركات أو شبكات الهاتف المحمول) لا يتم الاتصال؛ وعندها يفيد غالبًا استخدام شبكة أخرى، مثل Wi-Fi بدلًا من بيانات الجوال.';

  @override
  String get close => 'إغلاق';
}
