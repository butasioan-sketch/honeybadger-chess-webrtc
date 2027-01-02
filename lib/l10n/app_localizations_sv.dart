// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get onboardingSkip => 'Hoppa över';

  @override
  String get onboardingNext => 'Nästa';

  @override
  String get onboardingStart => 'Kör igång';

  @override
  String get onboarding1Title => 'Schack med bett';

  @override
  String get onboarding1Body =>
      'Mot Grävlingen (datorn) eller två spelare på samma enhet – platt uppifrån eller som bordsvy.';

  @override
  String get onboarding2Title => 'Direkt från enhet till enhet';

  @override
  String get onboarding2Body =>
      'Onlinepartier och det privata rummet går direkt mellan två enheter (WebRTC, end-to-end-krypterat) – ingen server, inget konto. Ni byter en kod och bekräftar en kort säkerhetskod. Sedan går drag, meddelanden, bilder, PDF:er, ljud och videor bara mellan er två.';

  @override
  String get onboarding3Title => 'Hemligt meddelande i spelet';

  @override
  String get onboarding3Body =>
      'Med ett lösenord kan ett meddelande förvandlas till ett helt vanligt schackparti – dragen är meddelandet. Inte heller detta är en meddelandeapp: du måste själv skicka vidare dragföljden.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Vit';

  @override
  String get sideBlack => 'Svart';

  @override
  String get newGame => 'Nytt parti';

  @override
  String get backToMenu => 'Till menyn';

  @override
  String get gameOverTitle => 'Partiet är slut';

  @override
  String checkmateWins(String winner) {
    return 'Schackmatt! $winner vinner.';
  }

  @override
  String get resultStalemate => 'Patt – remi.';

  @override
  String get resultThreefold => 'Remi genom ställningsupprepning.';

  @override
  String get resultInsufficientMaterial => 'Remi – otillräckligt material.';

  @override
  String get resultDraw => 'Oavgjort.';

  @override
  String get statusCheckmate => 'Schackmatt';

  @override
  String get statusDraw => 'Remi';

  @override
  String get statusComputerThinking => 'Datorn tänker …';

  @override
  String statusToMove(String side) {
    return '$side vid draget';
  }

  @override
  String statusToMoveCheck(String side) {
    return '$side vid draget  –  schack!';
  }

  @override
  String get boardViewTop => 'Vy uppifrån';

  @override
  String get boardViewTable => 'Bordsvy';

  @override
  String get undoMove => 'Ångra drag';

  @override
  String get difficulty => 'Svårighetsgrad';

  @override
  String get difficultyEasy => 'Lätt';

  @override
  String get difficultyMedium => 'Medel';

  @override
  String get difficultyHard => 'Svår';

  @override
  String gameYouPlayWhite(String level) {
    return 'Du spelar vit (nederst) · Nivå: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Lokalt parti för två spelare';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'vit kung',
      'queen': 'vit dam',
      'rook': 'vitt torn',
      'bishop': 'vit löpare',
      'knight': 'vit springare',
      'pawn': 'vit bonde',
      'other': 'vit pjäs',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'svart kung',
      'queen': 'svart dam',
      'rook': 'svart torn',
      'bishop': 'svart löpare',
      'knight': 'svart springare',
      'pawn': 'svart bonde',
      'other': 'svart pjäs',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'tom';

  @override
  String get squareSelected => 'vald';

  @override
  String get squareMovePossible => 'drag möjligt';

  @override
  String get squareCapturePossible => 'slag möjligt';

  @override
  String get squareLastMove => 'senaste draget';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Vrid brädet åt vänster';

  @override
  String get boardRotateReset => 'Räta upp brädet';

  @override
  String get boardRotateRight => 'Vrid brädet åt höger';

  @override
  String get cipherTitle => 'Hemligt meddelande';

  @override
  String get cipherHelpTooltip => 'Vad är det här?';

  @override
  String get cipherTabEncode => 'Kryptera';

  @override
  String get cipherTabDecode => 'Dekryptera';

  @override
  String get cipherHelpTitle => 'Dragen är meddelandet';

  @override
  String get cipherHelpBody1 =>
      'Det här är ingen meddelandeapp. Det finns inga servrar, ingen leverans, inga kontakter – bara en dragföljd som du själv kopierar och på något sätt får fram till den andra personen (chatt, e-post, en lapp, vad ni vill). Den som ser dragföljden utan att känna till lösenordet ser bara ett helt vanligt schackparti.';

  @override
  String get cipherHelpBody2 =>
      'Korta meddelanden (ungefär upp till ~200 tecken) är mest tillförlitliga – vid längre meddelanden kan den slumpmässiga vägen över brädet sluta i förtid i matt eller patt och försöks då igen automatiskt.';

  @override
  String get cipherHelpWarning =>
      'Lösenordet borta = meddelandet borta för alltid. Det finns ingen återställning och inget ”Glömt lösenordet”-alternativ.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Lösenordet är för kort (minst $min tecken).';
  }

  @override
  String get cipherMovesCopied => 'Dragföljden kopierad';

  @override
  String get cipherEncodeIntro =>
      'Kryptera text med ett lösenord – resultatet ser ut som ett helt vanligt schackparti. Korta meddelanden (ungefär upp till ~200 tecken) fungerar mest tillförlitligt: vid längre meddelanden kan den slumpmässiga vägen över brädet sluta i förtid i matt eller patt.';

  @override
  String get cipherMessageLabel => 'Meddelande';

  @override
  String get passwordLabel => 'Lösenord';

  @override
  String get cipherEncodeButton => 'Kryptera & visa som schackparti';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count halvdrag',
      one: '$count halvdrag',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Kopiera dragföljd';

  @override
  String get cipherPlayback => 'Uppspelning:';

  @override
  String cipherLengthOk(int length) {
    return '$length tecken – inom det tillförlitliga intervallet.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length tecken – kan fungera, nya försök blir mer sannolika.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length tecken – klart över det rekommenderade intervallet.';
  }

  @override
  String get cipherNoValidMoves => 'Inga giltiga drag hittades i inmatningen.';

  @override
  String get cipherDecodeIntro =>
      'Klistra in dragföljden (från fliken Kryptera) och lösenordet för att få tillbaka meddelandet.';

  @override
  String get cipherPasteMovesLabel => 'Klistra in dragföljd';

  @override
  String get cipherDecodeButton => 'Dekryptera meddelande';

  @override
  String get cipherDecodedMessage => 'Dekrypterat meddelande:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Drag $ply / $total';
  }

  @override
  String get cipherPause => 'Paus';

  @override
  String get cipherPlay => 'Spela upp';

  @override
  String get cipherStopReset => 'Stoppa & återställ';

  @override
  String get cipherSpeedFast => 'Snabb';

  @override
  String get cipherSpeedNormal => 'Normal';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Meddelandet är för långt för det visuella chiffret (gräns: $limit halvdrag). Använd ett kortare meddelande eller ett kortare lösenord.';
  }

  @override
  String get cipherErrorTerminal =>
      'Chiffret hamnade mitt i kodningen i en slutställning (matt/patt). Ändra meddelandet eller lösenordet.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Ogiltigt eller omöjligt drag på den här platsen i dragföljden: ”$move”.';
  }

  @override
  String get cipherErrorUnknown => 'Okänt fel vid chifferkodningen.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'För många drag för det visuella chiffret (gräns: $limit halvdrag).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Ingen giltig chifferdragföljd (huvuddata saknas eller är fel).';

  @override
  String get cipherErrorCorrupt =>
      'Skadade chifferdata (längden stämmer inte med huvudet).';

  @override
  String get cipherErrorWrongPassword => 'Fel lösenord eller skadade data.';

  @override
  String get connNotConnected => 'Inte ansluten än';

  @override
  String get connDisconnected => 'Anslutningen bröts';

  @override
  String connChatFriend(String text) {
    return 'Vän:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Jag:  $text';
  }

  @override
  String get connNotDecryptable => '[kan inte dekrypteras]';

  @override
  String get connConnectedE2e => 'Ansluten & end-to-end-krypterad.';

  @override
  String get connConnectedNoKey => 'Ansluten (ingen nyckel!).';

  @override
  String get connCreatingInvite => 'Skapar inbjudan …';

  @override
  String get connInviteReady =>
      'Inbjudningskoden är klar. Skicka den till din vän.';

  @override
  String get connConnecting => 'Ansluter …';

  @override
  String get connKeysExchanged => 'Nycklar utbytta, ansluter …';

  @override
  String get connErrorAnswerInvalid => 'Fel: svarskoden är ogiltig';

  @override
  String get connCreatingAnswer => 'Skapar svar …';

  @override
  String get connAnswerReady => 'Svarskoden är klar. Skicka tillbaka den.';

  @override
  String get connErrorInviteInvalid => 'Fel: inbjudningskoden är ogiltig';

  @override
  String get codeCopied => 'Koden kopierad';

  @override
  String get connAbortedMismatch =>
      'Anslutningen avbröts – säkerhetskoden stämde inte.';

  @override
  String get connTitle => 'Anslut online (krypterat)';

  @override
  String get connStartChess => 'STARTA SCHACK';

  @override
  String get fingerprintCompareTitle => 'Jämför säkerhetskoden';

  @override
  String get fingerprintCompareBody =>
      'Läs upp koden för din vän – personligen eller via en annan kanal än inbjudningskoden. Bara om båda sidor ser samma kod är anslutningen säker mot en mellanhand (man-in-the-middle).';

  @override
  String get fingerprintNoMatch => 'Stämmer INTE';

  @override
  String get fingerprintMatch => 'Stämmer';

  @override
  String get connRoleIntro =>
      'En bjuder in, den andra ansluter sig. Nycklarna följer med i koden – från handskakningen är allt end-to-end-krypterat.';

  @override
  String get connInviteButton => 'Bjud in (skapa kod)';

  @override
  String get connJoinButton => 'Gå med (ange kod)';

  @override
  String get copyCode => 'Kopiera kod';

  @override
  String get connCodeNetworkInfo =>
      'Den här koden innehåller också nätverksinformation (bland annat lokala IP-adresser för din enhet) och använder en offentlig STUN-server från Google (stun.l.google.com) för att upprätta anslutningen – inte bara nyckeln. Dela den bara med den person du verkligen vill spela med.';

  @override
  String get connHostStep1 =>
      '1. Skicka den här inbjudningskoden till din vän:';

  @override
  String get connHostStep2 => '2. Klistra in din väns svarskod här:';

  @override
  String get connPasteAnswerHint => 'Klistra in svarskod …';

  @override
  String get connConnectButton => 'Anslut';

  @override
  String get connGuestStep1 => '1. Klistra in din väns inbjudningskod:';

  @override
  String get connPasteInviteHint => 'Klistra in inbjudningskod …';

  @override
  String get connCreateAnswerButton => 'Skapa svar';

  @override
  String get connGuestStep2 =>
      '2. Skicka tillbaka den här svarskoden till din vän:';

  @override
  String get connTestChat => 'Krypterad testchatt:';

  @override
  String get messageHint => 'Meddelande …';

  @override
  String get send => 'Skicka';

  @override
  String get connWireCiphertext =>
      'Det här gick VERKLIGEN över linjen (chiffertext):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Anslutningen bröts: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Motståndaren har gett upp – du vinner!';

  @override
  String get onlineConnectionLost =>
      'Anslutningen till motståndaren förlorades.';

  @override
  String get onlineResignQuestion => 'Ge upp?';

  @override
  String get onlineResignConfirm => 'Vill du verkligen ge upp partiet?';

  @override
  String get cancel => 'Avbryt';

  @override
  String get onlineResign => 'Ge upp';

  @override
  String get onlineYouResigned => 'Du gav upp.';

  @override
  String get back => 'Tillbaka';

  @override
  String get onlineCheckmateWin => 'Schackmatt – du vinner!';

  @override
  String get onlineCheckmateLose => 'Schackmatt – du förlorar.';

  @override
  String get onlineDrawResult => 'Remi.';

  @override
  String get onlineStatusConnectionLost => 'Anslutningen förlorad';

  @override
  String get onlineYourTurn => 'Ditt drag';

  @override
  String get onlineOpponentsTurn => 'Motståndarens drag';

  @override
  String get onlineYourTurnCheck => 'Ditt drag  –  schack!';

  @override
  String get onlineOpponentsTurnCheck => 'Motståndarens drag  –  schack!';

  @override
  String onlineTitle(String side) {
    return 'Onlineschack ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Privat rum (meddelanden & filer)';

  @override
  String get onlineFooter =>
      'Krypterat parti – varje drag går end-to-end-krypterat över linjen.';

  @override
  String get lineErrorFlood => 'motparten skickar för mycket på en gång';

  @override
  String get lineErrorUndecryptable => 'ett meddelande kunde inte dekrypteras';

  @override
  String get lineErrorSendFailed => 'sändningen misslyckades';

  @override
  String get roomErrorEvicted => 'Borttagen ur minnet (för många filer)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Högst $max tecken.';
  }

  @override
  String get roomErrorNotSent => 'Inte skickat';

  @override
  String get roomErrorMaxFileSize => 'Högst 100 MB per fil.';

  @override
  String get roomErrorTooManyTransfers =>
      'Just nu överförs för många filer – vänta tills de har kommit fram.';

  @override
  String get roomErrorTransferAborted => 'Överföringen avbröts';

  @override
  String get roomErrorCancelled => 'Avbruten';

  @override
  String get roomErrorCancelledBySender => 'Avbruten av avsändaren';

  @override
  String get roomErrorWrongOrder => 'Delar i fel ordning';

  @override
  String get roomErrorCorrupt => 'Skadade data';

  @override
  String get roomErrorWrongLength => 'Del har fel längd';

  @override
  String get roomErrorTornOff => 'Överföringen bröts';

  @override
  String get roomErrorIncomplete => 'Filen är ofullständig';

  @override
  String get roomErrorChecksum => 'Fel kontrollsumma – filen kasserad';

  @override
  String voiceFileName(String time) {
    return 'Röstmeddelande-$time';
  }

  @override
  String get roomFriend => 'Vän';

  @override
  String get roomYou => 'Du';

  @override
  String get roomRecordingDiscarded => 'Inspelningen kasserad.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Anslutningen borta – inspelningen kasserad.';

  @override
  String get roomNoMicrophone =>
      'Ingen mikrofon: tillåt åtkomst till mikrofonen (webbläsare: hänglåssymbolen bredvid adressen).';

  @override
  String get roomRecordingTooShort =>
      'Inspelningen är för kort eller oläslig – inget skickades.';

  @override
  String get roomVoiceNotSent => 'Röstmeddelandet skickades inte.';

  @override
  String roomFileTooBig(String name) {
    return '$name: större än 100 MB – inte skickad.';
  }

  @override
  String get roomFileNotSent => 'Filen skickades inte.';

  @override
  String get roomFileUnreadable => 'Filen kunde inte läsas.';

  @override
  String get roomTitle => 'Privat rum';

  @override
  String get roomSubtitle => 'End-to-end-krypterat · ingen server';

  @override
  String get roomSaveFailed => 'Det går inte att spara.';

  @override
  String get roomEmptyTitle => 'Bara ni två';

  @override
  String get roomEmptyBody =>
      'Meddelanden, bilder, röstinspelningar, PDF:er och videor går direkt från enhet till enhet – krypterat, utan server, utan konto. Inget sparas någonstans: stänger ni rummet är historiken borta.';

  @override
  String get roomSendFileTooltip => 'Skicka fil (bild, PDF, ljud, video …)';

  @override
  String get roomMessageHint => 'Meddelande';

  @override
  String get roomRecordVoiceTooltip => 'Spela in röstmeddelande';

  @override
  String get roomDiscardRecordingTooltip => 'Kassera inspelningen';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Inspelning pågår, $minutes minuter $seconds sekunder';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return '$seconds s kvar';
  }

  @override
  String get roomRecordingRunning => 'Inspelning pågår …';

  @override
  String get roomSendVoiceTooltip => 'Skicka röstmeddelande';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Fil $name, $size';
  }

  @override
  String get roomDelivered => 'levererat';

  @override
  String get roomSent => 'skickat';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Spara';

  @override
  String get roomNoPreview =>
      'Ingen förhandsvisning (bilden är för stor eller formatet okänt) – spara för att visa.';

  @override
  String get roomImageCannotShow => 'Bilden kan inte visas här';

  @override
  String get shareMessage =>
      'Honey Badger Chess – schack mot datorn, två spelare på samma enhet eller online direkt från enhet till enhet, utan konto:';

  @override
  String get shareOpenFailed =>
      'Kunde inte öppnas – det går att kopiera länken.';

  @override
  String get shareMenuUnavailable =>
      'Delningsmenyn är inte tillgänglig – det går att kopiera länken.';

  @override
  String get linkCopied => 'Länken kopierad';

  @override
  String get shareTitle => 'Dela Honey Badger Chess';

  @override
  String get shareIntro =>
      'Skicka appen till vänner – eller låt dem skanna QR-koden. Den valda appen öppnas först när du trycker.';

  @override
  String get shareMoreApps => 'Fler appar (delningsmeny)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok och Telegram har ingen egen delningslänk. De visas bara i delningsmenyn om de är installerade på enheten.';

  @override
  String get copyLink => 'Kopiera länk';

  @override
  String get shareQrHint =>
      'Skanna med mobilkameran för att öppna appen.\nQR-koden skapas på din enhet.';

  @override
  String qrCodeSemantics(String data) {
    return 'QR-kod: $data';
  }

  @override
  String get getOnPhoneTitle => 'Få den i mobilen';

  @override
  String get getOnPhoneHint => 'Android-app eller som app på iPhone';

  @override
  String get androidDownload => 'Ladda ned Android-appen';

  @override
  String get androidInstallHelp =>
      'Öppna filen och tryck sedan på ”Installera”. Android frågar en gång om webbläsaren får installera appar – det är normalt för appar utanför Play Butik. Inget konto, ingen reklam.';

  @override
  String get androidOld32bit => 'Äldre mobil (32 bitar)? Ta den här versionen';

  @override
  String get allVersionsChecksums =>
      'Alla versioner + kontrollsummor (SHA-256)';

  @override
  String get iosHeading => 'iPhone & iPad';

  @override
  String get iosInstallHelp =>
      'Öppna sidan i Safari → Dela-symbolen (fyrkant med pil) → ”Lägg till på hemskärmen”. Appen startar sedan som en vanlig app, utan adressfält.';

  @override
  String get noDownloadHeading => 'Utan nedladdning (alla mobiler)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: meny ⋮ → ”Installera appen” eller ”Lägg till på startskärmen”.';

  @override
  String get laptopToPhoneHeading => 'Från laptop till mobil';

  @override
  String get scanWithCamera => 'Skanna med mobilkameran:';

  @override
  String qrToAppAddress(String url) {
    return 'QR-kod till appens adress $url';
  }

  @override
  String get legalTitle => 'Juridiskt';

  @override
  String get legalPrivacy => 'Integritet';

  @override
  String get legalImprint => 'Utgivaruppgifter (Impressum)';

  @override
  String get legalLicenses => 'Licenser för öppen källkod';

  @override
  String get legalGermanBinding =>
      'Den här texten finns bara på tyska. Den tyska versionen är juridiskt bindande.';

  @override
  String get languageTitle => 'Språk';

  @override
  String get languageDevice => 'Enhetens språk';

  @override
  String get languageSearchHint => 'Sök språk …';

  @override
  String get languageNoMatch => 'Inget språk hittades';

  @override
  String get supportTitle => 'Stöd Honey Badger Chess';

  @override
  String get supportBody =>
      'Appen är gratis och utan reklam. Onlinepartier går direkt mellan enheterna. Vill du ändå lämna något kan du skänka frivilligt via PayPal:';

  @override
  String get copyFailedSelectLink =>
      'Det går inte att kopiera – markera länken';

  @override
  String get startVsBadger => 'Mot Grävlingen';

  @override
  String get startVsBadgerHint => 'Mot datorn · 3 nivåer';

  @override
  String get startTwoPlayers => 'Två spelare';

  @override
  String get startTwoPlayersHint => 'En enhet, turas om att dra';

  @override
  String get startOnline => 'Online – direkt';

  @override
  String get startOnlineHint => 'Utan server och konto, end-to-end-krypterat';

  @override
  String get startCipherHint => 'Göm text som ett schackparti';

  @override
  String get startShare => 'Dela';

  @override
  String get startSupport => 'Stöd';

  @override
  String get themeDark => 'Mörkt';

  @override
  String get themeLight => 'Ljust';

  @override
  String get soundOn => 'Ljud på';

  @override
  String get soundOff => 'Ljud av';

  @override
  String get startTagline => 'Schack med bett. Direkt från enhet till enhet.';

  @override
  String get logoSemantics =>
      'Logotyp: honungsgrävling framför en schackspringare';

  @override
  String updateTitel(String version) {
    return 'Ny version $version tillgänglig';
  }

  @override
  String get updateText =>
      'Webbläsaren laddar ner filen. Öppna den sedan och tryck på ”Installera”.';

  @override
  String get updateJetzt => 'Uppdatera nu';

  @override
  String get updateSpaeter => 'Senare';

  @override
  String get onlineWaitingPeer => 'Väntar på motspelarens app …';

  @override
  String get onlineStatusUpdateBoth => 'Båda behöver uppdatera appen';

  @override
  String get onlineUpdateBothTitle => 'Olika appversioner';

  @override
  String get onlineUpdateBothBody =>
      'Den andra appen har en äldre eller nyare version. För att inga felaktiga drag ska uppstå spelas inget parti. Båda behöver uppdatera appen och ansluta igen.';

  @override
  String get onlineDesync =>
      'De två brädena stämmer inte längre överens. Partiet avslutades för att inga felaktiga drag ska uppstå.';

  @override
  String get onlineMoreActions => 'Fler åtgärder';

  @override
  String get onlineOfferDraw => 'Erbjud remi';

  @override
  String get onlineDrawOfferPending => 'Remi erbjuden – väntar på svar …';

  @override
  String get onlineDrawOfferTitle => 'Remierbjudande';

  @override
  String get onlineDrawOfferBody => 'Din motspelare erbjuder remi. Acceptera?';

  @override
  String get onlineAccept => 'Acceptera';

  @override
  String get onlineDecline => 'Avböj';

  @override
  String get onlineDrawAgreed => 'Remi överenskommen.';

  @override
  String get onlineDrawDeclined => 'Ditt remierbjudande avböjdes.';

  @override
  String get onlineRequestUndo => 'Be att få ta tillbaka drag';

  @override
  String get onlineUndoPending => 'Begäran skickad – väntar på svar …';

  @override
  String get onlineUndoRequestTitle => 'Ta tillbaka drag';

  @override
  String get onlineUndoRequestBody =>
      'Din motspelare vill ta tillbaka sitt senaste drag. Okej?';

  @override
  String get onlineUndoDone => 'Draget togs tillbaka.';

  @override
  String get onlineUndoDeclined =>
      'Din begäran om att ta tillbaka draget avböjdes.';

  @override
  String get onlineOfferExpired => 'Erbjudandet gäller inte längre.';

  @override
  String get promotionTitle => 'Förvandla till …';

  @override
  String get aiColorChoice => 'Välj färg';

  @override
  String get aiColorWhite => 'Spela som vit';

  @override
  String get aiColorBlack => 'Spela som svart';

  @override
  String get aiColorRandom => 'Slumpad färg';

  @override
  String gameYouPlayBlack(String level) {
    return 'Du spelar svart (nederst) · Nivå: $level';
  }

  @override
  String get shareCode => 'Dela kod';

  @override
  String announceMove(String piece, String square) {
    return '$piece till $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece slår på $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: kort rockad';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: lång rockad';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, förvandling till $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Schack!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Schackmatt.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Patt – remi.';
  }

  @override
  String get connHelpTitle => 'Så ansluter du';

  @override
  String get connHelpStep1 =>
      '1. En person bjuder in och skickar sin inbjudningskod till den andra, till exempel via Dela eller Kopiera.';

  @override
  String get connHelpStep2 =>
      '2. Den andra personen går med, klistrar in koden och skickar tillbaka svarskoden.';

  @override
  String get connHelpStep3 =>
      '3. Personen som bjöd in klistrar in svarskoden och ansluter.';

  @override
  String get connHelpStep4 =>
      '4. Båda jämför säkerhetskoden, helst i telefon eller personligen. Bekräfta bara om den är likadan.';

  @override
  String get connHelpNetwork =>
      'Bra att veta: För att upprätta anslutningen använder appen STUN-tjänsten från Google. Den ser era IP-adresser, men inte dragen eller meddelandena. I vissa nät (t.ex. företags- eller mobilnät) går det inte att ansluta; då hjälper ofta ett annat nät, till exempel Wi-Fi i stället för mobildata.';

  @override
  String get close => 'Stäng';
}
