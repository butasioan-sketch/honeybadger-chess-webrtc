// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swahili (`sw`).
class AppLocalizationsSw extends AppLocalizations {
  AppLocalizationsSw([String locale = 'sw']) : super(locale);

  @override
  String get onboardingSkip => 'Ruka';

  @override
  String get onboardingNext => 'Endelea';

  @override
  String get onboardingStart => 'Tuanze';

  @override
  String get onboarding1Title => 'Sataranji yenye makali';

  @override
  String get onboarding1Body =>
      'Cheza na Nyegere (kompyuta) au watu wawili kwenye kifaa kimoja – mwonekano bapa kutoka juu au mwonekano wa mezani.';

  @override
  String get onboarding2Title => 'Moja kwa moja kati ya vifaa';

  @override
  String get onboarding2Body =>
      'Michezo ya mtandaoni na chumba cha faragha hufanya kazi moja kwa moja kati ya vifaa viwili (WebRTC, usimbaji fiche wa mwisho hadi mwisho) – bila seva, bila akaunti. Mnabadilishana msimbo na kuthibitisha msimbo mfupi wa usalama. Baada ya hapo, nyendo, ujumbe, picha, PDF, sauti na video husafiri kati yenu wawili tu.';

  @override
  String get onboarding3Title => 'Ujumbe wa siri ndani ya mchezo';

  @override
  String get onboarding3Body =>
      'Kwa nenosiri, ujumbe unaweza kugeuzwa kuwa mchezo wa kawaida kabisa wa sataranji – nyendo ndizo ujumbe. Hii pia si programu ya ujumbe: wewe mwenyewe lazima umpe mwenzako mfuatano wa nyendo.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Nyeupe';

  @override
  String get sideBlack => 'Nyeusi';

  @override
  String get newGame => 'Mchezo mpya';

  @override
  String get backToMenu => 'Rudi kwenye menyu';

  @override
  String get gameOverTitle => 'Mchezo umekwisha';

  @override
  String checkmateWins(String winner) {
    return 'Shahmati! $winner ameshinda.';
  }

  @override
  String get resultStalemate => 'Mkwamo – sare.';

  @override
  String get resultThreefold => 'Sare kwa kurudiwa kwa nafasi mara tatu.';

  @override
  String get resultInsufficientMaterial => 'Sare – vipande havitoshi.';

  @override
  String get resultDraw => 'Sare.';

  @override
  String get statusCheckmate => 'Shahmati';

  @override
  String get statusDraw => 'Sare';

  @override
  String get statusComputerThinking => 'Kompyuta inafikiri …';

  @override
  String statusToMove(String side) {
    return 'Zamu ya $side';
  }

  @override
  String statusToMoveCheck(String side) {
    return 'Zamu ya $side  –  shah!';
  }

  @override
  String get boardViewTop => 'Mwonekano wa juu';

  @override
  String get boardViewTable => 'Mwonekano wa mezani';

  @override
  String get undoMove => 'Tendua hatua';

  @override
  String get difficulty => 'Kiwango cha ugumu';

  @override
  String get difficultyEasy => 'Rahisi';

  @override
  String get difficultyMedium => 'Wastani';

  @override
  String get difficultyHard => 'Ngumu';

  @override
  String gameYouPlayWhite(String level) {
    return 'Unacheza Nyeupe (chini) · Kiwango: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Mchezo wa wachezaji 2 kwenye kifaa kimoja';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'mfalme mweupe',
      'queen': 'malkia mweupe',
      'rook': 'ngome nyeupe',
      'bishop': 'tembo mweupe',
      'knight': 'farasi mweupe',
      'pawn': 'askari mweupe',
      'other': 'kipande cheupe',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'mfalme mweusi',
      'queen': 'malkia mweusi',
      'rook': 'ngome nyeusi',
      'bishop': 'tembo mweusi',
      'knight': 'farasi mweusi',
      'pawn': 'askari mweusi',
      'other': 'kipande cheusi',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'tupu';

  @override
  String get squareSelected => 'imechaguliwa';

  @override
  String get squareMovePossible => 'unaweza kusogea';

  @override
  String get squareCapturePossible => 'unaweza kula';

  @override
  String get squareLastMove => 'hatua ya mwisho';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Zungusha ubao kushoto';

  @override
  String get boardRotateReset => 'Nyoosha ubao';

  @override
  String get boardRotateRight => 'Zungusha ubao kulia';

  @override
  String get cipherTitle => 'Ujumbe wa siri';

  @override
  String get cipherHelpTooltip => 'Hiki ni nini?';

  @override
  String get cipherTabEncode => 'Simba fiche';

  @override
  String get cipherTabDecode => 'Fumbua';

  @override
  String get cipherHelpTitle => 'Nyendo ndizo ujumbe';

  @override
  String get cipherHelpBody1 =>
      'Hii si programu ya ujumbe. Hakuna seva, hakuna uwasilishaji, hakuna anwani – kuna mfuatano wa nyendo tu ambao unaunakili mwenyewe na kumfikishia mtu mwingine kwa njia yoyote (gumzo, barua pepe, kipande cha karatasi, chochote mnachopenda). Mtu yeyote anayeona nyendo bila kujua nenosiri huona mchezo wa kawaida wa sataranji tu.';

  @override
  String get cipherHelpBody2 =>
      'Ujumbe mfupi (takriban hadi herufi ~200) ndio wa kuaminika zaidi – kwa ujumbe mrefu zaidi, njia ya nasibu ubaoni inaweza kuisha mapema kwa shahmati/mkwamo na kisha hujaribiwa upya kiotomatiki.';

  @override
  String get cipherHelpWarning =>
      'Nenosiri likipotea = ujumbe umepotea milele. Hakuna urejeshaji wala chaguo la “umesahau nenosiri”.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Nenosiri ni fupi mno (angalau herufi $min).';
  }

  @override
  String get cipherMovesCopied => 'Nyendo zimenakiliwa';

  @override
  String get cipherEncodeIntro =>
      'Simba maandishi fiche kwa nenosiri – matokeo yanaonekana kama mchezo wa kawaida wa sataranji. Ujumbe mfupi (takriban hadi herufi ~200) hufanya kazi kwa uhakika zaidi: kwa ujumbe mrefu zaidi, njia ya nasibu ubaoni inaweza kuisha mapema kwa shahmati/mkwamo.';

  @override
  String get cipherMessageLabel => 'Ujumbe';

  @override
  String get passwordLabel => 'Nenosiri';

  @override
  String get cipherEncodeButton =>
      'Simba fiche na uonyeshe kama mchezo wa sataranji';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nusu-nyendo $count',
      one: 'nusu-nyendo 1',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Nakili nyendo';

  @override
  String get cipherPlayback => 'Uchezaji:';

  @override
  String cipherLengthOk(int length) {
    return 'Herufi $length – ndani ya kiwango cha kuaminika.';
  }

  @override
  String cipherLengthRisky(int length) {
    return 'Herufi $length – huenda ikafanya kazi, majaribio upya yanawezekana zaidi.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return 'Herufi $length – juu sana ya kiwango kinachopendekezwa.';
  }

  @override
  String get cipherNoValidMoves =>
      'Hakuna nyendo halali zilizopatikana kwenye ingizo.';

  @override
  String get cipherDecodeIntro =>
      'Bandika nyendo (kutoka kichupo cha Simba fiche) na nenosiri ili kupata ujumbe tena.';

  @override
  String get cipherPasteMovesLabel => 'Bandika nyendo';

  @override
  String get cipherDecodeButton => 'Fumbua ujumbe';

  @override
  String get cipherDecodedMessage => 'Ujumbe uliofumbuliwa:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Hatua $ply / $total';
  }

  @override
  String get cipherPause => 'Sitisha';

  @override
  String get cipherPlay => 'Cheza';

  @override
  String get cipherStopReset => 'Simamisha & weka upya';

  @override
  String get cipherSpeedFast => 'Haraka';

  @override
  String get cipherSpeedNormal => 'Kawaida';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Ujumbe ni mrefu mno kwa usimbaji wa kuona (kikomo: nusu-nyendo $limit). Tafadhali tumia ujumbe mfupi zaidi au nenosiri fupi zaidi.';
  }

  @override
  String get cipherErrorTerminal =>
      'Usimbaji ulifika kwenye nafasi ya mwisho (shahmati/mkwamo) katikati ya kusimba. Tafadhali badilisha ujumbe au nenosiri.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Hatua batili au isiyowezekana katika sehemu hii ya mfuatano: “$move”.';
  }

  @override
  String get cipherErrorUnknown => 'Hitilafu isiyojulikana wakati wa kusimba.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Nyendo nyingi mno kwa usimbaji wa kuona (kikomo: nusu-nyendo $limit).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Si mfuatano halali wa nyendo za usimbaji (kichwa hakipo au si sahihi).';

  @override
  String get cipherErrorCorrupt =>
      'Data ya usimbaji imeharibika (urefu haulingani na kichwa).';

  @override
  String get cipherErrorWrongPassword =>
      'Nenosiri si sahihi au data imeharibika.';

  @override
  String get connNotConnected => 'Bado haijaunganishwa';

  @override
  String get connDisconnected => 'Muunganisho umekatika';

  @override
  String connChatFriend(String text) {
    return 'Rafiki:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Mimi:  $text';
  }

  @override
  String get connNotDecryptable => '[haiwezi kufumbuliwa]';

  @override
  String get connConnectedE2e =>
      'Imeunganishwa & imesimbwa fiche mwisho hadi mwisho.';

  @override
  String get connConnectedNoKey => 'Imeunganishwa (hakuna ufunguo!).';

  @override
  String get connCreatingInvite => 'Inaunda mwaliko …';

  @override
  String get connInviteReady =>
      'Msimbo wa mwaliko uko tayari. Mtumie rafiki yako.';

  @override
  String get connConnecting => 'Inaunganisha …';

  @override
  String get connKeysExchanged => 'Funguo zimebadilishwa, inaunganisha …';

  @override
  String get connErrorAnswerInvalid => 'Hitilafu: msimbo wa jibu si halali';

  @override
  String get connCreatingAnswer => 'Inaunda jibu …';

  @override
  String get connAnswerReady =>
      'Msimbo wa jibu uko tayari. Mrudishie rafiki yako.';

  @override
  String get connErrorInviteInvalid => 'Hitilafu: msimbo wa mwaliko si halali';

  @override
  String get codeCopied => 'Msimbo umenakiliwa';

  @override
  String get connAbortedMismatch =>
      'Muunganisho umeghairiwa – msimbo wa usalama haukulingana.';

  @override
  String get connTitle => 'Unganisha mtandaoni (imesimbwa fiche)';

  @override
  String get connStartChess => 'ANZA SATARANJI';

  @override
  String get fingerprintCompareTitle => 'Linganisha msimbo wa usalama';

  @override
  String get fingerprintCompareBody =>
      'Msomee rafiki yako msimbo huu – ana kwa ana au kupitia njia tofauti na ile ya msimbo wa mwaliko. Ni pale tu pande zote mbili zinapoona msimbo uleule ndipo muunganisho uko salama dhidi ya mtu wa kati.';

  @override
  String get fingerprintNoMatch => 'HAULINGANI';

  @override
  String get fingerprintMatch => 'Unalingana';

  @override
  String get connRoleIntro =>
      'Mtu mmoja anaalika, mwingine anajiunga. Funguo husafiri ndani ya msimbo – kuanzia kupeana mkono, kila kitu kimesimbwa fiche mwisho hadi mwisho.';

  @override
  String get connInviteButton => 'Alika (unda msimbo)';

  @override
  String get connJoinButton => 'Jiunge (weka msimbo)';

  @override
  String get copyCode => 'Nakili msimbo';

  @override
  String get connCodeNetworkInfo =>
      'Msimbo huu pia una taarifa za mtandao (ikiwemo anwani za IP za ndani za kifaa chako) na unatumia seva ya umma ya Google STUN (stun.l.google.com) kuanzisha muunganisho – si ufunguo tu. Ushiriki tu na mtu unayetaka kweli kucheza naye.';

  @override
  String get connHostStep1 => '1. Mtumie rafiki yako msimbo huu wa mwaliko:';

  @override
  String get connHostStep2 => '2. Bandika hapa msimbo wa jibu wa rafiki yako:';

  @override
  String get connPasteAnswerHint => 'Bandika msimbo wa jibu …';

  @override
  String get connConnectButton => 'Unganisha';

  @override
  String get connGuestStep1 => '1. Bandika msimbo wa mwaliko wa rafiki yako:';

  @override
  String get connPasteInviteHint => 'Bandika msimbo wa mwaliko …';

  @override
  String get connCreateAnswerButton => 'Unda jibu';

  @override
  String get connGuestStep2 => '2. Mrudishie rafiki yako msimbo huu wa jibu:';

  @override
  String get connTestChat => 'Gumzo la majaribio lililosimbwa fiche:';

  @override
  String get messageHint => 'Ujumbe …';

  @override
  String get send => 'Tuma';

  @override
  String get connWireCiphertext =>
      'Hiki ndicho KWELI kilichopita kwenye mtandao (maandishi fiche):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Muunganisho umekatika: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Mpinzani wako amejitoa – umeshinda!';

  @override
  String get onlineConnectionLost => 'Muunganisho na mpinzani umepotea.';

  @override
  String get onlineResignQuestion => 'Ujitoe?';

  @override
  String get onlineResignConfirm =>
      'Je, kweli unataka kujitoa kwenye mchezo huu?';

  @override
  String get cancel => 'Ghairi';

  @override
  String get onlineResign => 'Jitoe';

  @override
  String get onlineYouResigned => 'Umejitoa.';

  @override
  String get back => 'Rudi';

  @override
  String get onlineCheckmateWin => 'Shahmati – umeshinda!';

  @override
  String get onlineCheckmateLose => 'Shahmati – umeshindwa.';

  @override
  String get onlineDrawResult => 'Sare.';

  @override
  String get onlineStatusConnectionLost => 'Muunganisho umepotea';

  @override
  String get onlineYourTurn => 'Zamu yako';

  @override
  String get onlineOpponentsTurn => 'Zamu ya mpinzani';

  @override
  String get onlineYourTurnCheck => 'Zamu yako  –  shah!';

  @override
  String get onlineOpponentsTurnCheck => 'Zamu ya mpinzani  –  shah!';

  @override
  String onlineTitle(String side) {
    return 'Sataranji mtandaoni ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Chumba cha faragha (ujumbe & faili)';

  @override
  String get onlineFooter =>
      'Mchezo uliosimbwa fiche – kila hatua husafiri ikiwa imesimbwa fiche mwisho hadi mwisho.';

  @override
  String get lineErrorFlood =>
      'upande mwingine unatuma mengi mno kwa wakati mmoja';

  @override
  String get lineErrorUndecryptable => 'ujumbe mmoja haukuweza kufumbuliwa';

  @override
  String get lineErrorSendFailed => 'kutuma kumeshindikana';

  @override
  String get roomErrorEvicted =>
      'Imeondolewa kwenye kumbukumbu (faili nyingi mno)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Herufi zisizozidi $max.';
  }

  @override
  String get roomErrorNotSent => 'Haijatumwa';

  @override
  String get roomErrorMaxFileSize => 'Isizidi MB 100 kwa kila faili.';

  @override
  String get roomErrorTooManyTransfers =>
      'Faili nyingi mno zinasafirishwa sasa hivi – tafadhali subiri hadi zifike.';

  @override
  String get roomErrorTransferAborted => 'Uhamishaji umekatizwa';

  @override
  String get roomErrorCancelled => 'Imeghairiwa';

  @override
  String get roomErrorCancelledBySender => 'Imeghairiwa na mtumaji';

  @override
  String get roomErrorWrongOrder => 'Sehemu ziko kwa mpangilio usio sahihi';

  @override
  String get roomErrorCorrupt => 'Data imeharibika';

  @override
  String get roomErrorWrongLength => 'Sehemu ina urefu usio sahihi';

  @override
  String get roomErrorTornOff => 'Uhamishaji umekatika';

  @override
  String get roomErrorIncomplete => 'Faili haijakamilika';

  @override
  String get roomErrorChecksum => 'Checksum si sahihi – faili imetupwa';

  @override
  String voiceFileName(String time) {
    return 'Ujumbe-wa-sauti-$time';
  }

  @override
  String get roomFriend => 'Rafiki';

  @override
  String get roomYou => 'Wewe';

  @override
  String get roomRecordingDiscarded => 'Rekodi imetupwa.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Muunganisho umepotea – rekodi imetupwa.';

  @override
  String get roomNoMicrophone =>
      'Hakuna maikrofoni: tafadhali ruhusu ufikiaji wa maikrofoni (kivinjari: aikoni ya kufuli kando ya anwani).';

  @override
  String get roomRecordingTooShort =>
      'Rekodi ni fupi mno au haisomeki – hakuna kilichotumwa.';

  @override
  String get roomVoiceNotSent => 'Ujumbe wa sauti haukutumwa.';

  @override
  String roomFileTooBig(String name) {
    return '$name: kubwa kuliko MB 100 – haikutumwa.';
  }

  @override
  String get roomFileNotSent => 'Faili haikutumwa.';

  @override
  String get roomFileUnreadable => 'Faili haikuweza kusomwa.';

  @override
  String get roomTitle => 'Chumba cha faragha';

  @override
  String get roomSubtitle => 'Imesimbwa fiche mwisho hadi mwisho · bila seva';

  @override
  String get roomSaveFailed => 'Haiwezekani kuhifadhi.';

  @override
  String get roomEmptyTitle => 'Ni ninyi wawili tu';

  @override
  String get roomEmptyBody =>
      'Ujumbe, picha, rekodi za sauti, PDF na video huenda moja kwa moja kutoka kifaa hadi kifaa – zimesimbwa fiche, bila seva, bila akaunti. Hakuna kinachohifadhiwa popote: mkifunga chumba, historia inatoweka.';

  @override
  String get roomSendFileTooltip => 'Tuma faili (picha, PDF, sauti, video …)';

  @override
  String get roomMessageHint => 'Ujumbe';

  @override
  String get roomRecordVoiceTooltip => 'Rekodi ujumbe wa sauti';

  @override
  String get roomDiscardRecordingTooltip => 'Tupa rekodi';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Inarekodi, dakika $minutes sekunde $seconds';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'Zimebaki sek $seconds';
  }

  @override
  String get roomRecordingRunning => 'Inarekodi …';

  @override
  String get roomSendVoiceTooltip => 'Tuma ujumbe wa sauti';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Faili $name, $size';
  }

  @override
  String get roomDelivered => 'imefika';

  @override
  String get roomSent => 'imetumwa';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Hifadhi';

  @override
  String get roomNoPreview =>
      'Hakuna onyesho la kukagua (picha ni kubwa mno au muundo haujulikani) – ihifadhi ili uione.';

  @override
  String get roomImageCannotShow => 'Picha haiwezi kuonyeshwa hapa';

  @override
  String get shareMessage =>
      'Honey Badger Chess – sataranji dhidi ya kompyuta, watu wawili kwenye kifaa kimoja, au mtandaoni moja kwa moja kati ya vifaa, bila akaunti:';

  @override
  String get shareOpenFailed =>
      'Haikuweza kufunguliwa – kunakili kiungo kunafanya kazi.';

  @override
  String get shareMenuUnavailable =>
      'Menyu ya kushiriki haipatikani – kunakili kiungo kunafanya kazi.';

  @override
  String get linkCopied => 'Kiungo kimenakiliwa';

  @override
  String get shareTitle => 'Shiriki Honey Badger Chess';

  @override
  String get shareIntro =>
      'Watumie marafiki programu – au waache wachanganue msimbo wa QR. Programu uliyochagua hufunguka tu unapogusa.';

  @override
  String get shareMoreApps => 'Programu zaidi (menyu ya kushiriki)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok na Telegram hazina kiungo chao cha kushiriki. Zinaonekana kwenye menyu ya kushiriki tu ikiwa zimesakinishwa kwenye kifaa.';

  @override
  String get copyLink => 'Nakili kiungo';

  @override
  String get shareQrHint =>
      'Changanua kwa kamera ya simu ili kufungua programu.\nMsimbo wa QR unaundwa kwenye kifaa chako.';

  @override
  String qrCodeSemantics(String data) {
    return 'Msimbo wa QR: $data';
  }

  @override
  String get getOnPhoneTitle => 'Ipate kwenye simu';

  @override
  String get getOnPhoneHint =>
      'Programu ya Android au kama programu kwenye iPhone';

  @override
  String get androidDownload => 'Pakua programu ya Android';

  @override
  String get androidInstallHelp =>
      'Fungua faili, kisha gusa “Sakinisha”. Android huuliza mara moja kama kivinjari kinaruhusiwa kusakinisha programu – hilo ni kawaida kwa programu kutoka nje ya Play Store. Bila akaunti, bila matangazo.';

  @override
  String get androidOld32bit => 'Simu ya zamani (biti 32)? Tumia toleo hili';

  @override
  String get allVersionsChecksums => 'Matoleo yote + checksum (SHA-256)';

  @override
  String get iosHeading => 'iPhone na iPad';

  @override
  String get iosInstallHelp =>
      'Fungua ukurasa huu katika Safari → aikoni ya Kushiriki (mraba wenye mshale) → “Add to Home Screen” (Ongeza kwenye Skrini ya Kwanza). Kisha programu itaanza kama programu ya kawaida, bila upau wa anwani.';

  @override
  String get noDownloadHeading => 'Bila kupakua (simu yoyote)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: menyu ⋮ → “Sakinisha programu” au “Ongeza kwenye Skrini ya kwanza”.';

  @override
  String get laptopToPhoneHeading => 'Kutoka kompyuta mpakato hadi simu';

  @override
  String get scanWithCamera => 'Changanua kwa kamera ya simu:';

  @override
  String qrToAppAddress(String url) {
    return 'Msimbo wa QR wa anwani ya programu $url';
  }

  @override
  String get legalTitle => 'Kisheria';

  @override
  String get legalPrivacy => 'Sera ya faragha';

  @override
  String get legalImprint => 'Taarifa za mtoa huduma (Impressum)';

  @override
  String get legalLicenses => 'Leseni za programu huria';

  @override
  String get legalGermanBinding =>
      'Maandishi haya yanapatikana kwa Kijerumani pekee. Toleo la Kijerumani ndilo linalofunga kisheria.';

  @override
  String get languageTitle => 'Lugha';

  @override
  String get languageDevice => 'Lugha ya kifaa';

  @override
  String get languageSearchHint => 'Tafuta lugha …';

  @override
  String get languageNoMatch => 'Hakuna lugha iliyopatikana';

  @override
  String get supportTitle => 'Saidia Honey Badger Chess';

  @override
  String get supportBody =>
      'Programu ni bure na haina matangazo. Michezo ya mtandaoni inaendeshwa moja kwa moja kati ya vifaa. Ikiwa bado ungependa kuacha kitu, unaweza kutoa mchango wa hiari kupitia PayPal:';

  @override
  String get copyFailedSelectLink =>
      'Haiwezekani kunakili – tafadhali chagua kiungo';

  @override
  String get startVsBadger => 'Cheza na Nyegere';

  @override
  String get startVsBadgerHint => 'Dhidi ya kompyuta · viwango 3';

  @override
  String get startTwoPlayers => 'Wachezaji wawili';

  @override
  String get startTwoPlayersHint => 'Kifaa kimoja, kwa zamu';

  @override
  String get startOnline => 'Mtandaoni – moja kwa moja';

  @override
  String get startOnlineHint =>
      'Bila seva wala akaunti, imesimbwa fiche mwisho hadi mwisho';

  @override
  String get startCipherHint => 'Ficha maandishi kama sataranji';

  @override
  String get startShare => 'Shiriki';

  @override
  String get startSupport => 'Saidia';

  @override
  String get themeDark => 'Giza';

  @override
  String get themeLight => 'Mwanga';

  @override
  String get soundOn => 'Sauti: Ndiyo';

  @override
  String get soundOff => 'Sauti: Hapana';

  @override
  String get startTagline =>
      'Sataranji yenye makali. Moja kwa moja kati ya vifaa.';

  @override
  String get logoSemantics => 'Nembo: nyegere mbele ya farasi wa sataranji';

  @override
  String updateTitel(String version) {
    return 'Toleo jipya $version linapatikana';
  }

  @override
  String get updateText =>
      'Kivinjari kinapakua faili. Kisha lifungue na uguse “Sakinisha”.';

  @override
  String get updateJetzt => 'Sasisha sasa';

  @override
  String get updateSpaeter => 'Baadaye';

  @override
  String get onlineWaitingPeer => 'Inasubiri programu ya mpinzani wako …';

  @override
  String get onlineStatusUpdateBoth => 'Nyote wawili sasisheni programu';

  @override
  String get onlineUpdateBothTitle => 'Matoleo tofauti ya programu';

  @override
  String get onlineUpdateBothBody =>
      'Programu nyingine ina toleo la zamani zaidi au jipya zaidi. Ili kuepuka hatua zisizo sahihi, mchezo hautachezwa. Nyote wawili sasisheni programu na muunganishe upya.';

  @override
  String get onlineDesync =>
      'Mbao mbili hazilingani tena. Mchezo umesitishwa ili kuepuka hatua zisizo sahihi.';

  @override
  String get onlineMoreActions => 'Vitendo zaidi';

  @override
  String get onlineOfferDraw => 'Pendekeza sare';

  @override
  String get onlineDrawOfferPending => 'Sare imependekezwa – inasubiri jibu …';

  @override
  String get onlineDrawOfferTitle => 'Pendekezo la sare';

  @override
  String get onlineDrawOfferBody =>
      'Mpinzani wako anapendekeza sare. Unakubali?';

  @override
  String get onlineAccept => 'Kubali';

  @override
  String get onlineDecline => 'Kataa';

  @override
  String get onlineDrawAgreed => 'Sare imekubaliwa.';

  @override
  String get onlineDrawDeclined => 'Pendekezo lako la sare limekataliwa.';

  @override
  String get onlineRequestUndo => 'Omba kurudisha hatua';

  @override
  String get onlineUndoPending => 'Ombi limetumwa – inasubiri jibu …';

  @override
  String get onlineUndoRequestTitle => 'Kurudisha hatua';

  @override
  String get onlineUndoRequestBody =>
      'Mpinzani wako anataka kurudisha hatua yake ya mwisho. Unakubali?';

  @override
  String get onlineUndoDone => 'Hatua imerudishwa.';

  @override
  String get onlineUndoDeclined => 'Ombi lako la kurudisha hatua limekataliwa.';

  @override
  String get onlineOfferExpired => 'Pendekezo halitumiki tena.';

  @override
  String get promotionTitle => 'Pandisha kuwa …';

  @override
  String get aiColorChoice => 'Chagua rangi';

  @override
  String get aiColorWhite => 'Cheza Nyeupe';

  @override
  String get aiColorBlack => 'Cheza Nyeusi';

  @override
  String get aiColorRandom => 'Rangi ya nasibu';

  @override
  String gameYouPlayBlack(String level) {
    return 'Unacheza Nyeusi (chini) · Kiwango: $level';
  }

  @override
  String get shareCode => 'Shiriki msimbo';

  @override
  String announceMove(String piece, String square) {
    return '$piece kwenda $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece – kukamata kwenye $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: kasri fupi';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: kasri ndefu';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, kupandishwa kuwa $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Shah!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Shahmati.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Mkwamo – sare.';
  }

  @override
  String get connHelpTitle => 'Jinsi ya kuunganisha';

  @override
  String get connHelpStep1 =>
      '1. Mtu mmoja anaalika na kumtumia mwenzake msimbo wa mwaliko, kwa mfano kupitia Shiriki au Nakili.';

  @override
  String get connHelpStep2 =>
      '2. Mtu mwingine anajiunga, anabandika msimbo na kurudisha msimbo wa jibu.';

  @override
  String get connHelpStep3 =>
      '3. Aliyealika anabandika msimbo wa jibu na kuunganisha.';

  @override
  String get connHelpStep4 =>
      '4. Nyote wawili linganisheni msimbo wa usalama, ikiwezekana kwa simu au ana kwa ana. Thibitisheni tu ikiwa unafanana.';

  @override
  String get connHelpNetwork =>
      'Vizuri kujua: Ili kuanzisha muunganisho, programu inatumia huduma ya STUN ya Google. Huduma hiyo huona anwani zenu za IP, lakini haioni hatua wala ujumbe. Katika baadhi ya mitandao (k.m. ya makampuni au ya simu) muunganisho haufaulu; hapo mara nyingi husaidia kutumia mtandao mwingine, kwa mfano Wi-Fi badala ya data ya simu.';

  @override
  String get close => 'Funga';
}
