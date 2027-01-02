// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get onboardingSkip => 'Laktawan';

  @override
  String get onboardingNext => 'Susunod';

  @override
  String get onboardingStart => 'Tara na';

  @override
  String get onboarding1Title => 'Chess na may kagat';

  @override
  String get onboarding1Body =>
      'Kalabanin ang Badger (ang computer) o maglaro nang dalawahan sa iisang device – patag mula sa itaas o bilang table view.';

  @override
  String get onboarding2Title => 'Diretso, device sa device';

  @override
  String get onboarding2Body =>
      'Ang mga online na laro at ang pribadong kuwarto ay tumatakbo nang direkta sa pagitan ng dalawang device (WebRTC, end-to-end encrypted) – walang server, walang account. Magpapalitan kayo ng code at kukumpirmahin ang isang maikling security code. Pagkatapos nito, ang mga tira, mensahe, larawan, PDF, audio at video ay dumadaan lamang sa pagitan ninyong dalawa.';

  @override
  String get onboarding3Title => 'Lihim na mensahe sa laro';

  @override
  String get onboarding3Body =>
      'Sa tulong ng password, puwedeng gawing isang ordinaryong laro ng chess ang isang mensahe – ang mga tira ang mensahe. Hindi rin ito messenger: ikaw mismo ang dapat magpasa ng pagkakasunod-sunod ng mga tira.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Puti';

  @override
  String get sideBlack => 'Itim';

  @override
  String get newGame => 'Bagong laro';

  @override
  String get backToMenu => 'Bumalik sa menu';

  @override
  String get gameOverTitle => 'Tapos na ang laro';

  @override
  String checkmateWins(String winner) {
    return 'Checkmate! Panalo ang $winner.';
  }

  @override
  String get resultStalemate => 'Stalemate – tabla.';

  @override
  String get resultThreefold =>
      'Tabla dahil sa tatlong ulit na pag-uulit ng posisyon.';

  @override
  String get resultInsufficientMaterial => 'Tabla – kulang ang piyesa.';

  @override
  String get resultDraw => 'Tabla.';

  @override
  String get statusCheckmate => 'Checkmate';

  @override
  String get statusDraw => 'Tabla';

  @override
  String get statusComputerThinking => 'Nag-iisip ang computer …';

  @override
  String statusToMove(String side) {
    return 'Tira ng $side';
  }

  @override
  String statusToMoveCheck(String side) {
    return 'Tira ng $side  –  check!';
  }

  @override
  String get boardViewTop => 'Tanaw mula itaas';

  @override
  String get boardViewTable => 'Table view';

  @override
  String get undoMove => 'I-undo ang tira';

  @override
  String get difficulty => 'Hirap';

  @override
  String get difficultyEasy => 'Madali';

  @override
  String get difficultyMedium => 'Katamtaman';

  @override
  String get difficultyHard => 'Mahirap';

  @override
  String gameYouPlayWhite(String level) {
    return 'Ikaw ang Puti (ibaba) · Antas: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Lokal na laro ng 2 manlalaro';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'puting hari',
      'queen': 'puting reyna',
      'rook': 'puting tore',
      'bishop': 'puting obispo',
      'knight': 'puting kabayo',
      'pawn': 'puting piyon',
      'other': 'puting piyesa',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'itim na hari',
      'queen': 'itim na reyna',
      'rook': 'itim na tore',
      'bishop': 'itim na obispo',
      'knight': 'itim na kabayo',
      'pawn': 'itim na piyon',
      'other': 'itim na piyesa',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'bakante';

  @override
  String get squareSelected => 'napili';

  @override
  String get squareMovePossible => 'puwedeng tumira';

  @override
  String get squareCapturePossible => 'puwedeng kainin';

  @override
  String get squareLastMove => 'huling tira';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Iikot ang board pakaliwa';

  @override
  String get boardRotateReset => 'Ituwid ang board';

  @override
  String get boardRotateRight => 'Iikot ang board pakanan';

  @override
  String get cipherTitle => 'Lihim na mensahe';

  @override
  String get cipherHelpTooltip => 'Ano ito?';

  @override
  String get cipherTabEncode => 'I-encrypt';

  @override
  String get cipherTabDecode => 'I-decrypt';

  @override
  String get cipherHelpTitle => 'Ang mga tira ang mensahe';

  @override
  String get cipherHelpBody1 =>
      'Hindi ito messenger. Walang server, walang paghahatid, walang contact – isang pagkakasunod-sunod lang ng mga tira na ikaw mismo ang kokopya at ipaparating sa kabilang tao sa anumang paraan (chat, email, papel, kahit ano ang gusto ninyo). Ang sinumang makakita ng mga tira nang hindi alam ang password ay makakakita lang ng isang ordinaryong laro ng chess.';

  @override
  String get cipherHelpBody2 =>
      'Pinakamaaasahan ang maiikling mensahe (mga hanggang ~200 character) – sa mas mahahabang mensahe, puwedeng matapos nang maaga sa checkmate/stalemate ang random na daan sa board, at awtomatiko itong uulitin.';

  @override
  String get cipherHelpWarning =>
      'Nawalang password = nawalang mensahe magpakailanman. Walang recovery at walang opsyong “nakalimutan ang password”.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Masyadong maikli ang password (hindi bababa sa $min character).';
  }

  @override
  String get cipherMovesCopied => 'Nakopya ang mga tira';

  @override
  String get cipherEncodeIntro =>
      'I-encrypt ang teksto gamit ang password – ang resulta ay mukhang ordinaryong laro ng chess. Pinakamaaasahan ang maiikling mensahe (mga hanggang ~200 character): sa mas mahahabang mensahe, puwedeng matapos nang maaga sa checkmate/stalemate ang random na daan sa board.';

  @override
  String get cipherMessageLabel => 'Mensahe';

  @override
  String get passwordLabel => 'Password';

  @override
  String get cipherEncodeButton => 'I-encrypt at ipakita bilang chess';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kalahating tira',
      one: '$count kalahating tira',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Kopyahin ang mga tira';

  @override
  String get cipherPlayback => 'Playback:';

  @override
  String cipherLengthOk(int length) {
    return '$length character – pasok sa maaasahang saklaw.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length character – puwedeng gumana, mas malamang ang pag-uulit.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length character – lampas na lampas sa inirerekomendang saklaw.';
  }

  @override
  String get cipherNoValidMoves => 'Walang nakitang valid na tira sa input.';

  @override
  String get cipherDecodeIntro =>
      'I-paste ang mga tira (mula sa tab na I-encrypt) at ang password para makuha muli ang mensahe.';

  @override
  String get cipherPasteMovesLabel => 'I-paste ang mga tira';

  @override
  String get cipherDecodeButton => 'I-decrypt ang mensahe';

  @override
  String get cipherDecodedMessage => 'Na-decrypt na mensahe:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Tira $ply / $total';
  }

  @override
  String get cipherPause => 'I-pause';

  @override
  String get cipherPlay => 'I-play';

  @override
  String get cipherStopReset => 'Ihinto at i-reset';

  @override
  String get cipherSpeedFast => 'Mabilis';

  @override
  String get cipherSpeedNormal => 'Normal';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Masyadong mahaba ang mensahe para sa visual cipher (limitasyon: $limit kalahating tira). Gumamit ng mas maikling mensahe o mas maikling password.';
  }

  @override
  String get cipherErrorTerminal =>
      'Umabot ang cipher sa huling posisyon (checkmate/stalemate) sa gitna ng pag-encode. Palitan ang mensahe o ang password.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Hindi valid o imposibleng tira sa puntong ito ng pagkakasunod-sunod: “$move”.';
  }

  @override
  String get cipherErrorUnknown =>
      'Hindi kilalang error habang ine-encode ang cipher.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Masyadong maraming tira para sa visual cipher (limitasyon: $limit kalahating tira).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Hindi valid na pagkakasunod-sunod ng cipher (wala o mali ang header).';

  @override
  String get cipherErrorCorrupt =>
      'Sira ang data ng cipher (hindi tugma ang haba sa header).';

  @override
  String get cipherErrorWrongPassword => 'Maling password o sirang data.';

  @override
  String get connNotConnected => 'Hindi pa konektado';

  @override
  String get connDisconnected => 'Naputol ang koneksyon';

  @override
  String connChatFriend(String text) {
    return 'Kaibigan:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Ako:  $text';
  }

  @override
  String get connNotDecryptable => '[hindi ma-decrypt]';

  @override
  String get connConnectedE2e => 'Konektado at end-to-end encrypted.';

  @override
  String get connConnectedNoKey => 'Konektado (walang key!).';

  @override
  String get connCreatingInvite => 'Gumagawa ng imbitasyon …';

  @override
  String get connInviteReady =>
      'Handa na ang invitation code. Ipadala ito sa kaibigan mo.';

  @override
  String get connConnecting => 'Kumokonekta …';

  @override
  String get connKeysExchanged => 'Napalitan na ang mga key, kumokonekta …';

  @override
  String get connErrorAnswerInvalid => 'Error: hindi valid ang reply code';

  @override
  String get connCreatingAnswer => 'Gumagawa ng sagot …';

  @override
  String get connAnswerReady => 'Handa na ang reply code. Ipadala ito pabalik.';

  @override
  String get connErrorInviteInvalid => 'Error: hindi valid ang invitation code';

  @override
  String get codeCopied => 'Nakopya ang code';

  @override
  String get connAbortedMismatch =>
      'Kinansela ang koneksyon – hindi tugma ang security code.';

  @override
  String get connTitle => 'Kumonekta online (encrypted)';

  @override
  String get connStartChess => 'SIMULAN ANG CHESS';

  @override
  String get fingerprintCompareTitle => 'Ihambing ang security code';

  @override
  String get fingerprintCompareBody =>
      'Basahin ang code na ito sa kaibigan mo – nang personal o sa ibang channel kaysa sa invitation code. Ligtas lang ang koneksyon mula sa man-in-the-middle kung pareho ang code na nakikita ng magkabilang panig.';

  @override
  String get fingerprintNoMatch => 'HINDI tugma';

  @override
  String get fingerprintMatch => 'Tugma';

  @override
  String get connRoleIntro =>
      'Isang tao ang nag-iimbita, ang isa ay sumasali. Kasama ng code ang mga key – mula sa handshake, lahat ay end-to-end encrypted.';

  @override
  String get connInviteButton => 'Mag-imbita (gumawa ng code)';

  @override
  String get connJoinButton => 'Sumali (ilagay ang code)';

  @override
  String get copyCode => 'Kopyahin ang code';

  @override
  String get connCodeNetworkInfo =>
      'Naglalaman din ang code na ito ng impormasyon sa network (kasama ang mga lokal na IP address ng device mo) at gumagamit ng pampublikong Google STUN server (stun.l.google.com) para buuin ang koneksyon – hindi lang ang key. Ibahagi lang ito sa taong talagang gusto mong makalaro.';

  @override
  String get connHostStep1 =>
      '1. Ipadala ang invitation code na ito sa kaibigan mo:';

  @override
  String get connHostStep2 => '2. I-paste dito ang reply code ng kaibigan mo:';

  @override
  String get connPasteAnswerHint => 'I-paste ang reply code …';

  @override
  String get connConnectButton => 'Kumonekta';

  @override
  String get connGuestStep1 => '1. I-paste ang invitation code ng kaibigan mo:';

  @override
  String get connPasteInviteHint => 'I-paste ang invitation code …';

  @override
  String get connCreateAnswerButton => 'Gumawa ng sagot';

  @override
  String get connGuestStep2 =>
      '2. Ipadala pabalik sa kaibigan mo ang reply code na ito:';

  @override
  String get connTestChat => 'Encrypted na test chat:';

  @override
  String get messageHint => 'Mensahe …';

  @override
  String get send => 'Ipadala';

  @override
  String get connWireCiphertext =>
      'Ito ang TALAGANG dumaan sa linya (ciphertext):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Naputol ang koneksyon: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Sumuko ang kalaban mo – panalo ka!';

  @override
  String get onlineConnectionLost => 'Naputol ang koneksyon sa kalaban mo.';

  @override
  String get onlineResignQuestion => 'Susuko?';

  @override
  String get onlineResignConfirm =>
      'Sigurado ka bang gusto mong sumuko sa laro?';

  @override
  String get cancel => 'Kanselahin';

  @override
  String get onlineResign => 'Sumuko';

  @override
  String get onlineYouResigned => 'Sumuko ka.';

  @override
  String get back => 'Bumalik';

  @override
  String get onlineCheckmateWin => 'Checkmate – panalo ka!';

  @override
  String get onlineCheckmateLose => 'Checkmate – talo ka.';

  @override
  String get onlineDrawResult => 'Tabla.';

  @override
  String get onlineStatusConnectionLost => 'Naputol ang koneksyon';

  @override
  String get onlineYourTurn => 'Tira mo';

  @override
  String get onlineOpponentsTurn => 'Tira ng kalaban';

  @override
  String get onlineYourTurnCheck => 'Tira mo  –  check!';

  @override
  String get onlineOpponentsTurnCheck => 'Tira ng kalaban  –  check!';

  @override
  String onlineTitle(String side) {
    return 'Online na chess ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Pribadong kuwarto (mensahe at file)';

  @override
  String get onlineFooter =>
      'Encrypted na laro – bawat tira ay dumadaan nang end-to-end encrypted.';

  @override
  String get lineErrorFlood =>
      'masyadong marami ang ipinapadala ng kabila nang sabay-sabay';

  @override
  String get lineErrorUndecryptable => 'may mensaheng hindi ma-decrypt';

  @override
  String get lineErrorSendFailed => 'nabigo ang pagpapadala';

  @override
  String get roomErrorEvicted => 'Inalis sa memory (masyadong maraming file)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Hanggang $max character lang.';
  }

  @override
  String get roomErrorNotSent => 'Hindi naipadala';

  @override
  String get roomErrorMaxFileSize => 'Hanggang 100 MB bawat file.';

  @override
  String get roomErrorTooManyTransfers =>
      'Masyadong maraming file ang ipinapadala ngayon – maghintay hanggang dumating ang mga ito.';

  @override
  String get roomErrorTransferAborted => 'Kinansela ang paglilipat';

  @override
  String get roomErrorCancelled => 'Kinansela';

  @override
  String get roomErrorCancelledBySender => 'Kinansela ng nagpadala';

  @override
  String get roomErrorWrongOrder => 'Maling pagkakasunod-sunod ng mga bahagi';

  @override
  String get roomErrorCorrupt => 'Sirang data';

  @override
  String get roomErrorWrongLength => 'Mali ang haba ng bahagi';

  @override
  String get roomErrorTornOff => 'Naputol ang paglilipat';

  @override
  String get roomErrorIncomplete => 'Hindi kumpleto ang file';

  @override
  String get roomErrorChecksum => 'Maling checksum – itinapon ang file';

  @override
  String voiceFileName(String time) {
    return 'Mensaheng-boses-$time';
  }

  @override
  String get roomFriend => 'Kaibigan';

  @override
  String get roomYou => 'Ikaw';

  @override
  String get roomRecordingDiscarded => 'Itinapon ang recording.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Nawala ang koneksyon – itinapon ang recording.';

  @override
  String get roomNoMicrophone =>
      'Walang mikropono: payagan ang access sa mikropono (browser: icon na kandado sa tabi ng address).';

  @override
  String get roomRecordingTooShort =>
      'Masyadong maikli o hindi mabasa ang recording – walang naipadala.';

  @override
  String get roomVoiceNotSent => 'Hindi naipadala ang voice message.';

  @override
  String roomFileTooBig(String name) {
    return '$name: mas malaki sa 100 MB – hindi naipadala.';
  }

  @override
  String get roomFileNotSent => 'Hindi naipadala ang file.';

  @override
  String get roomFileUnreadable => 'Hindi mabasa ang file.';

  @override
  String get roomTitle => 'Pribadong kuwarto';

  @override
  String get roomSubtitle => 'End-to-end encrypted · walang server';

  @override
  String get roomSaveFailed => 'Hindi ma-save.';

  @override
  String get roomEmptyTitle => 'Kayong dalawa lang';

  @override
  String get roomEmptyBody =>
      'Ang mga mensahe, larawan, voice recording, PDF at video ay diretsong dumadaan mula device papuntang device – encrypted, walang server, walang account. Walang naiimbak kahit saan: kapag isinara ninyo ang kuwarto, mawawala ang history.';

  @override
  String get roomSendFileTooltip =>
      'Magpadala ng file (larawan, PDF, audio, video …)';

  @override
  String get roomMessageHint => 'Mensahe';

  @override
  String get roomRecordVoiceTooltip => 'Mag-record ng voice message';

  @override
  String get roomDiscardRecordingTooltip => 'Itapon ang recording';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Nagre-record, $minutes minuto $seconds segundo';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return '$seconds s na lang';
  }

  @override
  String get roomRecordingRunning => 'Nagre-record …';

  @override
  String get roomSendVoiceTooltip => 'Ipadala ang voice message';

  @override
  String roomFileSemantics(String name, String size) {
    return 'File $name, $size';
  }

  @override
  String get roomDelivered => 'naihatid';

  @override
  String get roomSent => 'naipadala';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'I-save';

  @override
  String get roomNoPreview =>
      'Walang preview (masyadong malaki ang larawan o hindi kilala ang format) – i-save para makita.';

  @override
  String get roomImageCannotShow => 'Hindi maipakita dito ang larawan';

  @override
  String get shareMessage =>
      'Honey Badger Chess – chess laban sa computer, dalawahan sa iisang device, o online nang direkta mula device papuntang device, walang account:';

  @override
  String get shareOpenFailed =>
      'Hindi mabuksan – gumagana ang pagkopya ng link.';

  @override
  String get shareMenuUnavailable =>
      'Hindi available ang share menu – gumagana ang pagkopya ng link.';

  @override
  String get linkCopied => 'Nakopya ang link';

  @override
  String get shareTitle => 'Ibahagi ang Honey Badger Chess';

  @override
  String get shareIntro =>
      'Ipadala ang app sa mga kaibigan – o ipa-scan sa kanila ang QR code. Magbubukas lang ang napiling app kapag nag-tap ka.';

  @override
  String get shareMoreApps => 'Iba pang app (share menu)';

  @override
  String get shareNoLinkApps =>
      'Walang sariling share link ang Instagram, TikTok at Telegram. Lumalabas lang sila sa share menu kung naka-install sila sa device.';

  @override
  String get copyLink => 'Kopyahin ang link';

  @override
  String get shareQrHint =>
      'I-scan gamit ang camera ng phone para buksan ang app.\nSa device mo ginagawa ang QR code.';

  @override
  String qrCodeSemantics(String data) {
    return 'QR code: $data';
  }

  @override
  String get getOnPhoneTitle => 'Kunin sa phone mo';

  @override
  String get getOnPhoneHint => 'Android app o bilang app sa iPhone';

  @override
  String get androidDownload => 'I-download ang Android app';

  @override
  String get androidInstallHelp =>
      'Buksan ang file, tapos i-tap ang “I-install”. Isang beses magtatanong ang Android kung puwedeng mag-install ng app ang browser – normal iyon para sa mga app mula sa labas ng Play Store. Walang account, walang ads.';

  @override
  String get androidOld32bit =>
      'Lumang phone (32-bit)? Gamitin ang bersyong ito';

  @override
  String get allVersionsChecksums => 'Lahat ng bersyon + checksum (SHA-256)';

  @override
  String get iosHeading => 'iPhone at iPad';

  @override
  String get iosInstallHelp =>
      'Buksan ang page na ito sa Safari → icon na Share (parisukat na may arrow) → “Add to Home Screen”. Pagkatapos, magsisimula ang app na parang normal na app, walang address bar.';

  @override
  String get noDownloadHeading => 'Walang download (kahit anong phone)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: menu ⋮ → “I-install ang app” o “Idagdag sa Home screen”.';

  @override
  String get laptopToPhoneHeading => 'Mula laptop papuntang phone';

  @override
  String get scanWithCamera => 'I-scan gamit ang camera ng phone:';

  @override
  String qrToAppAddress(String url) {
    return 'QR code para sa address ng app $url';
  }

  @override
  String get legalTitle => 'Legal';

  @override
  String get legalPrivacy => 'Patakaran sa privacy';

  @override
  String get legalImprint => 'Abiso legal (Impressum)';

  @override
  String get legalLicenses => 'Mga open-source na lisensya';

  @override
  String get legalGermanBinding =>
      'Available lang ang tekstong ito sa German. Ang bersyong German ang may bisa sa batas.';

  @override
  String get languageTitle => 'Wika';

  @override
  String get languageDevice => 'Wika ng device';

  @override
  String get languageSearchHint => 'Maghanap ng wika …';

  @override
  String get languageNoMatch => 'Walang nakitang wika';

  @override
  String get supportTitle => 'Suportahan ang Honey Badger Chess';

  @override
  String get supportBody =>
      'Libre at walang ads ang app. Tumatakbo nang direkta sa pagitan ng mga device ang mga online na laro. Kung gusto mo pa ring mag-iwan ng kahit ano, puwede kang mag-donate nang boluntaryo sa PayPal:';

  @override
  String get copyFailedSelectLink => 'Hindi makopya – piliin ang link';

  @override
  String get startVsBadger => 'Kalabanin ang Badger';

  @override
  String get startVsBadgerHint => 'Laban sa computer · 3 antas';

  @override
  String get startTwoPlayers => 'Dalawang manlalaro';

  @override
  String get startTwoPlayersHint => 'Isang device, salitan';

  @override
  String get startOnline => 'Online – direkta';

  @override
  String get startOnlineHint => 'Walang server o account, end-to-end encrypted';

  @override
  String get startCipherHint => 'Itago ang teksto bilang chess';

  @override
  String get startShare => 'Ibahagi';

  @override
  String get startSupport => 'Suportahan';

  @override
  String get themeDark => 'Madilim';

  @override
  String get themeLight => 'Maliwanag';

  @override
  String get soundOn => 'Tunog: on';

  @override
  String get soundOff => 'Tunog: off';

  @override
  String get startTagline => 'Chess na may kagat. Diretso, device sa device.';

  @override
  String get logoSemantics => 'Logo: honey badger sa harap ng kabayo sa chess';

  @override
  String updateTitel(String version) {
    return 'May bagong bersyon: $version';
  }

  @override
  String get updateText =>
      'Ida-download ng browser ang file. Pagkatapos, buksan ito at i-tap ang “I-install”.';

  @override
  String get updateJetzt => 'I-update ngayon';

  @override
  String get updateSpaeter => 'Mamaya';

  @override
  String get onlineWaitingPeer => 'Hinihintay ang app ng kalaban mo…';

  @override
  String get onlineStatusUpdateBoth => 'Paki-update ninyong dalawa ang app';

  @override
  String get onlineUpdateBothTitle => 'Magkaibang bersyon ng app';

  @override
  String get onlineUpdateBothBody =>
      'Mas luma o mas bago ang bersyon ng kabilang app. Para walang maling tira, hindi itutuloy ang laro. Paki-update ninyong dalawa ang app at kumonekta ulit.';

  @override
  String get onlineDesync =>
      'Hindi na magkatugma ang dalawang board. Tinapos ang laro para walang maling tira.';

  @override
  String get onlineMoreActions => 'Iba pang aksyon';

  @override
  String get onlineOfferDraw => 'Mag-alok ng tabla';

  @override
  String get onlineDrawOfferPending =>
      'Inalok ang tabla – hinihintay ang sagot…';

  @override
  String get onlineDrawOfferTitle => 'Alok na tabla';

  @override
  String get onlineDrawOfferBody =>
      'Nag-aalok ng tabla ang kalaban mo. Tanggapin?';

  @override
  String get onlineAccept => 'Tanggapin';

  @override
  String get onlineDecline => 'Tanggihan';

  @override
  String get onlineDrawAgreed => 'Napagkasunduan ang tabla.';

  @override
  String get onlineDrawDeclined => 'Tinanggihan ang alok mong tabla.';

  @override
  String get onlineRequestUndo => 'Hilinging bawiin ang tira';

  @override
  String get onlineUndoPending =>
      'Hiniling ang pagbawi – hinihintay ang sagot…';

  @override
  String get onlineUndoRequestTitle => 'Pagbawi ng tira';

  @override
  String get onlineUndoRequestBody =>
      'Gusto ng kalaban mo na bawiin ang huli niyang tira. Pumapayag ka ba?';

  @override
  String get onlineUndoDone => 'Nabawi ang tira.';

  @override
  String get onlineUndoDeclined =>
      'Tinanggihan ang hiling mong bawiin ang tira.';

  @override
  String get onlineOfferExpired => 'Hindi na valid ang alok.';

  @override
  String get promotionTitle => 'I-promote bilang…';

  @override
  String get aiColorChoice => 'Pumili ng kulay';

  @override
  String get aiColorWhite => 'Maglaro bilang Puti';

  @override
  String get aiColorBlack => 'Maglaro bilang Itim';

  @override
  String get aiColorRandom => 'Random na kulay';

  @override
  String gameYouPlayBlack(String level) {
    return 'Ikaw ang Itim (ibaba) · Antas: $level';
  }

  @override
  String get shareCode => 'Ibahagi ang code';

  @override
  String announceMove(String piece, String square) {
    return '$piece sa $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece kumain sa $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: maikling castling';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: mahabang castling';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, promosyon: $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Check sa hari!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Checkmate na.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Stalemate – tabla.';
  }

  @override
  String get connHelpTitle => 'Paano kumonekta';

  @override
  String get connHelpStep1 =>
      '1. Mag-iimbita ang isa at ipapadala ang invitation code niya sa isa pa, halimbawa sa pag-share o pagkopya.';

  @override
  String get connHelpStep2 =>
      '2. Sasali ang isa pa, ipe-paste ang code, at ibabalik ang reply code.';

  @override
  String get connHelpStep3 =>
      '3. Ipe-paste ng nag-imbita ang reply code at kokonekta.';

  @override
  String get connHelpStep4 =>
      '4. Ihambing ninyong dalawa ang security code, mas mainam sa telepono o nang personal. Kumpirmahin lang kung pareho ito.';

  @override
  String get connHelpNetwork =>
      'Mabuting malaman: Para buuin ang koneksyon, ginagamit ng app ang STUN service ng Google. Nakikita nito ang mga IP address ninyo, pero hindi ang mga tira o mensahe. Sa ilang network (hal. network ng kompanya o mobile network), hindi nabubuo ang koneksyon; madalas makatulong ang ibang network, halimbawa Wi-Fi sa halip na mobile data.';

  @override
  String get close => 'Isara';
}
