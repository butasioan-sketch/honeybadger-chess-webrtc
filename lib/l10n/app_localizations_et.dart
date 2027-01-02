// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Estonian (`et`).
class AppLocalizationsEt extends AppLocalizations {
  AppLocalizationsEt([String locale = 'et']) : super(locale);

  @override
  String get onboardingSkip => 'Jäta vahele';

  @override
  String get onboardingNext => 'Edasi';

  @override
  String get onboardingStart => 'Alustame!';

  @override
  String get onboarding1Title => 'Male, mis hammustab';

  @override
  String get onboarding1Body =>
      'Mängi Mägra (arvuti) vastu või kahekesi ühel seadmel – lamedalt ülevalt või lauavaates.';

  @override
  String get onboarding2Title => 'Otse seadmest seadmesse';

  @override
  String get onboarding2Body =>
      'Võrgupartii ja privaatne tuba töötavad otse kahe seadme vahel (WebRTC, otspunktkrüpteeritud) – ilma serveri ja kontota. Te vahetate koodi ja kinnitate lühikese turvakoodi. Seejärel liiguvad käigud, sõnumid, pildid, PDF-id, heli ja videod ainult teie kahe vahel.';

  @override
  String get onboarding3Title => 'Salasõnum partiis';

  @override
  String get onboarding3Body =>
      'Sõnumi saab parooliga muuta täiesti tavaliseks malepartiiks – käigud ongi sõnum. Ka see pole sõnumirakendus: käigujada pead ise edasi andma.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Valge';

  @override
  String get sideBlack => 'Must';

  @override
  String get newGame => 'Uus partii';

  @override
  String get backToMenu => 'Tagasi menüüsse';

  @override
  String get gameOverTitle => 'Partii läbi';

  @override
  String checkmateWins(String winner) {
    return 'Matt! $winner võidab.';
  }

  @override
  String get resultStalemate => 'Patt – viik.';

  @override
  String get resultThreefold => 'Viik seisu kolmekordse kordumise tõttu.';

  @override
  String get resultInsufficientMaterial => 'Viik – ebapiisav materjal.';

  @override
  String get resultDraw => 'Viik.';

  @override
  String get statusCheckmate => 'Matt';

  @override
  String get statusDraw => 'Viik';

  @override
  String get statusComputerThinking => 'Arvuti mõtleb …';

  @override
  String statusToMove(String side) {
    return '$side käib';
  }

  @override
  String statusToMoveCheck(String side) {
    return '$side käib  –  tuli!';
  }

  @override
  String get boardViewTop => 'Pealtvaade';

  @override
  String get boardViewTable => 'Lauavaade';

  @override
  String get undoMove => 'Võta käik tagasi';

  @override
  String get difficulty => 'Raskusaste';

  @override
  String get difficultyEasy => 'Lihtne';

  @override
  String get difficultyMedium => 'Keskmine';

  @override
  String get difficultyHard => 'Raske';

  @override
  String gameYouPlayWhite(String level) {
    return 'Mängid valgetega (all) · Tase: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Kohalik kahe mängija partii';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'valge kuningas',
      'queen': 'valge lipp',
      'rook': 'valge vanker',
      'bishop': 'valge oda',
      'knight': 'valge ratsu',
      'pawn': 'valge ettur',
      'other': 'valge nupp',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'must kuningas',
      'queen': 'must lipp',
      'rook': 'must vanker',
      'bishop': 'must oda',
      'knight': 'must ratsu',
      'pawn': 'must ettur',
      'other': 'must nupp',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'tühi';

  @override
  String get squareSelected => 'valitud';

  @override
  String get squareMovePossible => 'käik võimalik';

  @override
  String get squareCapturePossible => 'võtmine võimalik';

  @override
  String get squareLastMove => 'viimane käik';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Pööra lauda vasakule';

  @override
  String get boardRotateReset => 'Sea laud otseks';

  @override
  String get boardRotateRight => 'Pööra lauda paremale';

  @override
  String get cipherTitle => 'Salasõnum';

  @override
  String get cipherHelpTooltip => 'Mis see on?';

  @override
  String get cipherTabEncode => 'Krüpteeri';

  @override
  String get cipherTabDecode => 'Dekrüpteeri';

  @override
  String get cipherHelpTitle => 'Käigud ongi sõnum';

  @override
  String get cipherHelpBody1 =>
      'See pole sõnumirakendus. Pole servereid, kohaletoimetamist ega kontakte – ainult käigujada, mille kopeerid ise ja toimetad kuidagi teisele inimesele (vestluses, e-postiga, paberilipikul – kuidas soovid). Kes näeb käike parooli teadmata, näeb vaid tavalist malepartiid.';

  @override
  String get cipherHelpBody2 =>
      'Lühikesed sõnumid (umbes kuni ~200 märki) on kõige töökindlamad – pikemate sõnumite puhul võib juhuslik teekond üle laua enneaegselt matis/patis lõppeda ja siis proovitakse automaatselt uuesti.';

  @override
  String get cipherHelpWarning =>
      'Kadunud parool = sõnum jäädavalt kadunud. Taastamist ega valikut „Unustasin parooli“ pole.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Parool on liiga lühike (vähemalt $min märki).';
  }

  @override
  String get cipherMovesCopied => 'Käigud kopeeritud';

  @override
  String get cipherEncodeIntro =>
      'Krüpteeri tekst parooliga – tulemus näeb välja nagu tavaline malepartii. Lühikesed sõnumid (umbes kuni ~200 märki) töötavad kõige kindlamalt: pikemate sõnumite puhul võib juhuslik teekond üle laua enneaegselt matis/patis lõppeda.';

  @override
  String get cipherMessageLabel => 'Sõnum';

  @override
  String get passwordLabel => 'Parool';

  @override
  String get cipherEncodeButton => 'Krüpteeri ja näita malepartiina';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poolkäiku',
      one: '$count poolkäik',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Kopeeri käigud';

  @override
  String get cipherPlayback => 'Taasesitus:';

  @override
  String cipherLengthOk(int length) {
    return '$length märki – töökindlas vahemikus.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length märki – võib õnnestuda, kordused muutuvad tõenäolisemaks.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length märki – tunduvalt üle soovitatud vahemiku.';
  }

  @override
  String get cipherNoValidMoves => 'Sisendist ei leitud ühtegi kehtivat käiku.';

  @override
  String get cipherDecodeIntro =>
      'Kleebi käigud (vahekaardilt „Krüpteeri“) ja parool, et sõnum tagasi saada.';

  @override
  String get cipherPasteMovesLabel => 'Kleebi käigud';

  @override
  String get cipherDecodeButton => 'Dekrüpteeri sõnum';

  @override
  String get cipherDecodedMessage => 'Dekrüpteeritud sõnum:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Käik $ply / $total';
  }

  @override
  String get cipherPause => 'Paus';

  @override
  String get cipherPlay => 'Esita';

  @override
  String get cipherStopReset => 'Peata ja lähtesta';

  @override
  String get cipherSpeedFast => 'Kiire';

  @override
  String get cipherSpeedNormal => 'Tavaline';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Sõnum on visuaalse šifri jaoks liiga pikk (piir: $limit poolkäiku). Kasuta lühemat sõnumit või lühemat parooli.';
  }

  @override
  String get cipherErrorTerminal =>
      'Šiffer jõudis kodeerimise keskel lõppseisu (matt/patt). Muuda sõnumit või parooli.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Vigane või selles jada kohas võimatu käik: „$move“.';
  }

  @override
  String get cipherErrorUnknown => 'Tundmatu viga šifri kodeerimisel.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Liiga palju käike visuaalse šifri jaoks (piir: $limit poolkäiku).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Pole kehtiv šifri käigujada (päis puudub või on vale).';

  @override
  String get cipherErrorCorrupt =>
      'Rikutud šifri andmed (pikkus ei vasta päisele).';

  @override
  String get cipherErrorWrongPassword => 'Vale parool või rikutud andmed.';

  @override
  String get connNotConnected => 'Pole veel ühendatud';

  @override
  String get connDisconnected => 'Ühendus katkes';

  @override
  String connChatFriend(String text) {
    return 'Sõber:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Mina:  $text';
  }

  @override
  String get connNotDecryptable => '[ei saa dekrüpteerida]';

  @override
  String get connConnectedE2e => 'Ühendatud ja otspunktkrüpteeritud.';

  @override
  String get connConnectedNoKey => 'Ühendatud (võtmeta!).';

  @override
  String get connCreatingInvite => 'Kutse loomine …';

  @override
  String get connInviteReady => 'Kutsekood on valmis. Saada see sõbrale.';

  @override
  String get connConnecting => 'Ühendamine …';

  @override
  String get connKeysExchanged => 'Võtmed vahetatud, ühendamine …';

  @override
  String get connErrorAnswerInvalid => 'Viga: vastuskood on vigane';

  @override
  String get connCreatingAnswer => 'Vastuse loomine …';

  @override
  String get connAnswerReady => 'Vastuskood on valmis. Saada see tagasi.';

  @override
  String get connErrorInviteInvalid => 'Viga: kutsekood on vigane';

  @override
  String get codeCopied => 'Kood kopeeritud';

  @override
  String get connAbortedMismatch => 'Ühendus tühistati – turvakood ei ühtinud.';

  @override
  String get connTitle => 'Ühenda võrgus (krüpteeritud)';

  @override
  String get connStartChess => 'ALUSTA MALET';

  @override
  String get fingerprintCompareTitle => 'Võrdle turvakoodi';

  @override
  String get fingerprintCompareBody =>
      'Loe see kood sõbrale ette – silmast silma või muu kanali kaudu kui kutsekood. Ainult siis, kui mõlemad pooled näevad sama koodi, on ühendus kaitstud vahendajarünnaku (man-in-the-middle) eest.';

  @override
  String get fingerprintNoMatch => 'EI ühti';

  @override
  String get fingerprintMatch => 'Ühtib';

  @override
  String get connRoleIntro =>
      'Üks kutsub, teine liitub. Võtmed liiguvad koodi sees – alates kättlöömisest on kõik otspunktkrüpteeritud.';

  @override
  String get connInviteButton => 'Kutsu (loo kood)';

  @override
  String get connJoinButton => 'Liitu (sisesta kood)';

  @override
  String get copyCode => 'Kopeeri kood';

  @override
  String get connCodeNetworkInfo =>
      'See kood sisaldab ka võrguteavet (sh sinu seadme kohalikke IP-aadresse) ja kasutab ühenduse loomiseks avalikku Google\'i STUN-serverit (stun.l.google.com) – mitte ainult võtit. Jaga seda ainult inimesega, kellega tõesti mängida tahad.';

  @override
  String get connHostStep1 => '1. Saada see kutsekood sõbrale:';

  @override
  String get connHostStep2 => '2. Kleebi siia sõbra vastuskood:';

  @override
  String get connPasteAnswerHint => 'Kleebi vastuskood …';

  @override
  String get connConnectButton => 'Ühenda';

  @override
  String get connGuestStep1 => '1. Kleebi sõbra kutsekood:';

  @override
  String get connPasteInviteHint => 'Kleebi kutsekood …';

  @override
  String get connCreateAnswerButton => 'Loo vastus';

  @override
  String get connGuestStep2 => '2. Saada see vastuskood sõbrale tagasi:';

  @override
  String get connTestChat => 'Krüpteeritud testvestlus:';

  @override
  String get messageHint => 'Sõnum …';

  @override
  String get send => 'Saada';

  @override
  String get connWireCiphertext =>
      'Just see läks TEGELIKULT liini kaudu (šifrtekst):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Ühendus katkestati: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Vastane andis alla – sina võitsid!';

  @override
  String get onlineConnectionLost => 'Ühendus vastasega katkes.';

  @override
  String get onlineResignQuestion => 'Annad alla?';

  @override
  String get onlineResignConfirm => 'Kas tahad tõesti partii alla anda?';

  @override
  String get cancel => 'Tühista';

  @override
  String get onlineResign => 'Anna alla';

  @override
  String get onlineYouResigned => 'Sa andsid alla.';

  @override
  String get back => 'Tagasi';

  @override
  String get onlineCheckmateWin => 'Matt – sina võitsid!';

  @override
  String get onlineCheckmateLose => 'Matt – sa kaotasid.';

  @override
  String get onlineDrawResult => 'Viik.';

  @override
  String get onlineStatusConnectionLost => 'Ühendus katkes';

  @override
  String get onlineYourTurn => 'Sinu käik';

  @override
  String get onlineOpponentsTurn => 'Vastase käik';

  @override
  String get onlineYourTurnCheck => 'Sinu käik  –  tuli!';

  @override
  String get onlineOpponentsTurnCheck => 'Vastase käik  –  tuli!';

  @override
  String onlineTitle(String side) {
    return 'Võrgumale ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Privaatne tuba (sõnumid ja failid)';

  @override
  String get onlineFooter =>
      'Krüpteeritud partii – iga käik liigub liinil otspunktkrüpteeritult.';

  @override
  String get lineErrorFlood => 'teine pool saadab korraga liiga palju';

  @override
  String get lineErrorUndecryptable => 'sõnumit ei õnnestunud dekrüpteerida';

  @override
  String get lineErrorSendFailed => 'saatmine ebaõnnestus';

  @override
  String get roomErrorEvicted => 'Mälust eemaldatud (liiga palju faile)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Kõige rohkem $max märki.';
  }

  @override
  String get roomErrorNotSent => 'Saatmata';

  @override
  String get roomErrorMaxFileSize => 'Kõige rohkem 100 MB faili kohta.';

  @override
  String get roomErrorTooManyTransfers =>
      'Praegu on teel liiga palju faile – oota, kuni need on kohale jõudnud.';

  @override
  String get roomErrorTransferAborted => 'Edastus katkestati';

  @override
  String get roomErrorCancelled => 'Tühistatud';

  @override
  String get roomErrorCancelledBySender => 'Saatja tühistas';

  @override
  String get roomErrorWrongOrder => 'Osad vales järjekorras';

  @override
  String get roomErrorCorrupt => 'Rikutud andmed';

  @override
  String get roomErrorWrongLength => 'Osa pikkus on vale';

  @override
  String get roomErrorTornOff => 'Edastus katkes';

  @override
  String get roomErrorIncomplete => 'Fail on poolik';

  @override
  String get roomErrorChecksum => 'Vale kontrollsumma – fail visati ära';

  @override
  String voiceFileName(String time) {
    return 'Häälsõnum-$time';
  }

  @override
  String get roomFriend => 'Sõber';

  @override
  String get roomYou => 'Sina';

  @override
  String get roomRecordingDiscarded => 'Salvestis visati ära.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Ühendus kadus – salvestis visati ära.';

  @override
  String get roomNoMicrophone =>
      'Mikrofoni pole: luba juurdepääs mikrofonile (brauseris: tabaluku ikoon aadressi kõrval).';

  @override
  String get roomRecordingTooShort =>
      'Salvestis on liiga lühike või loetamatu – midagi ei saadetud.';

  @override
  String get roomVoiceNotSent => 'Häälsõnumit ei saadetud.';

  @override
  String roomFileTooBig(String name) {
    return '$name: suurem kui 100 MB – ei saadetud.';
  }

  @override
  String get roomFileNotSent => 'Faili ei saadetud.';

  @override
  String get roomFileUnreadable => 'Faili ei saanud lugeda.';

  @override
  String get roomTitle => 'Privaatne tuba';

  @override
  String get roomSubtitle => 'Otspunktkrüpteeritud · serverita';

  @override
  String get roomSaveFailed => 'Salvestamine pole võimalik.';

  @override
  String get roomEmptyTitle => 'Ainult teie kahekesi';

  @override
  String get roomEmptyBody =>
      'Sõnumid, pildid, häälsalvestised, PDF-id ja videod liiguvad otse seadmest seadmesse – krüpteeritult, serverita, kontota. Midagi ei salvestata kuhugi: kui toa sulgete, on ajalugu kadunud.';

  @override
  String get roomSendFileTooltip => 'Saada fail (pilt, PDF, heli, video …)';

  @override
  String get roomMessageHint => 'Sõnum';

  @override
  String get roomRecordVoiceTooltip => 'Salvesta häälsõnum';

  @override
  String get roomDiscardRecordingTooltip => 'Viska salvestis ära';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Salvestamine, $minutes minutit $seconds sekundit';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'jäänud $seconds s';
  }

  @override
  String get roomRecordingRunning => 'Salvestamine …';

  @override
  String get roomSendVoiceTooltip => 'Saada häälsõnum';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Fail $name, $size';
  }

  @override
  String get roomDelivered => 'kohale toimetatud';

  @override
  String get roomSent => 'saadetud';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Salvesta';

  @override
  String get roomNoPreview =>
      'Eelvaade puudub (pilt on liiga suur või vorming tundmatu) – salvesta, et vaadata.';

  @override
  String get roomImageCannotShow => 'Pilti ei saa siin kuvada';

  @override
  String get shareMessage =>
      'Honey Badger Chess – male arvuti vastu, kahekesi ühel seadmel või võrgus otse seadmest seadmesse, kontot pole vaja:';

  @override
  String get shareOpenFailed =>
      'Ei õnnestunud avada – lingi kopeerimine töötab.';

  @override
  String get shareMenuUnavailable =>
      'Jagamismenüü pole saadaval – lingi kopeerimine töötab.';

  @override
  String get linkCopied => 'Link kopeeritud';

  @override
  String get shareTitle => 'Jaga Honey Badger Chessi';

  @override
  String get shareIntro =>
      'Saada rakendus sõpradele – või lase neil QR-kood skannida. Valitud rakendus avaneb alles siis, kui sa puudutad.';

  @override
  String get shareMoreApps => 'Muud rakendused (jagamismenüü)';

  @override
  String get shareNoLinkApps =>
      'Instagramil, TikTokil ja Telegramil pole oma jagamislinki. Need ilmuvad jagamismenüüsse ainult siis, kui need on seadmesse installitud.';

  @override
  String get copyLink => 'Kopeeri link';

  @override
  String get shareQrHint =>
      'Skanni telefoni kaameraga, et rakendus avada.\nQR-kood luuakse sinu seadmes.';

  @override
  String qrCodeSemantics(String data) {
    return 'QR-kood: $data';
  }

  @override
  String get getOnPhoneTitle => 'Telefoni';

  @override
  String get getOnPhoneHint => 'Android-rakendus või rakendusena iPhone\'is';

  @override
  String get androidDownload => 'Laadi alla Android-rakendus';

  @override
  String get androidInstallHelp =>
      'Ava fail ja puuduta „Installi“. Android küsib ühe korra, kas brauser tohib rakendusi installida – see on tavaline rakenduste puhul väljastpoolt Play Store\'i. Kontota, reklaamideta.';

  @override
  String get androidOld32bit =>
      'Vanem telefon (32-bitine)? Kasuta seda versiooni';

  @override
  String get allVersionsChecksums =>
      'Kõik versioonid + kontrollsummad (SHA-256)';

  @override
  String get iosHeading => 'iPhone & iPad';

  @override
  String get iosInstallHelp =>
      'Ava see leht Safaris → jagamisikoon (ruut noolega) → „Lisa avakuvale“. Seejärel käivitub rakendus nagu tavaline rakendus, ilma aadressiribata.';

  @override
  String get noDownloadHeading => 'Allalaadimiseta (iga telefon)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: menüü ⋮ → „Installi rakendus“ või „Lisa avakuvale“.';

  @override
  String get laptopToPhoneHeading => 'Sülearvutist telefoni';

  @override
  String get scanWithCamera => 'Skanni telefoni kaameraga:';

  @override
  String qrToAppAddress(String url) {
    return 'Rakenduse aadressi QR-kood $url';
  }

  @override
  String get legalTitle => 'Õiguslik';

  @override
  String get legalPrivacy => 'Privaatsuspoliitika';

  @override
  String get legalImprint => 'Teenusepakkuja andmed (Impressum)';

  @override
  String get legalLicenses => 'Avatud lähtekoodi litsentsid';

  @override
  String get legalGermanBinding =>
      'See tekst on saadaval ainult saksa keeles. Õiguslikult siduv on saksakeelne versioon.';

  @override
  String get languageTitle => 'Keel';

  @override
  String get languageDevice => 'Seadme keel';

  @override
  String get languageSearchHint => 'Otsi keelt …';

  @override
  String get languageNoMatch => 'Keelt ei leitud';

  @override
  String get supportTitle => 'Toeta Honey Badger Chessi';

  @override
  String get supportBody =>
      'Rakendus on tasuta ja reklaamideta. Võrgupartiid toimuvad otse seadmete vahel. Kui soovid siiski midagi jätta, saad teha vabatahtliku annetuse PayPali kaudu:';

  @override
  String get copyFailedSelectLink => 'Kopeerimine pole võimalik – vali link';

  @override
  String get startVsBadger => 'Mägra vastu';

  @override
  String get startVsBadgerHint => 'Arvuti vastu · 3 taset';

  @override
  String get startTwoPlayers => 'Kaks mängijat';

  @override
  String get startTwoPlayersHint => 'Üks seade, kordamööda';

  @override
  String get startOnline => 'Võrgus – otse';

  @override
  String get startOnlineHint => 'Serverita ja kontota, otspunktkrüpteeritud';

  @override
  String get startCipherHint => 'Peida tekst malepartiisse';

  @override
  String get startShare => 'Jaga';

  @override
  String get startSupport => 'Toeta';

  @override
  String get themeDark => 'Tume';

  @override
  String get themeLight => 'Hele';

  @override
  String get soundOn => 'Heli sees';

  @override
  String get soundOff => 'Heli väljas';

  @override
  String get startTagline => 'Male, mis hammustab. Otse seadmest seadmesse.';

  @override
  String get logoSemantics => 'Logo: meemäger maleratsu ees';

  @override
  String updateTitel(String version) {
    return 'Uus versioon $version on saadaval';
  }

  @override
  String get updateText =>
      'Brauser laadib faili alla. Seejärel ava see ja puuduta „Installi“.';

  @override
  String get updateJetzt => 'Uuenda kohe';

  @override
  String get updateSpaeter => 'Hiljem';

  @override
  String get onlineWaitingPeer => 'Ootan vastase rakendust…';

  @override
  String get onlineStatusUpdateBoth => 'Palun uuendage mõlemad rakendust';

  @override
  String get onlineUpdateBothTitle => 'Erinevad rakenduse versioonid';

  @override
  String get onlineUpdateBothBody =>
      'Teisel rakendusel on vanem või uuem versioon. Et valesid käike ei tekiks, mängu ei alustata. Palun uuendage mõlemad rakendust ja looge uuesti ühendus.';

  @override
  String get onlineDesync =>
      'Kaks lauda ei ühti enam. Partii lõpetati, et valesid käike ei tekiks.';

  @override
  String get onlineMoreActions => 'Veel toiminguid';

  @override
  String get onlineOfferDraw => 'Paku viiki';

  @override
  String get onlineDrawOfferPending => 'Viiki pakutud – ootan vastust…';

  @override
  String get onlineDrawOfferTitle => 'Viigipakkumine';

  @override
  String get onlineDrawOfferBody => 'Vastane pakub viiki. Kas nõustud?';

  @override
  String get onlineAccept => 'Nõustu';

  @override
  String get onlineDecline => 'Keeldu';

  @override
  String get onlineDrawAgreed => 'Viik kokku lepitud.';

  @override
  String get onlineDrawDeclined => 'Sinu viigipakkumisest keelduti.';

  @override
  String get onlineRequestUndo => 'Palu käik tagasi võtta';

  @override
  String get onlineUndoPending => 'Tagasivõtmist palutud – ootan vastust…';

  @override
  String get onlineUndoRequestTitle => 'Käigu tagasivõtmine';

  @override
  String get onlineUndoRequestBody =>
      'Vastane soovib oma viimase käigu tagasi võtta. Kas nõustud?';

  @override
  String get onlineUndoDone => 'Käik võeti tagasi.';

  @override
  String get onlineUndoDeclined => 'Sinu palvest käik tagasi võtta keelduti.';

  @override
  String get onlineOfferExpired => 'Pakkumine ei kehti enam.';

  @override
  String get promotionTitle => 'Muundamine: …';

  @override
  String get aiColorChoice => 'Vali värv';

  @override
  String get aiColorWhite => 'Mängi valgetega';

  @override
  String get aiColorBlack => 'Mängi mustadega';

  @override
  String get aiColorRandom => 'Juhuslik värv';

  @override
  String gameYouPlayBlack(String level) {
    return 'Mängid mustadega (all) · Tase: $level';
  }

  @override
  String get shareCode => 'Jaga koodi';

  @override
  String announceMove(String piece, String square) {
    return '$piece väljale $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece lööb väljal $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: lühike vangerdus';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: pikk vangerdus';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, muundamine: $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Tuli!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Matt.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Patt – viik.';
  }

  @override
  String get connHelpTitle => 'Kuidas ühendust luua';

  @override
  String get connHelpStep1 =>
      '1. Üks kutsub ja saadab oma kutsekoodi teisele, näiteks jagamise või kopeerimise kaudu.';

  @override
  String get connHelpStep2 =>
      '2. Teine liitub, kleebib koodi ja saadab vastuskoodi tagasi.';

  @override
  String get connHelpStep3 =>
      '3. Kutsuja kleebib vastuskoodi ja loob ühenduse.';

  @override
  String get connHelpStep4 =>
      '4. Võrrelge mõlemad turvakoodi, kõige parem telefonis või silmast silma. Kinnitage ainult siis, kui see on sama.';

  @override
  String get connHelpNetwork =>
      'Hea teada: ühenduse loomiseks kasutab rakendus Google\'i STUN-teenust. See näeb teie IP-aadresse, kuid mitte käike ega sõnumeid. Mõnes võrgus (nt ettevõtte- või mobiilivõrgus) ühendust ei teki; siis aitab sageli teine võrk, näiteks Wi-Fi mobiilse andmeside asemel.';

  @override
  String get close => 'Sulge';
}
