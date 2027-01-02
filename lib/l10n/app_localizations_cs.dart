// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get onboardingSkip => 'Přeskočit';

  @override
  String get onboardingNext => 'Další';

  @override
  String get onboardingStart => 'Jdeme na to';

  @override
  String get onboarding1Title => 'Šachy s kousnutím';

  @override
  String get onboarding1Body =>
      'Hraj proti Jezevci (počítači) nebo ve dvou na jednom zařízení – naplocho shora nebo v pohledu na stůl.';

  @override
  String get onboarding2Title => 'Přímo ze zařízení do zařízení';

  @override
  String get onboarding2Body =>
      'Online partie a soukromá místnost běží přímo mezi dvěma zařízeními (WebRTC, koncově šifrováno) – bez serveru, bez účtu. Vyměníte si kód a potvrdíte krátký bezpečnostní kód. Pak tahy, zprávy, obrázky, PDF, zvuk a videa putují jen mezi vámi dvěma.';

  @override
  String get onboarding3Title => 'Tajná zpráva ve hře';

  @override
  String get onboarding3Body =>
      'Zprávu lze pomocí hesla proměnit ve zcela obyčejnou šachovou partii – tahy jsou zprávou. Ani to není messenger: posloupnost tahů musíš předat sám.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Bílý';

  @override
  String get sideBlack => 'Černý';

  @override
  String get newGame => 'Nová partie';

  @override
  String get backToMenu => 'Zpět do menu';

  @override
  String get gameOverTitle => 'Konec partie';

  @override
  String checkmateWins(String winner) {
    return 'Šach mat! Vyhrává $winner.';
  }

  @override
  String get resultStalemate => 'Pat – remíza.';

  @override
  String get resultThreefold => 'Remíza trojím opakováním pozice.';

  @override
  String get resultInsufficientMaterial => 'Remíza – nedostatečný materiál.';

  @override
  String get resultDraw => 'Remíza.';

  @override
  String get statusCheckmate => 'Šach mat';

  @override
  String get statusDraw => 'Remíza';

  @override
  String get statusComputerThinking => 'Počítač přemýšlí …';

  @override
  String statusToMove(String side) {
    return 'Na tahu: $side';
  }

  @override
  String statusToMoveCheck(String side) {
    return 'Na tahu: $side  –  šach!';
  }

  @override
  String get boardViewTop => 'Pohled shora';

  @override
  String get boardViewTable => 'Pohled na stůl';

  @override
  String get undoMove => 'Vrátit tah';

  @override
  String get difficulty => 'Obtížnost';

  @override
  String get difficultyEasy => 'Lehká';

  @override
  String get difficultyMedium => 'Střední';

  @override
  String get difficultyHard => 'Těžká';

  @override
  String gameYouPlayWhite(String level) {
    return 'Hraješ za bílé (dole) · Úroveň: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Partie dvou hráčů na jednom zařízení';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'bílý král',
      'queen': 'bílá dáma',
      'rook': 'bílá věž',
      'bishop': 'bílý střelec',
      'knight': 'bílý jezdec',
      'pawn': 'bílý pěšec',
      'other': 'bílá figura',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'černý král',
      'queen': 'černá dáma',
      'rook': 'černá věž',
      'bishop': 'černý střelec',
      'knight': 'černý jezdec',
      'pawn': 'černý pěšec',
      'other': 'černá figura',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'prázdné';

  @override
  String get squareSelected => 'vybráno';

  @override
  String get squareMovePossible => 'možný tah';

  @override
  String get squareCapturePossible => 'možné braní';

  @override
  String get squareLastMove => 'poslední tah';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Otočit šachovnici doleva';

  @override
  String get boardRotateReset => 'Narovnat šachovnici';

  @override
  String get boardRotateRight => 'Otočit šachovnici doprava';

  @override
  String get cipherTitle => 'Tajná zpráva';

  @override
  String get cipherHelpTooltip => 'Co to je?';

  @override
  String get cipherTabEncode => 'Zašifrovat';

  @override
  String get cipherTabDecode => 'Dešifrovat';

  @override
  String get cipherHelpTitle => 'Tahy jsou zprávou';

  @override
  String get cipherHelpBody1 =>
      'Tohle není messenger. Nejsou tu žádné servery, žádné doručování, žádné kontakty – jen posloupnost tahů, kterou si sám zkopíruješ a nějak dostaneš k druhé osobě (chat, e-mail, papírek, jak chceš). Kdo tahy uvidí bez znalosti hesla, vidí jen obyčejnou šachovou partii.';

  @override
  String get cipherHelpBody2 =>
      'Nejspolehlivěji fungují krátké zprávy (zhruba do ~200 znaků) – u delších zpráv může náhodná cesta po šachovnici předčasně skončit matem/patem a pak se automaticky zkouší znovu.';

  @override
  String get cipherHelpWarning =>
      'Ztracené heslo = zpráva ztracená navždy. Neexistuje žádná obnova ani možnost „zapomenuté heslo“.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Heslo je příliš krátké (alespoň $min znaků).';
  }

  @override
  String get cipherMovesCopied => 'Tahy zkopírovány';

  @override
  String get cipherEncodeIntro =>
      'Zašifruj text heslem – výsledek vypadá jako obyčejná šachová partie. Nejspolehlivěji fungují krátké zprávy (zhruba do ~200 znaků): u delších zpráv může náhodná cesta po šachovnici předčasně skončit matem/patem.';

  @override
  String get cipherMessageLabel => 'Zpráva';

  @override
  String get passwordLabel => 'Heslo';

  @override
  String get cipherEncodeButton => 'Zašifrovat a ukázat jako partii';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count půltahů',
      many: '$count půltahu',
      few: '$count půltahy',
      one: '1 půltah',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Kopírovat tahy';

  @override
  String get cipherPlayback => 'Přehrávání:';

  @override
  String cipherLengthOk(int length) {
    return '$length znaků – ve spolehlivém rozsahu.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length znaků – může fungovat, opakované pokusy jsou pravděpodobnější.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length znaků – výrazně nad doporučeným rozsahem.';
  }

  @override
  String get cipherNoValidMoves =>
      'Ve vstupu nebyly nalezeny žádné platné tahy.';

  @override
  String get cipherDecodeIntro =>
      'Vlož tahy (z karty Zašifrovat) a heslo a získáš zprávu zpět.';

  @override
  String get cipherPasteMovesLabel => 'Vložit tahy';

  @override
  String get cipherDecodeButton => 'Dešifrovat zprávu';

  @override
  String get cipherDecodedMessage => 'Dešifrovaná zpráva:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Tah $ply / $total';
  }

  @override
  String get cipherPause => 'Pozastavit';

  @override
  String get cipherPlay => 'Přehrát';

  @override
  String get cipherStopReset => 'Zastavit a vynulovat';

  @override
  String get cipherSpeedFast => 'Rychle';

  @override
  String get cipherSpeedNormal => 'Normálně';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Zpráva je pro vizuální šifru příliš dlouhá (limit: $limit půltahů). Použij kratší zprávu nebo kratší heslo.';
  }

  @override
  String get cipherErrorTerminal =>
      'Šifra při kódování narazila na koncovou pozici (mat/pat). Změň prosím zprávu nebo heslo.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Neplatný nebo nemožný tah v tomto místě posloupnosti: „$move“.';
  }

  @override
  String get cipherErrorUnknown => 'Neznámá chyba při kódování šifry.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Příliš mnoho tahů pro vizuální šifru (limit: $limit půltahů).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Neplatná posloupnost tahů šifry (hlavička chybí nebo je chybná).';

  @override
  String get cipherErrorCorrupt =>
      'Poškozená data šifry (délka neodpovídá hlavičce).';

  @override
  String get cipherErrorWrongPassword => 'Chybné heslo nebo poškozená data.';

  @override
  String get connNotConnected => 'Zatím nepřipojeno';

  @override
  String get connDisconnected => 'Spojení přerušeno';

  @override
  String connChatFriend(String text) {
    return 'Přítel:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Já:  $text';
  }

  @override
  String get connNotDecryptable => '[nelze dešifrovat]';

  @override
  String get connConnectedE2e => 'Připojeno a koncově šifrováno.';

  @override
  String get connConnectedNoKey => 'Připojeno (bez klíče!).';

  @override
  String get connCreatingInvite => 'Vytváření pozvánky …';

  @override
  String get connInviteReady => 'Kód pozvánky je připraven. Pošli ho příteli.';

  @override
  String get connConnecting => 'Připojování …';

  @override
  String get connKeysExchanged => 'Klíče vyměněny, připojování …';

  @override
  String get connErrorAnswerInvalid => 'Chyba: neplatný kód odpovědi';

  @override
  String get connCreatingAnswer => 'Vytváření odpovědi …';

  @override
  String get connAnswerReady => 'Kód odpovědi je připraven. Pošli ho zpět.';

  @override
  String get connErrorInviteInvalid => 'Chyba: neplatný kód pozvánky';

  @override
  String get codeCopied => 'Kód zkopírován';

  @override
  String get connAbortedMismatch =>
      'Spojení zrušeno – bezpečnostní kód nesouhlasil.';

  @override
  String get connTitle => 'Připojit online (šifrovaně)';

  @override
  String get connStartChess => 'SPUSTIT ŠACHY';

  @override
  String get fingerprintCompareTitle => 'Porovnat bezpečnostní kód';

  @override
  String get fingerprintCompareBody =>
      'Přečti tento kód příteli – osobně nebo jiným kanálem než kód pozvánky. Jen když obě strany vidí stejný kód, je spojení chráněno před útokem man-in-the-middle.';

  @override
  String get fingerprintNoMatch => 'NESOUHLASÍ';

  @override
  String get fingerprintMatch => 'Souhlasí';

  @override
  String get connRoleIntro =>
      'Jedna osoba zve, druhá se připojí. Klíče jsou přímo v kódu – od dokončení handshaku je vše koncově šifrováno.';

  @override
  String get connInviteButton => 'Pozvat (vytvořit kód)';

  @override
  String get connJoinButton => 'Připojit se (zadat kód)';

  @override
  String get copyCode => 'Kopírovat kód';

  @override
  String get connCodeNetworkInfo =>
      'Tento kód obsahuje nejen klíč, ale i síťové informace (včetně místních IP adres tvého zařízení) a k navázání spojení používá veřejný STUN server Googlu (stun.l.google.com). Sdílej ho jen s osobou, se kterou opravdu chceš hrát.';

  @override
  String get connHostStep1 => '1. Pošli tento kód pozvánky příteli:';

  @override
  String get connHostStep2 => '2. Sem vlož kód odpovědi od přítele:';

  @override
  String get connPasteAnswerHint => 'Vlož kód odpovědi …';

  @override
  String get connConnectButton => 'Připojit';

  @override
  String get connGuestStep1 => '1. Vlož kód pozvánky od přítele:';

  @override
  String get connPasteInviteHint => 'Vlož kód pozvánky …';

  @override
  String get connCreateAnswerButton => 'Vytvořit odpověď';

  @override
  String get connGuestStep2 => '2. Pošli tento kód odpovědi zpět příteli:';

  @override
  String get connTestChat => 'Šifrovaný testovací chat:';

  @override
  String get messageHint => 'Zpráva …';

  @override
  String get send => 'Odeslat';

  @override
  String get connWireCiphertext =>
      'Tohle SKUTEČNĚ prošlo linkou (šifrový text):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Spojení přerušeno: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Soupeř se vzdal – vyhráváš!';

  @override
  String get onlineConnectionLost => 'Spojení se soupeřem bylo ztraceno.';

  @override
  String get onlineResignQuestion => 'Vzdát se?';

  @override
  String get onlineResignConfirm => 'Opravdu chceš partii vzdát?';

  @override
  String get cancel => 'Zrušit';

  @override
  String get onlineResign => 'Vzdát se';

  @override
  String get onlineYouResigned => 'Partie vzdána.';

  @override
  String get back => 'Zpět';

  @override
  String get onlineCheckmateWin => 'Šach mat – vyhráváš!';

  @override
  String get onlineCheckmateLose => 'Šach mat – prohráváš.';

  @override
  String get onlineDrawResult => 'Remíza.';

  @override
  String get onlineStatusConnectionLost => 'Spojení přerušeno';

  @override
  String get onlineYourTurn => 'Jsi na tahu';

  @override
  String get onlineOpponentsTurn => 'Na tahu je soupeř';

  @override
  String get onlineYourTurnCheck => 'Jsi na tahu  –  šach!';

  @override
  String get onlineOpponentsTurnCheck => 'Na tahu je soupeř  –  šach!';

  @override
  String onlineTitle(String side) {
    return 'Online šachy ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Soukromá místnost (zprávy a soubory)';

  @override
  String get onlineFooter =>
      'Šifrovaná partie – každý tah jde linkou koncově šifrovaně.';

  @override
  String get lineErrorFlood => 'druhá strana posílá příliš mnoho najednou';

  @override
  String get lineErrorUndecryptable => 'zprávu se nepodařilo dešifrovat';

  @override
  String get lineErrorSendFailed => 'odeslání se nezdařilo';

  @override
  String get roomErrorEvicted => 'Odstraněno z paměti (příliš mnoho souborů)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Nejvýše $max znaků.';
  }

  @override
  String get roomErrorNotSent => 'Neodesláno';

  @override
  String get roomErrorMaxFileSize => 'Nejvýše 100 MB na soubor.';

  @override
  String get roomErrorTooManyTransfers =>
      'Právě se přenáší příliš mnoho souborů – počkej prosím, až dorazí.';

  @override
  String get roomErrorTransferAborted => 'Přenos přerušen';

  @override
  String get roomErrorCancelled => 'Zrušeno';

  @override
  String get roomErrorCancelledBySender => 'Zrušeno odesílatelem';

  @override
  String get roomErrorWrongOrder => 'Části ve špatném pořadí';

  @override
  String get roomErrorCorrupt => 'Poškozená data';

  @override
  String get roomErrorWrongLength => 'Část má špatnou délku';

  @override
  String get roomErrorTornOff => 'Přenos se náhle přerušil';

  @override
  String get roomErrorIncomplete => 'Soubor je neúplný';

  @override
  String get roomErrorChecksum => 'Chybný kontrolní součet – soubor zahozen';

  @override
  String voiceFileName(String time) {
    return 'Hlasova-zprava-$time';
  }

  @override
  String get roomFriend => 'Přítel';

  @override
  String get roomYou => 'Ty';

  @override
  String get roomRecordingDiscarded => 'Nahrávka zahozena.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Spojení je pryč – nahrávka zahozena.';

  @override
  String get roomNoMicrophone =>
      'Žádný mikrofon: povol prosím přístup k mikrofonu (prohlížeč: ikona zámku vedle adresy).';

  @override
  String get roomRecordingTooShort =>
      'Nahrávka je příliš krátká nebo nečitelná – nic nebylo odesláno.';

  @override
  String get roomVoiceNotSent => 'Hlasová zpráva nebyla odeslána.';

  @override
  String roomFileTooBig(String name) {
    return '$name: větší než 100 MB – neodesláno.';
  }

  @override
  String get roomFileNotSent => 'Soubor nebyl odeslán.';

  @override
  String get roomFileUnreadable => 'Soubor se nepodařilo přečíst.';

  @override
  String get roomTitle => 'Soukromá místnost';

  @override
  String get roomSubtitle => 'Koncově šifrováno · bez serveru';

  @override
  String get roomSaveFailed => 'Uložení není možné.';

  @override
  String get roomEmptyTitle => 'Jen vy dva';

  @override
  String get roomEmptyBody =>
      'Zprávy, obrázky, hlasové nahrávky, PDF a videa jdou přímo ze zařízení do zařízení – šifrovaně, bez serveru, bez účtu. Nic se nikde neukládá: jakmile místnost zavřete, historie zmizí.';

  @override
  String get roomSendFileTooltip =>
      'Odeslat soubor (obrázek, PDF, zvuk, video …)';

  @override
  String get roomMessageHint => 'Zpráva';

  @override
  String get roomRecordVoiceTooltip => 'Nahrát hlasovou zprávu';

  @override
  String get roomDiscardRecordingTooltip => 'Zahodit nahrávku';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Nahrávání, $minutes min $seconds s';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'Zbývá $seconds s';
  }

  @override
  String get roomRecordingRunning => 'Nahrávání …';

  @override
  String get roomSendVoiceTooltip => 'Odeslat hlasovou zprávu';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Soubor $name, $size';
  }

  @override
  String get roomDelivered => 'doručeno';

  @override
  String get roomSent => 'odesláno';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Uložit';

  @override
  String get roomNoPreview =>
      'Bez náhledu (obrázek je příliš velký nebo neznámý formát) – pro zobrazení ho ulož.';

  @override
  String get roomImageCannotShow => 'Obrázek zde nelze zobrazit';

  @override
  String get shareMessage =>
      'Honey Badger Chess – šachy proti počítači, ve dvou na jednom zařízení nebo online přímo ze zařízení do zařízení, bez účtu:';

  @override
  String get shareOpenFailed =>
      'Nepodařilo se otevřít – zkopírování odkazu funguje.';

  @override
  String get shareMenuUnavailable =>
      'Nabídka sdílení není dostupná – zkopírování odkazu funguje.';

  @override
  String get linkCopied => 'Odkaz zkopírován';

  @override
  String get shareTitle => 'Sdílet Honey Badger Chess';

  @override
  String get shareIntro =>
      'Pošli aplikaci přátelům – nebo ať naskenují QR kód. Vybraná aplikace se otevře až po klepnutí.';

  @override
  String get shareMoreApps => 'Další aplikace (nabídka sdílení)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok a Telegram nemají vlastní odkaz pro sdílení. V nabídce sdílení se objeví jen tehdy, když jsou v zařízení nainstalované.';

  @override
  String get copyLink => 'Kopírovat odkaz';

  @override
  String get shareQrHint =>
      'Naskenuj fotoaparátem telefonu a otevři aplikaci.\nQR kód vzniká ve tvém zařízení.';

  @override
  String qrCodeSemantics(String data) {
    return 'QR kód: $data';
  }

  @override
  String get getOnPhoneTitle => 'Do telefonu';

  @override
  String get getOnPhoneHint => 'Android nebo jako aplikace na iPhonu';

  @override
  String get androidDownload => 'Stáhnout aplikaci pro Android';

  @override
  String get androidInstallHelp =>
      'Otevři soubor a klepni na „Instalovat“. Android se jednou zeptá, zda prohlížeč smí instalovat aplikace – to je u aplikací mimo Obchod Play normální. Bez účtu, bez reklam.';

  @override
  String get androidOld32bit => 'Starší telefon (32bitový)? Použij tuto verzi';

  @override
  String get allVersionsChecksums =>
      'Všechny verze + kontrolní součty (SHA-256)';

  @override
  String get iosHeading => 'iPhone a iPad';

  @override
  String get iosInstallHelp =>
      'Otevři tuto stránku v Safari → ikona Sdílet (čtverec se šipkou) → „Přidat na plochu“. Aplikace se pak spouští jako běžná aplikace, bez adresního řádku.';

  @override
  String get noDownloadHeading => 'Bez stahování (každý telefon)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: nabídka ⋮ → „Nainstalovat aplikaci“ nebo „Přidat na plochu“.';

  @override
  String get laptopToPhoneHeading => 'Z notebooku do telefonu';

  @override
  String get scanWithCamera => 'Naskenuj fotoaparátem telefonu:';

  @override
  String qrToAppAddress(String url) {
    return 'QR kód s adresou aplikace $url';
  }

  @override
  String get legalTitle => 'Právní';

  @override
  String get legalPrivacy => 'Zásady ochrany osobních údajů';

  @override
  String get legalImprint => 'Údaje o provozovateli (Impressum)';

  @override
  String get legalLicenses => 'Open-source licence';

  @override
  String get legalGermanBinding =>
      'Tento text je k dispozici pouze v němčině. Právně závazná je německá verze.';

  @override
  String get languageTitle => 'Jazyk';

  @override
  String get languageDevice => 'Jazyk zařízení';

  @override
  String get languageSearchHint => 'Hledat jazyk …';

  @override
  String get languageNoMatch => 'Žádný jazyk nenalezen';

  @override
  String get supportTitle => 'Podpořit Honey Badger Chess';

  @override
  String get supportBody =>
      'Aplikace je zdarma a bez reklam. Online partie běží přímo mezi zařízeními. Pokud bys přesto chtěl něco přispět, můžeš poslat dobrovolný dar přes PayPal:';

  @override
  String get copyFailedSelectLink =>
      'Kopírování není možné – označ prosím odkaz';

  @override
  String get startVsBadger => 'Proti Jezevci';

  @override
  String get startVsBadgerHint => 'Proti počítači · 3 úrovně';

  @override
  String get startTwoPlayers => 'Dva hráči';

  @override
  String get startTwoPlayersHint => 'Jedno zařízení, střídavě';

  @override
  String get startOnline => 'Online – přímo';

  @override
  String get startOnlineHint => 'Bez serveru a účtu, koncově šifrováno';

  @override
  String get startCipherHint => 'Skryj text jako šachovou partii';

  @override
  String get startShare => 'Sdílet';

  @override
  String get startSupport => 'Podpořit';

  @override
  String get themeDark => 'Tmavý';

  @override
  String get themeLight => 'Světlý';

  @override
  String get soundOn => 'Zvuk zap.';

  @override
  String get soundOff => 'Zvuk vyp.';

  @override
  String get startTagline =>
      'Šachy s kousnutím. Přímo ze zařízení do zařízení.';

  @override
  String get logoSemantics => 'Logo: medojed před šachovým jezdcem';

  @override
  String updateTitel(String version) {
    return 'Je dostupná nová verze $version';
  }

  @override
  String get updateText =>
      'Prohlížeč stáhne soubor. Potom ho otevři a klepni na „Instalovat“.';

  @override
  String get updateJetzt => 'Aktualizovat teď';

  @override
  String get updateSpaeter => 'Později';

  @override
  String get onlineWaitingPeer => 'Čekám na aplikaci soupeře…';

  @override
  String get onlineStatusUpdateBoth => 'Aktualizujte prosím oba aplikaci';

  @override
  String get onlineUpdateBothTitle => 'Různé verze aplikace';

  @override
  String get onlineUpdateBothBody =>
      'Druhá aplikace má starší nebo novější verzi. Aby nevznikly chybné tahy, hra se nespustí. Aktualizujte prosím oba aplikaci a připojte se znovu.';

  @override
  String get onlineDesync =>
      'Obě šachovnice se už neshodují. Partie byla ukončena, aby nevznikly chybné tahy.';

  @override
  String get onlineMoreActions => 'Další akce';

  @override
  String get onlineOfferDraw => 'Nabídnout remízu';

  @override
  String get onlineDrawOfferPending => 'Remíza nabídnuta – čekám na odpověď…';

  @override
  String get onlineDrawOfferTitle => 'Nabídka remízy';

  @override
  String get onlineDrawOfferBody => 'Soupeř nabízí remízu. Přijmout?';

  @override
  String get onlineAccept => 'Přijmout';

  @override
  String get onlineDecline => 'Odmítnout';

  @override
  String get onlineDrawAgreed => 'Remíza dohodnuta.';

  @override
  String get onlineDrawDeclined => 'Tvoje nabídka remízy byla odmítnuta.';

  @override
  String get onlineRequestUndo => 'Požádat o vrácení tahu';

  @override
  String get onlineUndoPending => 'Žádost odeslána – čekám na odpověď…';

  @override
  String get onlineUndoRequestTitle => 'Vrácení tahu';

  @override
  String get onlineUndoRequestBody =>
      'Soupeř chce vrátit svůj poslední tah. Souhlasíš?';

  @override
  String get onlineUndoDone => 'Tah byl vrácen.';

  @override
  String get onlineUndoDeclined =>
      'Tvoje žádost o vrácení tahu byla odmítnuta.';

  @override
  String get onlineOfferExpired => 'Nabídka už neplatí.';

  @override
  String get promotionTitle => 'Proměnit v…';

  @override
  String get aiColorChoice => 'Vybrat barvu';

  @override
  String get aiColorWhite => 'Hrát za bílé';

  @override
  String get aiColorBlack => 'Hrát za černé';

  @override
  String get aiColorRandom => 'Náhodná barva';

  @override
  String gameYouPlayBlack(String level) {
    return 'Hraješ za černé (dole) · Úroveň: $level';
  }

  @override
  String get shareCode => 'Sdílet kód';

  @override
  String announceMove(String piece, String square) {
    return '$piece na $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece bere na $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: malá rošáda';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: velká rošáda';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, proměna: $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Šach!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Mat.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Pat – remíza.';
  }

  @override
  String get connHelpTitle => 'Jak se připojit';

  @override
  String get connHelpStep1 =>
      '1. Jeden hráč pozve a pošle svůj kód pozvánky druhému, třeba přes sdílení nebo kopírování.';

  @override
  String get connHelpStep2 =>
      '2. Druhý hráč se připojí, vloží kód a pošle zpět kód odpovědi.';

  @override
  String get connHelpStep3 => '3. Zvoucí hráč vloží kód odpovědi a připojí se.';

  @override
  String get connHelpStep4 =>
      '4. Oba porovnejte bezpečnostní kód, nejlépe po telefonu nebo osobně. Potvrďte jen tehdy, když je stejný.';

  @override
  String get connHelpNetwork =>
      'Dobré vědět: K navázání spojení používá aplikace službu STUN od Googlu. Ta přitom vidí vaše IP adresy, ale ne tahy ani zprávy. V některých sítích (např. firemních nebo mobilních) se spojení nenaváže; pak často pomůže jiná síť, třeba Wi-Fi místo mobilních dat.';

  @override
  String get close => 'Zavřít';
}
