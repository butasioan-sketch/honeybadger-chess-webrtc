// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get onboardingSkip => 'Spring over';

  @override
  String get onboardingNext => 'Næste';

  @override
  String get onboardingStart => 'Kom i gang';

  @override
  String get onboarding1Title => 'Skak med bid';

  @override
  String get onboarding1Body =>
      'Mod Grævlingen (computeren) eller to spillere på samme enhed – fladt ovenfra eller som bordvisning.';

  @override
  String get onboarding2Title => 'Direkte fra enhed til enhed';

  @override
  String get onboarding2Body =>
      'Onlinepartier og det private rum kører direkte mellem to enheder (WebRTC, end-to-end-krypteret) – ingen server, ingen konto. I udveksler en kode og bekræfter en kort sikkerhedskode. Derefter går træk, beskeder, billeder, PDF\'er, lyd og videoer kun frem og tilbage mellem jer to.';

  @override
  String get onboarding3Title => 'Hemmelig besked i spillet';

  @override
  String get onboarding3Body =>
      'Med en adgangskode kan en besked forvandles til et helt almindeligt skakparti – trækkene er beskeden. Det er heller ikke en beskedtjeneste: du skal selv give trækfølgen videre.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Hvid';

  @override
  String get sideBlack => 'Sort';

  @override
  String get newGame => 'Nyt parti';

  @override
  String get backToMenu => 'Til menuen';

  @override
  String get gameOverTitle => 'Partiet er slut';

  @override
  String checkmateWins(String winner) {
    return 'Skakmat! $winner vinder.';
  }

  @override
  String get resultStalemate => 'Pat – remis.';

  @override
  String get resultThreefold => 'Remis ved stillingsgentagelse.';

  @override
  String get resultInsufficientMaterial => 'Remis – utilstrækkeligt materiale.';

  @override
  String get resultDraw => 'Uafgjort.';

  @override
  String get statusCheckmate => 'Skakmat';

  @override
  String get statusDraw => 'Remis';

  @override
  String get statusComputerThinking => 'Computeren tænker …';

  @override
  String statusToMove(String side) {
    return '$side i trækket';
  }

  @override
  String statusToMoveCheck(String side) {
    return '$side i trækket  –  skak!';
  }

  @override
  String get boardViewTop => 'Set ovenfra';

  @override
  String get boardViewTable => 'Bordvisning';

  @override
  String get undoMove => 'Fortryd træk';

  @override
  String get difficulty => 'Sværhedsgrad';

  @override
  String get difficultyEasy => 'Let';

  @override
  String get difficultyMedium => 'Middel';

  @override
  String get difficultyHard => 'Svær';

  @override
  String gameYouPlayWhite(String level) {
    return 'Du spiller hvid (nederst) · Niveau: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Lokalt parti for to spillere';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'hvid konge',
      'queen': 'hvid dronning',
      'rook': 'hvidt tårn',
      'bishop': 'hvid løber',
      'knight': 'hvid springer',
      'pawn': 'hvid bonde',
      'other': 'hvid brik',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'sort konge',
      'queen': 'sort dronning',
      'rook': 'sort tårn',
      'bishop': 'sort løber',
      'knight': 'sort springer',
      'pawn': 'sort bonde',
      'other': 'sort brik',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'tom';

  @override
  String get squareSelected => 'valgt';

  @override
  String get squareMovePossible => 'træk muligt';

  @override
  String get squareCapturePossible => 'slag muligt';

  @override
  String get squareLastMove => 'sidste træk';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Drej brættet til venstre';

  @override
  String get boardRotateReset => 'Ret brættet op';

  @override
  String get boardRotateRight => 'Drej brættet til højre';

  @override
  String get cipherTitle => 'Hemmelig besked';

  @override
  String get cipherHelpTooltip => 'Hvad er det?';

  @override
  String get cipherTabEncode => 'Kryptér';

  @override
  String get cipherTabDecode => 'Dekryptér';

  @override
  String get cipherHelpTitle => 'Trækkene er beskeden';

  @override
  String get cipherHelpBody1 =>
      'Dette er ikke en beskedtjeneste. Der er ingen servere, ingen levering, ingen kontakter – kun en trækfølge, som du selv kopierer og på en eller anden måde får over til den anden person (chat, e-mail, en seddel, hvad I har lyst til). Den, der ser trækfølgen uden at kende adgangskoden, ser kun et helt almindeligt skakparti.';

  @override
  String get cipherHelpBody2 =>
      'Korte beskeder (cirka op til ~200 tegn) er de mest pålidelige – ved længere beskeder kan den tilfældige vej hen over brættet ende for tidligt i mat eller pat, og så prøves der automatisk igen.';

  @override
  String get cipherHelpWarning =>
      'Adgangskode væk = besked væk for altid. Der er ingen gendannelse og ingen \"Glemt adgangskode\"-mulighed.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Adgangskoden er for kort (mindst $min tegn).';
  }

  @override
  String get cipherMovesCopied => 'Trækfølge kopieret';

  @override
  String get cipherEncodeIntro =>
      'Kryptér tekst med en adgangskode – resultatet ligner et helt almindeligt skakparti. Korte beskeder (cirka op til ~200 tegn) fungerer mest pålideligt: ved længere beskeder kan den tilfældige vej hen over brættet ende for tidligt i mat eller pat.';

  @override
  String get cipherMessageLabel => 'Besked';

  @override
  String get passwordLabel => 'Adgangskode';

  @override
  String get cipherEncodeButton => 'Kryptér & vis som skakparti';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count halvtræk',
      one: '$count halvtræk',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Kopiér trækfølge';

  @override
  String get cipherPlayback => 'Afspilning:';

  @override
  String cipherLengthOk(int length) {
    return '$length tegn – inden for det pålidelige område.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length tegn – kan lykkes, nye forsøg bliver mere sandsynlige.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length tegn – et godt stykke over det anbefalede område.';
  }

  @override
  String get cipherNoValidMoves =>
      'Der blev ikke fundet gyldige træk i inputtet.';

  @override
  String get cipherDecodeIntro =>
      'Indsæt trækfølgen (fra fanen Kryptér) og adgangskoden for at få beskeden tilbage.';

  @override
  String get cipherPasteMovesLabel => 'Indsæt trækfølge';

  @override
  String get cipherDecodeButton => 'Dekryptér besked';

  @override
  String get cipherDecodedMessage => 'Dekrypteret besked:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Træk $ply / $total';
  }

  @override
  String get cipherPause => 'Pause';

  @override
  String get cipherPlay => 'Afspil';

  @override
  String get cipherStopReset => 'Stop & nulstil';

  @override
  String get cipherSpeedFast => 'Hurtig';

  @override
  String get cipherSpeedNormal => 'Normal';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Beskeden er for lang til den visuelle cipher (grænse: $limit halvtræk). Brug en kortere besked eller en kortere adgangskode.';
  }

  @override
  String get cipherErrorTerminal =>
      'Cipheren er midt i kodningen havnet i en slutstilling (mat/pat). Ændr beskeden eller adgangskoden.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Ugyldigt eller umuligt træk på dette sted i trækfølgen: \"$move\".';
  }

  @override
  String get cipherErrorUnknown => 'Ukendt fejl ved cipher-kodningen.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'For mange træk til den visuelle cipher (grænse: $limit halvtræk).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Ingen gyldig cipher-trækfølge (headerdata mangler eller er forkerte).';

  @override
  String get cipherErrorCorrupt =>
      'Beskadigede cipher-data (længden passer ikke til headeren).';

  @override
  String get cipherErrorWrongPassword =>
      'Forkert adgangskode eller beskadigede data.';

  @override
  String get connNotConnected => 'Ikke forbundet endnu';

  @override
  String get connDisconnected => 'Forbindelsen er afbrudt';

  @override
  String connChatFriend(String text) {
    return 'Ven:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Mig:  $text';
  }

  @override
  String get connNotDecryptable => '[kan ikke dekrypteres]';

  @override
  String get connConnectedE2e => 'Forbundet & end-to-end-krypteret.';

  @override
  String get connConnectedNoKey => 'Forbundet (ingen nøgle!).';

  @override
  String get connCreatingInvite => 'Opretter invitation …';

  @override
  String get connInviteReady =>
      'Invitationskoden er klar. Send den til din ven.';

  @override
  String get connConnecting => 'Forbinder …';

  @override
  String get connKeysExchanged => 'Nøgler udvekslet, forbinder …';

  @override
  String get connErrorAnswerInvalid => 'Fejl: svarkoden er ugyldig';

  @override
  String get connCreatingAnswer => 'Opretter svar …';

  @override
  String get connAnswerReady => 'Svarkoden er klar. Send den tilbage.';

  @override
  String get connErrorInviteInvalid => 'Fejl: invitationskoden er ugyldig';

  @override
  String get codeCopied => 'Kode kopieret';

  @override
  String get connAbortedMismatch =>
      'Forbindelsen blev afbrudt – sikkerhedskoden passede ikke.';

  @override
  String get connTitle => 'Forbind online (krypteret)';

  @override
  String get connStartChess => 'START SKAK';

  @override
  String get fingerprintCompareTitle => 'Sammenlign sikkerhedskode';

  @override
  String get fingerprintCompareBody =>
      'Læs koden højt for din ven – personligt eller via en anden kanal end invitationskoden. Kun hvis begge sider ser den samme kode, er forbindelsen sikret mod en mellemmand (man-in-the-middle).';

  @override
  String get fingerprintNoMatch => 'Passer IKKE';

  @override
  String get fingerprintMatch => 'Passer';

  @override
  String get connRoleIntro =>
      'Den ene inviterer, den anden deltager. Nøglerne rejser med i koden – fra håndtrykket er alt end-to-end-krypteret.';

  @override
  String get connInviteButton => 'Invitér (opret kode)';

  @override
  String get connJoinButton => 'Deltag (indtast kode)';

  @override
  String get copyCode => 'Kopiér kode';

  @override
  String get connCodeNetworkInfo =>
      'Denne kode indeholder også netværksoplysninger (bl.a. lokale IP-adresser på din enhed) og bruger en offentlig STUN-server fra Google (stun.l.google.com) til at oprette forbindelsen – ikke kun nøglen. Del den kun med den person, du virkelig vil spille med.';

  @override
  String get connHostStep1 => '1. Send denne invitationskode til din ven:';

  @override
  String get connHostStep2 => '2. Indsæt din vens svarkode her:';

  @override
  String get connPasteAnswerHint => 'Indsæt svarkode …';

  @override
  String get connConnectButton => 'Forbind';

  @override
  String get connGuestStep1 => '1. Indsæt din vens invitationskode:';

  @override
  String get connPasteInviteHint => 'Indsæt invitationskode …';

  @override
  String get connCreateAnswerButton => 'Opret svar';

  @override
  String get connGuestStep2 => '2. Send denne svarkode tilbage til din ven:';

  @override
  String get connTestChat => 'Krypteret testchat:';

  @override
  String get messageHint => 'Besked …';

  @override
  String get send => 'Send';

  @override
  String get connWireCiphertext =>
      'Dette gik VIRKELIG over linjen (krypteret tekst):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Forbindelsen er afbrudt: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Modstanderen har opgivet – du vinder!';

  @override
  String get onlineConnectionLost => 'Forbindelsen til modstanderen er tabt.';

  @override
  String get onlineResignQuestion => 'Opgive?';

  @override
  String get onlineResignConfirm => 'Vil du virkelig opgive partiet?';

  @override
  String get cancel => 'Annuller';

  @override
  String get onlineResign => 'Opgiv';

  @override
  String get onlineYouResigned => 'Du har opgivet.';

  @override
  String get back => 'Tilbage';

  @override
  String get onlineCheckmateWin => 'Skakmat – du vinder!';

  @override
  String get onlineCheckmateLose => 'Skakmat – du taber.';

  @override
  String get onlineDrawResult => 'Remis.';

  @override
  String get onlineStatusConnectionLost => 'Forbindelsen er tabt';

  @override
  String get onlineYourTurn => 'Dit træk';

  @override
  String get onlineOpponentsTurn => 'Modstanderens træk';

  @override
  String get onlineYourTurnCheck => 'Dit træk  –  skak!';

  @override
  String get onlineOpponentsTurnCheck => 'Modstanderens træk  –  skak!';

  @override
  String onlineTitle(String side) {
    return 'Onlineskak ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Privat rum (beskeder & filer)';

  @override
  String get onlineFooter =>
      'Krypteret parti – hvert træk går end-to-end-krypteret over linjen.';

  @override
  String get lineErrorFlood => 'modparten sender for meget på én gang';

  @override
  String get lineErrorUndecryptable => 'en besked kunne ikke dekrypteres';

  @override
  String get lineErrorSendFailed => 'afsendelse mislykkedes';

  @override
  String get roomErrorEvicted => 'Fjernet fra hukommelsen (for mange filer)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Højst $max tegn.';
  }

  @override
  String get roomErrorNotSent => 'Ikke sendt';

  @override
  String get roomErrorMaxFileSize => 'Højst 100 MB pr. fil.';

  @override
  String get roomErrorTooManyTransfers =>
      'Der er for mange filer undervejs lige nu – vent, til de er kommet frem.';

  @override
  String get roomErrorTransferAborted => 'Overførslen blev afbrudt';

  @override
  String get roomErrorCancelled => 'Annulleret';

  @override
  String get roomErrorCancelledBySender => 'Annulleret af afsenderen';

  @override
  String get roomErrorWrongOrder => 'Dele i forkert rækkefølge';

  @override
  String get roomErrorCorrupt => 'Beskadigede data';

  @override
  String get roomErrorWrongLength => 'Del har forkert længde';

  @override
  String get roomErrorTornOff => 'Overførslen blev brudt';

  @override
  String get roomErrorIncomplete => 'Filen er ufuldstændig';

  @override
  String get roomErrorChecksum => 'Forkert kontrolsum – filen kasseret';

  @override
  String voiceFileName(String time) {
    return 'Talebesked-$time';
  }

  @override
  String get roomFriend => 'Ven';

  @override
  String get roomYou => 'Dig';

  @override
  String get roomRecordingDiscarded => 'Optagelsen er kasseret.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Forbindelsen er væk – optagelsen er kasseret.';

  @override
  String get roomNoMicrophone =>
      'Ingen mikrofon: Giv adgang til mikrofonen (browser: hængelåsikonet ved siden af adressen).';

  @override
  String get roomRecordingTooShort =>
      'Optagelsen er for kort eller ulæselig – intet sendt.';

  @override
  String get roomVoiceNotSent => 'Talebeskeden blev ikke sendt.';

  @override
  String roomFileTooBig(String name) {
    return '$name: større end 100 MB – ikke sendt.';
  }

  @override
  String get roomFileNotSent => 'Filen blev ikke sendt.';

  @override
  String get roomFileUnreadable => 'Filen kunne ikke læses.';

  @override
  String get roomTitle => 'Privat rum';

  @override
  String get roomSubtitle => 'End-to-end-krypteret · ingen server';

  @override
  String get roomSaveFailed => 'Kan ikke gemme.';

  @override
  String get roomEmptyTitle => 'Kun jer to';

  @override
  String get roomEmptyBody =>
      'Beskeder, billeder, taleoptagelser, PDF\'er og videoer går direkte fra enhed til enhed – krypteret, uden server, uden konto. Intet gemmes nogen steder: Lukker I rummet, er historikken væk.';

  @override
  String get roomSendFileTooltip => 'Send fil (billede, PDF, lyd, video …)';

  @override
  String get roomMessageHint => 'Besked';

  @override
  String get roomRecordVoiceTooltip => 'Optag talebesked';

  @override
  String get roomDiscardRecordingTooltip => 'Kassér optagelsen';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Optager, $minutes minutter $seconds sekunder';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return '$seconds s tilbage';
  }

  @override
  String get roomRecordingRunning => 'Optager …';

  @override
  String get roomSendVoiceTooltip => 'Send talebesked';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Fil $name, $size';
  }

  @override
  String get roomDelivered => 'leveret';

  @override
  String get roomSent => 'sendt';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Gem';

  @override
  String get roomNoPreview =>
      'Ingen forhåndsvisning (billedet er for stort eller formatet ukendt) – gem det for at se det.';

  @override
  String get roomImageCannotShow => 'Billedet kan ikke vises her';

  @override
  String get shareMessage =>
      'Honey Badger Chess – skak mod computeren, to spillere på samme enhed eller online direkte fra enhed til enhed, uden konto:';

  @override
  String get shareOpenFailed => 'Kunne ikke åbnes – du kan kopiere linket.';

  @override
  String get shareMenuUnavailable =>
      'Delingsmenuen er ikke tilgængelig – du kan kopiere linket.';

  @override
  String get linkCopied => 'Link kopieret';

  @override
  String get shareTitle => 'Del Honey Badger Chess';

  @override
  String get shareIntro =>
      'Send appen til venner – eller lad dem scanne QR-koden. Den valgte app åbner først, når du trykker.';

  @override
  String get shareMoreApps => 'Flere apps (delingsmenu)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok og Telegram har ikke deres eget delingslink. De vises kun i delingsmenuen, hvis de er installeret på enheden.';

  @override
  String get copyLink => 'Kopiér link';

  @override
  String get shareQrHint =>
      'Scan med telefonens kamera for at åbne appen.\nQR-koden laves på din enhed.';

  @override
  String qrCodeSemantics(String data) {
    return 'QR-kode: $data';
  }

  @override
  String get getOnPhoneTitle => 'Få den på mobilen';

  @override
  String get getOnPhoneHint => 'Android-app eller som app på iPhone';

  @override
  String get androidDownload => 'Download Android-appen';

  @override
  String get androidInstallHelp =>
      'Åbn filen, og tryk derefter på \"Installer\". Android spørger én gang, om browseren må installere apps – det er normalt for apps uden for Play Butik. Ingen konto, ingen reklamer.';

  @override
  String get androidOld32bit => 'Ældre telefon (32 bit)? Brug denne version';

  @override
  String get allVersionsChecksums => 'Alle versioner + kontrolsummer (SHA-256)';

  @override
  String get iosHeading => 'iPhone & iPad';

  @override
  String get iosInstallHelp =>
      'Åbn siden i Safari → Del-symbolet (firkant med pil) → \"Føj til hjemmeskærm\". Appen starter så som en almindelig app uden adresselinje.';

  @override
  String get noDownloadHeading => 'Uden download (alle telefoner)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: menu ⋮ → \"Installer app\" eller \"Føj til startskærm\".';

  @override
  String get laptopToPhoneHeading => 'Fra laptop til mobil';

  @override
  String get scanWithCamera => 'Scan med telefonens kamera:';

  @override
  String qrToAppAddress(String url) {
    return 'QR-kode til appens adresse $url';
  }

  @override
  String get legalTitle => 'Juridisk';

  @override
  String get legalPrivacy => 'Privatliv';

  @override
  String get legalImprint => 'Kolofon (Impressum)';

  @override
  String get legalLicenses => 'Open source-licenser';

  @override
  String get legalGermanBinding =>
      'Denne tekst findes kun på tysk. Den tyske version er juridisk bindende.';

  @override
  String get languageTitle => 'Sprog';

  @override
  String get languageDevice => 'Enhedens sprog';

  @override
  String get languageSearchHint => 'Søg efter sprog …';

  @override
  String get languageNoMatch => 'Intet sprog fundet';

  @override
  String get supportTitle => 'Støt Honey Badger Chess';

  @override
  String get supportBody =>
      'Appen er gratis og uden reklamer. Onlinepartier kører direkte mellem enhederne. Vil du alligevel give noget, kan du donere frivilligt via PayPal:';

  @override
  String get copyFailedSelectLink => 'Kopiering ikke mulig – markér linket';

  @override
  String get startVsBadger => 'Mod Grævlingen';

  @override
  String get startVsBadgerHint => 'Mod computeren · 3 niveauer';

  @override
  String get startTwoPlayers => 'To spillere';

  @override
  String get startTwoPlayersHint => 'Én enhed, skiftevis træk';

  @override
  String get startOnline => 'Online – direkte';

  @override
  String get startOnlineHint => 'Uden server og konto, end-to-end-krypteret';

  @override
  String get startCipherHint => 'Skjul tekst som et skakparti';

  @override
  String get startShare => 'Del';

  @override
  String get startSupport => 'Støt';

  @override
  String get themeDark => 'Mørk';

  @override
  String get themeLight => 'Lys';

  @override
  String get soundOn => 'Lyd til';

  @override
  String get soundOff => 'Lyd fra';

  @override
  String get startTagline => 'Skak med bid. Direkte fra enhed til enhed.';

  @override
  String get logoSemantics => 'Logo: honninggrævling foran en skakspringer';

  @override
  String updateTitel(String version) {
    return 'Ny version $version tilgængelig';
  }

  @override
  String get updateText =>
      'Browseren downloader filen. Åbn den derefter, og tryk på »Installer«.';

  @override
  String get updateJetzt => 'Opdater nu';

  @override
  String get updateSpaeter => 'Senere';

  @override
  String get onlineWaitingPeer => 'Venter på modstanderens app …';

  @override
  String get onlineStatusUpdateBoth => 'Opdatér begge appen';

  @override
  String get onlineUpdateBothTitle => 'Forskellige appversioner';

  @override
  String get onlineUpdateBothBody =>
      'Den anden app har en ældre eller nyere version. For at undgå forkerte træk spilles der ikke. Opdatér begge appen, og forbind igen.';

  @override
  String get onlineDesync =>
      'De to brætter stemmer ikke længere overens. Partiet er afsluttet, så der ikke opstår forkerte træk.';

  @override
  String get onlineMoreActions => 'Flere handlinger';

  @override
  String get onlineOfferDraw => 'Tilbyd remis';

  @override
  String get onlineDrawOfferPending => 'Remis tilbudt – venter på svar …';

  @override
  String get onlineDrawOfferTitle => 'Remistilbud';

  @override
  String get onlineDrawOfferBody => 'Din modstander tilbyder remis. Acceptér?';

  @override
  String get onlineAccept => 'Acceptér';

  @override
  String get onlineDecline => 'Afvis';

  @override
  String get onlineDrawAgreed => 'Remis aftalt.';

  @override
  String get onlineDrawDeclined => 'Dit remistilbud blev afvist.';

  @override
  String get onlineRequestUndo => 'Bed om at fortryde';

  @override
  String get onlineUndoPending => 'Fortrydelse ønsket – venter på svar …';

  @override
  String get onlineUndoRequestTitle => 'Fortryd træk';

  @override
  String get onlineUndoRequestBody =>
      'Din modstander vil gerne fortryde sit sidste træk. Er du indforstået?';

  @override
  String get onlineUndoDone => 'Trækket er fortrudt.';

  @override
  String get onlineUndoDeclined =>
      'Din anmodning om at fortryde trækket blev afvist.';

  @override
  String get onlineOfferExpired => 'Tilbuddet gælder ikke længere.';

  @override
  String get promotionTitle => 'Forvandl til …';

  @override
  String get aiColorChoice => 'Vælg farve';

  @override
  String get aiColorWhite => 'Spil som hvid';

  @override
  String get aiColorBlack => 'Spil som sort';

  @override
  String get aiColorRandom => 'Tilfældig farve';

  @override
  String gameYouPlayBlack(String level) {
    return 'Du spiller sort (nederst) · Niveau: $level';
  }

  @override
  String get shareCode => 'Del kode';

  @override
  String announceMove(String piece, String square) {
    return '$piece til $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece slår på $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: kort rokade';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: lang rokade';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, forvandling til $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Skak!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Skakmat.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Pat – remis.';
  }

  @override
  String get connHelpTitle => 'Sådan forbinder du';

  @override
  String get connHelpStep1 =>
      '1. Den ene inviterer og sender sin invitationskode til den anden, fx ved at dele eller kopiere den.';

  @override
  String get connHelpStep2 =>
      '2. Den anden deltager, indsætter koden og sender svarkoden tilbage.';

  @override
  String get connHelpStep3 =>
      '3. Den, der inviterede, indsætter svarkoden og forbinder.';

  @override
  String get connHelpStep4 =>
      '4. Sammenlign begge sikkerhedskoden, helst i telefonen eller ansigt til ansigt. Bekræft kun, hvis den er ens.';

  @override
  String get connHelpNetwork =>
      'Godt at vide: Til at oprette forbindelsen bruger appen Googles STUN-tjeneste. Den ser jeres IP-adresser, men ikke trækkene eller beskederne. I nogle netværk (fx firma- eller mobilnetværk) kan der ikke oprettes forbindelse; så hjælper et andet netværk ofte, fx Wi-Fi i stedet for mobildata.';

  @override
  String get close => 'Luk';
}
