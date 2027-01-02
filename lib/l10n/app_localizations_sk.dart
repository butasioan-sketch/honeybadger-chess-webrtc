// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get onboardingSkip => 'Preskočiť';

  @override
  String get onboardingNext => 'Ďalej';

  @override
  String get onboardingStart => 'Poďme na to';

  @override
  String get onboarding1Title => 'Šach s uhryznutím';

  @override
  String get onboarding1Body =>
      'Hraj proti Jazvecovi (počítaču) alebo vo dvojici na jednom zariadení – naplocho zhora alebo v pohľade na stôl.';

  @override
  String get onboarding2Title => 'Zo zariadenia do zariadenia';

  @override
  String get onboarding2Body =>
      'Online partia a súkromná miestnosť bežia priamo medzi dvoma zariadeniami (WebRTC, šifrované end-to-end) – bez servera, bez účtu. Vymeníte si kód a potvrdíte krátky bezpečnostný kód. Potom ťahy, správy, obrázky, PDF, zvuk a videá putujú len medzi vami dvoma.';

  @override
  String get onboarding3Title => 'Tajná správa v hre';

  @override
  String get onboarding3Body =>
      'Správu možno pomocou hesla premeniť na celkom obyčajnú šachovú partiu – ťahy sú správou. Ani toto nie je messenger: postupnosť ťahov musíš odovzdať sám.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Biely';

  @override
  String get sideBlack => 'Čierny';

  @override
  String get newGame => 'Nová partia';

  @override
  String get backToMenu => 'Späť do menu';

  @override
  String get gameOverTitle => 'Koniec partie';

  @override
  String checkmateWins(String winner) {
    return 'Šach mat! Vyhráva $winner.';
  }

  @override
  String get resultStalemate => 'Pat – remíza.';

  @override
  String get resultThreefold => 'Remíza trojnásobným opakovaním pozície.';

  @override
  String get resultInsufficientMaterial => 'Remíza – nedostatočný materiál.';

  @override
  String get resultDraw => 'Remíza.';

  @override
  String get statusCheckmate => 'Šach mat';

  @override
  String get statusDraw => 'Remíza';

  @override
  String get statusComputerThinking => 'Počítač premýšľa …';

  @override
  String statusToMove(String side) {
    return 'Na ťahu: $side';
  }

  @override
  String statusToMoveCheck(String side) {
    return 'Na ťahu: $side  –  šach!';
  }

  @override
  String get boardViewTop => 'Pohľad zhora';

  @override
  String get boardViewTable => 'Pohľad na stôl';

  @override
  String get undoMove => 'Vrátiť ťah';

  @override
  String get difficulty => 'Obťažnosť';

  @override
  String get difficultyEasy => 'Ľahká';

  @override
  String get difficultyMedium => 'Stredná';

  @override
  String get difficultyHard => 'Ťažká';

  @override
  String gameYouPlayWhite(String level) {
    return 'Hráš za bielych (dole) · Úroveň: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Partia dvoch hráčov na jednom zariadení';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'biely kráľ',
      'queen': 'biela dáma',
      'rook': 'biela veža',
      'bishop': 'biely strelec',
      'knight': 'biely jazdec',
      'pawn': 'biely pešiak',
      'other': 'biela figúrka',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'čierny kráľ',
      'queen': 'čierna dáma',
      'rook': 'čierna veža',
      'bishop': 'čierny strelec',
      'knight': 'čierny jazdec',
      'pawn': 'čierny pešiak',
      'other': 'čierna figúrka',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'prázdne';

  @override
  String get squareSelected => 'vybraté';

  @override
  String get squareMovePossible => 'možný ťah';

  @override
  String get squareCapturePossible => 'možné zobrať';

  @override
  String get squareLastMove => 'posledný ťah';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Otočiť šachovnicu doľava';

  @override
  String get boardRotateReset => 'Narovnať šachovnicu';

  @override
  String get boardRotateRight => 'Otočiť šachovnicu doprava';

  @override
  String get cipherTitle => 'Tajná správa';

  @override
  String get cipherHelpTooltip => 'Čo je to?';

  @override
  String get cipherTabEncode => 'Zašifrovať';

  @override
  String get cipherTabDecode => 'Dešifrovať';

  @override
  String get cipherHelpTitle => 'Ťahy sú správou';

  @override
  String get cipherHelpBody1 =>
      'Toto nie je messenger. Nie sú tu žiadne servery, žiadne doručovanie, žiadne kontakty – len postupnosť ťahov, ktorú si sám skopíruješ a nejako dostaneš k druhej osobe (chat, e-mail, papierik, ako chceš). Kto uvidí ťahy bez znalosti hesla, vidí len obyčajnú šachovú partiu.';

  @override
  String get cipherHelpBody2 =>
      'Najspoľahlivejšie fungujú krátke správy (zhruba do ~200 znakov) – pri dlhších správach môže náhodná cesta po šachovnici predčasne skončiť matom/patom a potom sa automaticky skúša znova.';

  @override
  String get cipherHelpWarning =>
      'Stratené heslo = správa stratená navždy. Neexistuje žiadna obnova ani možnosť „zabudnuté heslo“.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Heslo je príliš krátke (aspoň $min znakov).';
  }

  @override
  String get cipherMovesCopied => 'Ťahy skopírované';

  @override
  String get cipherEncodeIntro =>
      'Zašifruj text heslom – výsledok vyzerá ako obyčajná šachová partia. Najspoľahlivejšie fungujú krátke správy (zhruba do ~200 znakov): pri dlhších správach môže náhodná cesta po šachovnici predčasne skončiť matom/patom.';

  @override
  String get cipherMessageLabel => 'Správa';

  @override
  String get passwordLabel => 'Heslo';

  @override
  String get cipherEncodeButton => 'Zašifrovať a ukázať ako partiu';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count polťahov',
      many: '$count polťahu',
      few: '$count polťahy',
      one: '1 polťah',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Kopírovať ťahy';

  @override
  String get cipherPlayback => 'Prehrávanie:';

  @override
  String cipherLengthOk(int length) {
    return '$length znakov – v spoľahlivom rozsahu.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length znakov – môže fungovať, opakované pokusy sú pravdepodobnejšie.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length znakov – výrazne nad odporúčaným rozsahom.';
  }

  @override
  String get cipherNoValidMoves => 'Vo vstupe sa nenašli žiadne platné ťahy.';

  @override
  String get cipherDecodeIntro =>
      'Vlož ťahy (z karty Zašifrovať) a heslo a získaš správu späť.';

  @override
  String get cipherPasteMovesLabel => 'Vložiť ťahy';

  @override
  String get cipherDecodeButton => 'Dešifrovať správu';

  @override
  String get cipherDecodedMessage => 'Dešifrovaná správa:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Ťah $ply / $total';
  }

  @override
  String get cipherPause => 'Pozastaviť';

  @override
  String get cipherPlay => 'Prehrať';

  @override
  String get cipherStopReset => 'Zastaviť a vynulovať';

  @override
  String get cipherSpeedFast => 'Rýchlo';

  @override
  String get cipherSpeedNormal => 'Normálne';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Správa je pre vizuálnu šifru príliš dlhá (limit: $limit polťahov). Použi kratšiu správu alebo kratšie heslo.';
  }

  @override
  String get cipherErrorTerminal =>
      'Šifra pri kódovaní narazila na koncovú pozíciu (mat/pat). Zmeň, prosím, správu alebo heslo.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Neplatný alebo nemožný ťah na tomto mieste postupnosti: „$move“.';
  }

  @override
  String get cipherErrorUnknown => 'Neznáma chyba pri kódovaní šifry.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Príliš veľa ťahov pre vizuálnu šifru (limit: $limit polťahov).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Neplatná postupnosť ťahov šifry (hlavička chýba alebo je chybná).';

  @override
  String get cipherErrorCorrupt =>
      'Poškodené dáta šifry (dĺžka nezodpovedá hlavičke).';

  @override
  String get cipherErrorWrongPassword =>
      'Nesprávne heslo alebo poškodené dáta.';

  @override
  String get connNotConnected => 'Zatiaľ nepripojené';

  @override
  String get connDisconnected => 'Spojenie prerušené';

  @override
  String connChatFriend(String text) {
    return 'Priateľ:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Ja:  $text';
  }

  @override
  String get connNotDecryptable => '[nedá sa dešifrovať]';

  @override
  String get connConnectedE2e => 'Pripojené a šifrované end-to-end.';

  @override
  String get connConnectedNoKey => 'Pripojené (bez kľúča!).';

  @override
  String get connCreatingInvite => 'Vytvára sa pozvánka …';

  @override
  String get connInviteReady =>
      'Kód pozvánky je pripravený. Pošli ho priateľovi.';

  @override
  String get connConnecting => 'Pripája sa …';

  @override
  String get connKeysExchanged => 'Kľúče vymenené, pripája sa …';

  @override
  String get connErrorAnswerInvalid => 'Chyba: neplatný kód odpovede';

  @override
  String get connCreatingAnswer => 'Vytvára sa odpoveď …';

  @override
  String get connAnswerReady => 'Kód odpovede je pripravený. Pošli ho späť.';

  @override
  String get connErrorInviteInvalid => 'Chyba: neplatný kód pozvánky';

  @override
  String get codeCopied => 'Kód skopírovaný';

  @override
  String get connAbortedMismatch =>
      'Spojenie zrušené – bezpečnostný kód nesúhlasil.';

  @override
  String get connTitle => 'Pripojiť online (šifrovane)';

  @override
  String get connStartChess => 'SPUSTIŤ ŠACH';

  @override
  String get fingerprintCompareTitle => 'Porovnať bezpečnostný kód';

  @override
  String get fingerprintCompareBody =>
      'Prečítaj tento kód priateľovi – osobne alebo iným kanálom ako kód pozvánky. Len ak obe strany vidia rovnaký kód, je spojenie chránené pred útokom man-in-the-middle.';

  @override
  String get fingerprintNoMatch => 'NESÚHLASÍ';

  @override
  String get fingerprintMatch => 'Súhlasí';

  @override
  String get connRoleIntro =>
      'Jedna osoba pozýva, druhá sa pripojí. Kľúče sú priamo v kóde – od dokončenia handshaku je všetko šifrované end-to-end.';

  @override
  String get connInviteButton => 'Pozvať (vytvoriť kód)';

  @override
  String get connJoinButton => 'Pripojiť sa (zadať kód)';

  @override
  String get copyCode => 'Kopírovať kód';

  @override
  String get connCodeNetworkInfo =>
      'Tento kód obsahuje nielen kľúč, ale aj sieťové informácie (vrátane miestnych IP adries tvojho zariadenia) a na nadviazanie spojenia používa verejný STUN server Googlu (stun.l.google.com). Zdieľaj ho len s osobou, s ktorou naozaj chceš hrať.';

  @override
  String get connHostStep1 => '1. Pošli tento kód pozvánky priateľovi:';

  @override
  String get connHostStep2 => '2. Sem vlož kód odpovede od priateľa:';

  @override
  String get connPasteAnswerHint => 'Vlož kód odpovede …';

  @override
  String get connConnectButton => 'Pripojiť';

  @override
  String get connGuestStep1 => '1. Vlož kód pozvánky od priateľa:';

  @override
  String get connPasteInviteHint => 'Vlož kód pozvánky …';

  @override
  String get connCreateAnswerButton => 'Vytvoriť odpoveď';

  @override
  String get connGuestStep2 => '2. Pošli tento kód odpovede späť priateľovi:';

  @override
  String get connTestChat => 'Šifrovaný testovací chat:';

  @override
  String get messageHint => 'Správa …';

  @override
  String get send => 'Odoslať';

  @override
  String get connWireCiphertext => 'Toto NAOZAJ prešlo linkou (šifrový text):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Spojenie prerušené: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Súper sa vzdal – vyhrávaš!';

  @override
  String get onlineConnectionLost => 'Spojenie so súperom sa stratilo.';

  @override
  String get onlineResignQuestion => 'Vzdať sa?';

  @override
  String get onlineResignConfirm => 'Naozaj chceš partiu vzdať?';

  @override
  String get cancel => 'Zrušiť';

  @override
  String get onlineResign => 'Vzdať sa';

  @override
  String get onlineYouResigned => 'Partia vzdaná.';

  @override
  String get back => 'Späť';

  @override
  String get onlineCheckmateWin => 'Šach mat – vyhrávaš!';

  @override
  String get onlineCheckmateLose => 'Šach mat – prehrávaš.';

  @override
  String get onlineDrawResult => 'Remíza.';

  @override
  String get onlineStatusConnectionLost => 'Spojenie prerušené';

  @override
  String get onlineYourTurn => 'Si na ťahu';

  @override
  String get onlineOpponentsTurn => 'Na ťahu je súper';

  @override
  String get onlineYourTurnCheck => 'Si na ťahu  –  šach!';

  @override
  String get onlineOpponentsTurnCheck => 'Na ťahu je súper  –  šach!';

  @override
  String onlineTitle(String side) {
    return 'Online šach ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Súkromná miestnosť (správy a súbory)';

  @override
  String get onlineFooter =>
      'Šifrovaná partia – každý ťah ide linkou šifrovaný end-to-end.';

  @override
  String get lineErrorFlood => 'druhá strana posiela príliš veľa naraz';

  @override
  String get lineErrorUndecryptable => 'správu sa nepodarilo dešifrovať';

  @override
  String get lineErrorSendFailed => 'odoslanie zlyhalo';

  @override
  String get roomErrorEvicted => 'Odstránené z pamäte (príliš veľa súborov)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Najviac $max znakov.';
  }

  @override
  String get roomErrorNotSent => 'Neodoslané';

  @override
  String get roomErrorMaxFileSize => 'Najviac 100 MB na súbor.';

  @override
  String get roomErrorTooManyTransfers =>
      'Práve sa prenáša príliš veľa súborov – počkaj, prosím, kým dorazia.';

  @override
  String get roomErrorTransferAborted => 'Prenos prerušený';

  @override
  String get roomErrorCancelled => 'Zrušené';

  @override
  String get roomErrorCancelledBySender => 'Zrušené odosielateľom';

  @override
  String get roomErrorWrongOrder => 'Časti v nesprávnom poradí';

  @override
  String get roomErrorCorrupt => 'Poškodené dáta';

  @override
  String get roomErrorWrongLength => 'Časť má nesprávnu dĺžku';

  @override
  String get roomErrorTornOff => 'Prenos sa náhle prerušil';

  @override
  String get roomErrorIncomplete => 'Súbor je neúplný';

  @override
  String get roomErrorChecksum => 'Nesprávny kontrolný súčet – súbor zahodený';

  @override
  String voiceFileName(String time) {
    return 'Hlasova-sprava-$time';
  }

  @override
  String get roomFriend => 'Priateľ';

  @override
  String get roomYou => 'Ty';

  @override
  String get roomRecordingDiscarded => 'Nahrávka zahodená.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Spojenie je preč – nahrávka zahodená.';

  @override
  String get roomNoMicrophone =>
      'Žiadny mikrofón: povoľ, prosím, prístup k mikrofónu (prehliadač: ikona zámky vedľa adresy).';

  @override
  String get roomRecordingTooShort =>
      'Nahrávka je príliš krátka alebo nečitateľná – nič sa neodoslalo.';

  @override
  String get roomVoiceNotSent => 'Hlasová správa nebola odoslaná.';

  @override
  String roomFileTooBig(String name) {
    return '$name: väčší ako 100 MB – neodoslané.';
  }

  @override
  String get roomFileNotSent => 'Súbor nebol odoslaný.';

  @override
  String get roomFileUnreadable => 'Súbor sa nepodarilo prečítať.';

  @override
  String get roomTitle => 'Súkromná miestnosť';

  @override
  String get roomSubtitle => 'Šifrované end-to-end · bez servera';

  @override
  String get roomSaveFailed => 'Uloženie nie je možné.';

  @override
  String get roomEmptyTitle => 'Len vy dvaja';

  @override
  String get roomEmptyBody =>
      'Správy, obrázky, hlasové nahrávky, PDF a videá idú priamo zo zariadenia do zariadenia – šifrovane, bez servera, bez účtu. Nič sa nikde neukladá: keď miestnosť zatvoríte, história zmizne.';

  @override
  String get roomSendFileTooltip =>
      'Odoslať súbor (obrázok, PDF, zvuk, video …)';

  @override
  String get roomMessageHint => 'Správa';

  @override
  String get roomRecordVoiceTooltip => 'Nahrať hlasovú správu';

  @override
  String get roomDiscardRecordingTooltip => 'Zahodiť nahrávku';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Nahrávanie, $minutes min $seconds s';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'Zostáva $seconds s';
  }

  @override
  String get roomRecordingRunning => 'Nahrávanie …';

  @override
  String get roomSendVoiceTooltip => 'Odoslať hlasovú správu';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Súbor $name, $size';
  }

  @override
  String get roomDelivered => 'doručené';

  @override
  String get roomSent => 'odoslané';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Uložiť';

  @override
  String get roomNoPreview =>
      'Bez náhľadu (obrázok je príliš veľký alebo neznámy formát) – na zobrazenie ho ulož.';

  @override
  String get roomImageCannotShow => 'Obrázok sa tu nedá zobraziť';

  @override
  String get shareMessage =>
      'Honey Badger Chess – šach proti počítaču, vo dvojici na jednom zariadení alebo online priamo zo zariadenia do zariadenia, bez účtu:';

  @override
  String get shareOpenFailed =>
      'Nepodarilo sa otvoriť – skopírovanie odkazu funguje.';

  @override
  String get shareMenuUnavailable =>
      'Ponuka zdieľania nie je dostupná – skopírovanie odkazu funguje.';

  @override
  String get linkCopied => 'Odkaz skopírovaný';

  @override
  String get shareTitle => 'Zdieľať Honey Badger Chess';

  @override
  String get shareIntro =>
      'Pošli aplikáciu priateľom – alebo nech naskenujú QR kód. Vybraná aplikácia sa otvorí až po ťuknutí.';

  @override
  String get shareMoreApps => 'Ďalšie aplikácie (ponuka zdieľania)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok a Telegram nemajú vlastný odkaz na zdieľanie. V ponuke zdieľania sa zobrazia len vtedy, keď sú v zariadení nainštalované.';

  @override
  String get copyLink => 'Kopírovať odkaz';

  @override
  String get shareQrHint =>
      'Naskenuj fotoaparátom telefónu a otvor aplikáciu.\nQR kód vzniká v tvojom zariadení.';

  @override
  String qrCodeSemantics(String data) {
    return 'QR kód: $data';
  }

  @override
  String get getOnPhoneTitle => 'Do telefónu';

  @override
  String get getOnPhoneHint => 'Android alebo ako aplikácia na iPhone';

  @override
  String get androidDownload => 'Stiahnuť aplikáciu pre Android';

  @override
  String get androidInstallHelp =>
      'Otvor súbor a ťukni na „Inštalovať“. Android sa raz opýta, či prehliadač smie inštalovať aplikácie – pri aplikáciách mimo Obchodu Play je to normálne. Bez účtu, bez reklám.';

  @override
  String get androidOld32bit => 'Starší telefón (32-bitový)? Použi túto verziu';

  @override
  String get allVersionsChecksums =>
      'Všetky verzie + kontrolné súčty (SHA-256)';

  @override
  String get iosHeading => 'iPhone a iPad';

  @override
  String get iosInstallHelp =>
      'Otvor túto stránku v Safari → ikona Zdieľať (štvorec so šípkou) → „Pridať na plochu“. Aplikácia sa potom spúšťa ako bežná aplikácia, bez panela s adresou.';

  @override
  String get noDownloadHeading => 'Bez sťahovania (každý telefón)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: ponuka ⋮ → „Inštalovať aplikáciu“ alebo „Pridať na plochu“.';

  @override
  String get laptopToPhoneHeading => 'Z notebooku do telefónu';

  @override
  String get scanWithCamera => 'Naskenuj fotoaparátom telefónu:';

  @override
  String qrToAppAddress(String url) {
    return 'QR kód s adresou aplikácie $url';
  }

  @override
  String get legalTitle => 'Právne';

  @override
  String get legalPrivacy => 'Zásady ochrany súkromia';

  @override
  String get legalImprint => 'Údaje o prevádzkovateľovi (Impressum)';

  @override
  String get legalLicenses => 'Open-source licencie';

  @override
  String get legalGermanBinding =>
      'Tento text je dostupný iba v nemčine. Právne záväzná je nemecká verzia.';

  @override
  String get languageTitle => 'Jazyk';

  @override
  String get languageDevice => 'Jazyk zariadenia';

  @override
  String get languageSearchHint => 'Hľadať jazyk …';

  @override
  String get languageNoMatch => 'Žiadny jazyk sa nenašiel';

  @override
  String get supportTitle => 'Podporiť Honey Badger Chess';

  @override
  String get supportBody =>
      'Aplikácia je zadarmo a bez reklám. Online partie bežia priamo medzi zariadeniami. Ak by si aj tak chcel niečo prispieť, môžeš poslať dobrovoľný dar cez PayPal:';

  @override
  String get copyFailedSelectLink =>
      'Kopírovanie nie je možné – označ, prosím, odkaz';

  @override
  String get startVsBadger => 'Proti Jazvecovi';

  @override
  String get startVsBadgerHint => 'Proti počítaču · 3 úrovne';

  @override
  String get startTwoPlayers => 'Dvaja hráči';

  @override
  String get startTwoPlayersHint => 'Jedno zariadenie, striedavo';

  @override
  String get startOnline => 'Online – priamo';

  @override
  String get startOnlineHint => 'Bez servera a účtu, šifrované end-to-end';

  @override
  String get startCipherHint => 'Skry text ako šachovú partiu';

  @override
  String get startShare => 'Zdieľať';

  @override
  String get startSupport => 'Podporiť';

  @override
  String get themeDark => 'Tmavý';

  @override
  String get themeLight => 'Svetlý';

  @override
  String get soundOn => 'Zvuk zap.';

  @override
  String get soundOff => 'Zvuk vyp.';

  @override
  String get startTagline => 'Šach s uhryznutím. Zo zariadenia do zariadenia.';

  @override
  String get logoSemantics => 'Logo: medojed pred šachovým jazdcom';

  @override
  String updateTitel(String version) {
    return 'Je dostupná nová verzia $version';
  }

  @override
  String get updateText =>
      'Prehliadač stiahne súbor. Potom ho otvor a ťukni na „Inštalovať“.';

  @override
  String get updateJetzt => 'Aktualizovať teraz';

  @override
  String get updateSpaeter => 'Neskôr';

  @override
  String get onlineWaitingPeer => 'Čaká sa na aplikáciu súpera …';

  @override
  String get onlineStatusUpdateBoth => 'Aktualizujte obaja aplikáciu';

  @override
  String get onlineUpdateBothTitle => 'Rôzne verzie aplikácie';

  @override
  String get onlineUpdateBothBody =>
      'Druhá aplikácia má staršiu alebo novšiu verziu. Aby nevznikli chybné ťahy, nehrá sa. Aktualizujte obaja aplikáciu a znova sa pripojte.';

  @override
  String get onlineDesync =>
      'Obe šachovnice sa už nezhodujú. Partia bola ukončená, aby nevznikli chybné ťahy.';

  @override
  String get onlineMoreActions => 'Ďalšie akcie';

  @override
  String get onlineOfferDraw => 'Ponúknuť remízu';

  @override
  String get onlineDrawOfferPending =>
      'Remíza ponúknutá – čaká sa na odpoveď …';

  @override
  String get onlineDrawOfferTitle => 'Ponuka remízy';

  @override
  String get onlineDrawOfferBody => 'Súper ti ponúka remízu. Prijať?';

  @override
  String get onlineAccept => 'Prijať';

  @override
  String get onlineDecline => 'Odmietnuť';

  @override
  String get onlineDrawAgreed => 'Remíza dohodnutá.';

  @override
  String get onlineDrawDeclined => 'Tvoja ponuka remízy bola odmietnutá.';

  @override
  String get onlineRequestUndo => 'Požiadať o vrátenie ťahu';

  @override
  String get onlineUndoPending =>
      'Žiadosť o vrátenie ťahu – čaká sa na odpoveď …';

  @override
  String get onlineUndoRequestTitle => 'Vrátenie ťahu';

  @override
  String get onlineUndoRequestBody =>
      'Súper chce vrátiť svoj posledný ťah. Súhlasíš?';

  @override
  String get onlineUndoDone => 'Ťah vrátený.';

  @override
  String get onlineUndoDeclined =>
      'Tvoja žiadosť o vrátenie ťahu bola odmietnutá.';

  @override
  String get onlineOfferExpired => 'Ponuka už neplatí.';

  @override
  String get promotionTitle => 'Premeniť na …';

  @override
  String get aiColorChoice => 'Vybrať farbu';

  @override
  String get aiColorWhite => 'Hrať za bielych';

  @override
  String get aiColorBlack => 'Hrať za čiernych';

  @override
  String get aiColorRandom => 'Náhodná farba';

  @override
  String gameYouPlayBlack(String level) {
    return 'Hráš za čiernych (dole) · Úroveň: $level';
  }

  @override
  String get shareCode => 'Zdieľať kód';

  @override
  String announceMove(String piece, String square) {
    return '$piece na $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece berie na $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: malá rošáda';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: veľká rošáda';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, premena na figúru: $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Šach!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Šach mat.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Pat – remíza.';
  }

  @override
  String get connHelpTitle => 'Ako sa pripojiť';

  @override
  String get connHelpStep1 =>
      '1. Jedna osoba pozve a pošle druhej svoj kód pozvánky, napríklad cez Zdieľať alebo Kopírovať.';

  @override
  String get connHelpStep2 =>
      '2. Druhá osoba sa pripojí, vloží kód a pošle späť kód odpovede.';

  @override
  String get connHelpStep3 =>
      '3. Pozývajúca osoba vloží kód odpovede a pripojí sa.';

  @override
  String get connHelpStep4 =>
      '4. Obaja porovnajte bezpečnostný kód, najlepšie telefonicky alebo osobne. Potvrďte len vtedy, ak je rovnaký.';

  @override
  String get connHelpNetwork =>
      'Dobré vedieť: Na nadviazanie spojenia používa aplikácia službu STUN spoločnosti Google. Tá pritom vidí vaše IP adresy, ale nie ťahy ani správy. V niektorých sieťach (napr. firemných alebo mobilných) sa spojenie nenadviaže; vtedy často pomôže iná sieť, napríklad Wi-Fi namiesto mobilných dát.';

  @override
  String get close => 'Zavrieť';
}
