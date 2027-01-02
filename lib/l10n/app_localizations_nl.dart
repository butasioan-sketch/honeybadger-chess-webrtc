// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get onboardingSkip => 'Overslaan';

  @override
  String get onboardingNext => 'Verder';

  @override
  String get onboardingStart => 'Aan de slag';

  @override
  String get onboarding1Title => 'Schaken met pit';

  @override
  String get onboarding1Body =>
      'Tegen de Das (de computer) of met z\'n tweeën op één apparaat – plat van bovenaf of als tafelweergave.';

  @override
  String get onboarding2Title => 'Rechtstreeks tussen apparaten';

  @override
  String get onboarding2Body =>
      'Online partijen en de privéruimte lopen rechtstreeks tussen twee apparaten (WebRTC, end-to-end versleuteld) – geen server, geen account. Jullie wisselen een code uit en bevestigen een korte beveiligingscode. Daarna gaan zetten, berichten, afbeeldingen, pdf\'s, audio en video\'s alleen tussen jullie tweeën heen en weer.';

  @override
  String get onboarding3Title => 'Geheim bericht in een partij';

  @override
  String get onboarding3Body =>
      'Met een wachtwoord kun je een bericht veranderen in een heel gewone schaakpartij – de zetten zijn het bericht. Ook dit is geen messenger: je moet de zettenreeks zelf doorgeven.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Wit';

  @override
  String get sideBlack => 'Zwart';

  @override
  String get newGame => 'Nieuwe partij';

  @override
  String get backToMenu => 'Naar menu';

  @override
  String get gameOverTitle => 'Partij afgelopen';

  @override
  String checkmateWins(String winner) {
    return 'Schaakmat! $winner wint.';
  }

  @override
  String get resultStalemate => 'Pat – remise.';

  @override
  String get resultThreefold => 'Remise door herhaling van zetten.';

  @override
  String get resultInsufficientMaterial => 'Remise – onvoldoende materiaal.';

  @override
  String get resultDraw => 'Remise.';

  @override
  String get statusCheckmate => 'Schaakmat';

  @override
  String get statusDraw => 'Remise';

  @override
  String get statusComputerThinking => 'Computer denkt na …';

  @override
  String statusToMove(String side) {
    return '$side aan zet';
  }

  @override
  String statusToMoveCheck(String side) {
    return '$side aan zet  –  schaak!';
  }

  @override
  String get boardViewTop => 'Bovenaanzicht';

  @override
  String get boardViewTable => 'Tafelweergave';

  @override
  String get undoMove => 'Zet terugnemen';

  @override
  String get difficulty => 'Moeilijkheid';

  @override
  String get difficultyEasy => 'Makkelijk';

  @override
  String get difficultyMedium => 'Gemiddeld';

  @override
  String get difficultyHard => 'Moeilijk';

  @override
  String gameYouPlayWhite(String level) {
    return 'Je speelt met wit (onder) · Niveau: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Lokale partij voor twee spelers';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'witte koning',
      'queen': 'witte dame',
      'rook': 'witte toren',
      'bishop': 'witte loper',
      'knight': 'wit paard',
      'pawn': 'witte pion',
      'other': 'wit stuk',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'zwarte koning',
      'queen': 'zwarte dame',
      'rook': 'zwarte toren',
      'bishop': 'zwarte loper',
      'knight': 'zwart paard',
      'pawn': 'zwarte pion',
      'other': 'zwart stuk',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'leeg';

  @override
  String get squareSelected => 'geselecteerd';

  @override
  String get squareMovePossible => 'zet mogelijk';

  @override
  String get squareCapturePossible => 'slaan mogelijk';

  @override
  String get squareLastMove => 'laatste zet';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Bord naar links draaien';

  @override
  String get boardRotateReset => 'Bord recht zetten';

  @override
  String get boardRotateRight => 'Bord naar rechts draaien';

  @override
  String get cipherTitle => 'Geheim bericht';

  @override
  String get cipherHelpTooltip => 'Wat is dit?';

  @override
  String get cipherTabEncode => 'Versleutelen';

  @override
  String get cipherTabDecode => 'Ontsleutelen';

  @override
  String get cipherHelpTitle => 'De zetten zijn het bericht';

  @override
  String get cipherHelpBody1 =>
      'Dit is geen messenger. Er zijn geen servers, geen bezorging, geen contacten – alleen een zettenreeks die je zelf kopieert en op een of andere manier bij de ander krijgt (chat, e-mail, een briefje, wat jullie maar willen). Wie de zettenreeks ziet zonder het wachtwoord te kennen, ziet alleen een heel gewone schaakpartij.';

  @override
  String get cipherHelpBody2 =>
      'Korte berichten (grofweg tot ~200 tekens) zijn het betrouwbaarst – bij langere berichten kan de willekeurige route over het bord te vroeg eindigen in mat of pat en wordt dan automatisch opnieuw geprobeerd.';

  @override
  String get cipherHelpWarning =>
      'Wachtwoord kwijt = bericht voorgoed kwijt. Er is geen herstel en geen optie \'Wachtwoord vergeten\'.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Wachtwoord te kort (minstens $min tekens).';
  }

  @override
  String get cipherMovesCopied => 'Zettenreeks gekopieerd';

  @override
  String get cipherEncodeIntro =>
      'Versleutel tekst met een wachtwoord – het resultaat ziet eruit als een heel gewone schaakpartij. Korte berichten (grofweg tot ~200 tekens) werken het betrouwbaarst: bij langere berichten kan de willekeurige route over het bord te vroeg eindigen in mat of pat.';

  @override
  String get cipherMessageLabel => 'Bericht';

  @override
  String get passwordLabel => 'Wachtwoord';

  @override
  String get cipherEncodeButton => 'Versleutelen & als partij tonen';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count halve zetten',
      one: '$count halve zet',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Zettenreeks kopiëren';

  @override
  String get cipherPlayback => 'Afspelen:';

  @override
  String cipherLengthOk(int length) {
    return '$length tekens – binnen het betrouwbare bereik.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length tekens – kan lukken, nieuwe pogingen worden waarschijnlijker.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length tekens – ruim boven het aanbevolen bereik.';
  }

  @override
  String get cipherNoValidMoves => 'Geen geldige zetten gevonden in de invoer.';

  @override
  String get cipherDecodeIntro =>
      'Plak de zettenreeks (uit het tabblad Versleutelen) en het wachtwoord om het bericht terug te krijgen.';

  @override
  String get cipherPasteMovesLabel => 'Zettenreeks plakken';

  @override
  String get cipherDecodeButton => 'Bericht ontsleutelen';

  @override
  String get cipherDecodedMessage => 'Ontsleuteld bericht:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Zet $ply / $total';
  }

  @override
  String get cipherPause => 'Pauze';

  @override
  String get cipherPlay => 'Afspelen';

  @override
  String get cipherStopReset => 'Stop & terugzetten';

  @override
  String get cipherSpeedFast => 'Snel';

  @override
  String get cipherSpeedNormal => 'Normaal';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Bericht te lang voor de visuele cipher (limiet: $limit halve zetten). Gebruik een korter bericht of een korter wachtwoord.';
  }

  @override
  String get cipherErrorTerminal =>
      'De cipher is midden in het coderen in een eindstelling (mat/pat) beland. Wijzig het bericht of het wachtwoord.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Ongeldige of op deze plek onmogelijke zet in de zettenreeks: \'$move\'.';
  }

  @override
  String get cipherErrorUnknown =>
      'Onbekende fout bij het coderen van de cipher.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Te veel zetten voor de visuele cipher (limiet: $limit halve zetten).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Geen geldige cipher-zettenreeks (kopgegevens ontbreken of kloppen niet).';

  @override
  String get cipherErrorCorrupt =>
      'Beschadigde cipher-gegevens (lengte past niet bij de kop).';

  @override
  String get cipherErrorWrongPassword =>
      'Verkeerd wachtwoord of beschadigde gegevens.';

  @override
  String get connNotConnected => 'Nog niet verbonden';

  @override
  String get connDisconnected => 'Verbinding verbroken';

  @override
  String connChatFriend(String text) {
    return 'Vriend:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Ik:  $text';
  }

  @override
  String get connNotDecryptable => '[niet te ontsleutelen]';

  @override
  String get connConnectedE2e => 'Verbonden & end-to-end versleuteld.';

  @override
  String get connConnectedNoKey => 'Verbonden (geen sleutel!).';

  @override
  String get connCreatingInvite => 'Uitnodiging maken …';

  @override
  String get connInviteReady =>
      'Uitnodigingscode klaar. Stuur hem naar je vriend.';

  @override
  String get connConnecting => 'Verbinden …';

  @override
  String get connKeysExchanged => 'Sleutels uitgewisseld, verbinden …';

  @override
  String get connErrorAnswerInvalid => 'Fout: antwoordcode ongeldig';

  @override
  String get connCreatingAnswer => 'Antwoord maken …';

  @override
  String get connAnswerReady => 'Antwoordcode klaar. Stuur hem terug.';

  @override
  String get connErrorInviteInvalid => 'Fout: uitnodigingscode ongeldig';

  @override
  String get codeCopied => 'Code gekopieerd';

  @override
  String get connAbortedMismatch =>
      'Verbinding afgebroken – de beveiligingscode kwam niet overeen.';

  @override
  String get connTitle => 'Online verbinden (versleuteld)';

  @override
  String get connStartChess => 'SCHAKEN STARTEN';

  @override
  String get fingerprintCompareTitle => 'Beveiligingscode vergelijken';

  @override
  String get fingerprintCompareBody =>
      'Lees deze code voor aan je vriend – persoonlijk of via een ander kanaal dan de uitnodigingscode. Alleen als beide kanten dezelfde code zien, is de verbinding veilig voor een man-in-the-middle.';

  @override
  String get fingerprintNoMatch => 'Komt NIET overeen';

  @override
  String get fingerprintMatch => 'Komt overeen';

  @override
  String get connRoleIntro =>
      'De een nodigt uit, de ander doet mee. De sleutels reizen mee in de code – vanaf de handshake is alles end-to-end versleuteld.';

  @override
  String get connInviteButton => 'Uitnodigen (code maken)';

  @override
  String get connJoinButton => 'Meedoen (code invoeren)';

  @override
  String get copyCode => 'Code kopiëren';

  @override
  String get connCodeNetworkInfo =>
      'Deze code bevat ook netwerkinformatie (onder meer lokale IP-adressen van je apparaat) en gebruikt een openbare STUN-server van Google (stun.l.google.com) om de verbinding op te zetten – niet alleen de sleutel. Deel hem alleen met de persoon met wie je echt wilt spelen.';

  @override
  String get connHostStep1 => '1. Stuur deze uitnodigingscode naar je vriend:';

  @override
  String get connHostStep2 => '2. Plak hier de antwoordcode van je vriend:';

  @override
  String get connPasteAnswerHint => 'Antwoordcode plakken …';

  @override
  String get connConnectButton => 'Verbinden';

  @override
  String get connGuestStep1 => '1. Plak de uitnodigingscode van je vriend:';

  @override
  String get connPasteInviteHint => 'Uitnodigingscode plakken …';

  @override
  String get connCreateAnswerButton => 'Antwoord maken';

  @override
  String get connGuestStep2 =>
      '2. Stuur deze antwoordcode terug naar je vriend:';

  @override
  String get connTestChat => 'Versleutelde testchat:';

  @override
  String get messageHint => 'Bericht …';

  @override
  String get send => 'Verzenden';

  @override
  String get connWireCiphertext =>
      'Dit ging ECHT over de lijn (versleutelde tekst):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Verbinding verbroken: $reason.';
  }

  @override
  String get onlineOpponentResigned =>
      'Je tegenstander heeft opgegeven – jij wint!';

  @override
  String get onlineConnectionLost => 'Verbinding met de tegenstander verloren.';

  @override
  String get onlineResignQuestion => 'Opgeven?';

  @override
  String get onlineResignConfirm => 'Wil je de partij echt opgeven?';

  @override
  String get cancel => 'Annuleren';

  @override
  String get onlineResign => 'Opgeven';

  @override
  String get onlineYouResigned => 'Je hebt opgegeven.';

  @override
  String get back => 'Terug';

  @override
  String get onlineCheckmateWin => 'Schaakmat – jij wint!';

  @override
  String get onlineCheckmateLose => 'Schaakmat – je verliest.';

  @override
  String get onlineDrawResult => 'Remise.';

  @override
  String get onlineStatusConnectionLost => 'Verbinding verloren';

  @override
  String get onlineYourTurn => 'Jij bent aan zet';

  @override
  String get onlineOpponentsTurn => 'Tegenstander aan zet';

  @override
  String get onlineYourTurnCheck => 'Jij bent aan zet  –  schaak!';

  @override
  String get onlineOpponentsTurnCheck => 'Tegenstander aan zet  –  schaak!';

  @override
  String onlineTitle(String side) {
    return 'Online schaken ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Privéruimte (berichten & bestanden)';

  @override
  String get onlineFooter =>
      'Versleutelde partij – elke zet gaat end-to-end versleuteld over de lijn.';

  @override
  String get lineErrorFlood => 'de andere kant stuurt te veel tegelijk';

  @override
  String get lineErrorUndecryptable => 'bericht niet te ontsleutelen';

  @override
  String get lineErrorSendFailed => 'verzenden mislukt';

  @override
  String get roomErrorEvicted =>
      'Uit het geheugen verwijderd (te veel bestanden)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Maximaal $max tekens.';
  }

  @override
  String get roomErrorNotSent => 'Niet verzonden';

  @override
  String get roomErrorMaxFileSize => 'Maximaal 100 MB per bestand.';

  @override
  String get roomErrorTooManyTransfers =>
      'Er zijn nu te veel bestanden onderweg – wacht tot ze zijn aangekomen.';

  @override
  String get roomErrorTransferAborted => 'Overdracht afgebroken';

  @override
  String get roomErrorCancelled => 'Geannuleerd';

  @override
  String get roomErrorCancelledBySender => 'Geannuleerd door de afzender';

  @override
  String get roomErrorWrongOrder => 'Delen in verkeerde volgorde';

  @override
  String get roomErrorCorrupt => 'Beschadigde gegevens';

  @override
  String get roomErrorWrongLength => 'Deel heeft verkeerde lengte';

  @override
  String get roomErrorTornOff => 'Overdracht onderbroken';

  @override
  String get roomErrorIncomplete => 'Bestand onvolledig';

  @override
  String get roomErrorChecksum => 'Controlesom klopt niet – bestand verworpen';

  @override
  String voiceFileName(String time) {
    return 'Spraakbericht-$time';
  }

  @override
  String get roomFriend => 'Vriend';

  @override
  String get roomYou => 'Jij';

  @override
  String get roomRecordingDiscarded => 'Opname verwijderd.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Verbinding weg – opname verwijderd.';

  @override
  String get roomNoMicrophone =>
      'Geen microfoon: sta toegang tot de microfoon toe (browser: slotje naast het adres).';

  @override
  String get roomRecordingTooShort =>
      'Opname te kort of onleesbaar – niets verzonden.';

  @override
  String get roomVoiceNotSent => 'Spraakbericht niet verzonden.';

  @override
  String roomFileTooBig(String name) {
    return '$name: groter dan 100 MB – niet verzonden.';
  }

  @override
  String get roomFileNotSent => 'Bestand niet verzonden.';

  @override
  String get roomFileUnreadable => 'Bestand kon niet worden gelezen.';

  @override
  String get roomTitle => 'Privéruimte';

  @override
  String get roomSubtitle => 'End-to-end versleuteld · geen server';

  @override
  String get roomSaveFailed => 'Opslaan niet mogelijk.';

  @override
  String get roomEmptyTitle => 'Alleen jullie twee';

  @override
  String get roomEmptyBody =>
      'Berichten, afbeeldingen, spraakopnames, pdf\'s en video\'s gaan rechtstreeks van apparaat naar apparaat – versleuteld, zonder server, zonder account. Niets wordt ergens opgeslagen: sluiten jullie de ruimte, dan is de geschiedenis weg.';

  @override
  String get roomSendFileTooltip =>
      'Bestand verzenden (afbeelding, pdf, audio, video …)';

  @override
  String get roomMessageHint => 'Bericht';

  @override
  String get roomRecordVoiceTooltip => 'Spraakbericht opnemen';

  @override
  String get roomDiscardRecordingTooltip => 'Opname verwijderen';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Opname loopt, $minutes minuten $seconds seconden';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'Nog $seconds s';
  }

  @override
  String get roomRecordingRunning => 'Opname loopt …';

  @override
  String get roomSendVoiceTooltip => 'Spraakbericht verzenden';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Bestand $name, $size';
  }

  @override
  String get roomDelivered => 'aangekomen';

  @override
  String get roomSent => 'verzonden';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Opslaan';

  @override
  String get roomNoPreview =>
      'Geen voorbeeld (afbeelding te groot of onbekend formaat) – sla op om te bekijken.';

  @override
  String get roomImageCannotShow =>
      'Afbeelding kan hier niet worden weergegeven';

  @override
  String get shareMessage =>
      'Honey Badger Chess – schaken tegen de computer, met z\'n tweeën op één apparaat of online rechtstreeks van apparaat naar apparaat, zonder account:';

  @override
  String get shareOpenFailed =>
      'Kon niet worden geopend – link kopiëren werkt wel.';

  @override
  String get shareMenuUnavailable =>
      'Deelmenu niet beschikbaar – link kopiëren werkt wel.';

  @override
  String get linkCopied => 'Link gekopieerd';

  @override
  String get shareTitle => 'Honey Badger Chess delen';

  @override
  String get shareIntro =>
      'Stuur de app naar vrienden – of laat ze de QR-code scannen. De gekozen app opent pas als je tikt.';

  @override
  String get shareMoreApps => 'Meer apps (deelmenu)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok en Telegram hebben geen eigen deellink. Ze verschijnen alleen in het deelmenu als ze op het apparaat zijn geïnstalleerd.';

  @override
  String get copyLink => 'Link kopiëren';

  @override
  String get shareQrHint =>
      'Scan met de camera van je telefoon om de app te openen.\nDe QR-code wordt op je apparaat gemaakt.';

  @override
  String qrCodeSemantics(String data) {
    return 'QR-code: $data';
  }

  @override
  String get getOnPhoneTitle => 'Op je telefoon zetten';

  @override
  String get getOnPhoneHint => 'Android-app of als app op de iPhone';

  @override
  String get androidDownload => 'Android-app downloaden';

  @override
  String get androidInstallHelp =>
      'Open het bestand en tik dan op \'Installeren\'. Android vraagt één keer of de browser apps mag installeren – dat is normaal bij apps van buiten de Play Store. Geen account, geen reclame.';

  @override
  String get androidOld32bit => 'Oudere telefoon (32-bit)? Neem deze versie';

  @override
  String get allVersionsChecksums => 'Alle versies + controlesommen (SHA-256)';

  @override
  String get iosHeading => 'iPhone & iPad';

  @override
  String get iosInstallHelp =>
      'Open deze pagina in Safari → deelsymbool (vierkant met pijl) → \'Zet op beginscherm\'. De app start dan als een gewone app, zonder adresbalk.';

  @override
  String get noDownloadHeading => 'Zonder download (elke telefoon)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: menu ⋮ → \'App installeren\' of \'Toevoegen aan startscherm\'.';

  @override
  String get laptopToPhoneHeading => 'Van laptop naar telefoon';

  @override
  String get scanWithCamera => 'Scan met de camera van je telefoon:';

  @override
  String qrToAppAddress(String url) {
    return 'QR-code naar het app-adres $url';
  }

  @override
  String get legalTitle => 'Juridisch';

  @override
  String get legalPrivacy => 'Privacy';

  @override
  String get legalImprint => 'Colofon (Impressum)';

  @override
  String get legalLicenses => 'Opensourcelicenties';

  @override
  String get legalGermanBinding =>
      'Deze tekst is alleen in het Duits beschikbaar. De Duitse versie is juridisch bindend.';

  @override
  String get languageTitle => 'Taal';

  @override
  String get languageDevice => 'Apparaattaal';

  @override
  String get languageSearchHint => 'Taal zoeken …';

  @override
  String get languageNoMatch => 'Geen taal gevonden';

  @override
  String get supportTitle => 'Honey Badger Chess steunen';

  @override
  String get supportBody =>
      'De app is gratis en zonder reclame. Online partijen lopen rechtstreeks tussen de apparaten. Wil je toch iets achterlaten, dan kun je vrijwillig doneren via PayPal:';

  @override
  String get copyFailedSelectLink =>
      'Kopiëren niet mogelijk – selecteer de link';

  @override
  String get startVsBadger => 'Tegen de Das';

  @override
  String get startVsBadgerHint => 'Tegen de computer · 3 niveaus';

  @override
  String get startTwoPlayers => 'Met z\'n tweeën';

  @override
  String get startTwoPlayersHint => 'Eén apparaat, om de beurt';

  @override
  String get startOnline => 'Online – direct';

  @override
  String get startOnlineHint =>
      'Zonder server en account, end-to-end versleuteld';

  @override
  String get startCipherHint => 'Tekst verstoppen in een partij';

  @override
  String get startShare => 'Delen';

  @override
  String get startSupport => 'Steunen';

  @override
  String get themeDark => 'Donker';

  @override
  String get themeLight => 'Licht';

  @override
  String get soundOn => 'Geluid aan';

  @override
  String get soundOff => 'Geluid uit';

  @override
  String get startTagline => 'Schaken met pit. Rechtstreeks tussen apparaten.';

  @override
  String get logoSemantics => 'Logo: honingdas voor een schaakpaard';

  @override
  String updateTitel(String version) {
    return 'Nieuwe versie $version beschikbaar';
  }

  @override
  String get updateText =>
      'De browser downloadt het bestand. Open het daarna en tik op ‘Installeren’.';

  @override
  String get updateJetzt => 'Nu bijwerken';

  @override
  String get updateSpaeter => 'Later';

  @override
  String get onlineWaitingPeer => 'Wachten op de app van je tegenspeler …';

  @override
  String get onlineStatusUpdateBoth => 'Werk allebei de app bij';

  @override
  String get onlineUpdateBothTitle => 'Verschillende app-versies';

  @override
  String get onlineUpdateBothBody =>
      'De andere app heeft een oudere of nieuwere versie. Om foute zetten te voorkomen, wordt er niet gespeeld. Werk allebei de app bij en maak opnieuw verbinding.';

  @override
  String get onlineDesync =>
      'De twee borden komen niet meer overeen. De partij is beëindigd om foute zetten te voorkomen.';

  @override
  String get onlineMoreActions => 'Meer acties';

  @override
  String get onlineOfferDraw => 'Remise aanbieden';

  @override
  String get onlineDrawOfferPending =>
      'Remise aangeboden – wachten op antwoord …';

  @override
  String get onlineDrawOfferTitle => 'Remiseaanbod';

  @override
  String get onlineDrawOfferBody =>
      'Je tegenspeler biedt remise aan. Aannemen?';

  @override
  String get onlineAccept => 'Aannemen';

  @override
  String get onlineDecline => 'Weigeren';

  @override
  String get onlineDrawAgreed => 'Remise overeengekomen.';

  @override
  String get onlineDrawDeclined => 'Je remiseaanbod is geweigerd.';

  @override
  String get onlineRequestUndo => 'Zet terugnemen vragen';

  @override
  String get onlineUndoPending => 'Terugnemen gevraagd – wachten op antwoord …';

  @override
  String get onlineUndoRequestTitle => 'Verzoek tot terugnemen';

  @override
  String get onlineUndoRequestBody =>
      'Je tegenspeler wil zijn laatste zet terugnemen. Akkoord?';

  @override
  String get onlineUndoDone => 'Zet teruggenomen.';

  @override
  String get onlineUndoDeclined =>
      'Je verzoek om de zet terug te nemen is geweigerd.';

  @override
  String get onlineOfferExpired => 'Het aanbod geldt niet meer.';

  @override
  String get promotionTitle => 'Promoveren tot …';

  @override
  String get aiColorChoice => 'Kleur kiezen';

  @override
  String get aiColorWhite => 'Met wit spelen';

  @override
  String get aiColorBlack => 'Met zwart spelen';

  @override
  String get aiColorRandom => 'Willekeurige kleur';

  @override
  String gameYouPlayBlack(String level) {
    return 'Je speelt met zwart (onder) · Niveau: $level';
  }

  @override
  String get shareCode => 'Code delen';

  @override
  String announceMove(String piece, String square) {
    return '$piece naar $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece slaat op $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: korte rokade';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: lange rokade';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, promotie tot $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Schaak!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Schaakmat.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Pat – remise.';
  }

  @override
  String get connHelpTitle => 'Zo maak je verbinding';

  @override
  String get connHelpStep1 =>
      '1. Eén persoon nodigt uit en stuurt de uitnodigingscode naar de ander, bijvoorbeeld via Delen of Kopiëren.';

  @override
  String get connHelpStep2 =>
      '2. De ander doet mee, plakt de code en stuurt de antwoordcode terug.';

  @override
  String get connHelpStep3 =>
      '3. De persoon die uitnodigde, plakt de antwoordcode en maakt verbinding.';

  @override
  String get connHelpStep4 =>
      '4. Vergelijk samen de beveiligingscode, het liefst telefonisch of persoonlijk. Bevestig alleen als die gelijk is.';

  @override
  String get connHelpNetwork =>
      'Goed om te weten: voor het opzetten van de verbinding gebruikt de app de STUN-dienst van Google. Die ziet daarbij jullie IP-adressen, maar niet de zetten of berichten. In sommige netwerken (bijv. bedrijfs- of mobiele netwerken) komt geen verbinding tot stand; dan helpt vaak een ander netwerk, zoals wifi in plaats van mobiel internet.';

  @override
  String get close => 'Sluiten';
}
