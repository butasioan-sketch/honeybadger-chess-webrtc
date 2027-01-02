// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Lithuanian (`lt`).
class AppLocalizationsLt extends AppLocalizations {
  AppLocalizationsLt([String locale = 'lt']) : super(locale);

  @override
  String get onboardingSkip => 'Praleisti';

  @override
  String get onboardingNext => 'Toliau';

  @override
  String get onboardingStart => 'Pirmyn!';

  @override
  String get onboarding1Title => 'Šachmatai su dantimis';

  @override
  String get onboarding1Body =>
      'Žaiskite su Barsuku (kompiuteriu) arba dviese viename įrenginyje – plokščiai iš viršaus arba stalo vaizde.';

  @override
  String get onboarding2Title => 'Iš įrenginio į įrenginį';

  @override
  String get onboarding2Body =>
      'Internetinė partija ir privatus kambarys veikia tiesiogiai tarp dviejų įrenginių (WebRTC, visapusiškai šifruojama) – be serverio, be paskyros. Jūs apsikeičiate kodu ir patvirtinate trumpą saugos kodą. Tada ėjimai, žinutės, paveikslėliai, PDF, garso įrašai ir vaizdo įrašai keliauja tik tarp jūsų dviejų.';

  @override
  String get onboarding3Title => 'Slapta žinutė partijoje';

  @override
  String get onboarding3Body =>
      'Žinutę su slaptažodžiu galima paversti visiškai įprasta šachmatų partija – ėjimai ir yra žinutė. Tai irgi ne pokalbių programa: ėjimų seką turite perduoti patys.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Baltieji';

  @override
  String get sideBlack => 'Juodieji';

  @override
  String get newGame => 'Nauja partija';

  @override
  String get backToMenu => 'Atgal į meniu';

  @override
  String get gameOverTitle => 'Partija baigta';

  @override
  String checkmateWins(String winner) {
    return 'Matas! Laimi $winner.';
  }

  @override
  String get resultStalemate => 'Patas – lygiosios.';

  @override
  String get resultThreefold =>
      'Lygiosios dėl trigubo pozicijos pasikartojimo.';

  @override
  String get resultInsufficientMaterial =>
      'Lygiosios – nepakanka figūrų matui.';

  @override
  String get resultDraw => 'Lygiosios.';

  @override
  String get statusCheckmate => 'Matas';

  @override
  String get statusDraw => 'Lygiosios';

  @override
  String get statusComputerThinking => 'Kompiuteris galvoja …';

  @override
  String statusToMove(String side) {
    return 'Ėjimas: $side';
  }

  @override
  String statusToMoveCheck(String side) {
    return 'Ėjimas: $side  –  šachas!';
  }

  @override
  String get boardViewTop => 'Vaizdas iš viršaus';

  @override
  String get boardViewTable => 'Stalo vaizdas';

  @override
  String get undoMove => 'Atšaukti ėjimą';

  @override
  String get difficulty => 'Sunkumas';

  @override
  String get difficultyEasy => 'Lengvas';

  @override
  String get difficultyMedium => 'Vidutinis';

  @override
  String get difficultyHard => 'Sunkus';

  @override
  String gameYouPlayWhite(String level) {
    return 'Žaidžiate baltaisiais (apačioje) · Lygis: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Vietinė partija dviem žaidėjams';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'baltasis karalius',
      'queen': 'baltoji valdovė',
      'rook': 'baltasis bokštas',
      'bishop': 'baltasis rikis',
      'knight': 'baltasis žirgas',
      'pawn': 'baltasis pėstininkas',
      'other': 'baltoji figūra',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'juodasis karalius',
      'queen': 'juodoji valdovė',
      'rook': 'juodasis bokštas',
      'bishop': 'juodasis rikis',
      'knight': 'juodasis žirgas',
      'pawn': 'juodasis pėstininkas',
      'other': 'juodoji figūra',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'tuščias';

  @override
  String get squareSelected => 'pasirinkta';

  @override
  String get squareMovePossible => 'galimas ėjimas';

  @override
  String get squareCapturePossible => 'galima kirsti';

  @override
  String get squareLastMove => 'paskutinis ėjimas';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Pasukti lentą į kairę';

  @override
  String get boardRotateReset => 'Ištiesinti lentą';

  @override
  String get boardRotateRight => 'Pasukti lentą į dešinę';

  @override
  String get cipherTitle => 'Slapta žinutė';

  @override
  String get cipherHelpTooltip => 'Kas tai?';

  @override
  String get cipherTabEncode => 'Šifruoti';

  @override
  String get cipherTabDecode => 'Iššifruoti';

  @override
  String get cipherHelpTitle => 'Ėjimai ir yra žinutė';

  @override
  String get cipherHelpBody1 =>
      'Tai ne pokalbių programa. Nėra serverių, pristatymo, kontaktų – tik ėjimų seka, kurią nukopijuojate patys ir kaip nors perduodate kitam asmeniui (pokalbiu, el. paštu, ant popieriaus lapelio – kaip norite). Kas mato ėjimus nežinodamas slaptažodžio, mato tik įprastą šachmatų partiją.';

  @override
  String get cipherHelpBody2 =>
      'Patikimiausia šifruoti trumpas žinutes (maždaug iki 200 simbolių) – šifruojant ilgesnes žinutes, atsitiktinė ėjimų seka gali per anksti baigtis matu arba patu. Tada automatiškai bandoma iš naujo.';

  @override
  String get cipherHelpWarning =>
      'Pamestas slaptažodis = žinutė prarasta visam laikui. Nėra atkūrimo ir nėra parinkties „Pamiršau slaptažodį“.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Slaptažodis per trumpas (bent $min simbolių).';
  }

  @override
  String get cipherMovesCopied => 'Ėjimai nukopijuoti';

  @override
  String get cipherEncodeIntro =>
      'Užšifruokite tekstą slaptažodžiu – rezultatas atrodo kaip įprasta šachmatų partija. Patikimiausia šifruoti trumpas žinutes (maždaug iki 200 simbolių): šifruojant ilgesnes žinutes, atsitiktinė ėjimų seka gali per anksti baigtis matu arba patu.';

  @override
  String get cipherMessageLabel => 'Žinutė';

  @override
  String get passwordLabel => 'Slaptažodis';

  @override
  String get cipherEncodeButton => 'Šifruoti ir rodyti kaip partiją';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pusėjimių',
      many: '$count pusėjimio',
      few: '$count pusėjimiai',
      one: '$count pusėjimis',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Kopijuoti ėjimus';

  @override
  String get cipherPlayback => 'Peržiūra:';

  @override
  String cipherLengthOk(int length) {
    return '$length simb. – patikimame intervale.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length simb. – gali pavykti, pakartojimai tampa tikėtinesni.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length simb. – gerokai viršija rekomenduojamą intervalą.';
  }

  @override
  String get cipherNoValidMoves => 'Įvestyje nerasta tinkamų ėjimų.';

  @override
  String get cipherDecodeIntro =>
      'Įklijuokite ėjimus (iš skirtuko „Šifruoti“) ir slaptažodį, kad atgautumėte žinutę.';

  @override
  String get cipherPasteMovesLabel => 'Įklijuoti ėjimus';

  @override
  String get cipherDecodeButton => 'Iššifruoti žinutę';

  @override
  String get cipherDecodedMessage => 'Iššifruota žinutė:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Ėjimas $ply / $total';
  }

  @override
  String get cipherPause => 'Pristabdyti';

  @override
  String get cipherPlay => 'Leisti';

  @override
  String get cipherStopReset => 'Sustabdyti ir atstatyti';

  @override
  String get cipherSpeedFast => 'Greitai';

  @override
  String get cipherSpeedNormal => 'Įprastai';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Žinutė per ilga vaizdiniam šifrui (riba: $limit pusėjimių). Naudokite trumpesnę žinutę arba trumpesnį slaptažodį.';
  }

  @override
  String get cipherErrorTerminal =>
      'Šifravimo viduryje šifras pasiekė galutinę poziciją (matą/patą). Pakeiskite žinutę arba slaptažodį.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Netinkamas arba šioje sekos vietoje neįmanomas ėjimas: „$move“.';
  }

  @override
  String get cipherErrorUnknown => 'Nežinoma klaida šifruojant.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Per daug ėjimų vaizdiniam šifrui (riba: $limit pusėjimių).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Tai netinkama šifro ėjimų seka (antraštės nėra arba ji neteisinga).';

  @override
  String get cipherErrorCorrupt =>
      'Sugadinti šifro duomenys (ilgis neatitinka antraštės).';

  @override
  String get cipherErrorWrongPassword =>
      'Neteisingas slaptažodis arba sugadinti duomenys.';

  @override
  String get connNotConnected => 'Dar neprisijungta';

  @override
  String get connDisconnected => 'Ryšys nutrūko';

  @override
  String connChatFriend(String text) {
    return 'Draugas:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Aš:  $text';
  }

  @override
  String get connNotDecryptable => '[nepavyksta iššifruoti]';

  @override
  String get connConnectedE2e => 'Prisijungta ir visapusiškai šifruojama.';

  @override
  String get connConnectedNoKey => 'Prisijungta (be rakto!).';

  @override
  String get connCreatingInvite => 'Kuriamas kvietimas …';

  @override
  String get connInviteReady =>
      'Kvietimo kodas paruoštas. Nusiųskite jį draugui.';

  @override
  String get connConnecting => 'Jungiamasi …';

  @override
  String get connKeysExchanged => 'Raktais apsikeista, jungiamasi …';

  @override
  String get connErrorAnswerInvalid => 'Klaida: netinkamas atsakymo kodas';

  @override
  String get connCreatingAnswer => 'Kuriamas atsakymas …';

  @override
  String get connAnswerReady =>
      'Atsakymo kodas paruoštas. Nusiųskite jį atgal.';

  @override
  String get connErrorInviteInvalid => 'Klaida: netinkamas kvietimo kodas';

  @override
  String get codeCopied => 'Kodas nukopijuotas';

  @override
  String get connAbortedMismatch => 'Ryšys atšauktas – saugos kodas nesutapo.';

  @override
  String get connTitle => 'Prisijungti internetu (šifruota)';

  @override
  String get connStartChess => 'PRADĖTI ŠACHMATUS';

  @override
  String get fingerprintCompareTitle => 'Palyginkite saugos kodą';

  @override
  String get fingerprintCompareBody =>
      'Perskaitykite šį kodą draugui – asmeniškai arba kitu kanalu nei kvietimo kodą. Tik jei abi pusės mato tą patį kodą, ryšys apsaugotas nuo tarpininko atakos (man-in-the-middle).';

  @override
  String get fingerprintNoMatch => 'NESUTAMPA';

  @override
  String get fingerprintMatch => 'Sutampa';

  @override
  String get connRoleIntro =>
      'Vienas asmuo kviečia, kitas prisijungia. Raktai keliauja kode – nuo rankos paspaudimo viskas šifruojama visapusiškai.';

  @override
  String get connInviteButton => 'Pakviesti (sukurti kodą)';

  @override
  String get connJoinButton => 'Prisijungti (įvesti kodą)';

  @override
  String get copyCode => 'Kopijuoti kodą';

  @override
  String get connCodeNetworkInfo =>
      'Šiame kode yra ir tinklo informacija (be kita ko, vietiniai jūsų įrenginio IP adresai), o ryšiui sukurti naudojamas viešas „Google“ STUN serveris (stun.l.google.com) – ne tik raktas. Bendrinkite jį tik su asmeniu, su kuriuo tikrai norite žaisti.';

  @override
  String get connHostStep1 => '1. Nusiųskite šį kvietimo kodą draugui:';

  @override
  String get connHostStep2 => '2. Įklijuokite čia draugo atsakymo kodą:';

  @override
  String get connPasteAnswerHint => 'Įklijuokite atsakymo kodą …';

  @override
  String get connConnectButton => 'Prisijungti';

  @override
  String get connGuestStep1 => '1. Įklijuokite draugo kvietimo kodą:';

  @override
  String get connPasteInviteHint => 'Įklijuokite kvietimo kodą …';

  @override
  String get connCreateAnswerButton => 'Sukurti atsakymą';

  @override
  String get connGuestStep2 => '2. Nusiųskite šį atsakymo kodą atgal draugui:';

  @override
  String get connTestChat => 'Šifruotas bandomasis pokalbis:';

  @override
  String get messageHint => 'Žinutė …';

  @override
  String get send => 'Siųsti';

  @override
  String get connWireCiphertext =>
      'Štai kas IŠ TIKRŲJŲ buvo perduota tinklu (šifruotas tekstas):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Ryšys nutrūko: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Varžovas pasidavė – jūs laimėjote!';

  @override
  String get onlineConnectionLost => 'Ryšys su varžovu nutrūko.';

  @override
  String get onlineResignQuestion => 'Pasiduoti?';

  @override
  String get onlineResignConfirm => 'Ar tikrai norite pasiduoti?';

  @override
  String get cancel => 'Atšaukti';

  @override
  String get onlineResign => 'Pasiduoti';

  @override
  String get onlineYouResigned => 'Jūs pasidavėte.';

  @override
  String get back => 'Atgal';

  @override
  String get onlineCheckmateWin => 'Matas – jūs laimėjote!';

  @override
  String get onlineCheckmateLose => 'Matas – jūs pralaimėjote.';

  @override
  String get onlineDrawResult => 'Lygiosios.';

  @override
  String get onlineStatusConnectionLost => 'Ryšys nutrūko';

  @override
  String get onlineYourTurn => 'Jūsų ėjimas';

  @override
  String get onlineOpponentsTurn => 'Varžovo ėjimas';

  @override
  String get onlineYourTurnCheck => 'Jūsų ėjimas  –  šachas!';

  @override
  String get onlineOpponentsTurnCheck => 'Varžovo ėjimas  –  šachas!';

  @override
  String onlineTitle(String side) {
    return 'Šachmatai internetu ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Privatus kambarys (žinutės ir failai)';

  @override
  String get onlineFooter =>
      'Šifruota partija – kiekvienas ėjimas perduodamas tinklu visapusiškai šifruotas.';

  @override
  String get lineErrorFlood => 'kita pusė siunčia per daug vienu metu';

  @override
  String get lineErrorUndecryptable => 'nepavyko iššifruoti žinutės';

  @override
  String get lineErrorSendFailed => 'nepavyko išsiųsti';

  @override
  String get roomErrorEvicted => 'Pašalinta iš atminties (per daug failų)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Daugiausia $max simbolių.';
  }

  @override
  String get roomErrorNotSent => 'Neišsiųsta';

  @override
  String get roomErrorMaxFileSize => 'Daugiausia 100 MB vienam failui.';

  @override
  String get roomErrorTooManyTransfers =>
      'Šiuo metu siunčiama per daug failų – palaukite, kol jie atkeliaus.';

  @override
  String get roomErrorTransferAborted => 'Perdavimas nutrauktas';

  @override
  String get roomErrorCancelled => 'Atšaukta';

  @override
  String get roomErrorCancelledBySender => 'Atšaukė siuntėjas';

  @override
  String get roomErrorWrongOrder => 'Dalys netinkama tvarka';

  @override
  String get roomErrorCorrupt => 'Sugadinti duomenys';

  @override
  String get roomErrorWrongLength => 'Dalies ilgis netinkamas';

  @override
  String get roomErrorTornOff => 'Perdavimas pertrauktas';

  @override
  String get roomErrorIncomplete => 'Failas nepilnas';

  @override
  String get roomErrorChecksum =>
      'Neteisinga kontrolinė suma – failas atmestas';

  @override
  String voiceFileName(String time) {
    return 'Balso-žinutė-$time';
  }

  @override
  String get roomFriend => 'Draugas';

  @override
  String get roomYou => 'Jūs';

  @override
  String get roomRecordingDiscarded => 'Įrašas atmestas.';

  @override
  String get roomRecordingDiscardedOffline => 'Ryšio nebėra – įrašas atmestas.';

  @override
  String get roomNoMicrophone =>
      'Nėra mikrofono: leiskite prieigą prie mikrofono (naršyklėje: spynos piktograma šalia adreso).';

  @override
  String get roomRecordingTooShort =>
      'Įrašas per trumpas arba neįskaitomas – nieko neišsiųsta.';

  @override
  String get roomVoiceNotSent => 'Balso žinutė neišsiųsta.';

  @override
  String roomFileTooBig(String name) {
    return '$name: didesnis nei 100 MB – neišsiųsta.';
  }

  @override
  String get roomFileNotSent => 'Failas neišsiųstas.';

  @override
  String get roomFileUnreadable => 'Failo nepavyko perskaityti.';

  @override
  String get roomTitle => 'Privatus kambarys';

  @override
  String get roomSubtitle => 'Visapusiškai šifruota · be serverio';

  @override
  String get roomSaveFailed => 'Išsaugoti neįmanoma.';

  @override
  String get roomEmptyTitle => 'Tik jūs dviese';

  @override
  String get roomEmptyBody =>
      'Žinutės, paveikslėliai, balso įrašai, PDF ir vaizdo įrašai keliauja tiesiai iš įrenginio į įrenginį – šifruoti, be serverio, be paskyros. Niekas niekur nesaugoma: kai uždarote kambarį, istorija dingsta.';

  @override
  String get roomSendFileTooltip =>
      'Siųsti failą (paveikslėlį, PDF, garsą, vaizdo įrašą …)';

  @override
  String get roomMessageHint => 'Žinutė';

  @override
  String get roomRecordVoiceTooltip => 'Įrašyti balso žinutę';

  @override
  String get roomDiscardRecordingTooltip => 'Atmesti įrašą';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Įrašoma, $minutes min. $seconds s';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'liko $seconds s';
  }

  @override
  String get roomRecordingRunning => 'Įrašoma …';

  @override
  String get roomSendVoiceTooltip => 'Siųsti balso žinutę';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Failas $name, $size';
  }

  @override
  String get roomDelivered => 'pristatyta';

  @override
  String get roomSent => 'išsiųsta';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Išsaugoti';

  @override
  String get roomNoPreview =>
      'Peržiūros nėra (paveikslėlis per didelis arba formatas nežinomas) – išsaugokite, kad pamatytumėte.';

  @override
  String get roomImageCannotShow => 'Paveikslėlio čia parodyti negalima';

  @override
  String get shareMessage =>
      'Honey Badger Chess – šachmatai su kompiuteriu, dviese viename įrenginyje arba internetu tiesiai iš įrenginio į įrenginį, be paskyros:';

  @override
  String get shareOpenFailed =>
      'Nepavyko atidaryti – nuorodą nukopijuoti galima.';

  @override
  String get shareMenuUnavailable =>
      'Bendrinimo meniu nepasiekiamas – nuorodą nukopijuoti galima.';

  @override
  String get linkCopied => 'Nuoroda nukopijuota';

  @override
  String get shareTitle => 'Bendrinti Honey Badger Chess';

  @override
  String get shareIntro =>
      'Nusiųskite programėlę draugams – arba leiskite jiems nuskenuoti QR kodą. Pasirinkta programėlė atsidaro tik tada, kai bakstelite.';

  @override
  String get shareMoreApps => 'Kitos programėlės (bendrinimo meniu)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok ir Telegram neturi savo bendrinimo nuorodos. Bendrinimo meniu jos rodomos tik tada, jei įdiegtos įrenginyje.';

  @override
  String get copyLink => 'Kopijuoti nuorodą';

  @override
  String get shareQrHint =>
      'Nuskenuokite telefono kamera, kad atidarytumėte programėlę.\nQR kodas sukuriamas jūsų įrenginyje.';

  @override
  String qrCodeSemantics(String data) {
    return 'QR kodas: $data';
  }

  @override
  String get getOnPhoneTitle => 'Į savo telefoną';

  @override
  String get getOnPhoneHint => 'Android programėlė arba programėlė iPhone';

  @override
  String get androidDownload => 'Atsisiųsti Android programėlę';

  @override
  String get androidInstallHelp =>
      'Atidarykite failą ir bakstelėkite „Įdiegti“. Android vieną kartą paklaus, ar naršyklė gali diegti programas – tai įprasta programėlėms ne iš Play Store. Be paskyros, be reklamų.';

  @override
  String get androidOld32bit =>
      'Senesnis telefonas (32 bitų)? Naudokite šią versiją';

  @override
  String get allVersionsChecksums =>
      'Visos versijos + kontrolinės sumos (SHA-256)';

  @override
  String get iosHeading => 'iPhone & iPad';

  @override
  String get iosInstallHelp =>
      'Atidarykite šį puslapį Safari → bendrinimo piktograma (kvadratas su rodykle) → „Įtraukti į pradžios ekraną“. Tada programėlė paleidžiama kaip įprasta programėlė, be adreso juostos.';

  @override
  String get noDownloadHeading => 'Be atsisiuntimo (bet kuris telefonas)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: meniu ⋮ → „Įdiegti programą“ arba „Pridėti prie pagrindinio ekrano“.';

  @override
  String get laptopToPhoneHeading => 'Iš nešiojamojo kompiuterio į telefoną';

  @override
  String get scanWithCamera => 'Nuskenuokite telefono kamera:';

  @override
  String qrToAppAddress(String url) {
    return 'Programėlės adreso QR kodas $url';
  }

  @override
  String get legalTitle => 'Teisinė info';

  @override
  String get legalPrivacy => 'Privatumo politika';

  @override
  String get legalImprint => 'Teikėjo duomenys (Impressum)';

  @override
  String get legalLicenses => 'Atvirojo kodo licencijos';

  @override
  String get legalGermanBinding =>
      'Šis tekstas prieinamas tik vokiečių kalba. Teisiškai privaloma yra vokiška versija.';

  @override
  String get languageTitle => 'Kalba';

  @override
  String get languageDevice => 'Įrenginio kalba';

  @override
  String get languageSearchHint => 'Ieškoti kalbos …';

  @override
  String get languageNoMatch => 'Kalba nerasta';

  @override
  String get supportTitle => 'Paremkite Honey Badger Chess';

  @override
  String get supportBody =>
      'Programėlė nemokama ir be reklamų. Internetinės partijos vyksta tiesiogiai tarp įrenginių. Jei vis tiek norite ką nors palikti, galite paaukoti savanoriškai per PayPal:';

  @override
  String get copyFailedSelectLink =>
      'Nukopijuoti neįmanoma – pažymėkite nuorodą';

  @override
  String get startVsBadger => 'Prieš Barsuką';

  @override
  String get startVsBadgerHint => 'Prieš kompiuterį · 3 lygiai';

  @override
  String get startTwoPlayers => 'Du žaidėjai';

  @override
  String get startTwoPlayersHint => 'Vienas įrenginys, paeiliui';

  @override
  String get startOnline => 'Tiesioginis ryšys internetu';

  @override
  String get startOnlineHint =>
      'Be serverio ir paskyros, visapusiškai šifruota';

  @override
  String get startCipherHint => 'Paslėpkite tekstą partijoje';

  @override
  String get startShare => 'Bendrinti';

  @override
  String get startSupport => 'Paremti';

  @override
  String get themeDark => 'Tamsi';

  @override
  String get themeLight => 'Šviesi';

  @override
  String get soundOn => 'Garsas įj.';

  @override
  String get soundOff => 'Garsas išj.';

  @override
  String get startTagline => 'Šachmatai su dantimis. Iš įrenginio į įrenginį.';

  @override
  String get logoSemantics => 'Logotipas: medaus barsukas prieš šachmatų žirgą';

  @override
  String updateTitel(String version) {
    return 'Yra nauja versija $version';
  }

  @override
  String get updateText =>
      'Naršyklė atsisiunčia failą. Tada jį atidarykite ir bakstelėkite „Įdiegti“.';

  @override
  String get updateJetzt => 'Atnaujinti dabar';

  @override
  String get updateSpaeter => 'Vėliau';

  @override
  String get onlineWaitingPeer => 'Laukiama varžovo programėlės …';

  @override
  String get onlineStatusUpdateBoth => 'Abu atnaujinkite programėlę';

  @override
  String get onlineUpdateBothTitle => 'Skirtingos programėlės versijos';

  @override
  String get onlineUpdateBothBody =>
      'Kita programėlė turi senesnę arba naujesnę versiją. Kad neatsirastų klaidingų ėjimų, partija nežaidžiama. Abu atnaujinkite programėlę ir prisijunkite iš naujo.';

  @override
  String get onlineDesync =>
      'Abi lentos nebesutampa. Partija baigta, kad neatsirastų klaidingų ėjimų.';

  @override
  String get onlineMoreActions => 'Daugiau veiksmų';

  @override
  String get onlineOfferDraw => 'Siūlyti lygiąsias';

  @override
  String get onlineDrawOfferPending =>
      'Pasiūlytos lygiosios – laukiama atsakymo …';

  @override
  String get onlineDrawOfferTitle => 'Lygiųjų pasiūlymas';

  @override
  String get onlineDrawOfferBody => 'Varžovas siūlo lygiąsias. Sutinkate?';

  @override
  String get onlineAccept => 'Priimti';

  @override
  String get onlineDecline => 'Atmesti';

  @override
  String get onlineDrawAgreed => 'Sutartos lygiosios.';

  @override
  String get onlineDrawDeclined => 'Jūsų lygiųjų pasiūlymas atmestas.';

  @override
  String get onlineRequestUndo => 'Prašyti atšaukti ėjimą';

  @override
  String get onlineUndoPending => 'Prašymas išsiųstas – laukiama atsakymo …';

  @override
  String get onlineUndoRequestTitle => 'Ėjimo atšaukimas';

  @override
  String get onlineUndoRequestBody =>
      'Varžovas nori atšaukti savo paskutinį ėjimą. Sutinkate?';

  @override
  String get onlineUndoDone => 'Ėjimas atšauktas.';

  @override
  String get onlineUndoDeclined => 'Jūsų prašymas atšaukti ėjimą atmestas.';

  @override
  String get onlineOfferExpired => 'Pasiūlymas nebegalioja.';

  @override
  String get promotionTitle => 'Pėstininko virtimas …';

  @override
  String get aiColorChoice => 'Pasirinkti spalvą';

  @override
  String get aiColorWhite => 'Žaisti baltaisiais';

  @override
  String get aiColorBlack => 'Žaisti juodaisiais';

  @override
  String get aiColorRandom => 'Atsitiktinė spalva';

  @override
  String gameYouPlayBlack(String level) {
    return 'Žaidžiate juodaisiais (apačioje) · Lygis: $level';
  }

  @override
  String get shareCode => 'Bendrinti kodą';

  @override
  String announceMove(String piece, String square) {
    return '$piece į $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece kerta langelyje $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: trumpoji rokiruotė';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: ilgoji rokiruotė';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, virtimas: $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Šachas!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Matas.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Patas – lygiosios.';
  }

  @override
  String get connHelpTitle => 'Kaip prisijungti';

  @override
  String get connHelpStep1 =>
      '1. Vienas asmuo pakviečia ir nusiunčia savo kvietimo kodą kitam, pavyzdžiui, per Bendrinti arba Kopijuoti.';

  @override
  String get connHelpStep2 =>
      '2. Kitas asmuo prisijungia, įklijuoja kodą ir nusiunčia atgal atsakymo kodą.';

  @override
  String get connHelpStep3 =>
      '3. Pakvietęs asmuo įklijuoja atsakymo kodą ir prisijungia.';

  @override
  String get connHelpStep4 =>
      '4. Abu palyginkite saugos kodą, geriausia telefonu arba asmeniškai. Patvirtinkite tik tada, jei jis sutampa.';

  @override
  String get connHelpNetwork =>
      'Verta žinoti: ryšiui užmegzti programėlė naudoja Google STUN paslaugą. Ji mato jūsų IP adresus, bet ne ėjimus ar žinutes. Kai kuriuose tinkluose (pvz., įmonių ar mobiliuosiuose) ryšys neužmezgamas; tada dažnai padeda kitas tinklas, pavyzdžiui, Wi-Fi vietoj mobiliojo ryšio.';

  @override
  String get close => 'Uždaryti';
}
