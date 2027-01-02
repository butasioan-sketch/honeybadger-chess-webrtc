// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get onboardingSkip => 'Hopp over';

  @override
  String get onboardingNext => 'Neste';

  @override
  String get onboardingStart => 'Sett i gang';

  @override
  String get onboarding1Title => 'Sjakk med bitt';

  @override
  String get onboarding1Body =>
      'Mot Grevlingen (datamaskinen) eller to spillere på samme enhet – flatt ovenfra eller som bordvisning.';

  @override
  String get onboarding2Title => 'Direkte fra enhet til enhet';

  @override
  String get onboarding2Body =>
      'Nettpartier og det private rommet går direkte mellom to enheter (WebRTC, ende-til-ende-kryptert) – ingen server, ingen konto. Dere utveksler en kode og bekrefter en kort sikkerhetskode. Deretter går trekk, meldinger, bilder, PDF-er, lyd og videoer bare mellom dere to.';

  @override
  String get onboarding3Title => 'Hemmelig melding i spillet';

  @override
  String get onboarding3Body =>
      'Med et passord kan en melding gjøres om til et helt vanlig sjakkparti – trekkene er meldingen. Dette er heller ikke en meldingsapp: du må selv gi trekkfølgen videre.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Hvit';

  @override
  String get sideBlack => 'Svart';

  @override
  String get newGame => 'Nytt parti';

  @override
  String get backToMenu => 'Til menyen';

  @override
  String get gameOverTitle => 'Partiet er slutt';

  @override
  String checkmateWins(String winner) {
    return 'Sjakkmatt! $winner vinner.';
  }

  @override
  String get resultStalemate => 'Patt – remis.';

  @override
  String get resultThreefold => 'Remis ved stillingsgjentakelse.';

  @override
  String get resultInsufficientMaterial => 'Remis – utilstrekkelig materiell.';

  @override
  String get resultDraw => 'Uavgjort.';

  @override
  String get statusCheckmate => 'Sjakkmatt';

  @override
  String get statusDraw => 'Remis';

  @override
  String get statusComputerThinking => 'Datamaskinen tenker …';

  @override
  String statusToMove(String side) {
    return '$side i trekket';
  }

  @override
  String statusToMoveCheck(String side) {
    return '$side i trekket  –  sjakk!';
  }

  @override
  String get boardViewTop => 'Sett ovenfra';

  @override
  String get boardViewTable => 'Bordvisning';

  @override
  String get undoMove => 'Angre trekk';

  @override
  String get difficulty => 'Vanskelighetsgrad';

  @override
  String get difficultyEasy => 'Lett';

  @override
  String get difficultyMedium => 'Middels';

  @override
  String get difficultyHard => 'Vanskelig';

  @override
  String gameYouPlayWhite(String level) {
    return 'Du spiller hvit (nederst) · Nivå: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Lokalt parti for to spillere';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'hvit konge',
      'queen': 'hvit dronning',
      'rook': 'hvitt tårn',
      'bishop': 'hvit løper',
      'knight': 'hvit springer',
      'pawn': 'hvit bonde',
      'other': 'hvit brikke',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'svart konge',
      'queen': 'svart dronning',
      'rook': 'svart tårn',
      'bishop': 'svart løper',
      'knight': 'svart springer',
      'pawn': 'svart bonde',
      'other': 'svart brikke',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'tom';

  @override
  String get squareSelected => 'valgt';

  @override
  String get squareMovePossible => 'trekk mulig';

  @override
  String get squareCapturePossible => 'slag mulig';

  @override
  String get squareLastMove => 'siste trekk';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Drei brettet mot venstre';

  @override
  String get boardRotateReset => 'Rett opp brettet';

  @override
  String get boardRotateRight => 'Drei brettet mot høyre';

  @override
  String get cipherTitle => 'Hemmelig melding';

  @override
  String get cipherHelpTooltip => 'Hva er dette?';

  @override
  String get cipherTabEncode => 'Krypter';

  @override
  String get cipherTabDecode => 'Dekrypter';

  @override
  String get cipherHelpTitle => 'Trekkene er meldingen';

  @override
  String get cipherHelpBody1 =>
      'Dette er ikke en meldingsapp. Det finnes ingen servere, ingen levering, ingen kontakter – bare en trekkfølge som du selv kopierer og på en eller annen måte får over til den andre personen (chat, e-post, en lapp, hva dere vil). Den som ser trekkfølgen uten å kjenne passordet, ser bare et helt vanlig sjakkparti.';

  @override
  String get cipherHelpBody2 =>
      'Korte meldinger (omtrent opptil ~200 tegn) er mest pålitelige – ved lengre meldinger kan den tilfeldige veien over brettet ende for tidlig i matt eller patt og blir da automatisk prøvd på nytt.';

  @override
  String get cipherHelpWarning =>
      'Passord borte = melding borte for godt. Det finnes ingen gjenoppretting og ikke noe «Glemt passord»-valg.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Passordet er for kort (minst $min tegn).';
  }

  @override
  String get cipherMovesCopied => 'Trekkfølge kopiert';

  @override
  String get cipherEncodeIntro =>
      'Krypter tekst med et passord – resultatet ser ut som et helt vanlig sjakkparti. Korte meldinger (omtrent opptil ~200 tegn) fungerer mest pålitelig: ved lengre meldinger kan den tilfeldige veien over brettet ende for tidlig i matt eller patt.';

  @override
  String get cipherMessageLabel => 'Melding';

  @override
  String get passwordLabel => 'Passord';

  @override
  String get cipherEncodeButton => 'Krypter og vis som sjakkparti';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count halvtrekk',
      one: '$count halvtrekk',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Kopier trekkfølge';

  @override
  String get cipherPlayback => 'Avspilling:';

  @override
  String cipherLengthOk(int length) {
    return '$length tegn – innenfor det pålitelige området.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length tegn – kan fungere, nye forsøk blir mer sannsynlige.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length tegn – godt over det anbefalte området.';
  }

  @override
  String get cipherNoValidMoves =>
      'Fant ingen gyldige trekk i det du skrev inn.';

  @override
  String get cipherDecodeIntro =>
      'Lim inn trekkfølgen (fra fanen Krypter) og passordet for å få meldingen tilbake.';

  @override
  String get cipherPasteMovesLabel => 'Lim inn trekkfølge';

  @override
  String get cipherDecodeButton => 'Dekrypter melding';

  @override
  String get cipherDecodedMessage => 'Dekryptert melding:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Trekk $ply / $total';
  }

  @override
  String get cipherPause => 'Pause';

  @override
  String get cipherPlay => 'Spill av';

  @override
  String get cipherStopReset => 'Stopp og tilbakestill';

  @override
  String get cipherSpeedFast => 'Rask';

  @override
  String get cipherSpeedNormal => 'Normal';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Meldingen er for lang for det visuelle chifferet (grense: $limit halvtrekk). Bruk en kortere melding eller et kortere passord.';
  }

  @override
  String get cipherErrorTerminal =>
      'Chifferet havnet midt i kodingen i en sluttstilling (matt/patt). Endre meldingen eller passordet.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Ugyldig eller umulig trekk på dette stedet i trekkfølgen: «$move».';
  }

  @override
  String get cipherErrorUnknown => 'Ukjent feil ved chifferkodingen.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'For mange trekk for det visuelle chifferet (grense: $limit halvtrekk).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Ingen gyldig chiffer-trekkfølge (hodedata mangler eller er feil).';

  @override
  String get cipherErrorCorrupt =>
      'Skadde chifferdata (lengden stemmer ikke med hodet).';

  @override
  String get cipherErrorWrongPassword => 'Feil passord eller skadde data.';

  @override
  String get connNotConnected => 'Ikke tilkoblet ennå';

  @override
  String get connDisconnected => 'Forbindelsen er brutt';

  @override
  String connChatFriend(String text) {
    return 'Venn:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Meg:  $text';
  }

  @override
  String get connNotDecryptable => '[kan ikke dekrypteres]';

  @override
  String get connConnectedE2e => 'Tilkoblet og ende-til-ende-kryptert.';

  @override
  String get connConnectedNoKey => 'Tilkoblet (ingen nøkkel!).';

  @override
  String get connCreatingInvite => 'Lager invitasjon …';

  @override
  String get connInviteReady =>
      'Invitasjonskoden er klar. Send den til vennen din.';

  @override
  String get connConnecting => 'Kobler til …';

  @override
  String get connKeysExchanged => 'Nøkler utvekslet, kobler til …';

  @override
  String get connErrorAnswerInvalid => 'Feil: svarkoden er ugyldig';

  @override
  String get connCreatingAnswer => 'Lager svar …';

  @override
  String get connAnswerReady => 'Svarkoden er klar. Send den tilbake.';

  @override
  String get connErrorInviteInvalid => 'Feil: invitasjonskoden er ugyldig';

  @override
  String get codeCopied => 'Kode kopiert';

  @override
  String get connAbortedMismatch =>
      'Forbindelsen ble avbrutt – sikkerhetskoden stemte ikke.';

  @override
  String get connTitle => 'Koble til på nett (kryptert)';

  @override
  String get connStartChess => 'START SJAKK';

  @override
  String get fingerprintCompareTitle => 'Sammenlign sikkerhetskoden';

  @override
  String get fingerprintCompareBody =>
      'Les koden høyt for vennen din – personlig eller via en annen kanal enn invitasjonskoden. Bare hvis begge sider ser samme kode, er forbindelsen sikret mot en mellommann (man-in-the-middle).';

  @override
  String get fingerprintNoMatch => 'Stemmer IKKE';

  @override
  String get fingerprintMatch => 'Stemmer';

  @override
  String get connRoleIntro =>
      'Den ene inviterer, den andre blir med. Nøklene reiser med i koden – fra håndtrykket av er alt ende-til-ende-kryptert.';

  @override
  String get connInviteButton => 'Inviter (lag kode)';

  @override
  String get connJoinButton => 'Bli med (skriv inn kode)';

  @override
  String get copyCode => 'Kopier kode';

  @override
  String get connCodeNetworkInfo =>
      'Denne koden inneholder også nettverksinformasjon (blant annet lokale IP-adresser til enheten din) og bruker en offentlig STUN-server fra Google (stun.l.google.com) for å opprette forbindelsen – ikke bare nøkkelen. Del den bare med personen du virkelig vil spille med.';

  @override
  String get connHostStep1 => '1. Send denne invitasjonskoden til vennen din:';

  @override
  String get connHostStep2 => '2. Lim inn svarkoden fra vennen din her:';

  @override
  String get connPasteAnswerHint => 'Lim inn svarkode …';

  @override
  String get connConnectButton => 'Koble til';

  @override
  String get connGuestStep1 => '1. Lim inn invitasjonskoden fra vennen din:';

  @override
  String get connPasteInviteHint => 'Lim inn invitasjonskode …';

  @override
  String get connCreateAnswerButton => 'Lag svar';

  @override
  String get connGuestStep2 =>
      '2. Send denne svarkoden tilbake til vennen din:';

  @override
  String get connTestChat => 'Kryptert testchat:';

  @override
  String get messageHint => 'Melding …';

  @override
  String get send => 'Send';

  @override
  String get connWireCiphertext =>
      'Dette gikk VIRKELIG over linjen (chiffertekst):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Forbindelsen er brutt: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Motstanderen har gitt opp – du vinner!';

  @override
  String get onlineConnectionLost => 'Forbindelsen til motstanderen er tapt.';

  @override
  String get onlineResignQuestion => 'Gi opp?';

  @override
  String get onlineResignConfirm => 'Vil du virkelig gi opp partiet?';

  @override
  String get cancel => 'Avbryt';

  @override
  String get onlineResign => 'Gi opp';

  @override
  String get onlineYouResigned => 'Du ga opp.';

  @override
  String get back => 'Tilbake';

  @override
  String get onlineCheckmateWin => 'Sjakkmatt – du vinner!';

  @override
  String get onlineCheckmateLose => 'Sjakkmatt – du taper.';

  @override
  String get onlineDrawResult => 'Remis.';

  @override
  String get onlineStatusConnectionLost => 'Forbindelsen er tapt';

  @override
  String get onlineYourTurn => 'Ditt trekk';

  @override
  String get onlineOpponentsTurn => 'Motstanderens trekk';

  @override
  String get onlineYourTurnCheck => 'Ditt trekk  –  sjakk!';

  @override
  String get onlineOpponentsTurnCheck => 'Motstanderens trekk  –  sjakk!';

  @override
  String onlineTitle(String side) {
    return 'Nettsjakk ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Privat rom (meldinger og filer)';

  @override
  String get onlineFooter =>
      'Kryptert parti – hvert trekk går ende-til-ende-kryptert over linjen.';

  @override
  String get lineErrorFlood => 'motparten sender for mye på én gang';

  @override
  String get lineErrorUndecryptable => 'en melding kunne ikke dekrypteres';

  @override
  String get lineErrorSendFailed => 'sending mislyktes';

  @override
  String get roomErrorEvicted => 'Fjernet fra minnet (for mange filer)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Maks $max tegn.';
  }

  @override
  String get roomErrorNotSent => 'Ikke sendt';

  @override
  String get roomErrorMaxFileSize => 'Maks 100 MB per fil.';

  @override
  String get roomErrorTooManyTransfers =>
      'Det er for mange filer underveis akkurat nå – vent til de har kommet fram.';

  @override
  String get roomErrorTransferAborted => 'Overføringen ble avbrutt';

  @override
  String get roomErrorCancelled => 'Avbrutt';

  @override
  String get roomErrorCancelledBySender => 'Avbrutt av avsenderen';

  @override
  String get roomErrorWrongOrder => 'Deler i feil rekkefølge';

  @override
  String get roomErrorCorrupt => 'Skadde data';

  @override
  String get roomErrorWrongLength => 'Del har feil lengde';

  @override
  String get roomErrorTornOff => 'Overføringen ble brutt';

  @override
  String get roomErrorIncomplete => 'Filen er ufullstendig';

  @override
  String get roomErrorChecksum => 'Feil kontrollsum – filen forkastet';

  @override
  String voiceFileName(String time) {
    return 'Talemelding-$time';
  }

  @override
  String get roomFriend => 'Venn';

  @override
  String get roomYou => 'Du';

  @override
  String get roomRecordingDiscarded => 'Opptaket er forkastet.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Forbindelsen er borte – opptaket er forkastet.';

  @override
  String get roomNoMicrophone =>
      'Ingen mikrofon: Gi tilgang til mikrofonen (nettleser: hengelåsikonet ved siden av adressen).';

  @override
  String get roomRecordingTooShort =>
      'Opptaket er for kort eller uleselig – ingenting sendt.';

  @override
  String get roomVoiceNotSent => 'Talemeldingen ble ikke sendt.';

  @override
  String roomFileTooBig(String name) {
    return '$name: større enn 100 MB – ikke sendt.';
  }

  @override
  String get roomFileNotSent => 'Filen ble ikke sendt.';

  @override
  String get roomFileUnreadable => 'Filen kunne ikke leses.';

  @override
  String get roomTitle => 'Privat rom';

  @override
  String get roomSubtitle => 'Ende-til-ende-kryptert · ingen server';

  @override
  String get roomSaveFailed => 'Kan ikke lagre.';

  @override
  String get roomEmptyTitle => 'Bare dere to';

  @override
  String get roomEmptyBody =>
      'Meldinger, bilder, taleopptak, PDF-er og videoer går direkte fra enhet til enhet – kryptert, uten server, uten konto. Ingenting lagres noe sted: Lukker dere rommet, er historikken borte.';

  @override
  String get roomSendFileTooltip => 'Send fil (bilde, PDF, lyd, video …)';

  @override
  String get roomMessageHint => 'Melding';

  @override
  String get roomRecordVoiceTooltip => 'Ta opp talemelding';

  @override
  String get roomDiscardRecordingTooltip => 'Forkast opptaket';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Tar opp, $minutes minutter $seconds sekunder';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return '$seconds s igjen';
  }

  @override
  String get roomRecordingRunning => 'Tar opp …';

  @override
  String get roomSendVoiceTooltip => 'Send talemelding';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Fil $name, $size';
  }

  @override
  String get roomDelivered => 'levert';

  @override
  String get roomSent => 'sendt';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Lagre';

  @override
  String get roomNoPreview =>
      'Ingen forhåndsvisning (bildet er for stort eller formatet ukjent) – lagre det for å se det.';

  @override
  String get roomImageCannotShow => 'Bildet kan ikke vises her';

  @override
  String get shareMessage =>
      'Honey Badger Chess – sjakk mot datamaskinen, to spillere på samme enhet eller på nett direkte fra enhet til enhet, uten konto:';

  @override
  String get shareOpenFailed => 'Kunne ikke åpnes – du kan kopiere lenken.';

  @override
  String get shareMenuUnavailable =>
      'Delingsmenyen er ikke tilgjengelig – du kan kopiere lenken.';

  @override
  String get linkCopied => 'Lenke kopiert';

  @override
  String get shareTitle => 'Del Honey Badger Chess';

  @override
  String get shareIntro =>
      'Send appen til venner – eller la dem skanne QR-koden. Den valgte appen åpnes først når du trykker.';

  @override
  String get shareMoreApps => 'Flere apper (delingsmeny)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok og Telegram har ingen egen delingslenke. De vises bare i delingsmenyen hvis de er installert på enheten.';

  @override
  String get copyLink => 'Kopier lenke';

  @override
  String get shareQrHint =>
      'Skann med mobilkameraet for å åpne appen.\nQR-koden lages på enheten din.';

  @override
  String qrCodeSemantics(String data) {
    return 'QR-kode: $data';
  }

  @override
  String get getOnPhoneTitle => 'Få den på mobilen';

  @override
  String get getOnPhoneHint => 'Android-app eller som app på iPhone';

  @override
  String get androidDownload => 'Last ned Android-appen';

  @override
  String get androidInstallHelp =>
      'Åpne filen, og trykk deretter på «Installer». Android spør én gang om nettleseren får installere apper – det er normalt for apper utenfor Play Butikk. Ingen konto, ingen reklame.';

  @override
  String get androidOld32bit => 'Eldre mobil (32 bit)? Bruk denne versjonen';

  @override
  String get allVersionsChecksums =>
      'Alle versjoner + kontrollsummer (SHA-256)';

  @override
  String get iosHeading => 'iPhone og iPad';

  @override
  String get iosInstallHelp =>
      'Åpne siden i Safari → Del-symbolet (firkant med pil) → «Legg til på Hjem-skjerm». Appen starter da som en vanlig app, uten adresselinje.';

  @override
  String get noDownloadHeading => 'Uten nedlasting (alle mobiler)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: meny ⋮ → «Installer appen» eller «Legg til på startskjermen».';

  @override
  String get laptopToPhoneHeading => 'Fra laptop til mobil';

  @override
  String get scanWithCamera => 'Skann med mobilkameraet:';

  @override
  String qrToAppAddress(String url) {
    return 'QR-kode til appens adresse $url';
  }

  @override
  String get legalTitle => 'Juridisk';

  @override
  String get legalPrivacy => 'Personvern';

  @override
  String get legalImprint => 'Utgiverinformasjon (Impressum)';

  @override
  String get legalLicenses => 'Åpen kildekode-lisenser';

  @override
  String get legalGermanBinding =>
      'Denne teksten finnes bare på tysk. Den tyske versjonen er juridisk bindende.';

  @override
  String get languageTitle => 'Språk';

  @override
  String get languageDevice => 'Enhetens språk';

  @override
  String get languageSearchHint => 'Søk etter språk …';

  @override
  String get languageNoMatch => 'Fant ingen språk';

  @override
  String get supportTitle => 'Støtt Honey Badger Chess';

  @override
  String get supportBody =>
      'Appen er gratis og uten reklame. Nettpartier går direkte mellom enhetene. Vil du likevel gi noe, kan du donere frivillig via PayPal:';

  @override
  String get copyFailedSelectLink => 'Kan ikke kopiere – merk lenken';

  @override
  String get startVsBadger => 'Mot Grevlingen';

  @override
  String get startVsBadgerHint => 'Mot datamaskinen · 3 nivåer';

  @override
  String get startTwoPlayers => 'To spillere';

  @override
  String get startTwoPlayersHint => 'Én enhet, trekk etter tur';

  @override
  String get startOnline => 'Nett – direkte';

  @override
  String get startOnlineHint => 'Uten server og konto, ende-til-ende-kryptert';

  @override
  String get startCipherHint => 'Skjul tekst som et sjakkparti';

  @override
  String get startShare => 'Del';

  @override
  String get startSupport => 'Støtt';

  @override
  String get themeDark => 'Mørk';

  @override
  String get themeLight => 'Lys';

  @override
  String get soundOn => 'Lyd på';

  @override
  String get soundOff => 'Lyd av';

  @override
  String get startTagline => 'Sjakk med bitt. Direkte fra enhet til enhet.';

  @override
  String get logoSemantics => 'Logo: honninggrevling foran en sjakkspringer';

  @override
  String updateTitel(String version) {
    return 'Ny versjon $version tilgjengelig';
  }

  @override
  String get updateText =>
      'Nettleseren laster ned filen. Åpne den deretter og trykk på «Installer».';

  @override
  String get updateJetzt => 'Oppdater nå';

  @override
  String get updateSpaeter => 'Senere';

  @override
  String get onlineWaitingPeer => 'Venter på appen til motspilleren …';

  @override
  String get onlineStatusUpdateBoth => 'Begge må oppdatere appen';

  @override
  String get onlineUpdateBothTitle => 'Ulike appversjoner';

  @override
  String get onlineUpdateBothBody =>
      'Den andre appen har en eldre eller nyere versjon. For å unngå feil trekk spilles det ikke. Begge må oppdatere appen og koble til på nytt.';

  @override
  String get onlineDesync =>
      'De to brettene stemmer ikke lenger overens. Partiet ble avsluttet for å unngå feil trekk.';

  @override
  String get onlineMoreActions => 'Flere handlinger';

  @override
  String get onlineOfferDraw => 'Tilby remis';

  @override
  String get onlineDrawOfferPending => 'Remis tilbudt – venter på svar …';

  @override
  String get onlineDrawOfferTitle => 'Remistilbud';

  @override
  String get onlineDrawOfferBody => 'Motspilleren tilbyr remis. Godta?';

  @override
  String get onlineAccept => 'Godta';

  @override
  String get onlineDecline => 'Avslå';

  @override
  String get onlineDrawAgreed => 'Remis avtalt.';

  @override
  String get onlineDrawDeclined => 'Remistilbudet ditt ble avslått.';

  @override
  String get onlineRequestUndo => 'Be om å angre trekk';

  @override
  String get onlineUndoPending => 'Forespørsel sendt – venter på svar …';

  @override
  String get onlineUndoRequestTitle => 'Forespørsel om angring';

  @override
  String get onlineUndoRequestBody =>
      'Motspilleren vil angre sitt siste trekk. Er det greit?';

  @override
  String get onlineUndoDone => 'Trekket er angret.';

  @override
  String get onlineUndoDeclined =>
      'Forespørselen din om å angre trekket ble avslått.';

  @override
  String get onlineOfferExpired => 'Tilbudet gjelder ikke lenger.';

  @override
  String get promotionTitle => 'Forvandle til …';

  @override
  String get aiColorChoice => 'Velg farge';

  @override
  String get aiColorWhite => 'Spill som hvit';

  @override
  String get aiColorBlack => 'Spill som svart';

  @override
  String get aiColorRandom => 'Tilfeldig farge';

  @override
  String gameYouPlayBlack(String level) {
    return 'Du spiller svart (nederst) · Nivå: $level';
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
    return '$move. Sjakk!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Sjakkmatt.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Patt – remis.';
  }

  @override
  String get connHelpTitle => 'Slik kobler du til';

  @override
  String get connHelpStep1 =>
      '1. Én person inviterer og sender invitasjonskoden sin til den andre, for eksempel via Del eller Kopier.';

  @override
  String get connHelpStep2 =>
      '2. Den andre personen blir med, limer inn koden og sender svarkoden tilbake.';

  @override
  String get connHelpStep3 =>
      '3. Den som inviterte, limer inn svarkoden og kobler til.';

  @override
  String get connHelpStep4 =>
      '4. Begge sammenligner sikkerhetskoden, helst på telefon eller ansikt til ansikt. Bekreft bare hvis den er lik.';

  @override
  String get connHelpNetwork =>
      'Greit å vite: For å opprette forbindelsen bruker appen STUN-tjenesten til Google. Den ser IP-adressene deres, men ikke trekkene eller meldingene. I noen nettverk (f.eks. bedrifts- eller mobilnett) blir det ingen forbindelse; da hjelper ofte et annet nettverk, for eksempel Wi-Fi i stedet for mobilnett.';

  @override
  String get close => 'Lukk';
}
