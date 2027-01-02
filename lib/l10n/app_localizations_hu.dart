// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get onboardingSkip => 'Kihagyás';

  @override
  String get onboardingNext => 'Tovább';

  @override
  String get onboardingStart => 'Kezdjük';

  @override
  String get onboarding1Title => 'Sakk, ami harap';

  @override
  String get onboarding1Body =>
      'Játssz a Borz (a számítógép) ellen, vagy ketten egy eszközön – felülnézetben vagy asztalnézetben.';

  @override
  String get onboarding2Title => 'Közvetlenül eszközről eszközre';

  @override
  String get onboarding2Body =>
      'Az online játszma és a privát szoba közvetlenül két eszköz között fut (WebRTC, végponttól végpontig titkosítva) – nincs szerver, nincs fiók. Kicseréltek egy kódot, és megerősítetek egy rövid biztonsági kódot. Ezután a lépések, üzenetek, képek, PDF-ek, hangfelvételek és videók csak kettőtök között mennek.';

  @override
  String get onboarding3Title => 'Titkos üzenet a játszmában';

  @override
  String get onboarding3Body =>
      'Egy üzenet jelszóval egy teljesen hétköznapi sakkjátszmává alakítható – a lépések maguk az üzenet. Ez sem üzenetküldő: a lépéssort neked kell továbbadnod.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Világos';

  @override
  String get sideBlack => 'Sötét';

  @override
  String get newGame => 'Új játszma';

  @override
  String get backToMenu => 'Vissza a menübe';

  @override
  String get gameOverTitle => 'Vége a játszmának';

  @override
  String checkmateWins(String winner) {
    return 'Matt! $winner nyert.';
  }

  @override
  String get resultStalemate => 'Patt – döntetlen.';

  @override
  String get resultThreefold => 'Döntetlen háromszori lépésismétléssel.';

  @override
  String get resultInsufficientMaterial =>
      'Döntetlen – nincs elég anyag a mattadáshoz.';

  @override
  String get resultDraw => 'Döntetlen.';

  @override
  String get statusCheckmate => 'Matt';

  @override
  String get statusDraw => 'Döntetlen';

  @override
  String get statusComputerThinking => 'A gép gondolkodik …';

  @override
  String statusToMove(String side) {
    return '$side lép';
  }

  @override
  String statusToMoveCheck(String side) {
    return '$side lép  –  sakk!';
  }

  @override
  String get boardViewTop => 'Felülnézet';

  @override
  String get boardViewTable => 'Asztalnézet';

  @override
  String get undoMove => 'Lépés visszavonása';

  @override
  String get difficulty => 'Nehézség';

  @override
  String get difficultyEasy => 'Könnyű';

  @override
  String get difficultyMedium => 'Közepes';

  @override
  String get difficultyHard => 'Nehéz';

  @override
  String gameYouPlayWhite(String level) {
    return 'Világossal játszol (lent) · Szint: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Kétszemélyes játék egy eszközön';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'világos király',
      'queen': 'világos vezér',
      'rook': 'világos bástya',
      'bishop': 'világos futó',
      'knight': 'világos huszár',
      'pawn': 'világos gyalog',
      'other': 'világos figura',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'sötét király',
      'queen': 'sötét vezér',
      'rook': 'sötét bástya',
      'bishop': 'sötét futó',
      'knight': 'sötét huszár',
      'pawn': 'sötét gyalog',
      'other': 'sötét figura',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'üres';

  @override
  String get squareSelected => 'kijelölve';

  @override
  String get squareMovePossible => 'ide lehet lépni';

  @override
  String get squareCapturePossible => 'leüthető';

  @override
  String get squareLastMove => 'utolsó lépés';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Tábla forgatása balra';

  @override
  String get boardRotateReset => 'Tábla visszaállítása';

  @override
  String get boardRotateRight => 'Tábla forgatása jobbra';

  @override
  String get cipherTitle => 'Titkos üzenet';

  @override
  String get cipherHelpTooltip => 'Mi ez?';

  @override
  String get cipherTabEncode => 'Titkosítás';

  @override
  String get cipherTabDecode => 'Visszafejtés';

  @override
  String get cipherHelpTitle => 'A lépések maguk az üzenet';

  @override
  String get cipherHelpBody1 =>
      'Ez nem üzenetküldő. Nincs szerver, nincs kézbesítés, nincsenek névjegyek – csak egy lépéssor, amelyet magad másolsz ki, és valahogy eljuttatsz a másikhoz (chat, e-mail, egy cetli, ahogy tetszik). Aki a jelszó nélkül látja a lépéseket, az csak egy hétköznapi sakkjátszmát lát.';

  @override
  String get cipherHelpBody2 =>
      'A rövid üzenetek (nagyjából ~200 karakterig) a legmegbízhatóbbak – hosszabb üzeneteknél a véletlen út a táblán idő előtt mattal/pattal érhet véget, és ilyenkor automatikusan újrapróbálkozik.';

  @override
  String get cipherHelpWarning =>
      'Elveszett jelszó = végleg elveszett üzenet. Nincs visszaállítás és nincs „Elfelejtett jelszó” lehetőség.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Túl rövid jelszó (legalább $min karakter).';
  }

  @override
  String get cipherMovesCopied => 'Lépések kimásolva';

  @override
  String get cipherEncodeIntro =>
      'Szöveg titkosítása jelszóval – az eredmény egy hétköznapi sakkjátszmának tűnik. A rövid üzenetek (nagyjából ~200 karakterig) működnek a legmegbízhatóbban: hosszabb üzeneteknél a véletlen út a táblán idő előtt mattal/pattal érhet véget.';

  @override
  String get cipherMessageLabel => 'Üzenet';

  @override
  String get passwordLabel => 'Jelszó';

  @override
  String get cipherEncodeButton => 'Titkosítás, megjelenítés játszmaként';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count féllépés',
      one: '$count féllépés',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Lépések másolása';

  @override
  String get cipherPlayback => 'Visszajátszás:';

  @override
  String cipherLengthOk(int length) {
    return '$length karakter – a megbízható tartományon belül.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length karakter – működhet, de valószínűbbek az újrapróbálkozások.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length karakter – jóval az ajánlott tartomány felett.';
  }

  @override
  String get cipherNoValidMoves => 'A bevitt szövegben nincs érvényes lépés.';

  @override
  String get cipherDecodeIntro =>
      'Illeszd be a lépéseket (a Titkosítás fülről) és a jelszót, hogy visszakapd az üzenetet.';

  @override
  String get cipherPasteMovesLabel => 'Lépések beillesztése';

  @override
  String get cipherDecodeButton => 'Üzenet visszafejtése';

  @override
  String get cipherDecodedMessage => 'Visszafejtett üzenet:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Lépés $ply / $total';
  }

  @override
  String get cipherPause => 'Szünet';

  @override
  String get cipherPlay => 'Lejátszás';

  @override
  String get cipherStopReset => 'Leállítás és visszaállítás';

  @override
  String get cipherSpeedFast => 'Gyors';

  @override
  String get cipherSpeedNormal => 'Normál';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Az üzenet túl hosszú a vizuális titkosításhoz (határ: $limit féllépés). Használj rövidebb üzenetet vagy rövidebb jelszót.';
  }

  @override
  String get cipherErrorTerminal =>
      'A titkosítás kódolás közben végállásba (matt/patt) futott. Változtass az üzeneten vagy a jelszón.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Érvénytelen vagy ezen a ponton lehetetlen lépés a sorban: „$move”.';
  }

  @override
  String get cipherErrorUnknown =>
      'Ismeretlen hiba a titkosítás kódolása közben.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Túl sok lépés a vizuális titkosításhoz (határ: $limit féllépés).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Nem érvényes titkosított lépéssor (a fejléc hiányzik vagy hibás).';

  @override
  String get cipherErrorCorrupt =>
      'Sérült titkosított adat (a hossz nem egyezik a fejléccel).';

  @override
  String get cipherErrorWrongPassword => 'Hibás jelszó vagy sérült adat.';

  @override
  String get connNotConnected => 'Még nincs kapcsolat';

  @override
  String get connDisconnected => 'A kapcsolat megszakadt';

  @override
  String connChatFriend(String text) {
    return 'Barát:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Én:  $text';
  }

  @override
  String get connNotDecryptable => '[nem fejthető vissza]';

  @override
  String get connConnectedE2e =>
      'Csatlakozva, végponttól végpontig titkosítva.';

  @override
  String get connConnectedNoKey => 'Csatlakozva (nincs kulcs!).';

  @override
  String get connCreatingInvite => 'Meghívó létrehozása …';

  @override
  String get connInviteReady => 'A meghívókód kész. Küldd el a barátodnak.';

  @override
  String get connConnecting => 'Csatlakozás …';

  @override
  String get connKeysExchanged => 'Kulcsok kicserélve, csatlakozás …';

  @override
  String get connErrorAnswerInvalid => 'Hiba: érvénytelen válaszkód';

  @override
  String get connCreatingAnswer => 'Válasz létrehozása …';

  @override
  String get connAnswerReady => 'A válaszkód kész. Küldd vissza.';

  @override
  String get connErrorInviteInvalid => 'Hiba: érvénytelen meghívókód';

  @override
  String get codeCopied => 'Kód kimásolva';

  @override
  String get connAbortedMismatch =>
      'A kapcsolat megszakítva – a biztonsági kód nem egyezett.';

  @override
  String get connTitle => 'Online kapcsolat (titkosított)';

  @override
  String get connStartChess => 'SAKK INDÍTÁSA';

  @override
  String get fingerprintCompareTitle => 'Biztonsági kód összevetése';

  @override
  String get fingerprintCompareBody =>
      'Olvasd fel ezt a kódot a barátodnak – személyesen vagy más csatornán, mint a meghívókódot. A kapcsolat csak akkor védett egy közbeékelődő támadóval szemben, ha mindkét oldalon ugyanaz a kód látszik.';

  @override
  String get fingerprintNoMatch => 'NEM egyezik';

  @override
  String get fingerprintMatch => 'Egyezik';

  @override
  String get connRoleIntro =>
      'Az egyikőtök meghív, a másik csatlakozik. A kulcsok a kódban utaznak – a kézfogástól kezdve minden végponttól végpontig titkosított.';

  @override
  String get connInviteButton => 'Meghívás (kód létrehozása)';

  @override
  String get connJoinButton => 'Csatlakozás (kód megadása)';

  @override
  String get copyCode => 'Kód másolása';

  @override
  String get connCodeNetworkInfo =>
      'Ez a kód nemcsak a kulcsot tartalmazza, hanem hálózati adatokat is (többek között az eszközöd helyi IP-címeit), és a kapcsolat felépítéséhez egy nyilvános Google STUN-szervert (stun.l.google.com) használ. Csak azzal oszd meg, akivel tényleg játszani szeretnél.';

  @override
  String get connHostStep1 => '1. Küldd el ezt a meghívókódot a barátodnak:';

  @override
  String get connHostStep2 => '2. Illeszd be ide a barátod válaszkódját:';

  @override
  String get connPasteAnswerHint => 'Válaszkód beillesztése …';

  @override
  String get connConnectButton => 'Csatlakozás';

  @override
  String get connGuestStep1 => '1. Illeszd be a barátod meghívókódját:';

  @override
  String get connPasteInviteHint => 'Meghívókód beillesztése …';

  @override
  String get connCreateAnswerButton => 'Válasz létrehozása';

  @override
  String get connGuestStep2 =>
      '2. Küldd vissza ezt a válaszkódot a barátodnak:';

  @override
  String get connTestChat => 'Titkosított tesztcsevegés:';

  @override
  String get messageHint => 'Üzenet …';

  @override
  String get send => 'Küldés';

  @override
  String get connWireCiphertext =>
      'Ez ment át VALÓJÁBAN a vonalon (titkosított szöveg):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'A kapcsolat megszakadt: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Az ellenfeled feladta – nyertél!';

  @override
  String get onlineConnectionLost => 'Megszakadt a kapcsolat az ellenfeleddel.';

  @override
  String get onlineResignQuestion => 'Feladod?';

  @override
  String get onlineResignConfirm => 'Biztosan fel akarod adni a játszmát?';

  @override
  String get cancel => 'Mégse';

  @override
  String get onlineResign => 'Feladás';

  @override
  String get onlineYouResigned => 'Feladtad.';

  @override
  String get back => 'Vissza';

  @override
  String get onlineCheckmateWin => 'Matt – nyertél!';

  @override
  String get onlineCheckmateLose => 'Matt – vesztettél.';

  @override
  String get onlineDrawResult => 'Döntetlen.';

  @override
  String get onlineStatusConnectionLost => 'A kapcsolat megszakadt';

  @override
  String get onlineYourTurn => 'Te lépsz';

  @override
  String get onlineOpponentsTurn => 'Az ellenfél lép';

  @override
  String get onlineYourTurnCheck => 'Te lépsz  –  sakk!';

  @override
  String get onlineOpponentsTurnCheck => 'Az ellenfél lép  –  sakk!';

  @override
  String onlineTitle(String side) {
    return 'Online sakk ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Privát szoba (üzenetek és fájlok)';

  @override
  String get onlineFooter =>
      'Titkosított játszma – minden lépés végponttól végpontig titkosítva megy át a vonalon.';

  @override
  String get lineErrorFlood => 'a másik fél túl sokat küld egyszerre';

  @override
  String get lineErrorUndecryptable =>
      'egy üzenetet nem sikerült visszafejteni';

  @override
  String get lineErrorSendFailed => 'a küldés sikertelen';

  @override
  String get roomErrorEvicted => 'Eltávolítva a memóriából (túl sok fájl)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Legfeljebb $max karakter.';
  }

  @override
  String get roomErrorNotSent => 'Nincs elküldve';

  @override
  String get roomErrorMaxFileSize => 'Fájlonként legfeljebb 100 MB.';

  @override
  String get roomErrorTooManyTransfers =>
      'Most túl sok fájl van úton – várd meg, amíg megérkeznek.';

  @override
  String get roomErrorTransferAborted => 'Az átvitel megszakadt';

  @override
  String get roomErrorCancelled => 'Megszakítva';

  @override
  String get roomErrorCancelledBySender => 'A küldő megszakította';

  @override
  String get roomErrorWrongOrder => 'Rossz sorrendben érkezett részek';

  @override
  String get roomErrorCorrupt => 'Sérült adat';

  @override
  String get roomErrorWrongLength => 'Hibás hosszúságú rész';

  @override
  String get roomErrorTornOff => 'Az átvitel félbeszakadt';

  @override
  String get roomErrorIncomplete => 'Hiányos fájl';

  @override
  String get roomErrorChecksum => 'Hibás ellenőrzőösszeg – a fájl elvetve';

  @override
  String voiceFileName(String time) {
    return 'Hangüzenet-$time';
  }

  @override
  String get roomFriend => 'Barát';

  @override
  String get roomYou => 'Te';

  @override
  String get roomRecordingDiscarded => 'Felvétel elvetve.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Nincs kapcsolat – felvétel elvetve.';

  @override
  String get roomNoMicrophone =>
      'Nincs mikrofon: engedélyezd a mikrofon használatát (böngészőben: lakat ikon a cím mellett).';

  @override
  String get roomRecordingTooShort =>
      'A felvétel túl rövid vagy olvashatatlan – semmi sem lett elküldve.';

  @override
  String get roomVoiceNotSent => 'A hangüzenet nincs elküldve.';

  @override
  String roomFileTooBig(String name) {
    return '$name: nagyobb 100 MB-nál – nincs elküldve.';
  }

  @override
  String get roomFileNotSent => 'A fájl nincs elküldve.';

  @override
  String get roomFileUnreadable => 'A fájlt nem sikerült beolvasni.';

  @override
  String get roomTitle => 'Privát szoba';

  @override
  String get roomSubtitle => 'Végponttól végpontig titkosítva · szerver nélkül';

  @override
  String get roomSaveFailed => 'A mentés nem lehetséges.';

  @override
  String get roomEmptyTitle => 'Csak ti ketten';

  @override
  String get roomEmptyBody =>
      'Az üzenetek, képek, hangfelvételek, PDF-ek és videók közvetlenül eszközről eszközre mennek – titkosítva, szerver és fiók nélkül. Semmi sem tárolódik sehol: ha bezárjátok a szobát, az előzmények eltűnnek.';

  @override
  String get roomSendFileTooltip => 'Fájl küldése (kép, PDF, hang, videó …)';

  @override
  String get roomMessageHint => 'Üzenet';

  @override
  String get roomRecordVoiceTooltip => 'Hangüzenet felvétele';

  @override
  String get roomDiscardRecordingTooltip => 'Felvétel elvetése';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Felvétel, $minutes perc $seconds másodperc';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'Még $seconds mp';
  }

  @override
  String get roomRecordingRunning => 'Felvétel …';

  @override
  String get roomSendVoiceTooltip => 'Hangüzenet küldése';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Fájl: $name, $size';
  }

  @override
  String get roomDelivered => 'kézbesítve';

  @override
  String get roomSent => 'elküldve';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Mentés';

  @override
  String get roomNoPreview =>
      'Nincs előnézet (túl nagy kép vagy ismeretlen formátum) – a megtekintéshez mentsd el.';

  @override
  String get roomImageCannotShow => 'A kép itt nem jeleníthető meg';

  @override
  String get shareMessage =>
      'Honey Badger Chess – sakk a számítógép ellen, ketten egy eszközön vagy online közvetlenül eszközről eszközre, fiók nélkül:';

  @override
  String get shareOpenFailed =>
      'Nem sikerült megnyitni – a link másolása működik.';

  @override
  String get shareMenuUnavailable =>
      'A megosztás menü nem érhető el – a link másolása működik.';

  @override
  String get linkCopied => 'Link kimásolva';

  @override
  String get shareTitle => 'Honey Badger Chess megosztása';

  @override
  String get shareIntro =>
      'Küldd el az appot a barátaidnak – vagy olvassák be a QR-kódot. A kiválasztott app csak akkor nyílik meg, ha rákoppintasz.';

  @override
  String get shareMoreApps => 'További appok (megosztás menü)';

  @override
  String get shareNoLinkApps =>
      'Az Instagramnak, a TikToknak és a Telegramnak nincs saját megosztási linkje. Csak akkor jelennek meg a megosztás menüben, ha telepítve vannak az eszközön.';

  @override
  String get copyLink => 'Link másolása';

  @override
  String get shareQrHint =>
      'Olvasd be a telefon kamerájával az app megnyitásához.\nA QR-kód az eszközödön készül.';

  @override
  String qrCodeSemantics(String data) {
    return 'QR-kód: $data';
  }

  @override
  String get getOnPhoneTitle => 'Tedd fel a telefonodra';

  @override
  String get getOnPhoneHint => 'Android-app vagy appként iPhone-on';

  @override
  String get androidDownload => 'Android-app letöltése';

  @override
  String get androidInstallHelp =>
      'Nyisd meg a fájlt, majd koppints a „Telepítés” gombra. Az Android egyszer megkérdezi, hogy a böngésző telepíthet-e appokat – ez a Play Store-on kívüli appoknál normális. Nincs fiók, nincs reklám.';

  @override
  String get androidOld32bit =>
      'Régebbi telefon (32 bites)? Ezt a verziót használd';

  @override
  String get allVersionsChecksums =>
      'Összes verzió + ellenőrzőösszegek (SHA-256)';

  @override
  String get iosHeading => 'iPhone és iPad';

  @override
  String get iosInstallHelp =>
      'Nyisd meg ezt az oldalt a Safariban → Megosztás ikon (négyzet nyíllal) → „Főképernyőhöz adás”. Az app ezután úgy indul, mint egy normál app, címsor nélkül.';

  @override
  String get noDownloadHeading => 'Letöltés nélkül (bármilyen telefon)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: ⋮ menü → „Alkalmazás telepítése” vagy „Hozzáadás a kezdőképernyőhöz”.';

  @override
  String get laptopToPhoneHeading => 'Laptopról telefonra';

  @override
  String get scanWithCamera => 'Olvasd be a telefon kamerájával:';

  @override
  String qrToAppAddress(String url) {
    return 'QR-kód az app címéhez: $url';
  }

  @override
  String get legalTitle => 'Jogi adatok';

  @override
  String get legalPrivacy => 'Adatvédelmi tájékoztató';

  @override
  String get legalImprint => 'Impresszum';

  @override
  String get legalLicenses => 'Nyílt forráskódú licencek';

  @override
  String get legalGermanBinding =>
      'Ez a szöveg csak németül érhető el. A német változat jogilag kötelező érvényű.';

  @override
  String get languageTitle => 'Nyelv';

  @override
  String get languageDevice => 'Az eszköz nyelve';

  @override
  String get languageSearchHint => 'Nyelv keresése …';

  @override
  String get languageNoMatch => 'Nincs ilyen nyelv';

  @override
  String get supportTitle => 'A Honey Badger Chess támogatása';

  @override
  String get supportBody =>
      'Az app ingyenes és reklámmentes. Az online játszmák közvetlenül az eszközök között futnak. Ha mégis szeretnél adni valamit, PayPalon keresztül önkéntes adományt küldhetsz:';

  @override
  String get copyFailedSelectLink =>
      'A másolás nem lehetséges – jelöld ki a linket';

  @override
  String get startVsBadger => 'A Borz ellen';

  @override
  String get startVsBadgerHint => 'A gép ellen · 3 szint';

  @override
  String get startTwoPlayers => 'Két játékos';

  @override
  String get startTwoPlayersHint => 'Egy eszköz, felváltva';

  @override
  String get startOnline => 'Online – közvetlen';

  @override
  String get startOnlineHint => 'Szerver és fiók nélkül, E2E titkosítva';

  @override
  String get startCipherHint => 'Szöveg elrejtése sakkjátszmaként';

  @override
  String get startShare => 'Megosztás';

  @override
  String get startSupport => 'Támogatás';

  @override
  String get themeDark => 'Sötét';

  @override
  String get themeLight => 'Világos';

  @override
  String get soundOn => 'Hang be';

  @override
  String get soundOff => 'Hang ki';

  @override
  String get startTagline => 'Sakk, ami harap. Közvetlenül eszközről eszközre.';

  @override
  String get logoSemantics => 'Logó: mézborz egy sakkhuszár előtt';

  @override
  String updateTitel(String version) {
    return 'Új verzió érhető el: $version';
  }

  @override
  String get updateText =>
      'A böngésző letölti a fájlt. Ezután nyisd meg, és koppints a „Telepítés” gombra.';

  @override
  String get updateJetzt => 'Frissítés most';

  @override
  String get updateSpaeter => 'Később';

  @override
  String get onlineWaitingPeer => 'Várakozás az ellenfeled alkalmazására …';

  @override
  String get onlineStatusUpdateBoth => 'Frissítsétek mindketten az alkalmazást';

  @override
  String get onlineUpdateBothTitle => 'Eltérő alkalmazásverziók';

  @override
  String get onlineUpdateBothBody =>
      'A másik alkalmazás régebbi vagy újabb verziójú. A hibás lépések elkerülése érdekében nem indul a játszma. Frissítsétek mindketten az alkalmazást, és csatlakozzatok újra.';

  @override
  String get onlineDesync =>
      'A két tábla már nem egyezik. A játszma véget ért, hogy ne jöjjenek létre hibás lépések.';

  @override
  String get onlineMoreActions => 'További műveletek';

  @override
  String get onlineOfferDraw => 'Döntetlen felajánlása';

  @override
  String get onlineDrawOfferPending =>
      'Döntetlent ajánlottál – várakozás a válaszra …';

  @override
  String get onlineDrawOfferTitle => 'Döntetlenajánlat';

  @override
  String get onlineDrawOfferBody =>
      'Az ellenfeled döntetlent ajánl. Elfogadod?';

  @override
  String get onlineAccept => 'Elfogadás';

  @override
  String get onlineDecline => 'Elutasítás';

  @override
  String get onlineDrawAgreed => 'Megegyezéses döntetlen.';

  @override
  String get onlineDrawDeclined => 'A döntetlenajánlatodat elutasították.';

  @override
  String get onlineRequestUndo => 'Visszalépés kérése';

  @override
  String get onlineUndoPending =>
      'Visszalépést kértél – várakozás a válaszra …';

  @override
  String get onlineUndoRequestTitle => 'Visszalépés';

  @override
  String get onlineUndoRequestBody =>
      'Az ellenfeled vissza szeretné venni az utolsó lépését. Beleegyezel?';

  @override
  String get onlineUndoDone => 'Lépés visszavonva.';

  @override
  String get onlineUndoDeclined => 'A visszalépési kérésedet elutasították.';

  @override
  String get onlineOfferExpired => 'Az ajánlat már nem érvényes.';

  @override
  String get promotionTitle => 'Átváltozás erre: …';

  @override
  String get aiColorChoice => 'Színválasztás';

  @override
  String get aiColorWhite => 'Játék világossal';

  @override
  String get aiColorBlack => 'Játék sötéttel';

  @override
  String get aiColorRandom => 'Véletlen szín';

  @override
  String gameYouPlayBlack(String level) {
    return 'Sötéttel játszol (lent) · Szint: $level';
  }

  @override
  String get shareCode => 'Kód megosztása';

  @override
  String announceMove(String piece, String square) {
    return '$piece lép: $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece üt: $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: rövid sáncolás';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: hosszú sáncolás';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, átváltozás: $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Sakk!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Matt.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Patt – döntetlen.';
  }

  @override
  String get connHelpTitle => 'Így csatlakozhatsz';

  @override
  String get connHelpStep1 =>
      '1. Az egyik fél meghívja a másikat, és elküldi neki a meghívókódját, például Megosztás vagy Másolás segítségével.';

  @override
  String get connHelpStep2 =>
      '2. A másik fél csatlakozik, beilleszti a kódot, és visszaküldi a válaszkódot.';

  @override
  String get connHelpStep3 =>
      '3. A meghívó fél beilleszti a válaszkódot, és csatlakozik.';

  @override
  String get connHelpStep4 =>
      '4. Mindketten vessétek össze a biztonsági kódot, legjobb telefonon vagy személyesen. Csak akkor erősítsétek meg, ha egyezik.';

  @override
  String get connHelpNetwork =>
      'Jó tudni: a kapcsolat felépítéséhez az alkalmazás a Google STUN szolgáltatását használja. Ez látja az IP-címeiteket, de a lépéseket és az üzeneteket nem. Egyes hálózatokban (pl. céges vagy mobilhálózatokban) nem jön létre kapcsolat; ilyenkor gyakran segít egy másik hálózat, például Wi-Fi a mobilhálózat helyett.';

  @override
  String get close => 'Bezárás';
}
