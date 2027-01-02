// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get onboardingSkip => 'Preskoči';

  @override
  String get onboardingNext => 'Dalje';

  @override
  String get onboardingStart => 'Krenimo';

  @override
  String get onboarding1Title => 'Šah sa zubima';

  @override
  String get onboarding1Body =>
      'Igraj protiv Jazavca (računala) ili u dvoje na jednom uređaju – ravno odozgo ili u prikazu stola.';

  @override
  String get onboarding2Title => 'Izravno s uređaja na uređaj';

  @override
  String get onboarding2Body =>
      'Online partija i privatna soba idu izravno između dva uređaja (WebRTC, end-to-end šifrirano) – bez poslužitelja, bez računa. Razmijenite kod i potvrdite kratki sigurnosni kod. Nakon toga potezi, poruke, slike, PDF-ovi, audio i videozapisi idu samo između vas dvoje.';

  @override
  String get onboarding3Title => 'Tajna poruka u partiji';

  @override
  String get onboarding3Body =>
      'Poruku možeš lozinkom pretvoriti u sasvim običnu šahovsku partiju – potezi su poruka. Ni ovo nije messenger: slijed poteza moraš sam proslijediti.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Bijeli';

  @override
  String get sideBlack => 'Crni';

  @override
  String get newGame => 'Nova partija';

  @override
  String get backToMenu => 'Natrag na izbornik';

  @override
  String get gameOverTitle => 'Kraj partije';

  @override
  String checkmateWins(String winner) {
    return 'Šah-mat! $winner pobjeđuje.';
  }

  @override
  String get resultStalemate => 'Pat – remi.';

  @override
  String get resultThreefold => 'Remi trostrukim ponavljanjem pozicije.';

  @override
  String get resultInsufficientMaterial => 'Remi – nedovoljno materijala.';

  @override
  String get resultDraw => 'Remi.';

  @override
  String get statusCheckmate => 'Šah-mat';

  @override
  String get statusDraw => 'Remi';

  @override
  String get statusComputerThinking => 'Računalo razmišlja …';

  @override
  String statusToMove(String side) {
    return '$side je na potezu';
  }

  @override
  String statusToMoveCheck(String side) {
    return '$side je na potezu  –  šah!';
  }

  @override
  String get boardViewTop => 'Pogled odozgo';

  @override
  String get boardViewTable => 'Prikaz stola';

  @override
  String get undoMove => 'Poništi potez';

  @override
  String get difficulty => 'Težina';

  @override
  String get difficultyEasy => 'Lako';

  @override
  String get difficultyMedium => 'Srednje';

  @override
  String get difficultyHard => 'Teško';

  @override
  String gameYouPlayWhite(String level) {
    return 'Igraš bijelima (dolje) · Razina: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Partija u dvoje na jednom uređaju';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'bijeli kralj',
      'queen': 'bijela dama',
      'rook': 'bijeli top',
      'bishop': 'bijeli lovac',
      'knight': 'bijeli skakač',
      'pawn': 'bijeli pješak',
      'other': 'bijela figura',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'crni kralj',
      'queen': 'crna dama',
      'rook': 'crni top',
      'bishop': 'crni lovac',
      'knight': 'crni skakač',
      'pawn': 'crni pješak',
      'other': 'crna figura',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'prazno';

  @override
  String get squareSelected => 'odabrano';

  @override
  String get squareMovePossible => 'moguć potez';

  @override
  String get squareCapturePossible => 'moguće uzimanje';

  @override
  String get squareLastMove => 'zadnji potez';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Okreni ploču ulijevo';

  @override
  String get boardRotateReset => 'Poravnaj ploču';

  @override
  String get boardRotateRight => 'Okreni ploču udesno';

  @override
  String get cipherTitle => 'Tajna poruka';

  @override
  String get cipherHelpTooltip => 'Što je ovo?';

  @override
  String get cipherTabEncode => 'Šifriraj';

  @override
  String get cipherTabDecode => 'Dešifriraj';

  @override
  String get cipherHelpTitle => 'Potezi su poruka';

  @override
  String get cipherHelpBody1 =>
      'Ovo nije messenger. Nema poslužitelja, nema dostave, nema kontakata – samo slijed poteza koji sam kopiraš i nekako doneseš drugoj osobi (chat, e-pošta, papirić, kako god želiš). Tko vidi poteze, a ne zna lozinku, vidi samo običnu šahovsku partiju.';

  @override
  String get cipherHelpBody2 =>
      'Kratke poruke (otprilike do ~200 znakova) najpouzdanije su – kod dužih poruka nasumični put po ploči može prijevremeno završiti matom/patom i tada se automatski pokušava ponovno.';

  @override
  String get cipherHelpWarning =>
      'Izgubljena lozinka = poruka zauvijek izgubljena. Nema oporavka ni opcije „Zaboravljena lozinka“.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Lozinka je prekratka (najmanje $min znakova).';
  }

  @override
  String get cipherMovesCopied => 'Potezi kopirani';

  @override
  String get cipherEncodeIntro =>
      'Šifriraj tekst lozinkom – rezultat izgleda kao obična šahovska partija. Kratke poruke (otprilike do ~200 znakova) rade najpouzdanije: kod dužih poruka nasumični put po ploči može prijevremeno završiti matom/patom.';

  @override
  String get cipherMessageLabel => 'Poruka';

  @override
  String get passwordLabel => 'Lozinka';

  @override
  String get cipherEncodeButton => 'Šifriraj i prikaži kao partiju';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count polupoteza',
      few: '$count polupoteza',
      one: '$count polupotez',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Kopiraj poteze';

  @override
  String get cipherPlayback => 'Reprodukcija:';

  @override
  String cipherLengthOk(int length) {
    return '$length znakova – unutar pouzdanog raspona.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length znakova – može uspjeti, ponovni pokušaji su vjerojatniji.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length znakova – znatno iznad preporučenog raspona.';
  }

  @override
  String get cipherNoValidMoves => 'U unosu nisu pronađeni valjani potezi.';

  @override
  String get cipherDecodeIntro =>
      'Zalijepi poteze (iz kartice Šifriraj) i lozinku da bi dobio poruku natrag.';

  @override
  String get cipherPasteMovesLabel => 'Zalijepi poteze';

  @override
  String get cipherDecodeButton => 'Dešifriraj poruku';

  @override
  String get cipherDecodedMessage => 'Dešifrirana poruka:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Potez $ply / $total';
  }

  @override
  String get cipherPause => 'Pauza';

  @override
  String get cipherPlay => 'Reproduciraj';

  @override
  String get cipherStopReset => 'Zaustavi i vrati';

  @override
  String get cipherSpeedFast => 'Brzo';

  @override
  String get cipherSpeedNormal => 'Normalno';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Poruka je preduga za vizualnu šifru (ograničenje: $limit polupoteza). Upotrijebi kraću poruku ili kraću lozinku.';
  }

  @override
  String get cipherErrorTerminal =>
      'Šifra je usred kodiranja došla u završnu poziciju (mat/pat). Promijeni poruku ili lozinku.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Nevaljan ili nemoguć potez na ovom mjestu u slijedu: „$move“.';
  }

  @override
  String get cipherErrorUnknown => 'Nepoznata pogreška pri kodiranju šifre.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Previše poteza za vizualnu šifru (ograničenje: $limit polupoteza).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Nije valjan slijed poteza šifre (zaglavlje nedostaje ili je pogrešno).';

  @override
  String get cipherErrorCorrupt =>
      'Oštećeni podaci šifre (duljina ne odgovara zaglavlju).';

  @override
  String get cipherErrorWrongPassword =>
      'Pogrešna lozinka ili oštećeni podaci.';

  @override
  String get connNotConnected => 'Još nije povezano';

  @override
  String get connDisconnected => 'Veza prekinuta';

  @override
  String connChatFriend(String text) {
    return 'Prijatelj:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Ja:  $text';
  }

  @override
  String get connNotDecryptable => '[nije moguće dešifrirati]';

  @override
  String get connConnectedE2e => 'Povezano i end-to-end šifrirano.';

  @override
  String get connConnectedNoKey => 'Povezano (bez ključa!).';

  @override
  String get connCreatingInvite => 'Izrada pozivnice …';

  @override
  String get connInviteReady =>
      'Kod pozivnice je spreman. Pošalji ga prijatelju.';

  @override
  String get connConnecting => 'Povezivanje …';

  @override
  String get connKeysExchanged => 'Ključevi razmijenjeni, povezivanje …';

  @override
  String get connErrorAnswerInvalid => 'Pogreška: kod odgovora nije valjan';

  @override
  String get connCreatingAnswer => 'Izrada odgovora …';

  @override
  String get connAnswerReady => 'Kod odgovora je spreman. Pošalji ga natrag.';

  @override
  String get connErrorInviteInvalid => 'Pogreška: kod pozivnice nije valjan';

  @override
  String get codeCopied => 'Kod kopiran';

  @override
  String get connAbortedMismatch =>
      'Veza prekinuta – sigurnosni kod se nije podudarao.';

  @override
  String get connTitle => 'Poveži se online (šifrirano)';

  @override
  String get connStartChess => 'POKRENI ŠAH';

  @override
  String get fingerprintCompareTitle => 'Usporedi sigurnosni kod';

  @override
  String get fingerprintCompareBody =>
      'Pročitaj ovaj kod prijatelju – uživo ili drugim kanalom, ne onim kojim šalješ kod pozivnice. Samo ako obje strane vide isti kod, veza je zaštićena od napadača u sredini (man-in-the-middle).';

  @override
  String get fingerprintNoMatch => 'NE podudara se';

  @override
  String get fingerprintMatch => 'Podudara se';

  @override
  String get connRoleIntro =>
      'Jedna osoba poziva, druga se pridružuje. Ključevi putuju unutar koda – od rukovanja nadalje sve je end-to-end šifrirano.';

  @override
  String get connInviteButton => 'Pozovi (izradi kod)';

  @override
  String get connJoinButton => 'Pridruži se (unesi kod)';

  @override
  String get copyCode => 'Kopiraj kod';

  @override
  String get connCodeNetworkInfo =>
      'Ovaj kod sadrži i mrežne podatke (uključujući lokalne IP adrese tvog uređaja) i za uspostavu veze koristi javni Googleov STUN poslužitelj (stun.l.google.com) – ne samo ključ. Dijeli ga samo s osobom s kojom stvarno želiš igrati.';

  @override
  String get connHostStep1 => '1. Pošalji ovaj kod pozivnice prijatelju:';

  @override
  String get connHostStep2 => '2. Ovdje zalijepi prijateljev kod odgovora:';

  @override
  String get connPasteAnswerHint => 'Zalijepi kod odgovora …';

  @override
  String get connConnectButton => 'Poveži';

  @override
  String get connGuestStep1 => '1. Zalijepi prijateljev kod pozivnice:';

  @override
  String get connPasteInviteHint => 'Zalijepi kod pozivnice …';

  @override
  String get connCreateAnswerButton => 'Izradi odgovor';

  @override
  String get connGuestStep2 =>
      '2. Pošalji ovaj kod odgovora natrag prijatelju:';

  @override
  String get connTestChat => 'Šifrirani probni chat:';

  @override
  String get messageHint => 'Poruka …';

  @override
  String get send => 'Pošalji';

  @override
  String get connWireCiphertext =>
      'Ovo je STVARNO prošlo vezom (šifrirani tekst):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Veza prekinuta: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Protivnik je predao – pobijedio si!';

  @override
  String get onlineConnectionLost => 'Veza s protivnikom je prekinuta.';

  @override
  String get onlineResignQuestion => 'Predati?';

  @override
  String get onlineResignConfirm => 'Želiš li stvarno predati partiju?';

  @override
  String get cancel => 'Odustani';

  @override
  String get onlineResign => 'Predaj';

  @override
  String get onlineYouResigned => 'Predao si.';

  @override
  String get back => 'Natrag';

  @override
  String get onlineCheckmateWin => 'Šah-mat – pobijedio si!';

  @override
  String get onlineCheckmateLose => 'Šah-mat – izgubio si.';

  @override
  String get onlineDrawResult => 'Remi.';

  @override
  String get onlineStatusConnectionLost => 'Veza prekinuta';

  @override
  String get onlineYourTurn => 'Ti si na potezu';

  @override
  String get onlineOpponentsTurn => 'Protivnik je na potezu';

  @override
  String get onlineYourTurnCheck => 'Ti si na potezu  –  šah!';

  @override
  String get onlineOpponentsTurnCheck => 'Protivnik je na potezu  –  šah!';

  @override
  String onlineTitle(String side) {
    return 'Online šah ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Privatna soba (poruke i datoteke)';

  @override
  String get onlineFooter =>
      'Šifrirana partija – svaki potez ide vezom end-to-end šifriran.';

  @override
  String get lineErrorFlood => 'druga strana šalje previše odjednom';

  @override
  String get lineErrorUndecryptable => 'poruku nije bilo moguće dešifrirati';

  @override
  String get lineErrorSendFailed => 'slanje nije uspjelo';

  @override
  String get roomErrorEvicted => 'Uklonjeno iz memorije (previše datoteka)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Najviše $max znakova.';
  }

  @override
  String get roomErrorNotSent => 'Nije poslano';

  @override
  String get roomErrorMaxFileSize => 'Najviše 100 MB po datoteci.';

  @override
  String get roomErrorTooManyTransfers =>
      'Trenutačno se prenosi previše datoteka – pričekaj da stignu.';

  @override
  String get roomErrorTransferAborted => 'Prijenos prekinut';

  @override
  String get roomErrorCancelled => 'Otkazano';

  @override
  String get roomErrorCancelledBySender => 'Pošiljatelj je otkazao';

  @override
  String get roomErrorWrongOrder => 'Dijelovi u pogrešnom redoslijedu';

  @override
  String get roomErrorCorrupt => 'Oštećeni podaci';

  @override
  String get roomErrorWrongLength => 'Dio ima pogrešnu duljinu';

  @override
  String get roomErrorTornOff => 'Prijenos se naglo prekinuo';

  @override
  String get roomErrorIncomplete => 'Datoteka nepotpuna';

  @override
  String get roomErrorChecksum =>
      'Pogrešan kontrolni zbroj – datoteka odbačena';

  @override
  String voiceFileName(String time) {
    return 'Glasovna-poruka-$time';
  }

  @override
  String get roomFriend => 'Prijatelj';

  @override
  String get roomYou => 'Ti';

  @override
  String get roomRecordingDiscarded => 'Snimka odbačena.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Veza je nestala – snimka odbačena.';

  @override
  String get roomNoMicrophone =>
      'Nema mikrofona: dopusti pristup mikrofonu (preglednik: ikona lokota pokraj adrese).';

  @override
  String get roomRecordingTooShort =>
      'Snimka je prekratka ili nečitljiva – ništa nije poslano.';

  @override
  String get roomVoiceNotSent => 'Glasovna poruka nije poslana.';

  @override
  String roomFileTooBig(String name) {
    return '$name: veće od 100 MB – nije poslano.';
  }

  @override
  String get roomFileNotSent => 'Datoteka nije poslana.';

  @override
  String get roomFileUnreadable => 'Datoteku nije bilo moguće pročitati.';

  @override
  String get roomTitle => 'Privatna soba';

  @override
  String get roomSubtitle => 'End-to-end šifrirano · bez poslužitelja';

  @override
  String get roomSaveFailed => 'Spremanje nije moguće.';

  @override
  String get roomEmptyTitle => 'Samo vas dvoje';

  @override
  String get roomEmptyBody =>
      'Poruke, slike, glasovne snimke, PDF-ovi i videozapisi idu izravno s uređaja na uređaj – šifrirano, bez poslužitelja, bez računa. Ništa se nigdje ne sprema: čim zatvorite sobu, povijest nestaje.';

  @override
  String get roomSendFileTooltip =>
      'Pošalji datoteku (slika, PDF, audio, video …)';

  @override
  String get roomMessageHint => 'Poruka';

  @override
  String get roomRecordVoiceTooltip => 'Snimi glasovnu poruku';

  @override
  String get roomDiscardRecordingTooltip => 'Odbaci snimku';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Snimanje, $minutes min $seconds s';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'Još $seconds s';
  }

  @override
  String get roomRecordingRunning => 'Snimanje …';

  @override
  String get roomSendVoiceTooltip => 'Pošalji glasovnu poruku';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Datoteka $name, $size';
  }

  @override
  String get roomDelivered => 'isporučeno';

  @override
  String get roomSent => 'poslano';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Spremi';

  @override
  String get roomNoPreview =>
      'Nema pregleda (slika je prevelika ili nepoznat format) – spremi je da je vidiš.';

  @override
  String get roomImageCannotShow => 'Sliku nije moguće prikazati ovdje';

  @override
  String get shareMessage =>
      'Honey Badger Chess – šah protiv računala, u dvoje na jednom uređaju ili online izravno s uređaja na uređaj, bez računa:';

  @override
  String get shareOpenFailed =>
      'Nije se moglo otvoriti – kopiranje poveznice radi.';

  @override
  String get shareMenuUnavailable =>
      'Izbornik dijeljenja nije dostupan – kopiranje poveznice radi.';

  @override
  String get linkCopied => 'Poveznica kopirana';

  @override
  String get shareTitle => 'Podijeli Honey Badger Chess';

  @override
  String get shareIntro =>
      'Pošalji aplikaciju prijateljima – ili neka skeniraju QR kod. Odabrana aplikacija otvara se tek kad dodirneš.';

  @override
  String get shareMoreApps => 'Više aplikacija (dijeljenje)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok i Telegram nemaju vlastitu poveznicu za dijeljenje. U izborniku dijeljenja pojavljuju se samo ako su instalirani na uređaju.';

  @override
  String get copyLink => 'Kopiraj poveznicu';

  @override
  String get shareQrHint =>
      'Skeniraj kamerom mobitela da otvoriš aplikaciju.\nQR kod nastaje na tvom uređaju.';

  @override
  String qrCodeSemantics(String data) {
    return 'QR kod: $data';
  }

  @override
  String get getOnPhoneTitle => 'Na mobitel';

  @override
  String get getOnPhoneHint => 'Aplikacija za Android ili za iPhone';

  @override
  String get androidDownload => 'Preuzmi Android aplikaciju';

  @override
  String get androidInstallHelp =>
      'Otvori datoteku, zatim dodirni „Instaliraj“. Android jednom pita smije li preglednik instalirati aplikacije – to je normalno za aplikacije izvan Trgovine Play. Bez računa, bez oglasa.';

  @override
  String get androidOld32bit =>
      'Stariji mobitel (32-bitni)? Koristi ovu verziju';

  @override
  String get allVersionsChecksums =>
      'Sve verzije + kontrolni zbrojevi (SHA-256)';

  @override
  String get iosHeading => 'iPhone i iPad';

  @override
  String get iosInstallHelp =>
      'Otvori ovu stranicu u Safariju → ikona Dijeli (kvadrat sa strelicom) → „Dodaj na početni zaslon“. Aplikacija se tada pokreće kao obična aplikacija, bez adresne trake.';

  @override
  String get noDownloadHeading => 'Bez preuzimanja (svaki mobitel)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: izbornik ⋮ → „Instaliraj aplikaciju“ ili „Dodaj na početni zaslon“.';

  @override
  String get laptopToPhoneHeading => 'S laptopa na mobitel';

  @override
  String get scanWithCamera => 'Skeniraj kamerom mobitela:';

  @override
  String qrToAppAddress(String url) {
    return 'QR kod za adresu aplikacije $url';
  }

  @override
  String get legalTitle => 'Pravno';

  @override
  String get legalPrivacy => 'Pravila privatnosti';

  @override
  String get legalImprint => 'Pravne informacije (Impressum)';

  @override
  String get legalLicenses => 'Licencije otvorenog koda';

  @override
  String get legalGermanBinding =>
      'Ovaj je tekst dostupan samo na njemačkom. Pravno je obvezujuća njemačka verzija.';

  @override
  String get languageTitle => 'Jezik';

  @override
  String get languageDevice => 'Jezik uređaja';

  @override
  String get languageSearchHint => 'Traži jezik …';

  @override
  String get languageNoMatch => 'Jezik nije pronađen';

  @override
  String get supportTitle => 'Podrži Honey Badger Chess';

  @override
  String get supportBody =>
      'Aplikacija je besplatna i nema oglasa. Online partije idu izravno između uređaja. Ako ipak želiš nešto ostaviti, možeš dati dobrovoljnu donaciju putem PayPala:';

  @override
  String get copyFailedSelectLink => 'Kopiranje nije moguće – označi poveznicu';

  @override
  String get startVsBadger => 'Protiv Jazavca';

  @override
  String get startVsBadgerHint => 'Protiv računala · 3 razine';

  @override
  String get startTwoPlayers => 'Dva igrača';

  @override
  String get startTwoPlayersHint => 'Jedan uređaj, naizmjence';

  @override
  String get startOnline => 'Online – izravno';

  @override
  String get startOnlineHint =>
      'Bez poslužitelja i računa, end-to-end šifrirano';

  @override
  String get startCipherHint => 'Sakrij tekst u šahovsku partiju';

  @override
  String get startShare => 'Podijeli';

  @override
  String get startSupport => 'Podrži';

  @override
  String get themeDark => 'Tamno';

  @override
  String get themeLight => 'Svijetlo';

  @override
  String get soundOn => 'Zvuk uklj.';

  @override
  String get soundOff => 'Zvuk isklj.';

  @override
  String get startTagline => 'Šah sa zubima. Izravno s uređaja na uređaj.';

  @override
  String get logoSemantics => 'Logo: medojed ispred šahovskog skakača';

  @override
  String updateTitel(String version) {
    return 'Dostupna je nova verzija $version';
  }

  @override
  String get updateText =>
      'Preglednik preuzima datoteku. Zatim je otvori i dodirni „Instaliraj”.';

  @override
  String get updateJetzt => 'Ažuriraj sada';

  @override
  String get updateSpaeter => 'Kasnije';

  @override
  String get onlineWaitingPeer => 'Čeka se aplikacija protivnika …';

  @override
  String get onlineStatusUpdateBoth => 'Oboje ažurirajte aplikaciju';

  @override
  String get onlineUpdateBothTitle => 'Različite verzije aplikacije';

  @override
  String get onlineUpdateBothBody =>
      'Druga aplikacija ima stariju ili noviju verziju. Da ne bi došlo do pogrešnih poteza, partija se ne igra. Oboje ažurirajte aplikaciju i ponovno se povežite.';

  @override
  String get onlineDesync =>
      'Dvije se ploče više ne podudaraju. Partija je prekinuta kako ne bi došlo do pogrešnih poteza.';

  @override
  String get onlineMoreActions => 'Više radnji';

  @override
  String get onlineOfferDraw => 'Ponudi remi';

  @override
  String get onlineDrawOfferPending => 'Remi ponuđen – čeka se odgovor …';

  @override
  String get onlineDrawOfferTitle => 'Ponuda remija';

  @override
  String get onlineDrawOfferBody => 'Protivnik nudi remi. Prihvaćaš?';

  @override
  String get onlineAccept => 'Prihvati';

  @override
  String get onlineDecline => 'Odbij';

  @override
  String get onlineDrawAgreed => 'Dogovoren remi.';

  @override
  String get onlineDrawDeclined => 'Tvoja ponuda remija je odbijena.';

  @override
  String get onlineRequestUndo => 'Zatraži vraćanje poteza';

  @override
  String get onlineUndoPending => 'Zahtjev poslan – čeka se odgovor …';

  @override
  String get onlineUndoRequestTitle => 'Vraćanje poteza';

  @override
  String get onlineUndoRequestBody =>
      'Protivnik želi vratiti svoj posljednji potez. Slažeš li se?';

  @override
  String get onlineUndoDone => 'Potez je vraćen.';

  @override
  String get onlineUndoDeclined =>
      'Tvoj zahtjev za vraćanje poteza je odbijen.';

  @override
  String get onlineOfferExpired => 'Ponuda više ne vrijedi.';

  @override
  String get promotionTitle => 'Promocija u …';

  @override
  String get aiColorChoice => 'Odaberi boju';

  @override
  String get aiColorWhite => 'Igraj bijelima';

  @override
  String get aiColorBlack => 'Igraj crnima';

  @override
  String get aiColorRandom => 'Nasumična boja';

  @override
  String gameYouPlayBlack(String level) {
    return 'Igraš crnima (dolje) · Razina: $level';
  }

  @override
  String get shareCode => 'Podijeli kod';

  @override
  String announceMove(String piece, String square) {
    return '$piece na $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece uzima na $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: mala rokada';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: velika rokada';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, promocija: $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Šah!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Šah-mat.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Pat – remi.';
  }

  @override
  String get connHelpTitle => 'Kako se povezati';

  @override
  String get connHelpStep1 =>
      '1. Jedna osoba poziva i šalje svoj kod pozivnice drugoj, na primjer putem Dijeli ili Kopiraj.';

  @override
  String get connHelpStep2 =>
      '2. Druga osoba se pridružuje, lijepi kod i šalje natrag kod odgovora.';

  @override
  String get connHelpStep3 =>
      '3. Osoba koja je pozvala lijepi kod odgovora i povezuje se.';

  @override
  String get connHelpStep4 =>
      '4. Oboje usporedite sigurnosni kod, najbolje telefonom ili uživo. Potvrdite samo ako je isti.';

  @override
  String get connHelpNetwork =>
      'Dobro je znati: za uspostavu veze aplikacija koristi uslugu STUN tvrtke Google. Ona pritom vidi vaše IP adrese, ali ne i poteze ni poruke. U nekim mrežama (npr. poslovnim ili mobilnim) veza se ne uspostavi; tada često pomaže druga mreža, primjerice Wi-Fi umjesto mobilne mreže.';

  @override
  String get close => 'Zatvori';
}
