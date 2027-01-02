// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get onboardingSkip => 'Ohita';

  @override
  String get onboardingNext => 'Seuraava';

  @override
  String get onboardingStart => 'Aloitetaan';

  @override
  String get onboarding1Title => 'Shakkia purevasti';

  @override
  String get onboarding1Body =>
      'Mäyrää (tietokonetta) vastaan tai kaksin samalla laitteella – tasaisesti ylhäältä tai pöytänäkymänä.';

  @override
  String get onboarding2Title => 'Suoraan laitteelta laitteelle';

  @override
  String get onboarding2Body =>
      'Verkkopeli ja yksityinen huone kulkevat suoraan kahden laitteen välillä (WebRTC, päästä päähän salattu) – ei palvelinta, ei tiliä. Vaihdatte koodin ja vahvistatte lyhyen turvakoodin. Sen jälkeen siirrot, viestit, kuvat, PDF:t, äänet ja videot kulkevat vain teidän kahden välillä.';

  @override
  String get onboarding3Title => 'Salainen viesti pelissä';

  @override
  String get onboarding3Body =>
      'Salasanan avulla viestin voi muuttaa aivan tavalliseksi shakkipeliksi – siirrot ovat viesti. Tämäkään ei ole viestisovellus: sinun täytyy itse välittää siirtosarja eteenpäin.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Valkoinen';

  @override
  String get sideBlack => 'Musta';

  @override
  String get newGame => 'Uusi peli';

  @override
  String get backToMenu => 'Valikkoon';

  @override
  String get gameOverTitle => 'Peli päättyi';

  @override
  String checkmateWins(String winner) {
    return 'Shakkimatti! $winner voittaa.';
  }

  @override
  String get resultStalemate => 'Patti – tasapeli.';

  @override
  String get resultThreefold => 'Tasapeli aseman toistumisen vuoksi.';

  @override
  String get resultInsufficientMaterial => 'Tasapeli – riittämätön materiaali.';

  @override
  String get resultDraw => 'Tasapeli.';

  @override
  String get statusCheckmate => 'Shakkimatti';

  @override
  String get statusDraw => 'Tasapeli';

  @override
  String get statusComputerThinking => 'Tietokone miettii …';

  @override
  String statusToMove(String side) {
    return '$side siirtää';
  }

  @override
  String statusToMoveCheck(String side) {
    return '$side siirtää  –  shakki!';
  }

  @override
  String get boardViewTop => 'Yläkuva';

  @override
  String get boardViewTable => 'Pöytänäkymä';

  @override
  String get undoMove => 'Peru siirto';

  @override
  String get difficulty => 'Vaikeustaso';

  @override
  String get difficultyEasy => 'Helppo';

  @override
  String get difficultyMedium => 'Keskitaso';

  @override
  String get difficultyHard => 'Vaikea';

  @override
  String gameYouPlayWhite(String level) {
    return 'Pelaat valkeilla (alhaalla) · Taso: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Paikallinen kahden pelaajan peli';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'valkoinen kuningas',
      'queen': 'valkoinen kuningatar',
      'rook': 'valkoinen torni',
      'bishop': 'valkoinen lähetti',
      'knight': 'valkoinen ratsu',
      'pawn': 'valkoinen sotilas',
      'other': 'valkoinen nappula',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'musta kuningas',
      'queen': 'musta kuningatar',
      'rook': 'musta torni',
      'bishop': 'musta lähetti',
      'knight': 'musta ratsu',
      'pawn': 'musta sotilas',
      'other': 'musta nappula',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'tyhjä';

  @override
  String get squareSelected => 'valittu';

  @override
  String get squareMovePossible => 'siirto mahdollinen';

  @override
  String get squareCapturePossible => 'lyönti mahdollinen';

  @override
  String get squareLastMove => 'viimeisin siirto';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Käännä lautaa vasemmalle';

  @override
  String get boardRotateReset => 'Suorista lauta';

  @override
  String get boardRotateRight => 'Käännä lautaa oikealle';

  @override
  String get cipherTitle => 'Salainen viesti';

  @override
  String get cipherHelpTooltip => 'Mikä tämä on?';

  @override
  String get cipherTabEncode => 'Salaa';

  @override
  String get cipherTabDecode => 'Pura';

  @override
  String get cipherHelpTitle => 'Siirrot ovat viesti';

  @override
  String get cipherHelpBody1 =>
      'Tämä ei ole viestisovellus. Ei ole palvelimia, ei toimitusta, ei yhteystietoja – vain siirtosarja, jonka kopioit itse ja toimitat jotenkin toiselle henkilölle (chat, sähköposti, lappu, miten vain haluatte). Se, joka näkee siirtosarjan tuntematta salasanaa, näkee vain aivan tavallisen shakkipelin.';

  @override
  String get cipherHelpBody2 =>
      'Lyhyet viestit (karkeasti enintään ~200 merkkiä) ovat luotettavimpia – pidemmillä viesteillä satunnainen reitti laudan poikki voi päättyä ennenaikaisesti mattiin tai pattiin, ja sitä yritetään silloin automaattisesti uudelleen.';

  @override
  String get cipherHelpWarning =>
      'Salasana hukassa = viesti lopullisesti hukassa. Palautusta ei ole, eikä ”Unohdin salasanan” -vaihtoehtoa.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Salasana on liian lyhyt (vähintään $min merkkiä).';
  }

  @override
  String get cipherMovesCopied => 'Siirtosarja kopioitu';

  @override
  String get cipherEncodeIntro =>
      'Salaa teksti salasanalla – tulos näyttää aivan tavalliselta shakkipeliltä. Lyhyet viestit (karkeasti enintään ~200 merkkiä) toimivat luotettavimmin: pidemmillä viesteillä satunnainen reitti laudan poikki voi päättyä ennenaikaisesti mattiin tai pattiin.';

  @override
  String get cipherMessageLabel => 'Viesti';

  @override
  String get passwordLabel => 'Salasana';

  @override
  String get cipherEncodeButton => 'Salaa ja näytä shakkipelinä';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count puolisiirtoa',
      one: '$count puolisiirto',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Kopioi siirtosarja';

  @override
  String get cipherPlayback => 'Toisto:';

  @override
  String cipherLengthOk(int length) {
    return '$length merkkiä – luotettavalla alueella.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length merkkiä – voi onnistua, uudet yritykset käyvät todennäköisemmiksi.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length merkkiä – selvästi yli suositellun alueen.';
  }

  @override
  String get cipherNoValidMoves =>
      'Syötteestä ei löytynyt kelvollisia siirtoja.';

  @override
  String get cipherDecodeIntro =>
      'Liitä siirtosarja (Salaa-välilehdeltä) ja salasana saadaksesi viestin takaisin.';

  @override
  String get cipherPasteMovesLabel => 'Liitä siirtosarja';

  @override
  String get cipherDecodeButton => 'Pura viestin salaus';

  @override
  String get cipherDecodedMessage => 'Purettu viesti:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Siirto $ply / $total';
  }

  @override
  String get cipherPause => 'Tauko';

  @override
  String get cipherPlay => 'Toista';

  @override
  String get cipherStopReset => 'Pysäytä ja nollaa';

  @override
  String get cipherSpeedFast => 'Nopea';

  @override
  String get cipherSpeedNormal => 'Normaali';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Viesti on liian pitkä visuaaliselle salakirjoitukselle (raja: $limit puolisiirtoa). Käytä lyhyempää viestiä tai lyhyempää salasanaa.';
  }

  @override
  String get cipherErrorTerminal =>
      'Salakirjoitus päätyi kesken koodauksen loppuasemaan (matti/patti). Muuta viestiä tai salasanaa.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Virheellinen tai tässä kohdassa mahdoton siirto siirtosarjassa: ”$move”.';
  }

  @override
  String get cipherErrorUnknown =>
      'Tuntematon virhe salakirjoituksen koodauksessa.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Liikaa siirtoja visuaaliselle salakirjoitukselle (raja: $limit puolisiirtoa).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Ei kelvollinen salattu siirtosarja (otsaketiedot puuttuvat tai ovat väärin).';

  @override
  String get cipherErrorCorrupt =>
      'Vioittuneet salaustiedot (pituus ei vastaa otsaketta).';

  @override
  String get cipherErrorWrongPassword =>
      'Väärä salasana tai vioittuneet tiedot.';

  @override
  String get connNotConnected => 'Ei vielä yhdistetty';

  @override
  String get connDisconnected => 'Yhteys katkesi';

  @override
  String connChatFriend(String text) {
    return 'Ystävä:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Minä:  $text';
  }

  @override
  String get connNotDecryptable => '[salausta ei voi purkaa]';

  @override
  String get connConnectedE2e => 'Yhdistetty ja päästä päähän salattu.';

  @override
  String get connConnectedNoKey => 'Yhdistetty (ei avainta!).';

  @override
  String get connCreatingInvite => 'Luodaan kutsua …';

  @override
  String get connInviteReady => 'Kutsukoodi valmis. Lähetä se ystävällesi.';

  @override
  String get connConnecting => 'Yhdistetään …';

  @override
  String get connKeysExchanged => 'Avaimet vaihdettu, yhdistetään …';

  @override
  String get connErrorAnswerInvalid => 'Virhe: vastauskoodi ei kelpaa';

  @override
  String get connCreatingAnswer => 'Luodaan vastausta …';

  @override
  String get connAnswerReady => 'Vastauskoodi valmis. Lähetä se takaisin.';

  @override
  String get connErrorInviteInvalid => 'Virhe: kutsukoodi ei kelpaa';

  @override
  String get codeCopied => 'Koodi kopioitu';

  @override
  String get connAbortedMismatch =>
      'Yhteys keskeytettiin – turvakoodi ei täsmännyt.';

  @override
  String get connTitle => 'Yhdistä verkossa (salattu)';

  @override
  String get connStartChess => 'ALOITA SHAKKI';

  @override
  String get fingerprintCompareTitle => 'Vertaa turvakoodia';

  @override
  String get fingerprintCompareBody =>
      'Lue tämä koodi ääneen ystävällesi – kasvokkain tai eri kanavan kautta kuin kutsukoodi. Vain jos molemmat osapuolet näkevät saman koodin, yhteys on suojattu väliintulohyökkäykseltä (man-in-the-middle).';

  @override
  String get fingerprintNoMatch => 'EI täsmää';

  @override
  String get fingerprintMatch => 'Täsmää';

  @override
  String get connRoleIntro =>
      'Toinen kutsuu, toinen liittyy. Avaimet kulkevat koodin mukana – kättelystä alkaen kaikki on päästä päähän salattua.';

  @override
  String get connInviteButton => 'Kutsu (luo koodi)';

  @override
  String get connJoinButton => 'Liity (syötä koodi)';

  @override
  String get copyCode => 'Kopioi koodi';

  @override
  String get connCodeNetworkInfo =>
      'Tämä koodi sisältää myös verkkotietoja (mm. laitteesi paikallisia IP-osoitteita) ja käyttää Googlen julkista STUN-palvelinta (stun.l.google.com) yhteyden muodostamiseen – ei pelkästään avainta. Jaa se vain sen henkilön kanssa, jonka kanssa todella haluat pelata.';

  @override
  String get connHostStep1 => '1. Lähetä tämä kutsukoodi ystävällesi:';

  @override
  String get connHostStep2 => '2. Liitä ystäväsi vastauskoodi tähän:';

  @override
  String get connPasteAnswerHint => 'Liitä vastauskoodi …';

  @override
  String get connConnectButton => 'Yhdistä';

  @override
  String get connGuestStep1 => '1. Liitä ystäväsi kutsukoodi:';

  @override
  String get connPasteInviteHint => 'Liitä kutsukoodi …';

  @override
  String get connCreateAnswerButton => 'Luo vastaus';

  @override
  String get connGuestStep2 =>
      '2. Lähetä tämä vastauskoodi takaisin ystävällesi:';

  @override
  String get connTestChat => 'Salattu testichat:';

  @override
  String get messageHint => 'Viesti …';

  @override
  String get send => 'Lähetä';

  @override
  String get connWireCiphertext =>
      'Tämä kulki OIKEASTI linjaa pitkin (salateksti):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Yhteys katkesi: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Vastustaja luovutti – voitit!';

  @override
  String get onlineConnectionLost => 'Yhteys vastustajaan katkesi.';

  @override
  String get onlineResignQuestion => 'Luovutetaanko?';

  @override
  String get onlineResignConfirm => 'Haluatko todella luovuttaa pelin?';

  @override
  String get cancel => 'Peruuta';

  @override
  String get onlineResign => 'Luovuta';

  @override
  String get onlineYouResigned => 'Luovutit.';

  @override
  String get back => 'Takaisin';

  @override
  String get onlineCheckmateWin => 'Shakkimatti – voitit!';

  @override
  String get onlineCheckmateLose => 'Shakkimatti – hävisit.';

  @override
  String get onlineDrawResult => 'Tasapeli.';

  @override
  String get onlineStatusConnectionLost => 'Yhteys katkesi';

  @override
  String get onlineYourTurn => 'Sinun siirtosi';

  @override
  String get onlineOpponentsTurn => 'Vastustajan siirto';

  @override
  String get onlineYourTurnCheck => 'Sinun siirtosi  –  shakki!';

  @override
  String get onlineOpponentsTurnCheck => 'Vastustajan siirto  –  shakki!';

  @override
  String onlineTitle(String side) {
    return 'Verkkoshakki ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Yksityinen huone (viestit ja tiedostot)';

  @override
  String get onlineFooter =>
      'Salattu peli – jokainen siirto kulkee linjaa pitkin päästä päähän salattuna.';

  @override
  String get lineErrorFlood => 'vastapuoli lähettää liikaa kerralla';

  @override
  String get lineErrorUndecryptable => 'viestin salausta ei voitu purkaa';

  @override
  String get lineErrorSendFailed => 'lähetys epäonnistui';

  @override
  String get roomErrorEvicted => 'Poistettu muistista (liikaa tiedostoja)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Enintään $max merkkiä.';
  }

  @override
  String get roomErrorNotSent => 'Ei lähetetty';

  @override
  String get roomErrorMaxFileSize => 'Enintään 100 Mt tiedostoa kohden.';

  @override
  String get roomErrorTooManyTransfers =>
      'Tiedostoja on juuri nyt liikaa matkalla – odota, kunnes ne ovat perillä.';

  @override
  String get roomErrorTransferAborted => 'Siirto keskeytyi';

  @override
  String get roomErrorCancelled => 'Peruttu';

  @override
  String get roomErrorCancelledBySender => 'Lähettäjä perui';

  @override
  String get roomErrorWrongOrder => 'Osat väärässä järjestyksessä';

  @override
  String get roomErrorCorrupt => 'Vioittuneet tiedot';

  @override
  String get roomErrorWrongLength => 'Osan pituus on väärä';

  @override
  String get roomErrorTornOff => 'Siirto katkesi';

  @override
  String get roomErrorIncomplete => 'Tiedosto on vajaa';

  @override
  String get roomErrorChecksum => 'Väärä tarkistussumma – tiedosto hylätty';

  @override
  String voiceFileName(String time) {
    return 'Ääniviesti-$time';
  }

  @override
  String get roomFriend => 'Ystävä';

  @override
  String get roomYou => 'Sinä';

  @override
  String get roomRecordingDiscarded => 'Tallenne hylätty.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Yhteys katkesi – tallenne hylätty.';

  @override
  String get roomNoMicrophone =>
      'Ei mikrofonia: salli mikrofonin käyttö (selain: lukkokuvake osoitteen vieressä).';

  @override
  String get roomRecordingTooShort =>
      'Tallenne on liian lyhyt tai lukukelvoton – mitään ei lähetetty.';

  @override
  String get roomVoiceNotSent => 'Ääniviestiä ei lähetetty.';

  @override
  String roomFileTooBig(String name) {
    return '$name: yli 100 Mt – ei lähetetty.';
  }

  @override
  String get roomFileNotSent => 'Tiedostoa ei lähetetty.';

  @override
  String get roomFileUnreadable => 'Tiedostoa ei voitu lukea.';

  @override
  String get roomTitle => 'Yksityinen huone';

  @override
  String get roomSubtitle => 'Päästä päähän salattu · ei palvelinta';

  @override
  String get roomSaveFailed => 'Tallennus ei onnistu.';

  @override
  String get roomEmptyTitle => 'Vain te kaksi';

  @override
  String get roomEmptyBody =>
      'Viestit, kuvat, äänitallenteet, PDF:t ja videot kulkevat suoraan laitteelta laitteelle – salattuina, ilman palvelinta, ilman tiliä. Mitään ei tallenneta minnekään: kun suljette huoneen, historia katoaa.';

  @override
  String get roomSendFileTooltip =>
      'Lähetä tiedosto (kuva, PDF, ääni, video …)';

  @override
  String get roomMessageHint => 'Viesti';

  @override
  String get roomRecordVoiceTooltip => 'Nauhoita ääniviesti';

  @override
  String get roomDiscardRecordingTooltip => 'Hylkää tallenne';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Nauhoitus käynnissä, $minutes minuuttia $seconds sekuntia';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return '$seconds s jäljellä';
  }

  @override
  String get roomRecordingRunning => 'Nauhoitetaan …';

  @override
  String get roomSendVoiceTooltip => 'Lähetä ääniviesti';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Tiedosto $name, $size';
  }

  @override
  String get roomDelivered => 'perillä';

  @override
  String get roomSent => 'lähetetty';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Tallenna';

  @override
  String get roomNoPreview =>
      'Ei esikatselua (kuva liian suuri tai tuntematon muoto) – tallenna nähdäksesi.';

  @override
  String get roomImageCannotShow => 'Kuvaa ei voi näyttää tässä';

  @override
  String get shareMessage =>
      'Honey Badger Chess – shakkia tietokonetta vastaan, kaksin samalla laitteella tai verkossa suoraan laitteelta laitteelle, ilman tiliä:';

  @override
  String get shareOpenFailed =>
      'Avaaminen ei onnistunut – linkin voi kopioida.';

  @override
  String get shareMenuUnavailable =>
      'Jakovalikko ei ole käytettävissä – linkin voi kopioida.';

  @override
  String get linkCopied => 'Linkki kopioitu';

  @override
  String get shareTitle => 'Jaa Honey Badger Chess';

  @override
  String get shareIntro =>
      'Lähetä sovellus ystäville – tai anna heidän skannata QR-koodi. Valittu sovellus avautuu vasta, kun napautat.';

  @override
  String get shareMoreApps => 'Lisää sovelluksia (jakovalikko)';

  @override
  String get shareNoLinkApps =>
      'Instagramilla, TikTokilla ja Telegramilla ei ole omaa jakolinkkiä. Ne näkyvät jakovalikossa vain, jos ne on asennettu laitteeseen.';

  @override
  String get copyLink => 'Kopioi linkki';

  @override
  String get shareQrHint =>
      'Skannaa puhelimen kameralla avataksesi sovelluksen.\nQR-koodi luodaan laitteellasi.';

  @override
  String qrCodeSemantics(String data) {
    return 'QR-koodi: $data';
  }

  @override
  String get getOnPhoneTitle => 'Puhelimeen';

  @override
  String get getOnPhoneHint => 'Android-sovellus tai sovelluksena iPhonessa';

  @override
  String get androidDownload => 'Lataa Android-sovellus';

  @override
  String get androidInstallHelp =>
      'Avaa tiedosto ja napauta sitten ”Asenna”. Android kysyy kerran, saako selain asentaa sovelluksia – se on normaalia Play Kaupan ulkopuolisille sovelluksille. Ei tiliä, ei mainoksia.';

  @override
  String get androidOld32bit =>
      'Vanhempi puhelin (32-bittinen)? Käytä tätä versiota';

  @override
  String get allVersionsChecksums =>
      'Kaikki versiot + tarkistussummat (SHA-256)';

  @override
  String get iosHeading => 'iPhone ja iPad';

  @override
  String get iosInstallHelp =>
      'Avaa tämä sivu Safarissa → Jaa-kuvake (neliö ja nuoli) → ”Lisää Koti-valikkoon”. Sovellus käynnistyy sitten kuin tavallinen sovellus, ilman osoitepalkkia.';

  @override
  String get noDownloadHeading => 'Ilman latausta (mikä tahansa puhelin)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: valikko ⋮ → ”Asenna sovellus” tai ”Lisää aloitusnäytölle”.';

  @override
  String get laptopToPhoneHeading => 'Kannettavalta puhelimeen';

  @override
  String get scanWithCamera => 'Skannaa puhelimen kameralla:';

  @override
  String qrToAppAddress(String url) {
    return 'QR-koodi sovelluksen osoitteeseen $url';
  }

  @override
  String get legalTitle => 'Juridiikka';

  @override
  String get legalPrivacy => 'Tietosuoja';

  @override
  String get legalImprint => 'Julkaisijan tiedot (Impressum)';

  @override
  String get legalLicenses => 'Avoimen lähdekoodin lisenssit';

  @override
  String get legalGermanBinding =>
      'Tämä teksti on saatavilla vain saksaksi. Oikeudellisesti sitova on saksankielinen versio.';

  @override
  String get languageTitle => 'Kieli';

  @override
  String get languageDevice => 'Laitteen kieli';

  @override
  String get languageSearchHint => 'Hae kieltä …';

  @override
  String get languageNoMatch => 'Kieltä ei löytynyt';

  @override
  String get supportTitle => 'Tue sovellusta Honey Badger Chess';

  @override
  String get supportBody =>
      'Sovellus on ilmainen ja mainokseton. Verkkopelit kulkevat suoraan laitteiden välillä. Jos haluat silti jättää jotain, voit lahjoittaa vapaaehtoisesti PayPalin kautta:';

  @override
  String get copyFailedSelectLink => 'Kopiointi ei onnistu – valitse linkki';

  @override
  String get startVsBadger => 'Mäyrää vastaan';

  @override
  String get startVsBadgerHint => 'Tietokonetta vastaan · 3 tasoa';

  @override
  String get startTwoPlayers => 'Kaksin';

  @override
  String get startTwoPlayersHint => 'Yksi laite, vuorotellen';

  @override
  String get startOnline => 'Verkossa – suoraan';

  @override
  String get startOnlineHint =>
      'Ilman palvelinta ja tiliä, päästä päähän salattu';

  @override
  String get startCipherHint => 'Piilota teksti shakkipeliin';

  @override
  String get startShare => 'Jaa';

  @override
  String get startSupport => 'Tue';

  @override
  String get themeDark => 'Tumma';

  @override
  String get themeLight => 'Vaalea';

  @override
  String get soundOn => 'Ääni päällä';

  @override
  String get soundOff => 'Ääni pois';

  @override
  String get startTagline =>
      'Shakkia purevasti. Suoraan laitteelta laitteelle.';

  @override
  String get logoSemantics => 'Logo: mesimäyrä shakin ratsun edessä';

  @override
  String updateTitel(String version) {
    return 'Uusi versio $version saatavilla';
  }

  @override
  String get updateText =>
      'Selain lataa tiedoston. Avaa se sitten ja napauta ”Asenna”.';

  @override
  String get updateJetzt => 'Päivitä nyt';

  @override
  String get updateSpaeter => 'Myöhemmin';

  @override
  String get onlineWaitingPeer => 'Odotetaan vastustajan sovellusta…';

  @override
  String get onlineStatusUpdateBoth => 'Päivittäkää molemmat sovellus';

  @override
  String get onlineUpdateBothTitle => 'Eri sovellusversiot';

  @override
  String get onlineUpdateBothBody =>
      'Toisessa sovelluksessa on vanhempi tai uudempi versio. Peliä ei pelata, jotta vääriä siirtoja ei synny. Päivittäkää molemmat sovellus ja yhdistäkää uudelleen.';

  @override
  String get onlineDesync =>
      'Laudat eivät enää täsmää. Peli lopetettiin, jotta vääriä siirtoja ei synny.';

  @override
  String get onlineMoreActions => 'Lisää toimintoja';

  @override
  String get onlineOfferDraw => 'Tarjoa tasapeliä';

  @override
  String get onlineDrawOfferPending =>
      'Tasapeliä tarjottu – odotetaan vastausta…';

  @override
  String get onlineDrawOfferTitle => 'Tasapelitarjous';

  @override
  String get onlineDrawOfferBody => 'Vastustaja tarjoaa tasapeliä. Hyväksytkö?';

  @override
  String get onlineAccept => 'Hyväksy';

  @override
  String get onlineDecline => 'Hylkää';

  @override
  String get onlineDrawAgreed => 'Tasapeli sovittu.';

  @override
  String get onlineDrawDeclined => 'Tasapelitarjouksesi hylättiin.';

  @override
  String get onlineRequestUndo => 'Pyydä siirron perumista';

  @override
  String get onlineUndoPending => 'Perumista pyydetty – odotetaan vastausta…';

  @override
  String get onlineUndoRequestTitle => 'Siirron peruminen';

  @override
  String get onlineUndoRequestBody =>
      'Vastustaja haluaa perua viimeisen siirtonsa. Suostutko?';

  @override
  String get onlineUndoDone => 'Siirto peruttu.';

  @override
  String get onlineUndoDeclined => 'Pyyntösi siirron perumisesta hylättiin.';

  @override
  String get onlineOfferExpired => 'Tarjous ei ole enää voimassa.';

  @override
  String get promotionTitle => 'Korotus: …';

  @override
  String get aiColorChoice => 'Valitse väri';

  @override
  String get aiColorWhite => 'Pelaa valkeilla';

  @override
  String get aiColorBlack => 'Pelaa mustilla';

  @override
  String get aiColorRandom => 'Satunnainen väri';

  @override
  String gameYouPlayBlack(String level) {
    return 'Pelaat mustilla (alhaalla) · Taso: $level';
  }

  @override
  String get shareCode => 'Jaa koodi';

  @override
  String announceMove(String piece, String square) {
    return '$piece ruutuun $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece lyö ruudussa $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: lyhyt linnoitus';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: pitkä linnoitus';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, korotus: $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Shakki!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Shakkimatti.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Patti – tasapeli.';
  }

  @override
  String get connHelpTitle => 'Näin yhdistät';

  @override
  String get connHelpStep1 =>
      '1. Yksi kutsuu ja lähettää kutsukoodinsa toiselle, esimerkiksi jakamalla tai kopioimalla sen.';

  @override
  String get connHelpStep2 =>
      '2. Toinen liittyy, liittää koodin ja lähettää vastauskoodin takaisin.';

  @override
  String get connHelpStep3 => '3. Kutsuja liittää vastauskoodin ja yhdistää.';

  @override
  String get connHelpStep4 =>
      '4. Verratkaa molemmat turvakoodia, mieluiten puhelimessa tai kasvokkain. Vahvistakaa vain, jos se on sama.';

  @override
  String get connHelpNetwork =>
      'Hyvä tietää: yhteyden muodostamiseen sovellus käyttää Googlen STUN-palvelua. Se näkee IP-osoitteenne, mutta ei siirtoja eikä viestejä. Joissakin verkoissa (esim. yritys- tai mobiiliverkoissa) yhteyttä ei synny; silloin auttaa usein toinen verkko, esimerkiksi Wi-Fi mobiilidatan sijaan.';

  @override
  String get close => 'Sulje';
}
