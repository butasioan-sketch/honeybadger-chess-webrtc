// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovenian (`sl`).
class AppLocalizationsSl extends AppLocalizations {
  AppLocalizationsSl([String locale = 'sl']) : super(locale);

  @override
  String get onboardingSkip => 'Preskoči';

  @override
  String get onboardingNext => 'Naprej';

  @override
  String get onboardingStart => 'Začnimo';

  @override
  String get onboarding1Title => 'Šah z zobmi';

  @override
  String get onboarding1Body =>
      'Igrajte proti Jazbecu (računalniku) ali v dvoje na eni napravi – ravno od zgoraj ali v pogledu mize.';

  @override
  String get onboarding2Title => 'Od naprave do naprave';

  @override
  String get onboarding2Body =>
      'Spletna partija in zasebna soba potekata neposredno med dvema napravama (WebRTC, šifrirano od konca do konca) – brez strežnika, brez računa. Izmenjata kodo in potrdita kratko varnostno kodo. Nato gredo poteze, sporočila, slike, PDF-ji, zvok in videoposnetki samo med vama.';

  @override
  String get onboarding3Title => 'Skrivno sporočilo v partiji';

  @override
  String get onboarding3Body =>
      'Sporočilo lahko z geslom spremenite v povsem običajno šahovsko partijo – poteze so sporočilo. Tudi to ni sporočilnik: zaporedje potez morate posredovati sami.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Beli';

  @override
  String get sideBlack => 'Črni';

  @override
  String get newGame => 'Nova partija';

  @override
  String get backToMenu => 'Nazaj v meni';

  @override
  String get gameOverTitle => 'Konec partije';

  @override
  String checkmateWins(String winner) {
    return 'Šah mat! $winner zmaga.';
  }

  @override
  String get resultStalemate => 'Pat – remi.';

  @override
  String get resultThreefold => 'Remi zaradi trikratne ponovitve pozicije.';

  @override
  String get resultInsufficientMaterial => 'Remi – premalo materiala.';

  @override
  String get resultDraw => 'Remi.';

  @override
  String get statusCheckmate => 'Šah mat';

  @override
  String get statusDraw => 'Remi';

  @override
  String get statusComputerThinking => 'Računalnik razmišlja …';

  @override
  String statusToMove(String side) {
    return '$side je na potezi';
  }

  @override
  String statusToMoveCheck(String side) {
    return '$side je na potezi  –  šah!';
  }

  @override
  String get boardViewTop => 'Pogled od zgoraj';

  @override
  String get boardViewTable => 'Pogled mize';

  @override
  String get undoMove => 'Razveljavi potezo';

  @override
  String get difficulty => 'Težavnost';

  @override
  String get difficultyEasy => 'Lahko';

  @override
  String get difficultyMedium => 'Srednje';

  @override
  String get difficultyHard => 'Težko';

  @override
  String gameYouPlayWhite(String level) {
    return 'Igrate z belimi (spodaj) · Stopnja: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Partija v dvoje na eni napravi';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'beli kralj',
      'queen': 'bela dama',
      'rook': 'bela trdnjava',
      'bishop': 'beli lovec',
      'knight': 'beli skakač',
      'pawn': 'beli kmet',
      'other': 'bela figura',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'črni kralj',
      'queen': 'črna dama',
      'rook': 'črna trdnjava',
      'bishop': 'črni lovec',
      'knight': 'črni skakač',
      'pawn': 'črni kmet',
      'other': 'črna figura',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'prazno';

  @override
  String get squareSelected => 'izbrano';

  @override
  String get squareMovePossible => 'poteza možna';

  @override
  String get squareCapturePossible => 'jemanje možno';

  @override
  String get squareLastMove => 'zadnja poteza';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Zavrti desko levo';

  @override
  String get boardRotateReset => 'Poravnaj desko';

  @override
  String get boardRotateRight => 'Zavrti desko desno';

  @override
  String get cipherTitle => 'Skrivno sporočilo';

  @override
  String get cipherHelpTooltip => 'Kaj je to?';

  @override
  String get cipherTabEncode => 'Šifriraj';

  @override
  String get cipherTabDecode => 'Dešifriraj';

  @override
  String get cipherHelpTitle => 'Poteze so sporočilo';

  @override
  String get cipherHelpBody1 =>
      'To ni sporočilnik. Ni strežnikov, ni dostave, ni stikov – samo zaporedje potez, ki ga sami kopirate in nekako dostavite drugi osebi (klepet, e-pošta, listek, kakor želite). Kdor vidi poteze, gesla pa ne pozna, vidi le običajno šahovsko partijo.';

  @override
  String get cipherHelpBody2 =>
      'Kratka sporočila (približno do ~200 znakov) so najzanesljivejša – pri daljših sporočilih se lahko naključna pot po deski predčasno konča z matom/patom in se nato samodejno ponovi.';

  @override
  String get cipherHelpWarning =>
      'Izgubljeno geslo = za vedno izgubljeno sporočilo. Obnovitve ni in ni možnosti »Pozabljeno geslo«.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Geslo je prekratko (vsaj $min znakov).';
  }

  @override
  String get cipherMovesCopied => 'Poteze kopirane';

  @override
  String get cipherEncodeIntro =>
      'Šifrirajte besedilo z geslom – rezultat je videti kot običajna šahovska partija. Kratka sporočila (približno do ~200 znakov) delujejo najzanesljiveje: pri daljših sporočilih se lahko naključna pot po deski predčasno konča z matom/patom.';

  @override
  String get cipherMessageLabel => 'Sporočilo';

  @override
  String get passwordLabel => 'Geslo';

  @override
  String get cipherEncodeButton => 'Šifriraj in prikaži kot partijo';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count polpotez',
      few: '$count polpoteze',
      two: '$count polpotezi',
      one: '$count polpoteza',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Kopiraj poteze';

  @override
  String get cipherPlayback => 'Predvajanje:';

  @override
  String cipherLengthOk(int length) {
    return '$length znakov – v zanesljivem obsegu.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length znakov – morda bo delovalo, ponovni poskusi so verjetnejši.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length znakov – precej nad priporočenim obsegom.';
  }

  @override
  String get cipherNoValidMoves => 'V vnosu ni veljavnih potez.';

  @override
  String get cipherDecodeIntro =>
      'Prilepite poteze (z zavihka Šifriraj) in geslo, da dobite sporočilo nazaj.';

  @override
  String get cipherPasteMovesLabel => 'Prilepite poteze';

  @override
  String get cipherDecodeButton => 'Dešifriraj sporočilo';

  @override
  String get cipherDecodedMessage => 'Dešifrirano sporočilo:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Poteza $ply / $total';
  }

  @override
  String get cipherPause => 'Premor';

  @override
  String get cipherPlay => 'Predvajaj';

  @override
  String get cipherStopReset => 'Ustavi in ponastavi';

  @override
  String get cipherSpeedFast => 'Hitro';

  @override
  String get cipherSpeedNormal => 'Običajno';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Sporočilo je predolgo za vizualno šifro (omejitev: $limit polpotez). Uporabite krajše sporočilo ali krajše geslo.';
  }

  @override
  String get cipherErrorTerminal =>
      'Šifra je sredi kodiranja prišla v končno pozicijo (mat/pat). Spremenite sporočilo ali geslo.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Neveljavna ali nemogoča poteza na tem mestu zaporedja: »$move«.';
  }

  @override
  String get cipherErrorUnknown => 'Neznana napaka pri kodiranju šifre.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Preveč potez za vizualno šifro (omejitev: $limit polpotez).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Ni veljavno zaporedje potez šifre (glava manjka ali je napačna).';

  @override
  String get cipherErrorCorrupt =>
      'Poškodovani podatki šifre (dolžina se ne ujema z glavo).';

  @override
  String get cipherErrorWrongPassword =>
      'Napačno geslo ali poškodovani podatki.';

  @override
  String get connNotConnected => 'Še ni povezano';

  @override
  String get connDisconnected => 'Povezava prekinjena';

  @override
  String connChatFriend(String text) {
    return 'Prijatelj:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Jaz:  $text';
  }

  @override
  String get connNotDecryptable => '[ni mogoče dešifrirati]';

  @override
  String get connConnectedE2e => 'Povezano in šifrirano od konca do konca.';

  @override
  String get connConnectedNoKey => 'Povezano (brez ključa!).';

  @override
  String get connCreatingInvite => 'Ustvarjanje povabila …';

  @override
  String get connInviteReady =>
      'Koda povabila je pripravljena. Pošljite jo prijatelju.';

  @override
  String get connConnecting => 'Povezovanje …';

  @override
  String get connKeysExchanged => 'Ključi izmenjani, povezovanje …';

  @override
  String get connErrorAnswerInvalid => 'Napaka: koda odgovora ni veljavna';

  @override
  String get connCreatingAnswer => 'Ustvarjanje odgovora …';

  @override
  String get connAnswerReady =>
      'Koda odgovora je pripravljena. Pošljite jo nazaj.';

  @override
  String get connErrorInviteInvalid => 'Napaka: koda povabila ni veljavna';

  @override
  String get codeCopied => 'Koda kopirana';

  @override
  String get connAbortedMismatch =>
      'Povezava preklicana – varnostna koda se ni ujemala.';

  @override
  String get connTitle => 'Spletna povezava (šifrirano)';

  @override
  String get connStartChess => 'ZAČNI ŠAH';

  @override
  String get fingerprintCompareTitle => 'Primerjajte varnostno kodo';

  @override
  String get fingerprintCompareBody =>
      'Preberite to kodo prijatelju – osebno ali po drugem kanalu kot kodo povabila. Samo če obe strani vidita isto kodo, je povezava varna pred napadalcem v sredini (man-in-the-middle).';

  @override
  String get fingerprintNoMatch => 'SE NE ujema';

  @override
  String get fingerprintMatch => 'Se ujema';

  @override
  String get connRoleIntro =>
      'Ena oseba povabi, druga se pridruži. Ključi potujejo v kodi – od rokovanja naprej je vse šifrirano od konca do konca.';

  @override
  String get connInviteButton => 'Povabi (ustvari kodo)';

  @override
  String get connJoinButton => 'Pridruži se (vnesi kodo)';

  @override
  String get copyCode => 'Kopiraj kodo';

  @override
  String get connCodeNetworkInfo =>
      'Ta koda vsebuje tudi omrežne podatke (vključno z lokalnimi naslovi IP vaše naprave) in za vzpostavitev povezave uporablja javni Googlov strežnik STUN (stun.l.google.com) – ne le ključa. Delite jo samo z osebo, s katero res želite igrati.';

  @override
  String get connHostStep1 => '1. Pošljite to kodo povabila prijatelju:';

  @override
  String get connHostStep2 => '2. Sem prilepite prijateljevo kodo odgovora:';

  @override
  String get connPasteAnswerHint => 'Prilepite kodo odgovora …';

  @override
  String get connConnectButton => 'Poveži';

  @override
  String get connGuestStep1 => '1. Prilepite prijateljevo kodo povabila:';

  @override
  String get connPasteInviteHint => 'Prilepite kodo povabila …';

  @override
  String get connCreateAnswerButton => 'Ustvari odgovor';

  @override
  String get connGuestStep2 => '2. To kodo odgovora pošljite nazaj prijatelju:';

  @override
  String get connTestChat => 'Šifriran preizkusni klepet:';

  @override
  String get messageHint => 'Sporočilo …';

  @override
  String get send => 'Pošlji';

  @override
  String get connWireCiphertext =>
      'To je RES šlo po povezavi (šifrirano besedilo):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Povezava prekinjena: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Nasprotnik se je predal – zmagali ste!';

  @override
  String get onlineConnectionLost => 'Povezava z nasprotnikom je prekinjena.';

  @override
  String get onlineResignQuestion => 'Predaja?';

  @override
  String get onlineResignConfirm => 'Ali res želite predati partijo?';

  @override
  String get cancel => 'Prekliči';

  @override
  String get onlineResign => 'Predaj';

  @override
  String get onlineYouResigned => 'Predali ste partijo.';

  @override
  String get back => 'Nazaj';

  @override
  String get onlineCheckmateWin => 'Šah mat – zmagali ste!';

  @override
  String get onlineCheckmateLose => 'Šah mat – izgubili ste.';

  @override
  String get onlineDrawResult => 'Remi.';

  @override
  String get onlineStatusConnectionLost => 'Povezava prekinjena';

  @override
  String get onlineYourTurn => 'Vi ste na potezi';

  @override
  String get onlineOpponentsTurn => 'Nasprotnik je na potezi';

  @override
  String get onlineYourTurnCheck => 'Vi ste na potezi  –  šah!';

  @override
  String get onlineOpponentsTurnCheck => 'Nasprotnik je na potezi  –  šah!';

  @override
  String onlineTitle(String side) {
    return 'Spletni šah ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Zasebna soba (sporočila in datoteke)';

  @override
  String get onlineFooter =>
      'Šifrirana partija – vsaka poteza gre po povezavi šifrirana od konca do konca.';

  @override
  String get lineErrorFlood => 'druga stran pošilja preveč naenkrat';

  @override
  String get lineErrorUndecryptable => 'sporočila ni bilo mogoče dešifrirati';

  @override
  String get lineErrorSendFailed => 'pošiljanje ni uspelo';

  @override
  String get roomErrorEvicted => 'Odstranjeno iz pomnilnika (preveč datotek)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Največ $max znakov.';
  }

  @override
  String get roomErrorNotSent => 'Ni poslano';

  @override
  String get roomErrorMaxFileSize => 'Največ 100 MB na datoteko.';

  @override
  String get roomErrorTooManyTransfers =>
      'Trenutno se prenaša preveč datotek – počakajte, da prispejo.';

  @override
  String get roomErrorTransferAborted => 'Prenos prekinjen';

  @override
  String get roomErrorCancelled => 'Preklicano';

  @override
  String get roomErrorCancelledBySender => 'Pošiljatelj je preklical';

  @override
  String get roomErrorWrongOrder => 'Deli v napačnem vrstnem redu';

  @override
  String get roomErrorCorrupt => 'Poškodovani podatki';

  @override
  String get roomErrorWrongLength => 'Del ima napačno dolžino';

  @override
  String get roomErrorTornOff => 'Prenos se je nenadoma prekinil';

  @override
  String get roomErrorIncomplete => 'Datoteka nepopolna';

  @override
  String get roomErrorChecksum => 'Napačna kontrolna vsota – datoteka zavržena';

  @override
  String voiceFileName(String time) {
    return 'Glasovno-sporočilo-$time';
  }

  @override
  String get roomFriend => 'Prijatelj';

  @override
  String get roomYou => 'Vi';

  @override
  String get roomRecordingDiscarded => 'Posnetek zavržen.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Povezave ni več – posnetek zavržen.';

  @override
  String get roomNoMicrophone =>
      'Ni mikrofona: dovolite dostop do mikrofona (brskalnik: ikona ključavnice poleg naslova).';

  @override
  String get roomRecordingTooShort =>
      'Posnetek je prekratek ali neberljiv – nič ni bilo poslano.';

  @override
  String get roomVoiceNotSent => 'Glasovno sporočilo ni bilo poslano.';

  @override
  String roomFileTooBig(String name) {
    return '$name: večje od 100 MB – ni poslano.';
  }

  @override
  String get roomFileNotSent => 'Datoteka ni bila poslana.';

  @override
  String get roomFileUnreadable => 'Datoteke ni bilo mogoče prebrati.';

  @override
  String get roomTitle => 'Zasebna soba';

  @override
  String get roomSubtitle => 'Šifrirano od konca do konca · brez strežnika';

  @override
  String get roomSaveFailed => 'Shranjevanje ni mogoče.';

  @override
  String get roomEmptyTitle => 'Samo vidva';

  @override
  String get roomEmptyBody =>
      'Sporočila, slike, glasovni posnetki, PDF-ji in videoposnetki gredo neposredno od naprave do naprave – šifrirano, brez strežnika, brez računa. Nič se nikjer ne shrani: ko sobo zapreta, zgodovine ni več.';

  @override
  String get roomSendFileTooltip =>
      'Pošlji datoteko (slika, PDF, zvok, video …)';

  @override
  String get roomMessageHint => 'Sporočilo';

  @override
  String get roomRecordVoiceTooltip => 'Posnemi glasovno sporočilo';

  @override
  String get roomDiscardRecordingTooltip => 'Zavrzi posnetek';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Snemanje, $minutes min $seconds s';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'Še $seconds s';
  }

  @override
  String get roomRecordingRunning => 'Snemanje …';

  @override
  String get roomSendVoiceTooltip => 'Pošlji glasovno sporočilo';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Datoteka $name, $size';
  }

  @override
  String get roomDelivered => 'dostavljeno';

  @override
  String get roomSent => 'poslano';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Shrani';

  @override
  String get roomNoPreview =>
      'Ni predogleda (slika je prevelika ali neznana oblika) – shranite jo za ogled.';

  @override
  String get roomImageCannotShow => 'Slike tukaj ni mogoče prikazati';

  @override
  String get shareMessage =>
      'Honey Badger Chess – šah proti računalniku, v dvoje na eni napravi ali prek spleta neposredno od naprave do naprave, brez računa:';

  @override
  String get shareOpenFailed =>
      'Ni se dalo odpreti – kopiranje povezave deluje.';

  @override
  String get shareMenuUnavailable =>
      'Meni za deljenje ni na voljo – kopiranje povezave deluje.';

  @override
  String get linkCopied => 'Povezava kopirana';

  @override
  String get shareTitle => 'Deli Honey Badger Chess';

  @override
  String get shareIntro =>
      'Pošljite aplikacijo prijateljem – ali naj skenirajo kodo QR. Izbrana aplikacija se odpre šele, ko se je dotaknete.';

  @override
  String get shareMoreApps => 'Več aplikacij (deljenje)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok in Telegram nimajo lastne povezave za deljenje. V meniju za deljenje se prikažejo le, če so nameščeni v napravi.';

  @override
  String get copyLink => 'Kopiraj povezavo';

  @override
  String get shareQrHint =>
      'Skenirajte s kamero telefona, da odprete aplikacijo.\nKoda QR nastane v vaši napravi.';

  @override
  String qrCodeSemantics(String data) {
    return 'Koda QR: $data';
  }

  @override
  String get getOnPhoneTitle => 'Na telefon';

  @override
  String get getOnPhoneHint => 'Aplikacija za Android ali za iPhone';

  @override
  String get androidDownload => 'Prenesi aplikacijo za Android';

  @override
  String get androidInstallHelp =>
      'Odprite datoteko, nato se dotaknite »Namesti«. Android enkrat vpraša, ali sme brskalnik nameščati aplikacije – to je običajno pri aplikacijah zunaj Trgovine Play. Brez računa, brez oglasov.';

  @override
  String get androidOld32bit =>
      'Starejši telefon (32-bitni)? Uporabite to različico';

  @override
  String get allVersionsChecksums =>
      'Vse različice + kontrolne vsote (SHA-256)';

  @override
  String get iosHeading => 'iPhone in iPad';

  @override
  String get iosInstallHelp =>
      'To stran odprite v Safariju → ikona Deli (kvadrat s puščico) → »Dodaj na začetni zaslon«. Aplikacija se nato zažene kot običajna aplikacija, brez naslovne vrstice.';

  @override
  String get noDownloadHeading => 'Brez prenosa (vsak telefon)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: meni ⋮ → »Namesti aplikacijo« ali »Dodaj na začetni zaslon«.';

  @override
  String get laptopToPhoneHeading => 'Iz prenosnika na telefon';

  @override
  String get scanWithCamera => 'Skenirajte s kamero telefona:';

  @override
  String qrToAppAddress(String url) {
    return 'Koda QR za naslov aplikacije $url';
  }

  @override
  String get legalTitle => 'Pravno';

  @override
  String get legalPrivacy => 'Pravilnik o zasebnosti';

  @override
  String get legalImprint => 'Pravno obvestilo (Impressum)';

  @override
  String get legalLicenses => 'Odprtokodne licence';

  @override
  String get legalGermanBinding =>
      'To besedilo je na voljo samo v nemščini. Pravno zavezujoča je nemška različica.';

  @override
  String get languageTitle => 'Jezik';

  @override
  String get languageDevice => 'Jezik naprave';

  @override
  String get languageSearchHint => 'Iskanje jezika …';

  @override
  String get languageNoMatch => 'Jezika ni mogoče najti';

  @override
  String get supportTitle => 'Podprite Honey Badger Chess';

  @override
  String get supportBody =>
      'Aplikacija je brezplačna in nima oglasov. Spletne partije potekajo neposredno med napravami. Če bi vseeno radi kaj prispevali, lahko prostovoljno darujete prek PayPala:';

  @override
  String get copyFailedSelectLink => 'Kopiranje ni mogoče – označite povezavo';

  @override
  String get startVsBadger => 'Proti Jazbecu';

  @override
  String get startVsBadgerHint => 'Proti računalniku · 3 stopnje';

  @override
  String get startTwoPlayers => 'Dva igralca';

  @override
  String get startTwoPlayersHint => 'Ena naprava, izmenično';

  @override
  String get startOnline => 'Splet – neposredno';

  @override
  String get startOnlineHint => 'Brez strežnika in računa, šifrirano E2E';

  @override
  String get startCipherHint => 'Skrij besedilo v šahovsko partijo';

  @override
  String get startShare => 'Deli';

  @override
  String get startSupport => 'Podpri';

  @override
  String get themeDark => 'Temno';

  @override
  String get themeLight => 'Svetlo';

  @override
  String get soundOn => 'Zvok vklop';

  @override
  String get soundOff => 'Zvok izklop';

  @override
  String get startTagline => 'Šah z zobmi. Neposredno od naprave do naprave.';

  @override
  String get logoSemantics => 'Logotip: medojed pred šahovskim skakačem';

  @override
  String updateTitel(String version) {
    return 'Na voljo je nova različica $version';
  }

  @override
  String get updateText =>
      'Brskalnik prenese datoteko. Nato jo odprite in se dotaknite »Namesti«.';

  @override
  String get updateJetzt => 'Posodobi zdaj';

  @override
  String get updateSpaeter => 'Pozneje';

  @override
  String get onlineWaitingPeer => 'Čakanje na aplikacijo nasprotnika …';

  @override
  String get onlineStatusUpdateBoth => 'Oba morata posodobiti aplikacijo';

  @override
  String get onlineUpdateBothTitle => 'Različne različice aplikacije';

  @override
  String get onlineUpdateBothBody =>
      'Druga aplikacija ima starejšo ali novejšo različico. Da ne bi prišlo do napačnih potez, se ne igra. Oba morata posodobiti aplikacijo in se znova povezati.';

  @override
  String get onlineDesync =>
      'Šahovnici se ne ujemata več. Partija je bila končana, da ne bi prišlo do napačnih potez.';

  @override
  String get onlineMoreActions => 'Več dejanj';

  @override
  String get onlineOfferDraw => 'Ponudi remi';

  @override
  String get onlineDrawOfferPending => 'Remi ponujen – čakanje na odgovor …';

  @override
  String get onlineDrawOfferTitle => 'Ponudba remija';

  @override
  String get onlineDrawOfferBody => 'Nasprotnik ponuja remi. Sprejmete?';

  @override
  String get onlineAccept => 'Sprejmi';

  @override
  String get onlineDecline => 'Zavrni';

  @override
  String get onlineDrawAgreed => 'Remi dogovorjen.';

  @override
  String get onlineDrawDeclined => 'Vaša ponudba remija je bila zavrnjena.';

  @override
  String get onlineRequestUndo => 'Prosi za vrnitev poteze';

  @override
  String get onlineUndoPending =>
      'Prošnja za vrnitev poteze – čakanje na odgovor …';

  @override
  String get onlineUndoRequestTitle => 'Vrnitev poteze';

  @override
  String get onlineUndoRequestBody =>
      'Nasprotnik želi vrniti svojo zadnjo potezo. Se strinjate?';

  @override
  String get onlineUndoDone => 'Poteza vrnjena.';

  @override
  String get onlineUndoDeclined =>
      'Vaša prošnja za vrnitev poteze je bila zavrnjena.';

  @override
  String get onlineOfferExpired => 'Ponudba ne velja več.';

  @override
  String get promotionTitle => 'Promoviraj v …';

  @override
  String get aiColorChoice => 'Izberite barvo';

  @override
  String get aiColorWhite => 'Igraj z belimi';

  @override
  String get aiColorBlack => 'Igraj s črnimi';

  @override
  String get aiColorRandom => 'Naključna barva';

  @override
  String gameYouPlayBlack(String level) {
    return 'Igrate s črnimi (spodaj) · Stopnja: $level';
  }

  @override
  String get shareCode => 'Deli kodo';

  @override
  String announceMove(String piece, String square) {
    return '$piece na $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece jemlje na $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: kratka rokada';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: dolga rokada';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, promocija v figuro: $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Šah!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Šah mat.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Pat – remi.';
  }

  @override
  String get connHelpTitle => 'Kako se povežete';

  @override
  String get connHelpStep1 =>
      '1. Ena oseba povabi in drugi pošlje svojo kodo povabila, na primer z Deli ali Kopiraj.';

  @override
  String get connHelpStep2 =>
      '2. Druga oseba se pridruži, prilepi kodo in pošlje nazaj kodo odgovora.';

  @override
  String get connHelpStep3 =>
      '3. Oseba, ki je povabila, prilepi kodo odgovora in se poveže.';

  @override
  String get connHelpStep4 =>
      '4. Oba primerjata varnostno kodo, najbolje po telefonu ali osebno. Potrdite samo, če je enaka.';

  @override
  String get connHelpNetwork =>
      'Dobro je vedeti: za vzpostavitev povezave aplikacija uporablja storitev STUN podjetja Google. Ta pri tem vidi vaše naslove IP, ne pa potez ali sporočil. V nekaterih omrežjih (npr. podjetniških ali mobilnih) povezava ne uspe; takrat pogosto pomaga drugo omrežje, na primer Wi-Fi namesto mobilnega omrežja.';

  @override
  String get close => 'Zapri';
}
