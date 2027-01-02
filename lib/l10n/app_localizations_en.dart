// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Let\'s go';

  @override
  String get onboarding1Title => 'Chess with bite';

  @override
  String get onboarding1Body =>
      'Play the Badger (the computer) or with two people on one device – flat from above or as a table view.';

  @override
  String get onboarding2Title => 'Straight from device to device';

  @override
  String get onboarding2Body =>
      'Online games and the private room run directly between two devices (WebRTC, end-to-end encrypted) – no server, no account. You exchange a code and confirm a short security code. After that, moves, messages, images, PDFs, audio and videos travel only between the two of you.';

  @override
  String get onboarding3Title => 'Secret message in a game';

  @override
  String get onboarding3Body =>
      'A message can be turned into a perfectly normal chess game with a password – the moves are the message. This is not a messenger either: you have to pass on the move sequence yourself.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'White';

  @override
  String get sideBlack => 'Black';

  @override
  String get newGame => 'New game';

  @override
  String get backToMenu => 'Back to menu';

  @override
  String get gameOverTitle => 'Game over';

  @override
  String checkmateWins(String winner) {
    return 'Checkmate! $winner wins.';
  }

  @override
  String get resultStalemate => 'Stalemate – draw.';

  @override
  String get resultThreefold => 'Draw by threefold repetition.';

  @override
  String get resultInsufficientMaterial => 'Draw – insufficient material.';

  @override
  String get resultDraw => 'Draw.';

  @override
  String get statusCheckmate => 'Checkmate';

  @override
  String get statusDraw => 'Draw';

  @override
  String get statusComputerThinking => 'Computer is thinking …';

  @override
  String statusToMove(String side) {
    return '$side to move';
  }

  @override
  String statusToMoveCheck(String side) {
    return '$side to move  –  check!';
  }

  @override
  String get boardViewTop => 'Top view';

  @override
  String get boardViewTable => 'Table view';

  @override
  String get undoMove => 'Undo move';

  @override
  String get difficulty => 'Difficulty';

  @override
  String get difficultyEasy => 'Easy';

  @override
  String get difficultyMedium => 'Medium';

  @override
  String get difficultyHard => 'Hard';

  @override
  String gameYouPlayWhite(String level) {
    return 'You play White (bottom) · Level: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Local two-player game';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'white king',
      'queen': 'white queen',
      'rook': 'white rook',
      'bishop': 'white bishop',
      'knight': 'white knight',
      'pawn': 'white pawn',
      'other': 'white piece',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'black king',
      'queen': 'black queen',
      'rook': 'black rook',
      'bishop': 'black bishop',
      'knight': 'black knight',
      'pawn': 'black pawn',
      'other': 'black piece',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'empty';

  @override
  String get squareSelected => 'selected';

  @override
  String get squareMovePossible => 'move possible';

  @override
  String get squareCapturePossible => 'capture possible';

  @override
  String get squareLastMove => 'last move';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Rotate board left';

  @override
  String get boardRotateReset => 'Straighten board';

  @override
  String get boardRotateRight => 'Rotate board right';

  @override
  String get cipherTitle => 'Secret message';

  @override
  String get cipherHelpTooltip => 'What is this?';

  @override
  String get cipherTabEncode => 'Encrypt';

  @override
  String get cipherTabDecode => 'Decrypt';

  @override
  String get cipherHelpTitle => 'The moves are the message';

  @override
  String get cipherHelpBody1 =>
      'This is not a messenger. There are no servers, no delivery, no contacts – just a sequence of moves that you copy yourself and get to the other person somehow (chat, email, a slip of paper, whatever you like). Anyone who sees the moves without knowing the password sees nothing but an ordinary chess game.';

  @override
  String get cipherHelpBody2 =>
      'Short messages (roughly up to ~200 characters) are the most reliable – with longer messages the random path across the board can end early in checkmate/stalemate and is then retried automatically.';

  @override
  String get cipherHelpWarning =>
      'Password lost = message lost for good. There is no recovery and no \"forgot password\" option.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Password too short (at least $min characters).';
  }

  @override
  String get cipherMovesCopied => 'Moves copied';

  @override
  String get cipherEncodeIntro =>
      'Encrypt text with a password – the result looks like an ordinary chess game. Short messages (roughly up to ~200 characters) work most reliably: with longer messages the random path across the board can end early in checkmate/stalemate.';

  @override
  String get cipherMessageLabel => 'Message';

  @override
  String get passwordLabel => 'Password';

  @override
  String get cipherEncodeButton => 'Encrypt & show as chess game';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count half-moves',
      one: '1 half-move',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Copy moves';

  @override
  String get cipherPlayback => 'Playback:';

  @override
  String cipherLengthOk(int length) {
    return '$length characters – within the reliable range.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length characters – may work, retries become more likely.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length characters – well above the recommended range.';
  }

  @override
  String get cipherNoValidMoves => 'No valid moves found in the input.';

  @override
  String get cipherDecodeIntro =>
      'Paste the moves (from the Encrypt tab) and the password to get the message back.';

  @override
  String get cipherPasteMovesLabel => 'Paste moves';

  @override
  String get cipherDecodeButton => 'Decrypt message';

  @override
  String get cipherDecodedMessage => 'Decrypted message:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Move $ply / $total';
  }

  @override
  String get cipherPause => 'Pause';

  @override
  String get cipherPlay => 'Play';

  @override
  String get cipherStopReset => 'Stop & reset';

  @override
  String get cipherSpeedFast => 'Fast';

  @override
  String get cipherSpeedNormal => 'Normal';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Message too long for the visual cipher (limit: $limit half-moves). Please use a shorter message or a shorter password.';
  }

  @override
  String get cipherErrorTerminal =>
      'The cipher ran into a final position (checkmate/stalemate) in the middle of encoding. Please change the message or the password.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Invalid or impossible move at this point in the sequence: \"$move\".';
  }

  @override
  String get cipherErrorUnknown => 'Unknown error while encoding the cipher.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Too many moves for the visual cipher (limit: $limit half-moves).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Not a valid cipher move sequence (header missing or wrong).';

  @override
  String get cipherErrorCorrupt =>
      'Corrupted cipher data (length does not match the header).';

  @override
  String get cipherErrorWrongPassword => 'Wrong password or corrupted data.';

  @override
  String get connNotConnected => 'Not connected yet';

  @override
  String get connDisconnected => 'Connection lost';

  @override
  String connChatFriend(String text) {
    return 'Friend:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Me:  $text';
  }

  @override
  String get connNotDecryptable => '[cannot be decrypted]';

  @override
  String get connConnectedE2e => 'Connected & end-to-end encrypted.';

  @override
  String get connConnectedNoKey => 'Connected (no key!).';

  @override
  String get connCreatingInvite => 'Creating invitation …';

  @override
  String get connInviteReady =>
      'Invitation code ready. Send it to your friend.';

  @override
  String get connConnecting => 'Connecting …';

  @override
  String get connKeysExchanged => 'Keys exchanged, connecting …';

  @override
  String get connErrorAnswerInvalid => 'Error: reply code invalid';

  @override
  String get connCreatingAnswer => 'Creating reply …';

  @override
  String get connAnswerReady => 'Reply code ready. Send it back.';

  @override
  String get connErrorInviteInvalid => 'Error: invitation code invalid';

  @override
  String get codeCopied => 'Code copied';

  @override
  String get connAbortedMismatch =>
      'Connection cancelled – the security code did not match.';

  @override
  String get connTitle => 'Connect online (encrypted)';

  @override
  String get connStartChess => 'START CHESS';

  @override
  String get fingerprintCompareTitle => 'Compare security code';

  @override
  String get fingerprintCompareBody =>
      'Read this code out to your friend – in person or over a different channel than the invitation code. Only if both sides see the same code is the connection safe from a man-in-the-middle.';

  @override
  String get fingerprintNoMatch => 'Does NOT match';

  @override
  String get fingerprintMatch => 'Matches';

  @override
  String get connRoleIntro =>
      'One person invites, the other joins. The keys travel inside the code – from the handshake on, everything is end-to-end encrypted.';

  @override
  String get connInviteButton => 'Invite (create code)';

  @override
  String get connJoinButton => 'Join (enter code)';

  @override
  String get copyCode => 'Copy code';

  @override
  String get connCodeNetworkInfo =>
      'This code also contains network information (including local IP addresses of your device) and uses a public Google STUN server (stun.l.google.com) to set up the connection – not just the key. Only share it with the person you really want to play with.';

  @override
  String get connHostStep1 => '1. Send this invitation code to your friend:';

  @override
  String get connHostStep2 => '2. Paste your friend\'s reply code here:';

  @override
  String get connPasteAnswerHint => 'Paste reply code …';

  @override
  String get connConnectButton => 'Connect';

  @override
  String get connGuestStep1 => '1. Paste your friend\'s invitation code:';

  @override
  String get connPasteInviteHint => 'Paste invitation code …';

  @override
  String get connCreateAnswerButton => 'Create reply';

  @override
  String get connGuestStep2 => '2. Send this reply code back to your friend:';

  @override
  String get connTestChat => 'Encrypted test chat:';

  @override
  String get messageHint => 'Message …';

  @override
  String get send => 'Send';

  @override
  String get connWireCiphertext =>
      'This is what REALLY went over the wire (ciphertext):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Connection lost: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Your opponent resigned – you win!';

  @override
  String get onlineConnectionLost => 'Connection to your opponent lost.';

  @override
  String get onlineResignQuestion => 'Resign?';

  @override
  String get onlineResignConfirm => 'Do you really want to resign the game?';

  @override
  String get cancel => 'Cancel';

  @override
  String get onlineResign => 'Resign';

  @override
  String get onlineYouResigned => 'You resigned.';

  @override
  String get back => 'Back';

  @override
  String get onlineCheckmateWin => 'Checkmate – you win!';

  @override
  String get onlineCheckmateLose => 'Checkmate – you lose.';

  @override
  String get onlineDrawResult => 'Draw.';

  @override
  String get onlineStatusConnectionLost => 'Connection lost';

  @override
  String get onlineYourTurn => 'Your move';

  @override
  String get onlineOpponentsTurn => 'Opponent to move';

  @override
  String get onlineYourTurnCheck => 'Your move  –  check!';

  @override
  String get onlineOpponentsTurnCheck => 'Opponent to move  –  check!';

  @override
  String onlineTitle(String side) {
    return 'Online chess ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Private room (messages & files)';

  @override
  String get onlineFooter =>
      'Encrypted game – every move travels end-to-end encrypted over the wire.';

  @override
  String get lineErrorFlood => 'the other side is sending too much at once';

  @override
  String get lineErrorUndecryptable => 'a message could not be decrypted';

  @override
  String get lineErrorSendFailed => 'sending failed';

  @override
  String get roomErrorEvicted => 'Removed from memory (too many files)';

  @override
  String roomErrorMaxChars(int max) {
    return 'At most $max characters.';
  }

  @override
  String get roomErrorNotSent => 'Not sent';

  @override
  String get roomErrorMaxFileSize => 'At most 100 MB per file.';

  @override
  String get roomErrorTooManyTransfers =>
      'Too many files are in transit right now – please wait until they have arrived.';

  @override
  String get roomErrorTransferAborted => 'Transfer aborted';

  @override
  String get roomErrorCancelled => 'Cancelled';

  @override
  String get roomErrorCancelledBySender => 'Cancelled by the sender';

  @override
  String get roomErrorWrongOrder => 'Parts in the wrong order';

  @override
  String get roomErrorCorrupt => 'Corrupted data';

  @override
  String get roomErrorWrongLength => 'Part has the wrong length';

  @override
  String get roomErrorTornOff => 'Transfer interrupted';

  @override
  String get roomErrorIncomplete => 'File incomplete';

  @override
  String get roomErrorChecksum => 'Checksum wrong – file discarded';

  @override
  String voiceFileName(String time) {
    return 'Voice-message-$time';
  }

  @override
  String get roomFriend => 'Friend';

  @override
  String get roomYou => 'You';

  @override
  String get roomRecordingDiscarded => 'Recording discarded.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Connection gone – recording discarded.';

  @override
  String get roomNoMicrophone =>
      'No microphone: please allow access to the microphone (browser: padlock icon next to the address).';

  @override
  String get roomRecordingTooShort =>
      'Recording too short or unreadable – nothing sent.';

  @override
  String get roomVoiceNotSent => 'Voice message not sent.';

  @override
  String roomFileTooBig(String name) {
    return '$name: larger than 100 MB – not sent.';
  }

  @override
  String get roomFileNotSent => 'File not sent.';

  @override
  String get roomFileUnreadable => 'The file could not be read.';

  @override
  String get roomTitle => 'Private room';

  @override
  String get roomSubtitle => 'End-to-end encrypted · no server';

  @override
  String get roomSaveFailed => 'Saving not possible.';

  @override
  String get roomEmptyTitle => 'Just the two of you';

  @override
  String get roomEmptyBody =>
      'Messages, images, voice recordings, PDFs and videos go straight from device to device – encrypted, without a server, without an account. Nothing is stored anywhere: once you close the room, the history is gone.';

  @override
  String get roomSendFileTooltip => 'Send file (image, PDF, audio, video …)';

  @override
  String get roomMessageHint => 'Message';

  @override
  String get roomRecordVoiceTooltip => 'Record voice message';

  @override
  String get roomDiscardRecordingTooltip => 'Discard recording';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Recording, $minutes minutes $seconds seconds';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return '$seconds s left';
  }

  @override
  String get roomRecordingRunning => 'Recording …';

  @override
  String get roomSendVoiceTooltip => 'Send voice message';

  @override
  String roomFileSemantics(String name, String size) {
    return 'File $name, $size';
  }

  @override
  String get roomDelivered => 'delivered';

  @override
  String get roomSent => 'sent';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Save';

  @override
  String get roomNoPreview =>
      'No preview (image too large or unknown format) – save it to view.';

  @override
  String get roomImageCannotShow => 'The image cannot be displayed here';

  @override
  String get shareMessage =>
      'Honey Badger Chess – chess against the computer, with two people on one device, or online straight from device to device, no account needed:';

  @override
  String get shareOpenFailed => 'Could not be opened – copying the link works.';

  @override
  String get shareMenuUnavailable =>
      'Share menu not available – copying the link works.';

  @override
  String get linkCopied => 'Link copied';

  @override
  String get shareTitle => 'Share Honey Badger Chess';

  @override
  String get shareIntro =>
      'Send the app to friends – or let them scan the QR code. The chosen app only opens once you tap.';

  @override
  String get shareMoreApps => 'More apps (share menu)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok and Telegram have no share link of their own. They only appear in the share menu if they are installed on the device.';

  @override
  String get copyLink => 'Copy link';

  @override
  String get shareQrHint =>
      'Scan with your phone camera to open the app.\nThe QR code is generated on your device.';

  @override
  String qrCodeSemantics(String data) {
    return 'QR code: $data';
  }

  @override
  String get getOnPhoneTitle => 'Get it on your phone';

  @override
  String get getOnPhoneHint => 'Android app or as an app on iPhone';

  @override
  String get androidDownload => 'Download Android app';

  @override
  String get androidInstallHelp =>
      'Open the file, then tap “Install”. Android asks once whether the browser may install apps – that is normal for apps from outside the Play Store. No account, no ads.';

  @override
  String get androidOld32bit => 'Older phone (32-bit)? Use this version';

  @override
  String get allVersionsChecksums => 'All versions + checksums (SHA-256)';

  @override
  String get iosHeading => 'iPhone & iPad';

  @override
  String get iosInstallHelp =>
      'Open this page in Safari → Share icon (square with arrow) → “Add to Home Screen”. The app then starts like a normal app, without the address bar.';

  @override
  String get noDownloadHeading => 'Without download (any phone)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: menu ⋮ → “Install app” or “Add to Home screen”.';

  @override
  String get laptopToPhoneHeading => 'From laptop to phone';

  @override
  String get scanWithCamera => 'Scan with your phone camera:';

  @override
  String qrToAppAddress(String url) {
    return 'QR code for the app address $url';
  }

  @override
  String get legalTitle => 'Legal';

  @override
  String get legalPrivacy => 'Privacy policy';

  @override
  String get legalImprint => 'Legal notice (Impressum)';

  @override
  String get legalLicenses => 'Open-source licenses';

  @override
  String get legalGermanBinding =>
      'This text is only available in German. The German version is legally binding.';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageDevice => 'Device language';

  @override
  String get languageSearchHint => 'Search language …';

  @override
  String get languageNoMatch => 'No language found';

  @override
  String get supportTitle => 'Support Honey Badger Chess';

  @override
  String get supportBody =>
      'The app is free and has no ads. Online games run directly between devices. If you would still like to leave something, you can make a voluntary donation via PayPal:';

  @override
  String get copyFailedSelectLink =>
      'Copying not possible – please select the link';

  @override
  String get startVsBadger => 'Play the Badger';

  @override
  String get startVsBadgerHint => 'Against the computer · 3 levels';

  @override
  String get startTwoPlayers => 'Two players';

  @override
  String get startTwoPlayersHint => 'One device, take turns';

  @override
  String get startOnline => 'Online – direct';

  @override
  String get startOnlineHint => 'No server or account, end-to-end encrypted';

  @override
  String get startCipherHint => 'Hide text as a chess game';

  @override
  String get startShare => 'Share';

  @override
  String get startSupport => 'Support';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeLight => 'Light';

  @override
  String get soundOn => 'Sound on';

  @override
  String get soundOff => 'Sound off';

  @override
  String get startTagline => 'Chess with bite. Straight from device to device.';

  @override
  String get logoSemantics => 'Logo: honey badger in front of a chess knight';

  @override
  String updateTitel(String version) {
    return 'New version $version available';
  }

  @override
  String get updateText =>
      'Your browser downloads the file. Then open it and tap “Install”.';

  @override
  String get updateJetzt => 'Update now';

  @override
  String get updateSpaeter => 'Later';

  @override
  String get onlineWaitingPeer => 'Waiting for your opponent\'s app …';

  @override
  String get onlineStatusUpdateBoth => 'Please both update the app';

  @override
  String get onlineUpdateBothTitle => 'Different app versions';

  @override
  String get onlineUpdateBothBody =>
      'The other app is an older or newer version. To prevent wrong moves, the game will not start. Please both update the app and reconnect.';

  @override
  String get onlineDesync =>
      'The two boards no longer match. The game was ended to prevent wrong moves.';

  @override
  String get onlineMoreActions => 'More actions';

  @override
  String get onlineOfferDraw => 'Offer a draw';

  @override
  String get onlineDrawOfferPending => 'Draw offered – waiting for an answer …';

  @override
  String get onlineDrawOfferTitle => 'Draw offer';

  @override
  String get onlineDrawOfferBody => 'Your opponent offers a draw. Accept?';

  @override
  String get onlineAccept => 'Accept';

  @override
  String get onlineDecline => 'Decline';

  @override
  String get onlineDrawAgreed => 'Draw agreed.';

  @override
  String get onlineDrawDeclined => 'Your draw offer was declined.';

  @override
  String get onlineRequestUndo => 'Ask to take back';

  @override
  String get onlineUndoPending =>
      'Takeback requested – waiting for an answer …';

  @override
  String get onlineUndoRequestTitle => 'Takeback';

  @override
  String get onlineUndoRequestBody =>
      'Your opponent would like to take back their last move. Agree?';

  @override
  String get onlineUndoDone => 'Move taken back.';

  @override
  String get onlineUndoDeclined => 'Your takeback request was declined.';

  @override
  String get onlineOfferExpired => 'This offer is no longer valid.';

  @override
  String get promotionTitle => 'Promote to …';

  @override
  String get aiColorChoice => 'Choose color';

  @override
  String get aiColorWhite => 'Play as White';

  @override
  String get aiColorBlack => 'Play as Black';

  @override
  String get aiColorRandom => 'Random color';

  @override
  String gameYouPlayBlack(String level) {
    return 'You play Black (bottom) · Level: $level';
  }

  @override
  String get shareCode => 'Share code';

  @override
  String announceMove(String piece, String square) {
    return '$piece to $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece captures on $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: castles kingside';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: castles queenside';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, promotes to $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Check!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Checkmate.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Stalemate – draw.';
  }

  @override
  String get connHelpTitle => 'How to connect';

  @override
  String get connHelpStep1 =>
      '1. One person invites and sends their invitation code to the other, for example by sharing or copying it.';

  @override
  String get connHelpStep2 =>
      '2. The other person joins, pastes the code and sends the answer code back.';

  @override
  String get connHelpStep3 =>
      '3. The inviting person pastes the answer code and connects.';

  @override
  String get connHelpStep4 =>
      '4. Both compare the security code, ideally by phone or in person. Only confirm if it matches.';

  @override
  String get connHelpNetwork =>
      'Good to know: to set up the connection, the app uses Google\'s STUN service. It sees your IP addresses, but not your moves or messages. In some networks (e.g. company or mobile networks) no connection can be made; another network, such as Wi-Fi instead of mobile data, often helps.';

  @override
  String get close => 'Close';
}
