// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get onboardingSkip => 'এড়িয়ে যান';

  @override
  String get onboardingNext => 'পরবর্তী';

  @override
  String get onboardingStart => 'শুরু করি';

  @override
  String get onboarding1Title => 'ধারালো দাবা';

  @override
  String get onboarding1Body =>
      'ব্যাজারের (কম্পিউটারের) বিরুদ্ধে খেলুন বা দুজনে এক ডিভাইসে – ওপর থেকে সমতল দৃশ্যে বা টেবিল দৃশ্যে।';

  @override
  String get onboarding2Title => 'সরাসরি ডিভাইস থেকে ডিভাইসে';

  @override
  String get onboarding2Body =>
      'অনলাইন খেলা ও ব্যক্তিগত ঘর সরাসরি দুটি ডিভাইসের মধ্যে চলে (WebRTC, এন্ড-টু-এন্ড এনক্রিপ্টেড) – কোনো সার্ভার নেই, কোনো অ্যাকাউন্ট নেই। আপনারা একটি কোড আদান-প্রদান করেন এবং একটি ছোট নিরাপত্তা কোড নিশ্চিত করেন। এরপর চাল, বার্তা, ছবি, PDF, অডিও ও ভিডিও শুধু আপনাদের দুজনের মধ্যেই আসা-যাওয়া করে।';

  @override
  String get onboarding3Title => 'খেলায় গোপন বার্তা';

  @override
  String get onboarding3Body =>
      'একটি পাসওয়ার্ড দিয়ে কোনো বার্তাকে একদম সাধারণ দাবা খেলায় পরিণত করা যায় – চালগুলোই বার্তা। এটিও কোনো মেসেঞ্জার নয়: চালের ক্রমটি আপনাকে নিজেই পৌঁছে দিতে হবে।';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'সাদা';

  @override
  String get sideBlack => 'কালো';

  @override
  String get newGame => 'নতুন খেলা';

  @override
  String get backToMenu => 'মেনুতে ফিরুন';

  @override
  String get gameOverTitle => 'খেলা শেষ';

  @override
  String checkmateWins(String winner) {
    return 'কিস্তিমাত! $winner জিতেছে।';
  }

  @override
  String get resultStalemate => 'স্টেলমেট – ড্র।';

  @override
  String get resultThreefold => 'একই অবস্থান তিনবার হওয়ায় ড্র।';

  @override
  String get resultInsufficientMaterial => 'ড্র – পর্যাপ্ত ঘুঁটি নেই।';

  @override
  String get resultDraw => 'ড্র।';

  @override
  String get statusCheckmate => 'কিস্তিমাত';

  @override
  String get statusDraw => 'ড্র';

  @override
  String get statusComputerThinking => 'কম্পিউটার ভাবছে …';

  @override
  String statusToMove(String side) {
    return '$side-এর চাল';
  }

  @override
  String statusToMoveCheck(String side) {
    return '$side-এর চাল  –  কিস্তি!';
  }

  @override
  String get boardViewTop => 'ওপর থেকে দৃশ্য';

  @override
  String get boardViewTable => 'টেবিল দৃশ্য';

  @override
  String get undoMove => 'চাল ফিরিয়ে নিন';

  @override
  String get difficulty => 'কঠিনতা';

  @override
  String get difficultyEasy => 'সহজ';

  @override
  String get difficultyMedium => 'মাঝারি';

  @override
  String get difficultyHard => 'কঠিন';

  @override
  String gameYouPlayWhite(String level) {
    return 'আপনি সাদা নিয়ে খেলছেন (নিচে) · স্তর: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'এক ডিভাইসে দুজনের খেলা';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'সাদা রাজা',
      'queen': 'সাদা মন্ত্রী',
      'rook': 'সাদা নৌকা',
      'bishop': 'সাদা হাতি',
      'knight': 'সাদা ঘোড়া',
      'pawn': 'সাদা বোড়ে',
      'other': 'সাদা ঘুঁটি',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'কালো রাজা',
      'queen': 'কালো মন্ত্রী',
      'rook': 'কালো নৌকা',
      'bishop': 'কালো হাতি',
      'knight': 'কালো ঘোড়া',
      'pawn': 'কালো বোড়ে',
      'other': 'কালো ঘুঁটি',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'খালি';

  @override
  String get squareSelected => 'নির্বাচিত';

  @override
  String get squareMovePossible => 'চাল সম্ভব';

  @override
  String get squareCapturePossible => 'খাওয়া সম্ভব';

  @override
  String get squareLastMove => 'শেষ চাল';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'বোর্ড বাঁয়ে ঘোরান';

  @override
  String get boardRotateReset => 'বোর্ড সোজা করুন';

  @override
  String get boardRotateRight => 'বোর্ড ডানে ঘোরান';

  @override
  String get cipherTitle => 'গোপন বার্তা';

  @override
  String get cipherHelpTooltip => 'এটা কী?';

  @override
  String get cipherTabEncode => 'এনক্রিপ্ট';

  @override
  String get cipherTabDecode => 'ডিক্রিপ্ট';

  @override
  String get cipherHelpTitle => 'চালগুলোই বার্তা';

  @override
  String get cipherHelpBody1 =>
      'এটি কোনো মেসেঞ্জার নয়। এখানে কোনো সার্ভার নেই, ডেলিভারি নেই, পরিচিতি নেই – শুধু চালের একটি ক্রম, যা আপনি নিজে কপি করে কোনোভাবে অন্য মানুষটির কাছে পৌঁছে দেন (চ্যাট, ইমেল, কাগজের টুকরো, যেভাবে খুশি)। পাসওয়ার্ড না জেনে যে চালগুলো দেখে, সে শুধু একটি একদম সাধারণ দাবা খেলাই দেখে।';

  @override
  String get cipherHelpBody2 =>
      'ছোট বার্তা (মোটামুটি ~200 অক্ষর পর্যন্ত) সবচেয়ে নির্ভরযোগ্য – লম্বা বার্তায় বোর্ডের ওপর এলোমেলো পথ আগেভাগেই মাত/স্টেলমেটে শেষ হয়ে যেতে পারে, তখন স্বয়ংক্রিয়ভাবে আবার চেষ্টা করা হয়।';

  @override
  String get cipherHelpWarning =>
      'পাসওয়ার্ড হারালে = বার্তা চিরতরে হারাল। কোনো পুনরুদ্ধার নেই, “পাসওয়ার্ড ভুলে গেছি” বিকল্পও নেই।';

  @override
  String cipherPasswordTooShort(int min) {
    return 'পাসওয়ার্ড খুব ছোট (কমপক্ষে $min অক্ষর)।';
  }

  @override
  String get cipherMovesCopied => 'চালগুলো কপি হয়েছে';

  @override
  String get cipherEncodeIntro =>
      'পাসওয়ার্ড দিয়ে টেক্সট এনক্রিপ্ট করুন – ফলাফলটি একটি সাধারণ দাবা খেলার মতো দেখায়। ছোট বার্তা (মোটামুটি ~200 অক্ষর পর্যন্ত) সবচেয়ে নির্ভরযোগ্যভাবে কাজ করে: লম্বা বার্তায় বোর্ডের ওপর এলোমেলো পথ আগেভাগেই মাত/স্টেলমেটে শেষ হয়ে যেতে পারে।';

  @override
  String get cipherMessageLabel => 'বার্তা';

  @override
  String get passwordLabel => 'পাসওয়ার্ড';

  @override
  String get cipherEncodeButton => 'এনক্রিপ্ট করে দাবা খেলা হিসেবে দেখান';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি অর্ধচাল',
      one: '$countটি অর্ধচাল',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'চাল কপি করুন';

  @override
  String get cipherPlayback => 'প্লেব্যাক:';

  @override
  String cipherLengthOk(int length) {
    return '$length অক্ষর – নির্ভরযোগ্য সীমার মধ্যে।';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length অক্ষর – কাজ করতে পারে, আবার চেষ্টার সম্ভাবনা বাড়ে।';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length অক্ষর – প্রস্তাবিত সীমার অনেক বেশি।';
  }

  @override
  String get cipherNoValidMoves => 'ইনপুটে কোনো বৈধ চাল পাওয়া যায়নি।';

  @override
  String get cipherDecodeIntro =>
      'বার্তাটি ফেরত পেতে চালগুলো (এনক্রিপ্ট ট্যাব থেকে) ও পাসওয়ার্ড পেস্ট করুন।';

  @override
  String get cipherPasteMovesLabel => 'চাল পেস্ট করুন';

  @override
  String get cipherDecodeButton => 'বার্তা ডিক্রিপ্ট করুন';

  @override
  String get cipherDecodedMessage => 'ডিক্রিপ্ট করা বার্তা:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'চাল $ply / $total';
  }

  @override
  String get cipherPause => 'বিরতি';

  @override
  String get cipherPlay => 'চালান';

  @override
  String get cipherStopReset => 'থামান ও রিসেট করুন';

  @override
  String get cipherSpeedFast => 'দ্রুত';

  @override
  String get cipherSpeedNormal => 'স্বাভাবিক';

  @override
  String cipherErrorTooLong(int limit) {
    return 'দৃশ্যমান সাইফারের জন্য বার্তাটি খুব লম্বা (সীমা: $limitটি অর্ধচাল)। অনুগ্রহ করে ছোট বার্তা বা ছোট পাসওয়ার্ড ব্যবহার করুন।';
  }

  @override
  String get cipherErrorTerminal =>
      'এনকোডিংয়ের মাঝপথে সাইফারটি একটি শেষ অবস্থানে (মাত/স্টেলমেট) পৌঁছে গেছে। অনুগ্রহ করে বার্তা বা পাসওয়ার্ড বদলান।';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'ক্রমের এই জায়গায় অবৈধ বা অসম্ভব চাল: “$move”।';
  }

  @override
  String get cipherErrorUnknown => 'সাইফার এনকোডিংয়ে অজানা ত্রুটি।';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'দৃশ্যমান সাইফারের জন্য অনেক বেশি চাল (সীমা: $limitটি অর্ধচাল)।';
  }

  @override
  String get cipherErrorNoHeader =>
      'বৈধ সাইফার চাল-ক্রম নয় (হেডার নেই বা ভুল)।';

  @override
  String get cipherErrorCorrupt =>
      'ক্ষতিগ্রস্ত সাইফার ডেটা (দৈর্ঘ্য হেডারের সঙ্গে মেলে না)।';

  @override
  String get cipherErrorWrongPassword => 'ভুল পাসওয়ার্ড বা ক্ষতিগ্রস্ত ডেটা।';

  @override
  String get connNotConnected => 'এখনও সংযুক্ত নয়';

  @override
  String get connDisconnected => 'সংযোগ বিচ্ছিন্ন';

  @override
  String connChatFriend(String text) {
    return 'বন্ধু:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'আমি:  $text';
  }

  @override
  String get connNotDecryptable => '[ডিক্রিপ্ট করা যায়নি]';

  @override
  String get connConnectedE2e => 'সংযুক্ত ও এন্ড-টু-এন্ড এনক্রিপ্টেড।';

  @override
  String get connConnectedNoKey => 'সংযুক্ত (কোনো কী নেই!)।';

  @override
  String get connCreatingInvite => 'আমন্ত্রণ তৈরি হচ্ছে …';

  @override
  String get connInviteReady => 'আমন্ত্রণ কোড তৈরি। আপনার বন্ধুকে পাঠান।';

  @override
  String get connConnecting => 'সংযোগ হচ্ছে …';

  @override
  String get connKeysExchanged => 'কী বিনিময় হয়েছে, সংযোগ হচ্ছে …';

  @override
  String get connErrorAnswerInvalid => 'ত্রুটি: উত্তর কোড অবৈধ';

  @override
  String get connCreatingAnswer => 'উত্তর তৈরি হচ্ছে …';

  @override
  String get connAnswerReady => 'উত্তর কোড তৈরি। ফেরত পাঠান।';

  @override
  String get connErrorInviteInvalid => 'ত্রুটি: আমন্ত্রণ কোড অবৈধ';

  @override
  String get codeCopied => 'কোড কপি হয়েছে';

  @override
  String get connAbortedMismatch => 'সংযোগ বাতিল – নিরাপত্তা কোড মেলেনি।';

  @override
  String get connTitle => 'অনলাইনে সংযোগ (এনক্রিপ্টেড)';

  @override
  String get connStartChess => 'দাবা শুরু করুন';

  @override
  String get fingerprintCompareTitle => 'নিরাপত্তা কোড মিলিয়ে দেখুন';

  @override
  String get fingerprintCompareBody =>
      'এই কোডটি আপনার বন্ধুকে পড়ে শোনান – সামনাসামনি বা আমন্ত্রণ কোডের চ্যানেল ছাড়া অন্য কোনো চ্যানেলে। কেবল দুই পক্ষই একই কোড দেখলে সংযোগটি ম্যান-ইন-দ্য-মিডল আক্রমণ থেকে নিরাপদ।';

  @override
  String get fingerprintNoMatch => 'মেলে না';

  @override
  String get fingerprintMatch => 'মেলে';

  @override
  String get connRoleIntro =>
      'একজন আমন্ত্রণ জানান, অন্যজন যোগ দেন। কীগুলো কোডের ভেতরেই যায় – হ্যান্ডশেকের পর থেকে সবকিছু এন্ড-টু-এন্ড এনক্রিপ্টেড।';

  @override
  String get connInviteButton => 'আমন্ত্রণ (কোড তৈরি)';

  @override
  String get connJoinButton => 'যোগ দিন (কোড দিন)';

  @override
  String get copyCode => 'কোড কপি করুন';

  @override
  String get connCodeNetworkInfo =>
      'এই কোডে শুধু কী নয়, নেটওয়ার্কের তথ্যও (আপনার ডিভাইসের লোকাল IP ঠিকানাসহ) থাকে, এবং সংযোগ স্থাপনের জন্য এটি Google-এর একটি পাবলিক STUN সার্ভার (stun.l.google.com) ব্যবহার করে। যার সঙ্গে আপনি সত্যিই খেলতে চান, শুধু তার সঙ্গেই এটি শেয়ার করুন।';

  @override
  String get connHostStep1 => '1. এই আমন্ত্রণ কোডটি আপনার বন্ধুকে পাঠান:';

  @override
  String get connHostStep2 => '2. আপনার বন্ধুর উত্তর কোড এখানে পেস্ট করুন:';

  @override
  String get connPasteAnswerHint => 'উত্তর কোড পেস্ট করুন …';

  @override
  String get connConnectButton => 'সংযোগ করুন';

  @override
  String get connGuestStep1 => '1. আপনার বন্ধুর আমন্ত্রণ কোড পেস্ট করুন:';

  @override
  String get connPasteInviteHint => 'আমন্ত্রণ কোড পেস্ট করুন …';

  @override
  String get connCreateAnswerButton => 'উত্তর তৈরি করুন';

  @override
  String get connGuestStep2 => '2. এই উত্তর কোডটি আপনার বন্ধুকে ফেরত পাঠান:';

  @override
  String get connTestChat => 'এনক্রিপ্টেড টেস্ট চ্যাট:';

  @override
  String get messageHint => 'বার্তা …';

  @override
  String get send => 'পাঠান';

  @override
  String get connWireCiphertext =>
      'নেটওয়ার্কে আসলে যা পাঠানো হয়েছে (সাইফারটেক্সট):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'সংযোগ বিচ্ছিন্ন: $reason।';
  }

  @override
  String get onlineOpponentResigned =>
      'আপনার প্রতিপক্ষ হার মেনেছে – আপনি জিতেছেন!';

  @override
  String get onlineConnectionLost => 'প্রতিপক্ষের সঙ্গে সংযোগ হারিয়ে গেছে।';

  @override
  String get onlineResignQuestion => 'হার মানবেন?';

  @override
  String get onlineResignConfirm => 'আপনি কি সত্যিই খেলায় হার মানতে চান?';

  @override
  String get cancel => 'বাতিল';

  @override
  String get onlineResign => 'হার মানুন';

  @override
  String get onlineYouResigned => 'আপনি হার মেনেছেন।';

  @override
  String get back => 'ফিরে যান';

  @override
  String get onlineCheckmateWin => 'কিস্তিমাত – আপনি জিতেছেন!';

  @override
  String get onlineCheckmateLose => 'কিস্তিমাত – আপনি হেরেছেন।';

  @override
  String get onlineDrawResult => 'ড্র।';

  @override
  String get onlineStatusConnectionLost => 'সংযোগ হারিয়ে গেছে';

  @override
  String get onlineYourTurn => 'আপনার চাল';

  @override
  String get onlineOpponentsTurn => 'প্রতিপক্ষের চাল';

  @override
  String get onlineYourTurnCheck => 'আপনার চাল  –  কিস্তি!';

  @override
  String get onlineOpponentsTurnCheck => 'প্রতিপক্ষের চাল  –  কিস্তি!';

  @override
  String onlineTitle(String side) {
    return 'অনলাইন দাবা ($side)';
  }

  @override
  String get onlineRoomTooltip => 'ব্যক্তিগত ঘর (বার্তা ও ফাইল)';

  @override
  String get onlineFooter =>
      'এনক্রিপ্টেড খেলা – প্রতিটি চাল এন্ড-টু-এন্ড এনক্রিপ্টেড হয়ে লাইনে যায়।';

  @override
  String get lineErrorFlood => 'অন্য পক্ষ একসঙ্গে খুব বেশি পাঠাচ্ছে';

  @override
  String get lineErrorUndecryptable => 'একটি বার্তা ডিক্রিপ্ট করা যায়নি';

  @override
  String get lineErrorSendFailed => 'পাঠানো ব্যর্থ হয়েছে';

  @override
  String get roomErrorEvicted => 'মেমরি থেকে সরানো হয়েছে (খুব বেশি ফাইল)';

  @override
  String roomErrorMaxChars(int max) {
    return 'সর্বোচ্চ $max অক্ষর।';
  }

  @override
  String get roomErrorNotSent => 'পাঠানো হয়নি';

  @override
  String get roomErrorMaxFileSize => 'প্রতি ফাইলে সর্বোচ্চ 100 MB।';

  @override
  String get roomErrorTooManyTransfers =>
      'এখন অনেক বেশি ফাইল পাঠানো হচ্ছে – অনুগ্রহ করে সেগুলো পৌঁছানো পর্যন্ত অপেক্ষা করুন।';

  @override
  String get roomErrorTransferAborted => 'স্থানান্তর বাতিল হয়েছে';

  @override
  String get roomErrorCancelled => 'বাতিল করা হয়েছে';

  @override
  String get roomErrorCancelledBySender => 'প্রেরক বাতিল করেছেন';

  @override
  String get roomErrorWrongOrder => 'অংশগুলো ভুল ক্রমে';

  @override
  String get roomErrorCorrupt => 'ক্ষতিগ্রস্ত ডেটা';

  @override
  String get roomErrorWrongLength => 'অংশের দৈর্ঘ্য ভুল';

  @override
  String get roomErrorTornOff => 'স্থানান্তর ছিন্ন হয়েছে';

  @override
  String get roomErrorIncomplete => 'ফাইল অসম্পূর্ণ';

  @override
  String get roomErrorChecksum => 'চেকসাম ভুল – ফাইল বাতিল করা হয়েছে';

  @override
  String voiceFileName(String time) {
    return 'ভয়েস-বার্তা-$time';
  }

  @override
  String get roomFriend => 'বন্ধু';

  @override
  String get roomYou => 'আপনি';

  @override
  String get roomRecordingDiscarded => 'রেকর্ডিং বাতিল করা হয়েছে।';

  @override
  String get roomRecordingDiscardedOffline =>
      'সংযোগ নেই – রেকর্ডিং বাতিল করা হয়েছে।';

  @override
  String get roomNoMicrophone =>
      'মাইক্রোফোন নেই: অনুগ্রহ করে মাইক্রোফোনে অ্যাক্সেসের অনুমতি দিন (ব্রাউজার: ঠিকানার পাশে তালার আইকন)।';

  @override
  String get roomRecordingTooShort =>
      'রেকর্ডিং খুব ছোট বা পড়া যাচ্ছে না – কিছুই পাঠানো হয়নি।';

  @override
  String get roomVoiceNotSent => 'ভয়েস বার্তা পাঠানো হয়নি।';

  @override
  String roomFileTooBig(String name) {
    return '$name: 100 MB-এর বেশি – পাঠানো হয়নি।';
  }

  @override
  String get roomFileNotSent => 'ফাইল পাঠানো হয়নি।';

  @override
  String get roomFileUnreadable => 'ফাইলটি পড়া যায়নি।';

  @override
  String get roomTitle => 'ব্যক্তিগত ঘর';

  @override
  String get roomSubtitle => 'এন্ড-টু-এন্ড এনক্রিপ্টেড · সার্ভার ছাড়া';

  @override
  String get roomSaveFailed => 'সেভ করা সম্ভব নয়।';

  @override
  String get roomEmptyTitle => 'শুধু আপনারা দুজন';

  @override
  String get roomEmptyBody =>
      'বার্তা, ছবি, ভয়েস রেকর্ডিং, PDF ও ভিডিও সরাসরি ডিভাইস থেকে ডিভাইসে যায় – এনক্রিপ্টেড, সার্ভার ছাড়া, অ্যাকাউন্ট ছাড়া। কোথাও কিছুই সংরক্ষিত হয় না: ঘরটি বন্ধ করলেই ইতিহাস মুছে যায়।';

  @override
  String get roomSendFileTooltip => 'ফাইল পাঠান (ছবি, PDF, অডিও, ভিডিও …)';

  @override
  String get roomMessageHint => 'বার্তা';

  @override
  String get roomRecordVoiceTooltip => 'ভয়েস বার্তা রেকর্ড করুন';

  @override
  String get roomDiscardRecordingTooltip => 'রেকর্ডিং বাতিল করুন';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'রেকর্ডিং চলছে, $minutes মিনিট $seconds সেকেন্ড';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'আর $seconds সে.';
  }

  @override
  String get roomRecordingRunning => 'রেকর্ডিং চলছে …';

  @override
  String get roomSendVoiceTooltip => 'ভয়েস বার্তা পাঠান';

  @override
  String roomFileSemantics(String name, String size) {
    return 'ফাইল $name, $size';
  }

  @override
  String get roomDelivered => 'পৌঁছেছে';

  @override
  String get roomSent => 'পাঠানো হয়েছে';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'সেভ করুন';

  @override
  String get roomNoPreview =>
      'কোনো প্রিভিউ নেই (ছবি খুব বড় বা ফরম্যাট অজানা) – দেখতে সেভ করুন।';

  @override
  String get roomImageCannotShow => 'ছবিটি এখানে দেখানো যাচ্ছে না';

  @override
  String get shareMessage =>
      'Honey Badger Chess – কম্পিউটারের বিরুদ্ধে দাবা, দুজনে এক ডিভাইসে, বা অনলাইনে সরাসরি ডিভাইস থেকে ডিভাইসে, অ্যাকাউন্ট ছাড়াই:';

  @override
  String get shareOpenFailed => 'খোলা যায়নি – লিংক কপি করা যায়।';

  @override
  String get shareMenuUnavailable =>
      'শেয়ার মেনু উপলভ্য নয় – লিংক কপি করা যায়।';

  @override
  String get linkCopied => 'লিংক কপি হয়েছে';

  @override
  String get shareTitle => 'Honey Badger Chess শেয়ার করুন';

  @override
  String get shareIntro =>
      'অ্যাপটি বন্ধুদের পাঠান – অথবা তাদের QR কোড স্ক্যান করতে দিন। আপনি ট্যাপ করলেই কেবল বেছে নেওয়া অ্যাপটি খোলে।';

  @override
  String get shareMoreApps => 'আরও অ্যাপ (শেয়ার মেনু)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok ও Telegram-এর নিজস্ব কোনো শেয়ার লিংক নেই। এগুলো ডিভাইসে ইনস্টল থাকলেই কেবল শেয়ার মেনুতে দেখা যায়।';

  @override
  String get copyLink => 'লিংক কপি করুন';

  @override
  String get shareQrHint =>
      'অ্যাপটি খুলতে ফোনের ক্যামেরা দিয়ে স্ক্যান করুন।\nQR কোডটি আপনার ডিভাইসেই তৈরি হয়।';

  @override
  String qrCodeSemantics(String data) {
    return 'QR কোড: $data';
  }

  @override
  String get getOnPhoneTitle => 'ফোনে নিন';

  @override
  String get getOnPhoneHint => 'Android অ্যাপ বা iPhone-এ অ্যাপ হিসেবে';

  @override
  String get androidDownload => 'Android অ্যাপ ডাউনলোড করুন';

  @override
  String get androidInstallHelp =>
      'ফাইলটি খুলুন, তারপর “ইনস্টল করুন”-এ ট্যাপ করুন। Android একবার জিজ্ঞেস করে, ব্রাউজার অ্যাপ ইনস্টল করতে পারবে কি না – Play Store-এর বাইরের অ্যাপের ক্ষেত্রে এটা স্বাভাবিক। কোনো অ্যাকাউন্ট নেই, কোনো বিজ্ঞাপন নেই।';

  @override
  String get androidOld32bit => 'পুরোনো ফোন (32-বিট)? এই সংস্করণটি নিন';

  @override
  String get allVersionsChecksums => 'সব সংস্করণ + চেকসাম (SHA-256)';

  @override
  String get iosHeading => 'iPhone & iPad';

  @override
  String get iosInstallHelp =>
      'এই পেজটি Safari-তে খুলুন → শেয়ার আইকন (তীরসহ বর্গ) → “হোম স্ক্রিনে যোগ করুন”। এরপর অ্যাপটি ঠিকানা বার ছাড়াই সাধারণ অ্যাপের মতো চালু হয়।';

  @override
  String get noDownloadHeading => 'ডাউনলোড ছাড়া (যেকোনো ফোন)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: মেনু ⋮ → “অ্যাপ ইনস্টল করুন” বা “হোম স্ক্রিনে যোগ করুন”।';

  @override
  String get laptopToPhoneHeading => 'ল্যাপটপ থেকে ফোনে';

  @override
  String get scanWithCamera => 'ফোনের ক্যামেরা দিয়ে স্ক্যান করুন:';

  @override
  String qrToAppAddress(String url) {
    return 'অ্যাপের ঠিকানা $url-এর QR কোড';
  }

  @override
  String get legalTitle => 'আইনি তথ্য';

  @override
  String get legalPrivacy => 'গোপনীয়তা নীতি';

  @override
  String get legalImprint => 'প্রকাশকের তথ্য (Impressum)';

  @override
  String get legalLicenses => 'ওপেন-সোর্স লাইসেন্স';

  @override
  String get legalGermanBinding =>
      'এই লেখাটি শুধু জার্মান ভাষায় পাওয়া যায়। আইনগতভাবে জার্মান সংস্করণটিই বাধ্যতামূলক।';

  @override
  String get languageTitle => 'ভাষা';

  @override
  String get languageDevice => 'ডিভাইসের ভাষা';

  @override
  String get languageSearchHint => 'ভাষা খুঁজুন …';

  @override
  String get languageNoMatch => 'কোনো ভাষা পাওয়া যায়নি';

  @override
  String get supportTitle => 'Honey Badger Chess-কে সমর্থন করুন';

  @override
  String get supportBody =>
      'অ্যাপটি বিনামূল্যে এবং বিজ্ঞাপনমুক্ত। অনলাইন খেলা সরাসরি ডিভাইসগুলোর মধ্যে চলে। তবুও যদি কিছু দিতে চান, PayPal-এর মাধ্যমে স্বেচ্ছায় দান করতে পারেন:';

  @override
  String get copyFailedSelectLink =>
      'কপি করা সম্ভব নয় – অনুগ্রহ করে লিংকটি নির্বাচন করুন';

  @override
  String get startVsBadger => 'ব্যাজারের বিরুদ্ধে';

  @override
  String get startVsBadgerHint => 'কম্পিউটারের বিরুদ্ধে · 3টি স্তর';

  @override
  String get startTwoPlayers => 'দুজনে';

  @override
  String get startTwoPlayersHint => 'এক ডিভাইস, পালা করে চাল';

  @override
  String get startOnline => 'অনলাইন – সরাসরি';

  @override
  String get startOnlineHint =>
      'সার্ভার ও অ্যাকাউন্ট ছাড়া, এন্ড-টু-এন্ড এনক্রিপ্টেড';

  @override
  String get startCipherHint => 'টেক্সটকে দাবা খেলায় লুকান';

  @override
  String get startShare => 'শেয়ার';

  @override
  String get startSupport => 'সমর্থন';

  @override
  String get themeDark => 'ডার্ক';

  @override
  String get themeLight => 'লাইট';

  @override
  String get soundOn => 'শব্দ চালু';

  @override
  String get soundOff => 'শব্দ বন্ধ';

  @override
  String get startTagline => 'ধারালো দাবা। সরাসরি ডিভাইস থেকে ডিভাইসে।';

  @override
  String get logoSemantics => 'লোগো: দাবার ঘোড়ার সামনে একটি হানি ব্যাজার';

  @override
  String updateTitel(String version) {
    return 'নতুন সংস্করণ $version পাওয়া যাচ্ছে';
  }

  @override
  String get updateText =>
      'ব্রাউজার ফাইলটি ডাউনলোড করবে। তারপর সেটি খুলে “ইনস্টল”-এ ট্যাপ করুন।';

  @override
  String get updateJetzt => 'এখনই আপডেট করুন';

  @override
  String get updateSpaeter => 'পরে';

  @override
  String get onlineWaitingPeer => 'প্রতিপক্ষের অ্যাপের জন্য অপেক্ষা…';

  @override
  String get onlineStatusUpdateBoth => 'দুজনেই অনুগ্রহ করে অ্যাপ আপডেট করুন';

  @override
  String get onlineUpdateBothTitle => 'অ্যাপের ভিন্ন সংস্করণ';

  @override
  String get onlineUpdateBothBody =>
      'অন্য অ্যাপটির সংস্করণ পুরোনো বা নতুন। ভুল চাল এড়াতে খেলা শুরু হবে না। অনুগ্রহ করে দুজনেই অ্যাপ আপডেট করে আবার সংযোগ করুন।';

  @override
  String get onlineDesync =>
      'দুটি বোর্ড আর মিলছে না। ভুল চাল এড়াতে খেলাটি শেষ করা হয়েছে।';

  @override
  String get onlineMoreActions => 'আরও বিকল্প';

  @override
  String get onlineOfferDraw => 'ড্রয়ের প্রস্তাব দিন';

  @override
  String get onlineDrawOfferPending =>
      'ড্রয়ের প্রস্তাব দেওয়া হয়েছে – উত্তরের অপেক্ষা…';

  @override
  String get onlineDrawOfferTitle => 'ড্রয়ের প্রস্তাব';

  @override
  String get onlineDrawOfferBody =>
      'আপনার প্রতিপক্ষ ড্রয়ের প্রস্তাব দিচ্ছেন। গ্রহণ করবেন?';

  @override
  String get onlineAccept => 'গ্রহণ করুন';

  @override
  String get onlineDecline => 'প্রত্যাখ্যান';

  @override
  String get onlineDrawAgreed => 'ড্রয়ে সম্মতি হয়েছে।';

  @override
  String get onlineDrawDeclined =>
      'আপনার ড্রয়ের প্রস্তাব প্রত্যাখ্যাত হয়েছে।';

  @override
  String get onlineRequestUndo => 'চাল ফেরতের অনুরোধ';

  @override
  String get onlineUndoPending => 'চাল ফেরতের অনুরোধ গেছে – উত্তরের অপেক্ষা…';

  @override
  String get onlineUndoRequestTitle => 'চাল ফেরত';

  @override
  String get onlineUndoRequestBody =>
      'আপনার প্রতিপক্ষ তাঁর শেষ চাল ফেরত নিতে চান। আপনি রাজি?';

  @override
  String get onlineUndoDone => 'চাল ফেরত নেওয়া হয়েছে।';

  @override
  String get onlineUndoDeclined =>
      'আপনার চাল ফেরতের অনুরোধ প্রত্যাখ্যাত হয়েছে।';

  @override
  String get onlineOfferExpired => 'প্রস্তাবটি আর বৈধ নয়।';

  @override
  String get promotionTitle => 'পদোন্নতি: …';

  @override
  String get aiColorChoice => 'রং বাছুন';

  @override
  String get aiColorWhite => 'সাদা নিয়ে খেলুন';

  @override
  String get aiColorBlack => 'কালো নিয়ে খেলুন';

  @override
  String get aiColorRandom => 'এলোমেলো রং';

  @override
  String gameYouPlayBlack(String level) {
    return 'আপনি কালো নিয়ে খেলছেন (নিচে) · স্তর: $level';
  }

  @override
  String get shareCode => 'কোড শেয়ার করুন';

  @override
  String announceMove(String piece, String square) {
    return '$piece যায় $square-এ';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece $square-এ কাটে';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: ছোট ক্যাসলিং';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: বড় ক্যাসলিং';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, পদোন্নতি: $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move। কিস্তি!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move। কিস্তিমাত।';
  }

  @override
  String announceStalemate(String move) {
    return '$move। স্টেলমেট – ড্র।';
  }

  @override
  String get connHelpTitle => 'কীভাবে সংযোগ করবেন';

  @override
  String get connHelpStep1 =>
      '1. একজন আমন্ত্রণ জানিয়ে নিজের আমন্ত্রণ কোড অন্যজনকে পাঠান, যেমন শেয়ার বা কপি করে।';

  @override
  String get connHelpStep2 =>
      '2. অন্যজন যোগ দিয়ে কোডটি পেস্ট করেন এবং উত্তর কোড ফেরত পাঠান।';

  @override
  String get connHelpStep3 =>
      '3. আমন্ত্রণকারী উত্তর কোডটি পেস্ট করে সংযোগ করেন।';

  @override
  String get connHelpStep4 =>
      '4. দুজনেই নিরাপত্তা কোড মিলিয়ে দেখুন, সবচেয়ে ভালো ফোনে বা সামনাসামনি। কোড একই হলেই কেবল নিশ্চিত করুন।';

  @override
  String get connHelpNetwork =>
      'জেনে রাখুন: সংযোগ স্থাপনের জন্য অ্যাপটি Google-এর STUN পরিষেবা ব্যবহার করে। এটি আপনাদের IP ঠিকানা দেখতে পায়, কিন্তু চাল বা বার্তা দেখতে পায় না। কিছু নেটওয়ার্কে (যেমন অফিস বা মোবাইল নেটওয়ার্কে) সংযোগ হয় না; তখন প্রায়ই অন্য নেটওয়ার্ক কাজে দেয়, যেমন মোবাইল ডেটার বদলে Wi-Fi।';

  @override
  String get close => 'বন্ধ করুন';
}
