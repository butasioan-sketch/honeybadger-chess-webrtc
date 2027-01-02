// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get onboardingSkip => 'דילוג';

  @override
  String get onboardingNext => 'הבא';

  @override
  String get onboardingStart => 'יוצאים לדרך';

  @override
  String get onboarding1Title => 'שחמט עם עוקץ';

  @override
  String get onboarding1Body =>
      'משחקים נגד הגירית (המחשב) או בשניים על מכשיר אחד – בתצוגה שטוחה מלמעלה או בתצוגת שולחן.';

  @override
  String get onboarding2Title => 'ישירות ממכשיר למכשיר';

  @override
  String get onboarding2Body =>
      'המשחק המקוון והחדר הפרטי פועלים ישירות בין שני מכשירים (WebRTC, הצפנה מקצה לקצה) – בלי שרת, בלי חשבון. מחליפים קוד ומאשרים קוד אבטחה קצר. אחר כך מסעים, הודעות, תמונות, קובצי PDF, שמע וסרטונים עוברים רק ביניכם.';

  @override
  String get onboarding3Title => 'מסר סודי במשחק';

  @override
  String get onboarding3Body =>
      'אפשר להפוך הודעה בעזרת סיסמה למשחק שחמט רגיל לחלוטין – המסעים הם ההודעה. גם זו לא אפליקציית הודעות: את רצף המסעים צריך להעביר בעצמך.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'לבן';

  @override
  String get sideBlack => 'שחור';

  @override
  String get newGame => 'משחק חדש';

  @override
  String get backToMenu => 'לתפריט';

  @override
  String get gameOverTitle => 'המשחק הסתיים';

  @override
  String checkmateWins(String winner) {
    return 'מט! $winner ניצח.';
  }

  @override
  String get resultStalemate => 'פט – תיקו.';

  @override
  String get resultThreefold => 'תיקו בחזרה משולשת על עמדה.';

  @override
  String get resultInsufficientMaterial => 'תיקו – חומר לא מספיק.';

  @override
  String get resultDraw => 'תיקו.';

  @override
  String get statusCheckmate => 'מט';

  @override
  String get statusDraw => 'תיקו';

  @override
  String get statusComputerThinking => 'המחשב חושב …';

  @override
  String statusToMove(String side) {
    return 'התור של $side';
  }

  @override
  String statusToMoveCheck(String side) {
    return 'התור של $side  –  שח!';
  }

  @override
  String get boardViewTop => 'מבט מלמעלה';

  @override
  String get boardViewTable => 'תצוגת שולחן';

  @override
  String get undoMove => 'ביטול מסע';

  @override
  String get difficulty => 'רמת קושי';

  @override
  String get difficultyEasy => 'קל';

  @override
  String get difficultyMedium => 'בינוני';

  @override
  String get difficultyHard => 'קשה';

  @override
  String gameYouPlayWhite(String level) {
    return 'את/ה משחק/ת בלבן (למטה) · רמה: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'משחק מקומי לשני שחקנים';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'מלך לבן',
      'queen': 'מלכה לבנה',
      'rook': 'צריח לבן',
      'bishop': 'רץ לבן',
      'knight': 'פרש לבן',
      'pawn': 'רגלי לבן',
      'other': 'כלי לבן',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'מלך שחור',
      'queen': 'מלכה שחורה',
      'rook': 'צריח שחור',
      'bishop': 'רץ שחור',
      'knight': 'פרש שחור',
      'pawn': 'רגלי שחור',
      'other': 'כלי שחור',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'ריק';

  @override
  String get squareSelected => 'נבחר';

  @override
  String get squareMovePossible => 'מסע אפשרי';

  @override
  String get squareCapturePossible => 'הכאה אפשרית';

  @override
  String get squareLastMove => 'המסע האחרון';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'סיבוב הלוח שמאלה';

  @override
  String get boardRotateReset => 'יישור הלוח';

  @override
  String get boardRotateRight => 'סיבוב הלוח ימינה';

  @override
  String get cipherTitle => 'מסר סודי';

  @override
  String get cipherHelpTooltip => 'מה זה?';

  @override
  String get cipherTabEncode => 'הצפנה';

  @override
  String get cipherTabDecode => 'פענוח';

  @override
  String get cipherHelpTitle => 'המסעים הם ההודעה';

  @override
  String get cipherHelpBody1 =>
      'זו לא אפליקציית הודעות. אין שרתים, אין מסירה, אין אנשי קשר – רק רצף מסעים שמעתיקים בעצמכם ומעבירים איכשהו לאדם השני (צ\'אט, אימייל, פתק, מה שתרצו). מי שרואה את המסעים בלי לדעת את הסיסמה רואה רק משחק שחמט רגיל לחלוטין.';

  @override
  String get cipherHelpBody2 =>
      'הודעות קצרות (בערך עד ~200 תווים) הן האמינות ביותר – בהודעות ארוכות יותר הנתיב האקראי על הלוח עלול להסתיים מוקדם במט/פט, ואז מתבצע ניסיון חוזר אוטומטית.';

  @override
  String get cipherHelpWarning =>
      'סיסמה שאבדה = הודעה שאבדה לתמיד. אין שחזור ואין אפשרות \"שכחתי סיסמה\".';

  @override
  String cipherPasswordTooShort(int min) {
    return 'הסיסמה קצרה מדי (לפחות $min תווים).';
  }

  @override
  String get cipherMovesCopied => 'המסעים הועתקו';

  @override
  String get cipherEncodeIntro =>
      'הצפנת טקסט בעזרת סיסמה – התוצאה נראית כמו משחק שחמט רגיל. הודעות קצרות (בערך עד ~200 תווים) עובדות בצורה האמינה ביותר: בהודעות ארוכות יותר הנתיב האקראי על הלוח עלול להסתיים מוקדם במט/פט.';

  @override
  String get cipherMessageLabel => 'הודעה';

  @override
  String get passwordLabel => 'סיסמה';

  @override
  String get cipherEncodeButton => 'הצפנה והצגה כמשחק שחמט';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count חצאי מסעים',
      two: 'שני חצאי מסעים',
      one: 'חצי מסע אחד',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'העתקת המסעים';

  @override
  String get cipherPlayback => 'הפעלה חוזרת:';

  @override
  String cipherLengthOk(int length) {
    return '$length תווים – בטווח האמין.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length תווים – זה עשוי לעבוד, אך גדל הסיכוי שיידרשו ניסיונות חוזרים.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length תווים – הרבה מעל הטווח המומלץ.';
  }

  @override
  String get cipherNoValidMoves => 'לא נמצאו מסעים חוקיים בקלט.';

  @override
  String get cipherDecodeIntro =>
      'יש להדביק את המסעים (מהכרטיסייה \"הצפנה\") ואת הסיסמה כדי לקבל את ההודעה בחזרה.';

  @override
  String get cipherPasteMovesLabel => 'הדבקת מסעים';

  @override
  String get cipherDecodeButton => 'פענוח ההודעה';

  @override
  String get cipherDecodedMessage => 'ההודעה המפוענחת:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'מסע $ply / $total';
  }

  @override
  String get cipherPause => 'השהיה';

  @override
  String get cipherPlay => 'הפעלה';

  @override
  String get cipherStopReset => 'עצירה ואיפוס';

  @override
  String get cipherSpeedFast => 'מהיר';

  @override
  String get cipherSpeedNormal => 'רגיל';

  @override
  String cipherErrorTooLong(int limit) {
    return 'ההודעה ארוכה מדי לצופן החזותי (מגבלה: $limit חצאי מסעים). יש להשתמש בהודעה קצרה יותר או בסיסמה קצרה יותר.';
  }

  @override
  String get cipherErrorTerminal =>
      'הצופן הגיע באמצע הקידוד לעמדת סיום (מט/פט). יש לשנות את ההודעה או את הסיסמה.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'מסע לא חוקי או בלתי אפשרי בנקודה זו ברצף: \"$move\".';
  }

  @override
  String get cipherErrorUnknown => 'שגיאה לא ידועה בקידוד הצופן.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'יותר מדי מסעים לצופן החזותי (מגבלה: $limit חצאי מסעים).';
  }

  @override
  String get cipherErrorNoHeader =>
      'זה לא רצף מסעים תקין של הצופן (הכותרת חסרה או שגויה).';

  @override
  String get cipherErrorCorrupt => 'נתוני צופן פגומים (האורך לא תואם לכותרת).';

  @override
  String get cipherErrorWrongPassword => 'סיסמה שגויה או נתונים פגומים.';

  @override
  String get connNotConnected => 'עדיין לא מחובר';

  @override
  String get connDisconnected => 'החיבור נותק';

  @override
  String connChatFriend(String text) {
    return 'חבר/ה:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'אני:  $text';
  }

  @override
  String get connNotDecryptable => '[לא ניתן לפענח]';

  @override
  String get connConnectedE2e => 'מחובר ומוצפן מקצה לקצה.';

  @override
  String get connConnectedNoKey => 'מחובר (אין מפתח!).';

  @override
  String get connCreatingInvite => 'יוצר הזמנה …';

  @override
  String get connInviteReady => 'קוד ההזמנה מוכן. יש לשלוח אותו לחבר/ה.';

  @override
  String get connConnecting => 'מתחבר …';

  @override
  String get connKeysExchanged => 'המפתחות הוחלפו, מתחבר …';

  @override
  String get connErrorAnswerInvalid => 'שגיאה: קוד התשובה לא תקין';

  @override
  String get connCreatingAnswer => 'יוצר תשובה …';

  @override
  String get connAnswerReady => 'קוד התשובה מוכן. יש לשלוח אותו בחזרה.';

  @override
  String get connErrorInviteInvalid => 'שגיאה: קוד ההזמנה לא תקין';

  @override
  String get codeCopied => 'הקוד הועתק';

  @override
  String get connAbortedMismatch => 'החיבור בוטל – קוד האבטחה לא תאם.';

  @override
  String get connTitle => 'חיבור מקוון (מוצפן)';

  @override
  String get connStartChess => 'התחלת משחק שחמט';

  @override
  String get fingerprintCompareTitle => 'השוואת קוד האבטחה';

  @override
  String get fingerprintCompareBody =>
      'יש להקריא את הקוד הזה לחבר/ה – פנים אל פנים או בערוץ אחר מזה של קוד ההזמנה. רק אם שני הצדדים רואים את אותו הקוד, החיבור מוגן מפני מתקפת אדם בתווך.';

  @override
  String get fingerprintNoMatch => 'לא תואם';

  @override
  String get fingerprintMatch => 'תואם';

  @override
  String get connRoleIntro =>
      'אחד מזמין, השני מצטרף. המפתחות עוברים בתוך הקוד – מרגע לחיצת היד הכול מוצפן מקצה לקצה.';

  @override
  String get connInviteButton => 'הזמנה (יצירת קוד)';

  @override
  String get connJoinButton => 'הצטרפות (הזנת קוד)';

  @override
  String get copyCode => 'העתקת הקוד';

  @override
  String get connCodeNetworkInfo =>
      'הקוד הזה מכיל לא רק את המפתח אלא גם מידע רשת (כולל כתובות IP מקומיות של המכשיר שלך), ומשתמש בשרת STUN ציבורי של Google (stun.l.google.com) כדי ליצור את החיבור. יש לשתף אותו רק עם האדם שבאמת רוצים לשחק איתו.';

  @override
  String get connHostStep1 => '1. יש לשלוח את קוד ההזמנה הזה לחבר/ה:';

  @override
  String get connHostStep2 => '2. יש להדביק כאן את קוד התשובה של החבר/ה:';

  @override
  String get connPasteAnswerHint => 'הדבקת קוד התשובה …';

  @override
  String get connConnectButton => 'התחברות';

  @override
  String get connGuestStep1 => '1. יש להדביק את קוד ההזמנה של החבר/ה:';

  @override
  String get connPasteInviteHint => 'הדבקת קוד ההזמנה …';

  @override
  String get connCreateAnswerButton => 'יצירת תשובה';

  @override
  String get connGuestStep2 => '2. יש לשלוח את קוד התשובה הזה בחזרה לחבר/ה:';

  @override
  String get connTestChat => 'צ\'אט בדיקה מוצפן:';

  @override
  String get messageHint => 'הודעה …';

  @override
  String get send => 'שליחה';

  @override
  String get connWireCiphertext => 'זה מה שבאמת עבר בקו (טקסט מוצפן):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'החיבור נותק: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'היריב/ה נכנע/ה – ניצחת!';

  @override
  String get onlineConnectionLost => 'החיבור ליריב/ה אבד.';

  @override
  String get onlineResignQuestion => 'להיכנע?';

  @override
  String get onlineResignConfirm => 'בטוח שברצונך להיכנע במשחק?';

  @override
  String get cancel => 'ביטול';

  @override
  String get onlineResign => 'כניעה';

  @override
  String get onlineYouResigned => 'נכנעת.';

  @override
  String get back => 'חזרה';

  @override
  String get onlineCheckmateWin => 'מט – ניצחת!';

  @override
  String get onlineCheckmateLose => 'מט – הפסדת.';

  @override
  String get onlineDrawResult => 'תיקו.';

  @override
  String get onlineStatusConnectionLost => 'החיבור אבד';

  @override
  String get onlineYourTurn => 'התור שלך';

  @override
  String get onlineOpponentsTurn => 'התור של היריב/ה';

  @override
  String get onlineYourTurnCheck => 'התור שלך  –  שח!';

  @override
  String get onlineOpponentsTurnCheck => 'התור של היריב/ה  –  שח!';

  @override
  String onlineTitle(String side) {
    return 'שחמט מקוון ($side)';
  }

  @override
  String get onlineRoomTooltip => 'חדר פרטי (הודעות וקבצים)';

  @override
  String get onlineFooter => 'משחק מוצפן – כל מסע עובר בקו בהצפנה מקצה לקצה.';

  @override
  String get lineErrorFlood => 'הצד השני שולח יותר מדי בבת אחת';

  @override
  String get lineErrorUndecryptable => 'לא ניתן היה לפענח הודעה';

  @override
  String get lineErrorSendFailed => 'השליחה נכשלה';

  @override
  String get roomErrorEvicted => 'הוסר מהזיכרון (יותר מדי קבצים)';

  @override
  String roomErrorMaxChars(int max) {
    return 'לכל היותר $max תווים.';
  }

  @override
  String get roomErrorNotSent => 'לא נשלח';

  @override
  String get roomErrorMaxFileSize => 'לכל היותר 100 MB לקובץ.';

  @override
  String get roomErrorTooManyTransfers =>
      'כרגע מועברים יותר מדי קבצים – נא להמתין עד שיגיעו.';

  @override
  String get roomErrorTransferAborted => 'ההעברה בוטלה';

  @override
  String get roomErrorCancelled => 'בוטל';

  @override
  String get roomErrorCancelledBySender => 'בוטל על ידי השולח';

  @override
  String get roomErrorWrongOrder => 'חלקים בסדר שגוי';

  @override
  String get roomErrorCorrupt => 'נתונים פגומים';

  @override
  String get roomErrorWrongLength => 'לחלק יש אורך שגוי';

  @override
  String get roomErrorTornOff => 'ההעברה נקטעה';

  @override
  String get roomErrorIncomplete => 'הקובץ לא שלם';

  @override
  String get roomErrorChecksum => 'סכום הביקורת שגוי – הקובץ נזרק';

  @override
  String voiceFileName(String time) {
    return 'הודעה-קולית-$time';
  }

  @override
  String get roomFriend => 'חבר/ה';

  @override
  String get roomYou => 'את/ה';

  @override
  String get roomRecordingDiscarded => 'ההקלטה נמחקה.';

  @override
  String get roomRecordingDiscardedOffline => 'אין חיבור – ההקלטה נמחקה.';

  @override
  String get roomNoMicrophone =>
      'אין מיקרופון: נא לאשר גישה למיקרופון (בדפדפן: סמל המנעול ליד הכתובת).';

  @override
  String get roomRecordingTooShort =>
      'ההקלטה קצרה מדי או לא קריאה – לא נשלח דבר.';

  @override
  String get roomVoiceNotSent => 'ההודעה הקולית לא נשלחה.';

  @override
  String roomFileTooBig(String name) {
    return '$name: גדול מ-100 MB – לא נשלח.';
  }

  @override
  String get roomFileNotSent => 'הקובץ לא נשלח.';

  @override
  String get roomFileUnreadable => 'לא ניתן היה לקרוא את הקובץ.';

  @override
  String get roomTitle => 'חדר פרטי';

  @override
  String get roomSubtitle => 'מוצפן מקצה לקצה · בלי שרת';

  @override
  String get roomSaveFailed => 'לא ניתן לשמור.';

  @override
  String get roomEmptyTitle => 'רק שניכם';

  @override
  String get roomEmptyBody =>
      'הודעות, תמונות, הקלטות קול, קובצי PDF וסרטונים עוברים ישירות ממכשיר למכשיר – מוצפנים, בלי שרת, בלי חשבון. שום דבר לא נשמר בשום מקום: כשסוגרים את החדר, ההיסטוריה נעלמת.';

  @override
  String get roomSendFileTooltip => 'שליחת קובץ (תמונה, PDF, שמע, וידאו …)';

  @override
  String get roomMessageHint => 'הודעה';

  @override
  String get roomRecordVoiceTooltip => 'הקלטת הודעה קולית';

  @override
  String get roomDiscardRecordingTooltip => 'מחיקת ההקלטה';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'מקליט, $minutes דקות $seconds שניות';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'נותרו $seconds שנ\'';
  }

  @override
  String get roomRecordingRunning => 'מקליט …';

  @override
  String get roomSendVoiceTooltip => 'שליחת הודעה קולית';

  @override
  String roomFileSemantics(String name, String size) {
    return 'קובץ $name, $size';
  }

  @override
  String get roomDelivered => 'התקבל';

  @override
  String get roomSent => 'נשלח';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'שמירה';

  @override
  String get roomNoPreview =>
      'אין תצוגה מקדימה (התמונה גדולה מדי או שהפורמט לא מוכר) – יש לשמור כדי לצפות.';

  @override
  String get roomImageCannotShow => 'לא ניתן להציג את התמונה כאן';

  @override
  String get shareMessage =>
      'Honey Badger Chess – שחמט נגד המחשב, בשניים על מכשיר אחד או מקוון ישירות ממכשיר למכשיר, בלי חשבון:';

  @override
  String get shareOpenFailed => 'לא ניתן היה לפתוח – העתקת הקישור עובדת.';

  @override
  String get shareMenuUnavailable =>
      'תפריט השיתוף לא זמין – העתקת הקישור עובדת.';

  @override
  String get linkCopied => 'הקישור הועתק';

  @override
  String get shareTitle => 'שיתוף Honey Badger Chess';

  @override
  String get shareIntro =>
      'אפשר לשלוח את האפליקציה לחברים – או לתת להם לסרוק את קוד ה-QR. האפליקציה שנבחרה נפתחת רק אחרי הקשה.';

  @override
  String get shareMoreApps => 'אפליקציות נוספות (תפריט שיתוף)';

  @override
  String get shareNoLinkApps =>
      'ל-Instagram, ל-TikTok ול-Telegram אין קישור שיתוף משלהן. הן מופיעות בתפריט השיתוף רק אם הן מותקנות במכשיר.';

  @override
  String get copyLink => 'העתקת הקישור';

  @override
  String get shareQrHint =>
      'סורקים במצלמת הטלפון כדי לפתוח את האפליקציה.\nקוד ה-QR נוצר במכשיר שלך.';

  @override
  String qrCodeSemantics(String data) {
    return 'קוד QR: $data';
  }

  @override
  String get getOnPhoneTitle => 'להתקין בטלפון';

  @override
  String get getOnPhoneHint => 'אפליקציית Android או כאפליקציה ב-iPhone';

  @override
  String get androidDownload => 'הורדת אפליקציית Android';

  @override
  String get androidInstallHelp =>
      'פותחים את הקובץ ומקישים על \"התקנה\". מערכת Android שואלת פעם אחת אם מותר לדפדפן להתקין אפליקציות – זה רגיל באפליקציות מחוץ ל-Play Store. בלי חשבון, בלי פרסומות.';

  @override
  String get androidOld32bit =>
      'טלפון ישן יותר (32 ביט)? כדאי להשתמש בגרסה הזו';

  @override
  String get allVersionsChecksums => 'כל הגרסאות + סכומי ביקורת (SHA-256)';

  @override
  String get iosHeading => 'iPhone & iPad';

  @override
  String get iosInstallHelp =>
      'פותחים את הדף הזה ב-Safari ← סמל השיתוף (ריבוע עם חץ) ← \"הוספה למסך הבית\". מעכשיו האפליקציה נפתחת כמו אפליקציה רגילה, בלי שורת הכתובת.';

  @override
  String get noDownloadHeading => 'בלי הורדה (כל טלפון)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: תפריט ⋮ ← \"התקנת האפליקציה\" או \"הוספה למסך הבית\".';

  @override
  String get laptopToPhoneHeading => 'מהמחשב הנייד לטלפון';

  @override
  String get scanWithCamera => 'סורקים במצלמת הטלפון:';

  @override
  String qrToAppAddress(String url) {
    return 'קוד QR לכתובת האפליקציה $url';
  }

  @override
  String get legalTitle => 'מידע משפטי';

  @override
  String get legalPrivacy => 'מדיניות פרטיות';

  @override
  String get legalImprint => 'פרטי המפעיל (Impressum)';

  @override
  String get legalLicenses => 'רישיונות קוד פתוח';

  @override
  String get legalGermanBinding =>
      'טקסט זה זמין בגרמנית בלבד. הגרסה הגרמנית היא המחייבת מבחינה משפטית.';

  @override
  String get languageTitle => 'שפה';

  @override
  String get languageDevice => 'שפת המכשיר';

  @override
  String get languageSearchHint => 'חיפוש שפה …';

  @override
  String get languageNoMatch => 'לא נמצאה שפה';

  @override
  String get supportTitle => 'תמיכה ב-Honey Badger Chess';

  @override
  String get supportBody =>
      'האפליקציה חינמית וללא פרסומות. משחקים מקוונים פועלים ישירות בין המכשירים. מי שבכל זאת רוצה להשאיר משהו, יכול לתרום מרצון דרך PayPal:';

  @override
  String get copyFailedSelectLink => 'לא ניתן להעתיק – נא לסמן את הקישור';

  @override
  String get startVsBadger => 'נגד הגירית';

  @override
  String get startVsBadgerHint => 'נגד המחשב · 3 רמות';

  @override
  String get startTwoPlayers => 'בשניים';

  @override
  String get startTwoPlayersHint => 'מכשיר אחד, לסירוגין';

  @override
  String get startOnline => 'מקוון – ישיר';

  @override
  String get startOnlineHint => 'בלי שרת ובלי חשבון, מוצפן מקצה לקצה';

  @override
  String get startCipherHint => 'הסתרת טקסט כמשחק שחמט';

  @override
  String get startShare => 'שיתוף';

  @override
  String get startSupport => 'תמיכה';

  @override
  String get themeDark => 'כהה';

  @override
  String get themeLight => 'בהיר';

  @override
  String get soundOn => 'צליל פועל';

  @override
  String get soundOff => 'צליל כבוי';

  @override
  String get startTagline => 'שחמט עם עוקץ. ישירות ממכשיר למכשיר.';

  @override
  String get logoSemantics => 'לוגו: גירית דבש לפני פרש שחמט';

  @override
  String updateTitel(String version) {
    return 'גרסה חדשה זמינה: $version';
  }

  @override
  String get updateText =>
      'הדפדפן מוריד את הקובץ. לאחר מכן יש לפתוח אותו ולהקיש על ״התקנה״.';

  @override
  String get updateJetzt => 'לעדכן עכשיו';

  @override
  String get updateSpaeter => 'אחר כך';

  @override
  String get onlineWaitingPeer => 'ממתינים לאפליקציה של היריב/ה…';

  @override
  String get onlineStatusUpdateBoth => 'שני הצדדים צריכים לעדכן את האפליקציה';

  @override
  String get onlineUpdateBothTitle => 'גרסאות אפליקציה שונות';

  @override
  String get onlineUpdateBothBody =>
      'לאפליקציה השנייה יש גרסה ישנה או חדשה יותר. כדי למנוע מסעים שגויים, המשחק לא יתחיל. על שני הצדדים לעדכן את האפליקציה ולהתחבר מחדש.';

  @override
  String get onlineDesync =>
      'שני הלוחות כבר אינם תואמים. המשחק הסתיים כדי למנוע מסעים שגויים.';

  @override
  String get onlineMoreActions => 'פעולות נוספות';

  @override
  String get onlineOfferDraw => 'הצעת תיקו';

  @override
  String get onlineDrawOfferPending => 'הוצע תיקו – ממתינים לתשובה…';

  @override
  String get onlineDrawOfferTitle => 'הצעת תיקו מהיריב/ה';

  @override
  String get onlineDrawOfferBody => 'היריב/ה מציע/ה תיקו. לקבל?';

  @override
  String get onlineAccept => 'קבלה';

  @override
  String get onlineDecline => 'דחייה';

  @override
  String get onlineDrawAgreed => 'תיקו בהסכמה.';

  @override
  String get onlineDrawDeclined => 'הצעת התיקו שלך נדחתה.';

  @override
  String get onlineRequestUndo => 'בקשה לביטול מסע';

  @override
  String get onlineUndoPending => 'נשלחה בקשה לביטול – ממתינים לתשובה…';

  @override
  String get onlineUndoRequestTitle => 'ביטול מסע';

  @override
  String get onlineUndoRequestBody =>
      'היריב/ה רוצה לבטל את המסע האחרון. להסכים?';

  @override
  String get onlineUndoDone => 'המסע בוטל.';

  @override
  String get onlineUndoDeclined => 'הבקשה שלך לביטול מסע נדחתה.';

  @override
  String get onlineOfferExpired => 'ההצעה כבר אינה בתוקף.';

  @override
  String get promotionTitle => 'הכתרה ל…';

  @override
  String get aiColorChoice => 'בחירת צבע';

  @override
  String get aiColorWhite => 'לשחק בלבן';

  @override
  String get aiColorBlack => 'לשחק בשחור';

  @override
  String get aiColorRandom => 'צבע אקראי';

  @override
  String gameYouPlayBlack(String level) {
    return 'את/ה משחק/ת בשחור (למטה) · רמה: $level';
  }

  @override
  String get shareCode => 'שיתוף הקוד';

  @override
  String announceMove(String piece, String square) {
    return '$piece אל $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece מכה ב-$square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: הצרחה קצרה';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: הצרחה ארוכה';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, הכתרה: $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. שח!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. מט.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. פט – תיקו.';
  }

  @override
  String get connHelpTitle => 'איך מתחברים';

  @override
  String get connHelpStep1 =>
      '1. צד אחד מזמין ושולח את קוד ההזמנה שלו לצד השני, למשל בשיתוף או בהעתקה.';

  @override
  String get connHelpStep2 =>
      '2. הצד השני מצטרף, מדביק את הקוד ושולח בחזרה את קוד התשובה.';

  @override
  String get connHelpStep3 => '3. הצד המזמין מדביק את קוד התשובה ומתחבר.';

  @override
  String get connHelpStep4 =>
      '4. שני הצדדים משווים את קוד האבטחה, עדיף בטלפון או פנים אל פנים. יש לאשר רק אם הוא זהה.';

  @override
  String get connHelpNetwork =>
      'טוב לדעת: להקמת החיבור האפליקציה משתמשת בשירות ה-STUN של Google. השירות רואה את כתובות ה-IP שלכם, אבל לא את המסעים או ההודעות. ברשתות מסוימות (למשל רשתות של חברות או רשתות סלולריות) החיבור לא מצליח; אז לרוב עוזר לעבור לרשת אחרת, למשל Wi-Fi במקום סלולר.';

  @override
  String get close => 'סגירה';
}
