// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get onboardingSkip => 'छोड़ें';

  @override
  String get onboardingNext => 'आगे';

  @override
  String get onboardingStart => 'चलिए शुरू करें';

  @override
  String get onboarding1Title => 'दाँतों वाला शतरंज';

  @override
  String get onboarding1Body =>
      'बिज्जू (कंप्यूटर) के ख़िलाफ़ खेलें या दो लोग एक डिवाइस पर – ऊपर से सपाट दृश्य में या टेबल दृश्य में।';

  @override
  String get onboarding2Title => 'सीधे डिवाइस से डिवाइस तक';

  @override
  String get onboarding2Body =>
      'ऑनलाइन बाज़ी और निजी कमरा सीधे दो डिवाइस के बीच चलते हैं (WebRTC, एंड-टू-एंड एन्क्रिप्टेड) – न सर्वर, न खाता। आप एक कोड का आदान-प्रदान करते हैं और एक छोटे सुरक्षा कोड की पुष्टि करते हैं। इसके बाद चालें, संदेश, तस्वीरें, PDF, ऑडियो और वीडियो सिर्फ़ आप दोनों के बीच आते-जाते हैं।';

  @override
  String get onboarding3Title => 'बाज़ी में गुप्त संदेश';

  @override
  String get onboarding3Body =>
      'किसी संदेश को पासवर्ड की मदद से बिलकुल सामान्य शतरंज की बाज़ी में बदला जा सकता है – चालें ही संदेश हैं। यह भी मैसेंजर नहीं है: चालों का क्रम आपको ख़ुद आगे भेजना होगा।';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'सफ़ेद';

  @override
  String get sideBlack => 'काला';

  @override
  String get newGame => 'नई बाज़ी';

  @override
  String get backToMenu => 'मेन्यू पर जाएँ';

  @override
  String get gameOverTitle => 'बाज़ी ख़त्म';

  @override
  String checkmateWins(String winner) {
    return 'शहमात! $winner जीता।';
  }

  @override
  String get resultStalemate => 'स्टेलमेट – ड्रॉ।';

  @override
  String get resultThreefold => 'स्थिति तीन बार दोहराने से ड्रॉ।';

  @override
  String get resultInsufficientMaterial => 'ड्रॉ – पर्याप्त मोहरे नहीं।';

  @override
  String get resultDraw => 'ड्रॉ।';

  @override
  String get statusCheckmate => 'शहमात';

  @override
  String get statusDraw => 'ड्रॉ';

  @override
  String get statusComputerThinking => 'कंप्यूटर सोच रहा है …';

  @override
  String statusToMove(String side) {
    return '$side की चाल';
  }

  @override
  String statusToMoveCheck(String side) {
    return '$side की चाल  –  शह!';
  }

  @override
  String get boardViewTop => 'ऊपर से दृश्य';

  @override
  String get boardViewTable => 'टेबल दृश्य';

  @override
  String get undoMove => 'चाल वापस लें';

  @override
  String get difficulty => 'कठिनाई';

  @override
  String get difficultyEasy => 'आसान';

  @override
  String get difficultyMedium => 'मध्यम';

  @override
  String get difficultyHard => 'कठिन';

  @override
  String gameYouPlayWhite(String level) {
    return 'आप सफ़ेद से खेल रहे हैं (नीचे) · स्तर: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'एक डिवाइस पर दो खिलाड़ियों की बाज़ी';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'सफ़ेद राजा',
      'queen': 'सफ़ेद वज़ीर',
      'rook': 'सफ़ेद हाथी',
      'bishop': 'सफ़ेद ऊँट',
      'knight': 'सफ़ेद घोड़ा',
      'pawn': 'सफ़ेद प्यादा',
      'other': 'सफ़ेद मोहरा',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'काला राजा',
      'queen': 'काला वज़ीर',
      'rook': 'काला हाथी',
      'bishop': 'काला ऊँट',
      'knight': 'काला घोड़ा',
      'pawn': 'काला प्यादा',
      'other': 'काला मोहरा',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'ख़ाली';

  @override
  String get squareSelected => 'चुना गया';

  @override
  String get squareMovePossible => 'चाल संभव';

  @override
  String get squareCapturePossible => 'मारना संभव';

  @override
  String get squareLastMove => 'पिछली चाल';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'बोर्ड बाईं ओर घुमाएँ';

  @override
  String get boardRotateReset => 'बोर्ड सीधा करें';

  @override
  String get boardRotateRight => 'बोर्ड दाईं ओर घुमाएँ';

  @override
  String get cipherTitle => 'गुप्त संदेश';

  @override
  String get cipherHelpTooltip => 'यह क्या है?';

  @override
  String get cipherTabEncode => 'एन्क्रिप्ट';

  @override
  String get cipherTabDecode => 'डिक्रिप्ट';

  @override
  String get cipherHelpTitle => 'चालें ही संदेश हैं';

  @override
  String get cipherHelpBody1 =>
      'यह मैसेंजर नहीं है। यहाँ न सर्वर हैं, न डिलीवरी, न संपर्क – बस चालों का एक क्रम, जिसे आप ख़ुद कॉपी करते हैं और किसी भी तरह दूसरे व्यक्ति तक पहुँचाते हैं (चैट, ईमेल, काग़ज़ की पर्ची, जैसे भी आप चाहें)। जो पासवर्ड जाने बिना चालें देखता है, उसे सिर्फ़ एक बिलकुल सामान्य शतरंज की बाज़ी दिखती है।';

  @override
  String get cipherHelpBody2 =>
      'छोटे संदेश (मोटे तौर पर ~200 अक्षरों तक) सबसे भरोसेमंद हैं – लंबे संदेशों में बोर्ड पर यादृच्छिक रास्ता समय से पहले मात/स्टेलमेट पर ख़त्म हो सकता है, और तब अपने-आप दोबारा कोशिश की जाती है।';

  @override
  String get cipherHelpWarning =>
      'पासवर्ड खोया = संदेश हमेशा के लिए खोया। कोई रिकवरी नहीं, “पासवर्ड भूल गए” का कोई विकल्प नहीं।';

  @override
  String cipherPasswordTooShort(int min) {
    return 'पासवर्ड बहुत छोटा है (कम से कम $min अक्षर)।';
  }

  @override
  String get cipherMovesCopied => 'चालें कॉपी हो गईं';

  @override
  String get cipherEncodeIntro =>
      'टेक्स्ट को पासवर्ड से एन्क्रिप्ट करें – नतीजा एक सामान्य शतरंज की बाज़ी जैसा दिखता है। छोटे संदेश (मोटे तौर पर ~200 अक्षरों तक) सबसे भरोसेमंद तरीक़े से काम करते हैं: लंबे संदेशों में बोर्ड पर यादृच्छिक रास्ता समय से पहले मात/स्टेलमेट पर ख़त्म हो सकता है।';

  @override
  String get cipherMessageLabel => 'संदेश';

  @override
  String get passwordLabel => 'पासवर्ड';

  @override
  String get cipherEncodeButton => 'एन्क्रिप्ट कर बाज़ी के रूप में दिखाएँ';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आधी चालें',
      one: '$count आधी चाल',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'चालें कॉपी करें';

  @override
  String get cipherPlayback => 'प्लेबैक:';

  @override
  String cipherLengthOk(int length) {
    return '$length अक्षर – भरोसेमंद सीमा में।';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length अक्षर – काम कर सकता है, दोबारा कोशिश की संभावना बढ़ जाती है।';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length अक्षर – सुझाई गई सीमा से काफ़ी ज़्यादा।';
  }

  @override
  String get cipherNoValidMoves => 'इनपुट में कोई मान्य चाल नहीं मिली।';

  @override
  String get cipherDecodeIntro =>
      'संदेश वापस पाने के लिए चालें (एन्क्रिप्ट टैब से) और पासवर्ड पेस्ट करें।';

  @override
  String get cipherPasteMovesLabel => 'चालें पेस्ट करें';

  @override
  String get cipherDecodeButton => 'संदेश डिक्रिप्ट करें';

  @override
  String get cipherDecodedMessage => 'डिक्रिप्ट किया गया संदेश:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'चाल $ply / $total';
  }

  @override
  String get cipherPause => 'रोकें';

  @override
  String get cipherPlay => 'चलाएँ';

  @override
  String get cipherStopReset => 'बंद करें और रीसेट';

  @override
  String get cipherSpeedFast => 'तेज़';

  @override
  String get cipherSpeedNormal => 'सामान्य';

  @override
  String cipherErrorTooLong(int limit) {
    return 'दृश्य सिफ़र के लिए संदेश बहुत लंबा है (सीमा: $limit आधी चालें)। कृपया छोटा संदेश या छोटा पासवर्ड इस्तेमाल करें।';
  }

  @override
  String get cipherErrorTerminal =>
      'एन्कोडिंग के बीच में सिफ़र एक अंतिम स्थिति (मात/स्टेलमेट) में पहुँच गया। कृपया संदेश या पासवर्ड बदलें।';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'क्रम में इस जगह अमान्य या असंभव चाल: “$move”।';
  }

  @override
  String get cipherErrorUnknown => 'सिफ़र एन्कोडिंग में अज्ञात त्रुटि।';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'दृश्य सिफ़र के लिए बहुत ज़्यादा चालें (सीमा: $limit आधी चालें)।';
  }

  @override
  String get cipherErrorNoHeader =>
      'सिफ़र का मान्य चाल-क्रम नहीं (हेडर मौजूद नहीं या ग़लत)।';

  @override
  String get cipherErrorCorrupt =>
      'ख़राब सिफ़र डेटा (लंबाई हेडर से मेल नहीं खाती)।';

  @override
  String get cipherErrorWrongPassword => 'ग़लत पासवर्ड या ख़राब डेटा।';

  @override
  String get connNotConnected => 'अभी कनेक्ट नहीं है';

  @override
  String get connDisconnected => 'कनेक्शन टूट गया';

  @override
  String connChatFriend(String text) {
    return 'दोस्त:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'मैं:  $text';
  }

  @override
  String get connNotDecryptable => '[डिक्रिप्ट नहीं हो सका]';

  @override
  String get connConnectedE2e => 'कनेक्ट और एंड-टू-एंड एन्क्रिप्टेड।';

  @override
  String get connConnectedNoKey => 'कनेक्ट (कोई कुंजी नहीं!)।';

  @override
  String get connCreatingInvite => 'आमंत्रण बनाया जा रहा है …';

  @override
  String get connInviteReady =>
      'आमंत्रण कोड तैयार है। इसे अपने दोस्त को भेजें।';

  @override
  String get connConnecting => 'कनेक्ट हो रहा है …';

  @override
  String get connKeysExchanged =>
      'कुंजियों का आदान-प्रदान हुआ, कनेक्ट हो रहा है …';

  @override
  String get connErrorAnswerInvalid => 'त्रुटि: जवाब कोड अमान्य';

  @override
  String get connCreatingAnswer => 'जवाब बनाया जा रहा है …';

  @override
  String get connAnswerReady => 'जवाब कोड तैयार है। इसे वापस भेजें।';

  @override
  String get connErrorInviteInvalid => 'त्रुटि: आमंत्रण कोड अमान्य';

  @override
  String get codeCopied => 'कोड कॉपी हो गया';

  @override
  String get connAbortedMismatch => 'कनेक्शन रद्द – सुरक्षा कोड मेल नहीं खाया।';

  @override
  String get connTitle => 'ऑनलाइन कनेक्ट (एन्क्रिप्टेड)';

  @override
  String get connStartChess => 'शतरंज शुरू करें';

  @override
  String get fingerprintCompareTitle => 'सुरक्षा कोड की तुलना करें';

  @override
  String get fingerprintCompareBody =>
      'यह कोड अपने दोस्त को पढ़कर सुनाएँ – आमने-सामने या आमंत्रण कोड वाले माध्यम के अलावा किसी दूसरे माध्यम से। सिर्फ़ तभी, जब दोनों तरफ़ एक ही कोड दिखे, कनेक्शन बीच के व्यक्ति (मैन-इन-द-मिडल) से सुरक्षित है।';

  @override
  String get fingerprintNoMatch => 'मेल नहीं खाता';

  @override
  String get fingerprintMatch => 'मेल खाता है';

  @override
  String get connRoleIntro =>
      'एक व्यक्ति आमंत्रित करता है, दूसरा जुड़ता है। कुंजियाँ कोड के अंदर जाती हैं – हैंडशेक से आगे सब कुछ एंड-टू-एंड एन्क्रिप्टेड है।';

  @override
  String get connInviteButton => 'आमंत्रित करें (कोड बनाएँ)';

  @override
  String get connJoinButton => 'जुड़ें (कोड डालें)';

  @override
  String get copyCode => 'कोड कॉपी करें';

  @override
  String get connCodeNetworkInfo =>
      'इस कोड में सिर्फ़ कुंजी ही नहीं, बल्कि नेटवर्क की जानकारी (आपके डिवाइस के लोकल IP पते सहित) भी होती है, और कनेक्शन बनाने के लिए यह Google का एक सार्वजनिक STUN सर्वर (stun.l.google.com) इस्तेमाल करता है। इसे सिर्फ़ उसी व्यक्ति के साथ शेयर करें जिसके साथ आप सच में खेलना चाहते हैं।';

  @override
  String get connHostStep1 => '1. यह आमंत्रण कोड अपने दोस्त को भेजें:';

  @override
  String get connHostStep2 => '2. अपने दोस्त का जवाब कोड यहाँ पेस्ट करें:';

  @override
  String get connPasteAnswerHint => 'जवाब कोड पेस्ट करें …';

  @override
  String get connConnectButton => 'कनेक्ट करें';

  @override
  String get connGuestStep1 => '1. अपने दोस्त का आमंत्रण कोड पेस्ट करें:';

  @override
  String get connPasteInviteHint => 'आमंत्रण कोड पेस्ट करें …';

  @override
  String get connCreateAnswerButton => 'जवाब बनाएँ';

  @override
  String get connGuestStep2 => '2. यह जवाब कोड अपने दोस्त को वापस भेजें:';

  @override
  String get connTestChat => 'एन्क्रिप्टेड टेस्ट चैट:';

  @override
  String get messageHint => 'संदेश …';

  @override
  String get send => 'भेजें';

  @override
  String get connWireCiphertext =>
      'यही है जो सच में लाइन पर गया (सिफ़र टेक्स्ट):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'कनेक्शन टूट गया: $reason।';
  }

  @override
  String get onlineOpponentResigned =>
      'आपके प्रतिद्वंद्वी ने हार मान ली – आप जीत गए!';

  @override
  String get onlineConnectionLost => 'प्रतिद्वंद्वी से कनेक्शन टूट गया।';

  @override
  String get onlineResignQuestion => 'हार मानें?';

  @override
  String get onlineResignConfirm =>
      'क्या आप सच में बाज़ी छोड़कर हार मानना चाहते हैं?';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get onlineResign => 'हार मानें';

  @override
  String get onlineYouResigned => 'आपने हार मान ली।';

  @override
  String get back => 'वापस';

  @override
  String get onlineCheckmateWin => 'शहमात – आप जीत गए!';

  @override
  String get onlineCheckmateLose => 'शहमात – आप हार गए।';

  @override
  String get onlineDrawResult => 'ड्रॉ।';

  @override
  String get onlineStatusConnectionLost => 'कनेक्शन टूट गया';

  @override
  String get onlineYourTurn => 'आपकी चाल';

  @override
  String get onlineOpponentsTurn => 'प्रतिद्वंद्वी की चाल';

  @override
  String get onlineYourTurnCheck => 'आपकी चाल  –  शह!';

  @override
  String get onlineOpponentsTurnCheck => 'प्रतिद्वंद्वी की चाल  –  शह!';

  @override
  String onlineTitle(String side) {
    return 'ऑनलाइन शतरंज ($side)';
  }

  @override
  String get onlineRoomTooltip => 'निजी कमरा (संदेश और फ़ाइलें)';

  @override
  String get onlineFooter =>
      'एन्क्रिप्टेड बाज़ी – हर चाल एंड-टू-एंड एन्क्रिप्टेड होकर लाइन पर जाती है।';

  @override
  String get lineErrorFlood =>
      'दूसरी तरफ़ से एक साथ बहुत ज़्यादा भेजा जा रहा है';

  @override
  String get lineErrorUndecryptable => 'एक संदेश डिक्रिप्ट नहीं हो सका';

  @override
  String get lineErrorSendFailed => 'भेजना विफल रहा';

  @override
  String get roomErrorEvicted => 'मेमोरी से हटाया गया (बहुत ज़्यादा फ़ाइलें)';

  @override
  String roomErrorMaxChars(int max) {
    return 'अधिकतम $max अक्षर।';
  }

  @override
  String get roomErrorNotSent => 'नहीं भेजा गया';

  @override
  String get roomErrorMaxFileSize => 'प्रति फ़ाइल अधिकतम 100 MB।';

  @override
  String get roomErrorTooManyTransfers =>
      'अभी बहुत ज़्यादा फ़ाइलें भेजी जा रही हैं – कृपया उनके पहुँचने तक इंतज़ार करें।';

  @override
  String get roomErrorTransferAborted => 'ट्रांसफ़र रद्द';

  @override
  String get roomErrorCancelled => 'रद्द किया गया';

  @override
  String get roomErrorCancelledBySender => 'भेजने वाले ने रद्द किया';

  @override
  String get roomErrorWrongOrder => 'हिस्से ग़लत क्रम में';

  @override
  String get roomErrorCorrupt => 'ख़राब डेटा';

  @override
  String get roomErrorWrongLength => 'हिस्से की लंबाई ग़लत है';

  @override
  String get roomErrorTornOff => 'ट्रांसफ़र टूट गया';

  @override
  String get roomErrorIncomplete => 'फ़ाइल अधूरी है';

  @override
  String get roomErrorChecksum => 'चेकसम ग़लत – फ़ाइल हटा दी गई';

  @override
  String voiceFileName(String time) {
    return 'वॉइस-संदेश-$time';
  }

  @override
  String get roomFriend => 'दोस्त';

  @override
  String get roomYou => 'आप';

  @override
  String get roomRecordingDiscarded => 'रिकॉर्डिंग हटा दी गई।';

  @override
  String get roomRecordingDiscardedOffline =>
      'कनेक्शन नहीं – रिकॉर्डिंग हटा दी गई।';

  @override
  String get roomNoMicrophone =>
      'माइक्रोफ़ोन नहीं: कृपया माइक्रोफ़ोन तक पहुँच की अनुमति दें (ब्राउज़र: पते के पास ताले का आइकन)।';

  @override
  String get roomRecordingTooShort =>
      'रिकॉर्डिंग बहुत छोटी है या पढ़ी नहीं जा सकती – कुछ नहीं भेजा गया।';

  @override
  String get roomVoiceNotSent => 'वॉइस संदेश नहीं भेजा गया।';

  @override
  String roomFileTooBig(String name) {
    return '$name: 100 MB से बड़ी – नहीं भेजी गई।';
  }

  @override
  String get roomFileNotSent => 'फ़ाइल नहीं भेजी गई।';

  @override
  String get roomFileUnreadable => 'फ़ाइल पढ़ी नहीं जा सकी।';

  @override
  String get roomTitle => 'निजी कमरा';

  @override
  String get roomSubtitle => 'एंड-टू-एंड एन्क्रिप्टेड · बिना सर्वर';

  @override
  String get roomSaveFailed => 'सेव करना संभव नहीं।';

  @override
  String get roomEmptyTitle => 'सिर्फ़ आप दोनों';

  @override
  String get roomEmptyBody =>
      'संदेश, तस्वीरें, वॉइस रिकॉर्डिंग, PDF और वीडियो सीधे डिवाइस से डिवाइस तक जाते हैं – एन्क्रिप्टेड, बिना सर्वर, बिना खाते। कुछ भी कहीं सेव नहीं होता: जैसे ही आप कमरा बंद करते हैं, इतिहास मिट जाता है।';

  @override
  String get roomSendFileTooltip =>
      'फ़ाइल भेजें (तस्वीर, PDF, ऑडियो, वीडियो …)';

  @override
  String get roomMessageHint => 'संदेश';

  @override
  String get roomRecordVoiceTooltip => 'वॉइस संदेश रिकॉर्ड करें';

  @override
  String get roomDiscardRecordingTooltip => 'रिकॉर्डिंग हटाएँ';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'रिकॉर्डिंग चल रही है, $minutes मिनट $seconds सेकंड';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return '$seconds सेकंड बाक़ी';
  }

  @override
  String get roomRecordingRunning => 'रिकॉर्डिंग चल रही है …';

  @override
  String get roomSendVoiceTooltip => 'वॉइस संदेश भेजें';

  @override
  String roomFileSemantics(String name, String size) {
    return 'फ़ाइल $name, $size';
  }

  @override
  String get roomDelivered => 'पहुँच गया';

  @override
  String get roomSent => 'भेजा गया';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'सेव करें';

  @override
  String get roomNoPreview =>
      'कोई पूर्वावलोकन नहीं (तस्वीर बहुत बड़ी है या फ़ॉर्मैट अज्ञात है) – देखने के लिए सेव करें।';

  @override
  String get roomImageCannotShow => 'तस्वीर यहाँ नहीं दिखाई जा सकती';

  @override
  String get shareMessage =>
      'Honey Badger Chess – कंप्यूटर के ख़िलाफ़ शतरंज, दो लोग एक डिवाइस पर, या ऑनलाइन सीधे डिवाइस से डिवाइस तक, बिना खाते के:';

  @override
  String get shareOpenFailed =>
      'खोला नहीं जा सका – लिंक कॉपी करना काम करता है।';

  @override
  String get shareMenuUnavailable =>
      'शेयर मेन्यू उपलब्ध नहीं – लिंक कॉपी करना काम करता है।';

  @override
  String get linkCopied => 'लिंक कॉपी हो गया';

  @override
  String get shareTitle => 'Honey Badger Chess शेयर करें';

  @override
  String get shareIntro =>
      'ऐप दोस्तों को भेजें – या उन्हें QR कोड स्कैन करने दें। चुना गया ऐप तभी खुलता है जब आप टैप करते हैं।';

  @override
  String get shareMoreApps => 'और ऐप (शेयर मेन्यू)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok और Telegram का अपना कोई शेयर लिंक नहीं है। ये शेयर मेन्यू में तभी दिखते हैं जब ये डिवाइस पर इंस्टॉल हों।';

  @override
  String get copyLink => 'लिंक कॉपी करें';

  @override
  String get shareQrHint =>
      'ऐप खोलने के लिए फ़ोन के कैमरे से स्कैन करें।\nQR कोड आपके डिवाइस पर ही बनता है।';

  @override
  String qrCodeSemantics(String data) {
    return 'QR कोड: $data';
  }

  @override
  String get getOnPhoneTitle => 'फ़ोन पर पाएँ';

  @override
  String get getOnPhoneHint => 'Android ऐप या iPhone पर ऐप के रूप में';

  @override
  String get androidDownload => 'Android ऐप डाउनलोड करें';

  @override
  String get androidInstallHelp =>
      'फ़ाइल खोलें, फिर “इंस्टॉल करें” पर टैप करें। Android एक बार पूछता है कि क्या ब्राउज़र ऐप इंस्टॉल कर सकता है – Play Store के बाहर के ऐप के लिए यह सामान्य है। न खाता, न विज्ञापन।';

  @override
  String get androidOld32bit => 'पुराना फ़ोन (32-बिट)? यह वर्शन इस्तेमाल करें';

  @override
  String get allVersionsChecksums => 'सभी वर्शन + चेकसम (SHA-256)';

  @override
  String get iosHeading => 'iPhone & iPad';

  @override
  String get iosInstallHelp =>
      'यह पेज Safari में खोलें → शेयर आइकन (तीर वाला चौकोर) → “होम स्क्रीन पर जोड़ें”। इसके बाद ऐप बिना एड्रेस बार के एक सामान्य ऐप की तरह खुलता है।';

  @override
  String get noDownloadHeading => 'बिना डाउनलोड (कोई भी फ़ोन)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: मेन्यू ⋮ → “ऐप्लिकेशन इंस्टॉल करें” या “होम स्क्रीन पर जोड़ें”।';

  @override
  String get laptopToPhoneHeading => 'लैपटॉप से फ़ोन पर';

  @override
  String get scanWithCamera => 'फ़ोन के कैमरे से स्कैन करें:';

  @override
  String qrToAppAddress(String url) {
    return 'ऐप के पते $url का QR कोड';
  }

  @override
  String get legalTitle => 'कानूनी';

  @override
  String get legalPrivacy => 'निजता नीति';

  @override
  String get legalImprint => 'प्रकाशक जानकारी (Impressum)';

  @override
  String get legalLicenses => 'ओपन-सोर्स लाइसेंस';

  @override
  String get legalGermanBinding =>
      'यह टेक्स्ट सिर्फ़ जर्मन में उपलब्ध है। कानूनी रूप से जर्मन संस्करण ही बाध्यकारी है।';

  @override
  String get languageTitle => 'भाषा';

  @override
  String get languageDevice => 'डिवाइस की भाषा';

  @override
  String get languageSearchHint => 'भाषा खोजें …';

  @override
  String get languageNoMatch => 'कोई भाषा नहीं मिली';

  @override
  String get supportTitle => 'Honey Badger Chess का समर्थन करें';

  @override
  String get supportBody =>
      'यह ऐप मुफ़्त है और इसमें विज्ञापन नहीं हैं। ऑनलाइन बाज़ियाँ सीधे डिवाइस के बीच चलती हैं। अगर आप फिर भी कुछ देना चाहें, तो PayPal के ज़रिए स्वैच्छिक दान कर सकते हैं:';

  @override
  String get copyFailedSelectLink => 'कॉपी संभव नहीं – कृपया लिंक चुनें';

  @override
  String get startVsBadger => 'बिज्जू के ख़िलाफ़';

  @override
  String get startVsBadgerHint => 'कंप्यूटर के ख़िलाफ़ · 3 स्तर';

  @override
  String get startTwoPlayers => 'दो खिलाड़ी';

  @override
  String get startTwoPlayersHint => 'एक डिवाइस, बारी-बारी से चालें';

  @override
  String get startOnline => 'ऑनलाइन – सीधे';

  @override
  String get startOnlineHint =>
      'बिना सर्वर और खाते के, एंड-टू-एंड एन्क्रिप्टेड';

  @override
  String get startCipherHint => 'टेक्स्ट को शतरंज बाज़ी में छिपाएँ';

  @override
  String get startShare => 'शेयर करें';

  @override
  String get startSupport => 'समर्थन';

  @override
  String get themeDark => 'डार्क';

  @override
  String get themeLight => 'लाइट';

  @override
  String get soundOn => 'आवाज़ चालू';

  @override
  String get soundOff => 'आवाज़ बंद';

  @override
  String get startTagline => 'दाँतों वाला शतरंज। सीधे डिवाइस से डिवाइस तक।';

  @override
  String get logoSemantics => 'लोगो: शतरंज के घोड़े के सामने हनी बैजर (बिज्जू)';

  @override
  String updateTitel(String version) {
    return 'नया संस्करण $version उपलब्ध है';
  }

  @override
  String get updateText =>
      'ब्राउज़र फ़ाइल डाउनलोड करेगा। फिर उसे खोलें और “इंस्टॉल करें” पर टैप करें।';

  @override
  String get updateJetzt => 'अभी अपडेट करें';

  @override
  String get updateSpaeter => 'बाद में';

  @override
  String get onlineWaitingPeer => 'प्रतिद्वंद्वी के ऐप का इंतज़ार …';

  @override
  String get onlineStatusUpdateBoth => 'कृपया दोनों ऐप अपडेट करें';

  @override
  String get onlineUpdateBothTitle => 'अलग-अलग ऐप संस्करण';

  @override
  String get onlineUpdateBothBody =>
      'दूसरे ऐप का संस्करण पुराना या नया है। गलत चालें न हों, इसलिए बाज़ी नहीं खेली जाएगी। कृपया दोनों खिलाड़ी ऐप अपडेट करें और फिर से कनेक्ट करें।';

  @override
  String get onlineDesync =>
      'दोनों बोर्ड अब मेल नहीं खाते। गलत चालें न हों, इसलिए बाज़ी समाप्त कर दी गई।';

  @override
  String get onlineMoreActions => 'और विकल्प';

  @override
  String get onlineOfferDraw => 'ड्रॉ की पेशकश करें';

  @override
  String get onlineDrawOfferPending => 'ड्रॉ की पेशकश की – जवाब का इंतज़ार …';

  @override
  String get onlineDrawOfferTitle => 'ड्रॉ की पेशकश';

  @override
  String get onlineDrawOfferBody =>
      'आपके प्रतिद्वंद्वी ड्रॉ की पेशकश कर रहे हैं। स्वीकार करें?';

  @override
  String get onlineAccept => 'स्वीकार करें';

  @override
  String get onlineDecline => 'अस्वीकार करें';

  @override
  String get onlineDrawAgreed => 'ड्रॉ पर सहमति हुई।';

  @override
  String get onlineDrawDeclined => 'आपकी ड्रॉ की पेशकश अस्वीकार कर दी गई।';

  @override
  String get onlineRequestUndo => 'चाल वापसी का अनुरोध करें';

  @override
  String get onlineUndoPending => 'अनुरोध भेजा – जवाब का इंतज़ार …';

  @override
  String get onlineUndoRequestTitle => 'चाल वापसी का अनुरोध';

  @override
  String get onlineUndoRequestBody =>
      'आपके प्रतिद्वंद्वी अपनी पिछली चाल वापस लेना चाहते हैं। क्या आप सहमत हैं?';

  @override
  String get onlineUndoDone => 'चाल वापस ली गई।';

  @override
  String get onlineUndoDeclined =>
      'चाल वापस लेने का आपका अनुरोध अस्वीकार कर दिया गया।';

  @override
  String get onlineOfferExpired => 'यह पेशकश अब मान्य नहीं है।';

  @override
  String get promotionTitle => 'प्यादे को बदलें …';

  @override
  String get aiColorChoice => 'रंग चुनें';

  @override
  String get aiColorWhite => 'सफ़ेद से खेलें';

  @override
  String get aiColorBlack => 'काले से खेलें';

  @override
  String get aiColorRandom => 'यादृच्छिक रंग';

  @override
  String gameYouPlayBlack(String level) {
    return 'आप काले से खेल रहे हैं (नीचे) · स्तर: $level';
  }

  @override
  String get shareCode => 'कोड शेयर करें';

  @override
  String announceMove(String piece, String square) {
    return '$piece $square पर';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece $square पर मारता है';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: छोटी कैसलिंग';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: लंबी कैसलिंग';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, प्रमोशन: $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move। शह!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move। शहमात।';
  }

  @override
  String announceStalemate(String move) {
    return '$move। स्टेलमेट – ड्रॉ।';
  }

  @override
  String get connHelpTitle => 'कनेक्ट कैसे करें';

  @override
  String get connHelpStep1 =>
      '1. एक व्यक्ति आमंत्रित करता है और अपना आमंत्रण कोड दूसरे को भेजता है, जैसे शेयर या कॉपी करके।';

  @override
  String get connHelpStep2 =>
      '2. दूसरा व्यक्ति जुड़ता है, कोड पेस्ट करता है और जवाब कोड वापस भेजता है।';

  @override
  String get connHelpStep3 =>
      '3. आमंत्रित करने वाला व्यक्ति जवाब कोड पेस्ट करता है और कनेक्ट करता है।';

  @override
  String get connHelpStep4 =>
      '4. दोनों सुरक्षा कोड की तुलना करें, बेहतर है फ़ोन पर या आमने-सामने। केवल तभी पुष्टि करें जब वह एक जैसा हो।';

  @override
  String get connHelpNetwork =>
      'जानना अच्छा है: कनेक्शन बनाने के लिए ऐप Google की STUN सेवा का उपयोग करता है। यह आपके IP पते देखती है, लेकिन चालें या संदेश नहीं। कुछ नेटवर्क (जैसे कंपनी या मोबाइल नेटवर्क) में कनेक्शन नहीं बन पाता; तब अक्सर कोई दूसरा नेटवर्क मदद करता है, जैसे मोबाइल डेटा के बजाय वाई-फ़ाई।';

  @override
  String get close => 'बंद करें';
}
