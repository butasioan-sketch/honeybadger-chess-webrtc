// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Latvian (`lv`).
class AppLocalizationsLv extends AppLocalizations {
  AppLocalizationsLv([String locale = 'lv']) : super(locale);

  @override
  String get onboardingSkip => 'Izlaist';

  @override
  String get onboardingNext => 'Tālāk';

  @override
  String get onboardingStart => 'Aiziet!';

  @override
  String get onboarding1Title => 'Šahs ar zobiem';

  @override
  String get onboarding1Body =>
      'Spēlējiet pret Āpsi (datoru) vai divatā vienā ierīcē – plakaniski no augšas vai galda skatā.';

  @override
  String get onboarding2Title => 'Tieši no ierīces uz ierīci';

  @override
  String get onboarding2Body =>
      'Tiešsaistes partija un privātā istaba darbojas tieši starp divām ierīcēm (WebRTC, pilnīgi šifrēts) – bez servera, bez konta. Jūs apmaināties ar kodu un apstiprināt īsu drošības kodu. Pēc tam gājieni, ziņas, attēli, PDF, audio un video ceļo tikai starp jums abiem.';

  @override
  String get onboarding3Title => 'Slepena ziņa partijā';

  @override
  String get onboarding3Body =>
      'Ziņu ar paroli var pārvērst pavisam parastā šaha partijā – gājieni ir ziņa. Arī tā nav ziņapmaiņas lietotne: gājienu secība jums jānodod pašiem.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Baltie';

  @override
  String get sideBlack => 'Melnie';

  @override
  String get newGame => 'Jauna partija';

  @override
  String get backToMenu => 'Atpakaļ uz izvēlni';

  @override
  String get gameOverTitle => 'Partija beigusies';

  @override
  String checkmateWins(String winner) {
    return 'Mats! Uzvar $winner.';
  }

  @override
  String get resultStalemate => 'Pats – neizšķirts.';

  @override
  String get resultThreefold =>
      'Neizšķirts trīskārtējas pozīcijas atkārtošanās dēļ.';

  @override
  String get resultInsufficientMaterial =>
      'Neizšķirts – nepietiekams materiāls.';

  @override
  String get resultDraw => 'Neizšķirts.';

  @override
  String get statusCheckmate => 'Mats';

  @override
  String get statusDraw => 'Neizšķirts';

  @override
  String get statusComputerThinking => 'Dators domā …';

  @override
  String statusToMove(String side) {
    return 'Gājiens: $side';
  }

  @override
  String statusToMoveCheck(String side) {
    return 'Gājiens: $side  –  šahs!';
  }

  @override
  String get boardViewTop => 'Skats no augšas';

  @override
  String get boardViewTable => 'Galda skats';

  @override
  String get undoMove => 'Atsaukt gājienu';

  @override
  String get difficulty => 'Grūtība';

  @override
  String get difficultyEasy => 'Viegli';

  @override
  String get difficultyMedium => 'Vidēji';

  @override
  String get difficultyHard => 'Grūti';

  @override
  String gameYouPlayWhite(String level) {
    return 'Jūs spēlējat ar baltajiem (apakšā) · Līmenis: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Lokāla partija diviem spēlētājiem';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'baltais karalis',
      'queen': 'baltā dāma',
      'rook': 'baltais tornis',
      'bishop': 'baltais laidnis',
      'knight': 'baltais zirgs',
      'pawn': 'baltais bandinieks',
      'other': 'baltā figūra',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'melnais karalis',
      'queen': 'melnā dāma',
      'rook': 'melnais tornis',
      'bishop': 'melnais laidnis',
      'knight': 'melnais zirgs',
      'pawn': 'melnais bandinieks',
      'other': 'melnā figūra',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'tukšs';

  @override
  String get squareSelected => 'atlasīts';

  @override
  String get squareMovePossible => 'iespējams gājiens';

  @override
  String get squareCapturePossible => 'iespējams sist';

  @override
  String get squareLastMove => 'pēdējais gājiens';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Pagriezt galdiņu pa kreisi';

  @override
  String get boardRotateReset => 'Iztaisnot galdiņu';

  @override
  String get boardRotateRight => 'Pagriezt galdiņu pa labi';

  @override
  String get cipherTitle => 'Slepena ziņa';

  @override
  String get cipherHelpTooltip => 'Kas tas ir?';

  @override
  String get cipherTabEncode => 'Šifrēt';

  @override
  String get cipherTabDecode => 'Atšifrēt';

  @override
  String get cipherHelpTitle => 'Gājieni ir ziņa';

  @override
  String get cipherHelpBody1 =>
      'Šī nav ziņapmaiņas lietotne. Nav serveru, nav piegādes, nav kontaktu – tikai gājienu secība, ko jūs paši nokopējat un kaut kā nododat otrai personai (tērzēšanā, e-pastā, uz papīra lapiņas – kā vēlaties). Kas redz gājienus, nezinot paroli, redz tikai parastu šaha partiju.';

  @override
  String get cipherHelpBody2 =>
      'Īsas ziņas (aptuveni līdz ~200 rakstzīmēm) ir visdrošākās – garākām ziņām nejaušais ceļš pa galdiņu var priekšlaicīgi beigties ar matu/patu, un tad tiek automātiski mēģināts vēlreiz.';

  @override
  String get cipherHelpWarning =>
      'Pazaudēta parole = ziņa zudusi uz visiem laikiem. Nav atkopšanas un nav opcijas “Aizmirsu paroli”.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Parole ir par īsu (vismaz $min rakstzīmes).';
  }

  @override
  String get cipherMovesCopied => 'Gājieni nokopēti';

  @override
  String get cipherEncodeIntro =>
      'Šifrējiet tekstu ar paroli – rezultāts izskatās pēc parastas šaha partijas. Īsas ziņas (aptuveni līdz ~200 rakstzīmēm) darbojas visdrošāk: garākām ziņām nejaušais ceļš pa galdiņu var priekšlaicīgi beigties ar matu/patu.';

  @override
  String get cipherMessageLabel => 'Ziņa';

  @override
  String get passwordLabel => 'Parole';

  @override
  String get cipherEncodeButton => 'Šifrēt un rādīt kā šaha partiju';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pusgājieni',
      one: '$count pusgājiens',
      zero: '$count pusgājienu',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Kopēt gājienus';

  @override
  String get cipherPlayback => 'Atskaņošana:';

  @override
  String cipherLengthOk(int length) {
    return '$length rakstzīmes – drošajā diapazonā.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length rakstzīmes – var izdoties, atkārtojumi kļūst ticamāki.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length rakstzīmes – krietni virs ieteicamā diapazona.';
  }

  @override
  String get cipherNoValidMoves => 'Ievadē nav atrasts neviens derīgs gājiens.';

  @override
  String get cipherDecodeIntro =>
      'Ielīmējiet gājienus (no cilnes “Šifrēt”) un paroli, lai atgūtu ziņu.';

  @override
  String get cipherPasteMovesLabel => 'Ielīmēt gājienus';

  @override
  String get cipherDecodeButton => 'Atšifrēt ziņu';

  @override
  String get cipherDecodedMessage => 'Atšifrētā ziņa:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Gājiens $ply / $total';
  }

  @override
  String get cipherPause => 'Pauze';

  @override
  String get cipherPlay => 'Atskaņot';

  @override
  String get cipherStopReset => 'Apturēt un atiestatīt';

  @override
  String get cipherSpeedFast => 'Ātri';

  @override
  String get cipherSpeedNormal => 'Parasti';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Ziņa ir par garu vizuālajam šifram (ierobežojums: $limit pusgājieni). Lūdzu, izmantojiet īsāku ziņu vai īsāku paroli.';
  }

  @override
  String get cipherErrorTerminal =>
      'Šifrēšanas vidū šifrs nonāca beigu pozīcijā (mats/pats). Lūdzu, mainiet ziņu vai paroli.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Nederīgs vai šajā secības vietā neiespējams gājiens: “$move”.';
  }

  @override
  String get cipherErrorUnknown => 'Nezināma kļūda šifrēšanas laikā.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Par daudz gājienu vizuālajam šifram (ierobežojums: $limit pusgājieni).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Nav derīga šifra gājienu secība (galvene trūkst vai ir nepareiza).';

  @override
  String get cipherErrorCorrupt =>
      'Bojāti šifra dati (garums neatbilst galvenei).';

  @override
  String get cipherErrorWrongPassword => 'Nepareiza parole vai bojāti dati.';

  @override
  String get connNotConnected => 'Vēl nav savienots';

  @override
  String get connDisconnected => 'Savienojums zudis';

  @override
  String connChatFriend(String text) {
    return 'Draugs:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Es:  $text';
  }

  @override
  String get connNotDecryptable => '[nevar atšifrēt]';

  @override
  String get connConnectedE2e => 'Savienots un pilnīgi šifrēts.';

  @override
  String get connConnectedNoKey => 'Savienots (bez atslēgas!).';

  @override
  String get connCreatingInvite => 'Veido uzaicinājumu …';

  @override
  String get connInviteReady =>
      'Uzaicinājuma kods gatavs. Nosūtiet to draugam.';

  @override
  String get connConnecting => 'Savieno …';

  @override
  String get connKeysExchanged => 'Atslēgas apmainītas, savieno …';

  @override
  String get connErrorAnswerInvalid => 'Kļūda: atbildes kods nav derīgs';

  @override
  String get connCreatingAnswer => 'Veido atbildi …';

  @override
  String get connAnswerReady => 'Atbildes kods gatavs. Nosūtiet to atpakaļ.';

  @override
  String get connErrorInviteInvalid => 'Kļūda: uzaicinājuma kods nav derīgs';

  @override
  String get codeCopied => 'Kods nokopēts';

  @override
  String get connAbortedMismatch =>
      'Savienojums atcelts – drošības kods nesakrita.';

  @override
  String get connTitle => 'Savienot tiešsaistē (šifrēti)';

  @override
  String get connStartChess => 'SĀKT ŠAHU';

  @override
  String get fingerprintCompareTitle => 'Salīdziniet drošības kodu';

  @override
  String get fingerprintCompareBody =>
      'Nolasiet šo kodu draugam – klātienē vai pa citu kanālu, nevis to, pa kuru sūtījāt uzaicinājuma kodu. Tikai tad, ja abas puses redz vienu un to pašu kodu, savienojums ir drošs pret starpnieka uzbrukumu (man-in-the-middle).';

  @override
  String get fingerprintNoMatch => 'NESAKRĪT';

  @override
  String get fingerprintMatch => 'Sakrīt';

  @override
  String get connRoleIntro =>
      'Viena persona uzaicina, otra pievienojas. Atslēgas ceļo kodā – no rokasspiediena brīža viss ir pilnīgi šifrēts.';

  @override
  String get connInviteButton => 'Uzaicināt (izveidot kodu)';

  @override
  String get connJoinButton => 'Pievienoties (ievadīt kodu)';

  @override
  String get copyCode => 'Kopēt kodu';

  @override
  String get connCodeNetworkInfo =>
      'Šajā kodā ir arī tīkla informācija (tostarp jūsu ierīces lokālās IP adreses), un savienojuma izveidei tiek izmantots publisks Google STUN serveris (stun.l.google.com) – ne tikai atslēga. Kopīgojiet to tikai ar personu, ar kuru tiešām vēlaties spēlēt.';

  @override
  String get connHostStep1 => '1. Nosūtiet šo uzaicinājuma kodu draugam:';

  @override
  String get connHostStep2 => '2. Ielīmējiet šeit drauga atbildes kodu:';

  @override
  String get connPasteAnswerHint => 'Ielīmējiet atbildes kodu …';

  @override
  String get connConnectButton => 'Savienot';

  @override
  String get connGuestStep1 => '1. Ielīmējiet drauga uzaicinājuma kodu:';

  @override
  String get connPasteInviteHint => 'Ielīmējiet uzaicinājuma kodu …';

  @override
  String get connCreateAnswerButton => 'Izveidot atbildi';

  @override
  String get connGuestStep2 => '2. Nosūtiet šo atbildes kodu atpakaļ draugam:';

  @override
  String get connTestChat => 'Šifrēta testa tērzēšana:';

  @override
  String get messageHint => 'Ziņa …';

  @override
  String get send => 'Sūtīt';

  @override
  String get connWireCiphertext =>
      'Lūk, kas PATIESĪBĀ tika pārraidīts pa līniju (šifrteksts):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Savienojums pārtraukts: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Pretinieks padevās – jūs uzvarējāt!';

  @override
  String get onlineConnectionLost => 'Savienojums ar pretinieku zudis.';

  @override
  String get onlineResignQuestion => 'Padoties?';

  @override
  String get onlineResignConfirm => 'Vai tiešām vēlaties padoties?';

  @override
  String get cancel => 'Atcelt';

  @override
  String get onlineResign => 'Padoties';

  @override
  String get onlineYouResigned => 'Jūs padevāties.';

  @override
  String get back => 'Atpakaļ';

  @override
  String get onlineCheckmateWin => 'Mats – jūs uzvarējāt!';

  @override
  String get onlineCheckmateLose => 'Mats – jūs zaudējāt.';

  @override
  String get onlineDrawResult => 'Neizšķirts.';

  @override
  String get onlineStatusConnectionLost => 'Savienojums zudis';

  @override
  String get onlineYourTurn => 'Jūsu gājiens';

  @override
  String get onlineOpponentsTurn => 'Pretinieka gājiens';

  @override
  String get onlineYourTurnCheck => 'Jūsu gājiens  –  šahs!';

  @override
  String get onlineOpponentsTurnCheck => 'Pretinieka gājiens  –  šahs!';

  @override
  String onlineTitle(String side) {
    return 'Tiešsaistes šahs ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Privātā istaba (ziņas un faili)';

  @override
  String get onlineFooter =>
      'Šifrēta partija – katrs gājiens pa līniju ceļo pilnīgi šifrēts.';

  @override
  String get lineErrorFlood => 'otra puse vienlaikus sūta pārāk daudz';

  @override
  String get lineErrorUndecryptable => 'ziņu neizdevās atšifrēt';

  @override
  String get lineErrorSendFailed => 'sūtīšana neizdevās';

  @override
  String get roomErrorEvicted => 'Noņemts no atmiņas (pārāk daudz failu)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Ne vairāk kā $max rakstzīmes.';
  }

  @override
  String get roomErrorNotSent => 'Nav nosūtīts';

  @override
  String get roomErrorMaxFileSize => 'Ne vairāk kā 100 MB vienam failam.';

  @override
  String get roomErrorTooManyTransfers =>
      'Pašlaik tiek pārsūtīts pārāk daudz failu – lūdzu, uzgaidiet, līdz tie pienāk.';

  @override
  String get roomErrorTransferAborted => 'Pārsūtīšana pārtraukta';

  @override
  String get roomErrorCancelled => 'Atcelts';

  @override
  String get roomErrorCancelledBySender => 'Atcēla sūtītājs';

  @override
  String get roomErrorWrongOrder => 'Daļas nepareizā secībā';

  @override
  String get roomErrorCorrupt => 'Bojāti dati';

  @override
  String get roomErrorWrongLength => 'Daļai ir nepareizs garums';

  @override
  String get roomErrorTornOff => 'Pārsūtīšana pārrauta';

  @override
  String get roomErrorIncomplete => 'Fails nav pilnīgs';

  @override
  String get roomErrorChecksum => 'Nepareiza kontrolsumma – fails atmests';

  @override
  String voiceFileName(String time) {
    return 'Balss-ziņa-$time';
  }

  @override
  String get roomFriend => 'Draugs';

  @override
  String get roomYou => 'Jūs';

  @override
  String get roomRecordingDiscarded => 'Ieraksts atmests.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Savienojuma vairs nav – ieraksts atmests.';

  @override
  String get roomNoMicrophone =>
      'Nav mikrofona: lūdzu, atļaujiet piekļuvi mikrofonam (pārlūkā: slēdzenes ikona blakus adresei).';

  @override
  String get roomRecordingTooShort =>
      'Ieraksts ir par īsu vai nav nolasāms – nekas nav nosūtīts.';

  @override
  String get roomVoiceNotSent => 'Balss ziņa nav nosūtīta.';

  @override
  String roomFileTooBig(String name) {
    return '$name: lielāks par 100 MB – nav nosūtīts.';
  }

  @override
  String get roomFileNotSent => 'Fails nav nosūtīts.';

  @override
  String get roomFileUnreadable => 'Failu nevarēja nolasīt.';

  @override
  String get roomTitle => 'Privātā istaba';

  @override
  String get roomSubtitle => 'Pilnīgi šifrēts · bez servera';

  @override
  String get roomSaveFailed => 'Saglabāt nav iespējams.';

  @override
  String get roomEmptyTitle => 'Tikai jūs divi';

  @override
  String get roomEmptyBody =>
      'Ziņas, attēli, balss ieraksti, PDF un video ceļo tieši no ierīces uz ierīci – šifrēti, bez servera, bez konta. Nekas netiek nekur saglabāts: tiklīdz aizverat istabu, vēsture pazūd.';

  @override
  String get roomSendFileTooltip => 'Sūtīt failu (attēlu, PDF, audio, video …)';

  @override
  String get roomMessageHint => 'Ziņa';

  @override
  String get roomRecordVoiceTooltip => 'Ierakstīt balss ziņu';

  @override
  String get roomDiscardRecordingTooltip => 'Atmest ierakstu';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Ieraksta, $minutes min $seconds s';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'atlikušas $seconds s';
  }

  @override
  String get roomRecordingRunning => 'Ieraksta …';

  @override
  String get roomSendVoiceTooltip => 'Sūtīt balss ziņu';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Fails $name, $size';
  }

  @override
  String get roomDelivered => 'piegādāts';

  @override
  String get roomSent => 'nosūtīts';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Saglabāt';

  @override
  String get roomNoPreview =>
      'Nav priekšskatījuma (attēls par lielu vai formāts nezināms) – saglabājiet, lai apskatītu.';

  @override
  String get roomImageCannotShow => 'Attēlu šeit nevar parādīt';

  @override
  String get shareMessage =>
      'Honey Badger Chess – šahs pret datoru, divatā vienā ierīcē vai tiešsaistē tieši no ierīces uz ierīci, bez konta:';

  @override
  String get shareOpenFailed => 'Neizdevās atvērt – saiti var nokopēt.';

  @override
  String get shareMenuUnavailable =>
      'Kopīgošanas izvēlne nav pieejama – saiti var nokopēt.';

  @override
  String get linkCopied => 'Saite nokopēta';

  @override
  String get shareTitle => 'Kopīgot Honey Badger Chess';

  @override
  String get shareIntro =>
      'Nosūtiet lietotni draugiem – vai ļaujiet viņiem noskenēt QR kodu. Izvēlētā lietotne atveras tikai tad, kad pieskaraties.';

  @override
  String get shareMoreApps => 'Citas lietotnes (kopīgošanas izvēlne)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok un Telegram nav savas kopīgošanas saites. Kopīgošanas izvēlnē tās parādās tikai tad, ja ir instalētas ierīcē.';

  @override
  String get copyLink => 'Kopēt saiti';

  @override
  String get shareQrHint =>
      'Noskenējiet ar tālruņa kameru, lai atvērtu lietotni.\nQR kods tiek izveidots jūsu ierīcē.';

  @override
  String qrCodeSemantics(String data) {
    return 'QR kods: $data';
  }

  @override
  String get getOnPhoneTitle => 'Uz savu tālruni';

  @override
  String get getOnPhoneHint => 'Android lietotne vai lietotne iPhone';

  @override
  String get androidDownload => 'Lejupielādēt Android lietotni';

  @override
  String get androidInstallHelp =>
      'Atveriet failu un pieskarieties “Instalēt”. Android vienreiz jautās, vai pārlūks drīkst instalēt lietotnes – tas ir normāli lietotnēm ārpus Play Store. Bez konta, bez reklāmām.';

  @override
  String get androidOld32bit =>
      'Vecāks tālrunis (32 bitu)? Izmantojiet šo versiju';

  @override
  String get allVersionsChecksums => 'Visas versijas + kontrolsummas (SHA-256)';

  @override
  String get iosHeading => 'iPhone & iPad';

  @override
  String get iosInstallHelp =>
      'Atveriet šo lapu Safari → kopīgošanas ikona (kvadrāts ar bultiņu) → “Pievienot sākuma ekrānam”. Pēc tam lietotne startē kā parasta lietotne, bez adreses joslas.';

  @override
  String get noDownloadHeading => 'Bez lejupielādes (jebkurš tālrunis)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: izvēlne ⋮ → “Instalēt lietotni” vai “Pievienot sākuma ekrānam”.';

  @override
  String get laptopToPhoneHeading => 'No klēpjdatora uz tālruni';

  @override
  String get scanWithCamera => 'Noskenējiet ar tālruņa kameru:';

  @override
  String qrToAppAddress(String url) {
    return 'Lietotnes adreses QR kods $url';
  }

  @override
  String get legalTitle => 'Juridiski';

  @override
  String get legalPrivacy => 'Privātuma politika';

  @override
  String get legalImprint => 'Pakalpojuma sniedzējs (Impressum)';

  @override
  String get legalLicenses => 'Atvērtā koda licences';

  @override
  String get legalGermanBinding =>
      'Šis teksts ir pieejams tikai vācu valodā. Juridiski saistoša ir vāciskā versija.';

  @override
  String get languageTitle => 'Valoda';

  @override
  String get languageDevice => 'Ierīces valoda';

  @override
  String get languageSearchHint => 'Meklēt valodu …';

  @override
  String get languageNoMatch => 'Valoda nav atrasta';

  @override
  String get supportTitle => 'Atbalstiet Honey Badger Chess';

  @override
  String get supportBody =>
      'Lietotne ir bezmaksas un bez reklāmām. Tiešsaistes partijas notiek tieši starp ierīcēm. Ja tomēr vēlaties ko atstāt, varat ziedot brīvprātīgi ar PayPal:';

  @override
  String get copyFailedSelectLink =>
      'Nokopēt nav iespējams – lūdzu, atlasiet saiti';

  @override
  String get startVsBadger => 'Pret Āpsi';

  @override
  String get startVsBadgerHint => 'Pret datoru · 3 līmeņi';

  @override
  String get startTwoPlayers => 'Divi spēlētāji';

  @override
  String get startTwoPlayersHint => 'Viena ierīce, pārmaiņus';

  @override
  String get startOnline => 'Tiešsaistē – tieši';

  @override
  String get startOnlineHint => 'Bez servera un konta, pilnīgi šifrēts';

  @override
  String get startCipherHint => 'Paslēpt tekstu šaha partijā';

  @override
  String get startShare => 'Kopīgot';

  @override
  String get startSupport => 'Atbalstīt';

  @override
  String get themeDark => 'Tumšs';

  @override
  String get themeLight => 'Gaišs';

  @override
  String get soundOn => 'Ar skaņu';

  @override
  String get soundOff => 'Bez skaņas';

  @override
  String get startTagline => 'Šahs ar zobiem. Tieši no ierīces uz ierīci.';

  @override
  String get logoSemantics => 'Logotips: medus āpsis šaha zirga priekšā';

  @override
  String updateTitel(String version) {
    return 'Pieejama jauna versija $version';
  }

  @override
  String get updateText =>
      'Pārlūks lejupielādē failu. Pēc tam atveriet to un pieskarieties “Instalēt”.';

  @override
  String get updateJetzt => 'Atjaunināt tagad';

  @override
  String get updateSpaeter => 'Vēlāk';

  @override
  String get onlineWaitingPeer => 'Gaida pretinieka lietotni …';

  @override
  String get onlineStatusUpdateBoth => 'Abiem jāatjaunina lietotne';

  @override
  String get onlineUpdateBothTitle => 'Dažādas lietotnes versijas';

  @override
  String get onlineUpdateBothBody =>
      'Otrai lietotnei ir vecāka vai jaunāka versija. Lai nerastos nepareizi gājieni, partija netiek spēlēta. Abiem jāatjaunina lietotne un jāizveido savienojums no jauna.';

  @override
  String get onlineDesync =>
      'Abi galdiņi vairs nesakrīt. Partija tika beigta, lai nerastos nepareizi gājieni.';

  @override
  String get onlineMoreActions => 'Citas darbības';

  @override
  String get onlineOfferDraw => 'Piedāvāt neizšķirtu';

  @override
  String get onlineDrawOfferPending => 'Piedāvāts neizšķirts – gaida atbildi …';

  @override
  String get onlineDrawOfferTitle => 'Neizšķirta piedāvājums';

  @override
  String get onlineDrawOfferBody => 'Pretinieks piedāvā neizšķirtu. Pieņemt?';

  @override
  String get onlineAccept => 'Pieņemt';

  @override
  String get onlineDecline => 'Noraidīt';

  @override
  String get onlineDrawAgreed => 'Vienojāties par neizšķirtu.';

  @override
  String get onlineDrawDeclined =>
      'Jūsu neizšķirta piedāvājums tika noraidīts.';

  @override
  String get onlineRequestUndo => 'Lūgt atsaukt gājienu';

  @override
  String get onlineUndoPending => 'Lūgums nosūtīts – gaida atbildi …';

  @override
  String get onlineUndoRequestTitle => 'Gājiena atsaukšana';

  @override
  String get onlineUndoRequestBody =>
      'Pretinieks vēlas atsaukt savu pēdējo gājienu. Piekrītat?';

  @override
  String get onlineUndoDone => 'Gājiens atsaukts.';

  @override
  String get onlineUndoDeclined =>
      'Jūsu lūgums atsaukt gājienu tika noraidīts.';

  @override
  String get onlineOfferExpired => 'Piedāvājums vairs nav spēkā.';

  @override
  String get promotionTitle => 'Bandinieka pārvēršana …';

  @override
  String get aiColorChoice => 'Izvēlēties krāsu';

  @override
  String get aiColorWhite => 'Spēlēt ar baltajiem';

  @override
  String get aiColorBlack => 'Spēlēt ar melnajiem';

  @override
  String get aiColorRandom => 'Nejauša krāsa';

  @override
  String gameYouPlayBlack(String level) {
    return 'Jūs spēlējat ar melnajiem (apakšā) · Līmenis: $level';
  }

  @override
  String get shareCode => 'Kopīgot kodu';

  @override
  String announceMove(String piece, String square) {
    return '$piece uz $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece ņem lauciņā $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: īsā rokāde';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: garā rokāde';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, pārvēršana: $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Šahs!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Mats.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Pats – neizšķirts.';
  }

  @override
  String get connHelpTitle => 'Kā izveidot savienojumu';

  @override
  String get connHelpStep1 =>
      '1. Viena persona uzaicina un nosūta savu uzaicinājuma kodu otrai, piemēram, ar Kopīgot vai Kopēt.';

  @override
  String get connHelpStep2 =>
      '2. Otra persona pievienojas, ielīmē kodu un nosūta atpakaļ atbildes kodu.';

  @override
  String get connHelpStep3 =>
      '3. Uzaicinātājs ielīmē atbildes kodu un izveido savienojumu.';

  @override
  String get connHelpStep4 =>
      '4. Abi salīdziniet drošības kodu, vislabāk pa tālruni vai klātienē. Apstipriniet tikai tad, ja tas sakrīt.';

  @override
  String get connHelpNetwork =>
      'Der zināt: savienojuma izveidei lietotne izmanto Google STUN pakalpojumu. Tas redz jūsu IP adreses, bet ne gājienus vai ziņas. Dažos tīklos (piem., uzņēmumu vai mobilajos tīklos) savienojums neizdodas; tad bieži palīdz cits tīkls, piemēram, Wi-Fi mobilo datu vietā.';

  @override
  String get close => 'Aizvērt';
}
