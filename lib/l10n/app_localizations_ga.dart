// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Irish (`ga`).
class AppLocalizationsGa extends AppLocalizations {
  AppLocalizationsGa([String locale = 'ga']) : super(locale);

  @override
  String get onboardingSkip => 'Scipeáil';

  @override
  String get onboardingNext => 'Ar aghaidh';

  @override
  String get onboardingStart => 'Ar aghaidh linn';

  @override
  String get onboarding1Title => 'Ficheall le greim';

  @override
  String get onboarding1Body =>
      'Imir in aghaidh an Bhroic (an ríomhaire) nó bígí ag imirt beirt ar an ngléas céanna – leis an gclár cothrom ó thuas nó i radharc boird.';

  @override
  String get onboarding2Title => 'Díreach ó ghléas go gléas';

  @override
  String get onboarding2Body =>
      'Ritheann cluichí ar líne agus an seomra príobháideach go díreach idir dhá ghléas (WebRTC, criptithe ó cheann ceann) – gan freastalaí, gan chuntas. Malartaíonn sibh cód agus deimhníonn sibh cód slándála gearr. Ina dhiaidh sin, ní théann bearta, teachtaireachtaí, íomhánna, PDFanna, fuaim agus físeáin ach eadraibh beirt.';

  @override
  String get onboarding3Title => 'Teachtaireacht rúnda i gcluiche';

  @override
  String get onboarding3Body =>
      'Le pasfhocal, is féidir teachtaireacht a iompú ina gnáthchluiche fichille – is iad na bearta an teachtaireacht. Ní aip teachtaireachtaí í seo ach oiread: caithfidh tú féin an tsraith beart a chur ar aghaidh.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Bán';

  @override
  String get sideBlack => 'Dubh';

  @override
  String get newGame => 'Cluiche nua';

  @override
  String get backToMenu => 'Chuig an roghchlár';

  @override
  String get gameOverTitle => 'Cluiche thart';

  @override
  String checkmateWins(String winner) {
    return 'Marbhsháinn! Buann $winner.';
  }

  @override
  String get resultStalemate => 'Leamhsháinn – comhscór.';

  @override
  String get resultThreefold =>
      'Comhscór toisc gur tháinig an suíomh céanna chun cinn trí huaire.';

  @override
  String get resultInsufficientMaterial => 'Comhscór – easpa ábhair.';

  @override
  String get resultDraw => 'Comhscór.';

  @override
  String get statusCheckmate => 'Marbhsháinn';

  @override
  String get statusDraw => 'Comhscór';

  @override
  String get statusComputerThinking => 'Tá an ríomhaire ag smaoineamh …';

  @override
  String statusToMove(String side) {
    return 'Seal: $side';
  }

  @override
  String statusToMoveCheck(String side) {
    return 'Seal: $side  –  sáinn!';
  }

  @override
  String get boardViewTop => 'Radharc ón mbarr';

  @override
  String get boardViewTable => 'Radharc boird';

  @override
  String get undoMove => 'Cealaigh beart';

  @override
  String get difficulty => 'Deacracht';

  @override
  String get difficultyEasy => 'Éasca';

  @override
  String get difficultyMedium => 'Measartha';

  @override
  String get difficultyHard => 'Deacair';

  @override
  String gameYouPlayWhite(String level) {
    return 'Tá tú ag imirt le Bán (thíos) · Leibhéal: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Cluiche áitiúil do bheirt';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'rí bán',
      'queen': 'banríon bhán',
      'rook': 'caisleán bán',
      'bishop': 'easpag bán',
      'knight': 'ridire bán',
      'pawn': 'ceithearnach bán',
      'other': 'píosa bán',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'rí dubh',
      'queen': 'banríon dhubh',
      'rook': 'caisleán dubh',
      'bishop': 'easpag dubh',
      'knight': 'ridire dubh',
      'pawn': 'ceithearnach dubh',
      'other': 'píosa dubh',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'folamh';

  @override
  String get squareSelected => 'roghnaithe';

  @override
  String get squareMovePossible => 'beart indéanta';

  @override
  String get squareCapturePossible => 'gabháil indéanta';

  @override
  String get squareLastMove => 'an beart deireanach';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Rothlaigh an clár ar chlé';

  @override
  String get boardRotateReset => 'Cuir an clár díreach';

  @override
  String get boardRotateRight => 'Rothlaigh an clár ar dheis';

  @override
  String get cipherTitle => 'Rúnteachtaireacht';

  @override
  String get cipherHelpTooltip => 'Cad é seo?';

  @override
  String get cipherTabEncode => 'Criptigh';

  @override
  String get cipherTabDecode => 'Díchriptigh';

  @override
  String get cipherHelpTitle => 'Is iad na bearta an teachtaireacht';

  @override
  String get cipherHelpBody1 =>
      'Ní aip teachtaireachtaí í seo. Níl freastalaithe, seachadadh ná teagmhálaithe ann – níl ann ach sraith beart a chóipeálann tú féin agus a thugann tú don duine eile ar bhealach éigin (comhrá, ríomhphost, blúire páipéir, cibé rud is mian leat). An té a fheiceann an tsraith beart gan an pasfhocal a bheith aige, ní fheiceann sé ach gnáthchluiche fichille.';

  @override
  String get cipherHelpBody2 =>
      'Is iad teachtaireachtaí gearra (suas le ~200 carachtar, go garbh) is iontaofa – le teachtaireachtaí níos faide, is féidir leis an gcosán randamach trasna an chláir críochnú go luath i marbhsháinn/leamhsháinn, agus ansin déantar iarracht eile go huathoibríoch.';

  @override
  String get cipherHelpWarning =>
      'Pasfhocal caillte = teachtaireacht caillte go deo. Níl aon aisghabháil ann, ná aon rogha \"Rinne mé dearmad ar mo phasfhocal\".';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Pasfhocal róghearr (ar a laghad $min carachtar).';
  }

  @override
  String get cipherMovesCopied => 'Sraith beart cóipeáilte';

  @override
  String get cipherEncodeIntro =>
      'Criptigh téacs le pasfhocal – breathnaíonn an toradh cosúil le gnáthchluiche fichille. Is iad teachtaireachtaí gearra (suas le ~200 carachtar, go garbh) is iontaofa: le teachtaireachtaí níos faide, is féidir leis an gcosán randamach trasna an chláir críochnú go luath i marbhsháinn/leamhsháinn.';

  @override
  String get cipherMessageLabel => 'Teachtaireacht';

  @override
  String get passwordLabel => 'Pasfhocal';

  @override
  String get cipherEncodeButton => 'Criptigh & taispeáin mar chluiche';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count leathbheart',
      many: '$count leathbheart',
      few: '$count leathbheart',
      two: '$count leathbheart',
      one: '$count leathbheart',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Cóipeáil na bearta';

  @override
  String get cipherPlayback => 'Athsheinm:';

  @override
  String cipherLengthOk(int length) {
    return '$length carachtar – sa raon iontaofa.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length carachtar – d\'fhéadfadh sé oibriú, is dóchúla go mbeidh athiarrachtaí ann.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length carachtar – i bhfad os cionn an raoin mholta.';
  }

  @override
  String get cipherNoValidMoves =>
      'Níor aimsíodh aon bheart bailí san ionchur.';

  @override
  String get cipherDecodeIntro =>
      'Greamaigh an tsraith beart (ón gcluaisín Criptigh) agus an pasfhocal chun an teachtaireacht a fháil ar ais.';

  @override
  String get cipherPasteMovesLabel => 'Greamaigh na bearta';

  @override
  String get cipherDecodeButton => 'Díchriptigh an teachtaireacht';

  @override
  String get cipherDecodedMessage => 'Teachtaireacht díchriptithe:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Beart $ply / $total';
  }

  @override
  String get cipherPause => 'Sos';

  @override
  String get cipherPlay => 'Seinn';

  @override
  String get cipherStopReset => 'Stop & athshocraigh';

  @override
  String get cipherSpeedFast => 'Tapa';

  @override
  String get cipherSpeedNormal => 'Gnáth';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Tá an teachtaireacht rófhada don chipher amhairc (teorainn: $limit leathbheart). Úsáid teachtaireacht níos giorra nó pasfhocal níos giorra.';
  }

  @override
  String get cipherErrorTerminal =>
      'Chuaigh an cipher i suíomh deiridh (marbhsháinn/leamhsháinn) i lár an ionchódaithe. Athraigh an teachtaireacht nó an pasfhocal.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Beart neamhbhailí nó dodhéanta ag an bpointe seo sa tsraith: \"$move\".';
  }

  @override
  String get cipherErrorUnknown =>
      'Earráid anaithnid le linn ionchódú an chipher.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'An iomarca beart don chipher amhairc (teorainn: $limit leathbheart).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Ní sraith beart bhailí cipher í (ceanntásc ar iarraidh nó mícheart).';

  @override
  String get cipherErrorCorrupt =>
      'Sonraí cipher truaillithe (ní mheaitseálann an fad leis an gceanntásc).';

  @override
  String get cipherErrorWrongPassword =>
      'Pasfhocal mícheart nó sonraí truaillithe.';

  @override
  String get connNotConnected => 'Gan cheangal fós';

  @override
  String get connDisconnected => 'Ceangal briste';

  @override
  String connChatFriend(String text) {
    return 'Cara:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Mise:  $text';
  }

  @override
  String get connNotDecryptable => '[ní féidir é a dhíchriptiú]';

  @override
  String get connConnectedE2e => 'Ceangailte & criptithe ó cheann ceann.';

  @override
  String get connConnectedNoKey => 'Ceangailte (gan eochair!).';

  @override
  String get connCreatingInvite => 'Cuireadh á chruthú …';

  @override
  String get connInviteReady => 'Cód cuiridh réidh. Seol chuig do chara é.';

  @override
  String get connConnecting => 'Ag ceangal …';

  @override
  String get connKeysExchanged => 'Eochracha malartaithe, ag ceangal …';

  @override
  String get connErrorAnswerInvalid => 'Earráid: cód freagra neamhbhailí';

  @override
  String get connCreatingAnswer => 'Freagra á chruthú …';

  @override
  String get connAnswerReady => 'Cód freagra réidh. Seol ar ais é.';

  @override
  String get connErrorInviteInvalid => 'Earráid: cód cuiridh neamhbhailí';

  @override
  String get codeCopied => 'Cód cóipeáilte';

  @override
  String get connAbortedMismatch =>
      'Ceangal curtha ar ceal – níor mheaitseáil an cód slándála.';

  @override
  String get connTitle => 'Ceangail ar líne (criptithe)';

  @override
  String get connStartChess => 'TOSAIGH AN CLUICHE';

  @override
  String get fingerprintCompareTitle => 'Cuir an cód slándála i gcomparáid';

  @override
  String get fingerprintCompareBody =>
      'Léigh an cód seo os ard do do chara – duine le duine nó trí chainéal eile seachas an ceann a úsáideadh don chód cuiridh. Ní bhíonn an ceangal slán ó ionsaí fir sa lár (man-in-the-middle) ach amháin má fheiceann an dá thaobh an cód céanna.';

  @override
  String get fingerprintNoMatch => 'NÍ mheaitseálann';

  @override
  String get fingerprintMatch => 'Meaitseálann';

  @override
  String get connRoleIntro =>
      'Tugann duine amháin cuireadh, glacann an duine eile páirt. Taistealaíonn na heochracha sa chód – ón gcroitheadh láimhe ar aghaidh, bíonn gach rud criptithe ó cheann ceann.';

  @override
  String get connInviteButton => 'Cuireadh (cruthaigh cód)';

  @override
  String get connJoinButton => 'Glac páirt (cuir cód isteach)';

  @override
  String get copyCode => 'Cóipeáil an cód';

  @override
  String get connCodeNetworkInfo =>
      'Tá faisnéis líonra sa chód seo freisin (seoltaí IP áitiúla do ghléis, mar shampla) agus úsáideann sé freastalaí STUN poiblí de chuid Google (stun.l.google.com) chun an ceangal a bhunú – ní hamháin an eochair. Ná roinn é ach leis an duine ar mhaith leat imirt leis i ndáiríre.';

  @override
  String get connHostStep1 => '1. Seol an cód cuiridh seo chuig do chara:';

  @override
  String get connHostStep2 => '2. Greamaigh cód freagra do charad anseo:';

  @override
  String get connPasteAnswerHint => 'Greamaigh an cód freagra …';

  @override
  String get connConnectButton => 'Ceangail';

  @override
  String get connGuestStep1 => '1. Greamaigh cód cuiridh do charad:';

  @override
  String get connPasteInviteHint => 'Greamaigh an cód cuiridh …';

  @override
  String get connCreateAnswerButton => 'Cruthaigh freagra';

  @override
  String get connGuestStep2 =>
      '2. Seol an cód freagra seo ar ais chuig do chara:';

  @override
  String get connTestChat => 'Comhrá tástála criptithe:';

  @override
  String get messageHint => 'Teachtaireacht …';

  @override
  String get send => 'Seol';

  @override
  String get connWireCiphertext =>
      'Seo an rud a chuaigh thar an líne I nDÁIRÍRE (téacs criptithe):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Ceangal briste: $reason.';
  }

  @override
  String get onlineOpponentResigned =>
      'D\'éirigh do chéile comhraic as – buann tú!';

  @override
  String get onlineConnectionLost =>
      'Cailleadh an ceangal le do chéile comhraic.';

  @override
  String get onlineResignQuestion => 'Éirí as?';

  @override
  String get onlineResignConfirm =>
      'An bhfuil tú cinnte gur mian leat éirí as an gcluiche?';

  @override
  String get cancel => 'Cealaigh';

  @override
  String get onlineResign => 'Éirigh as';

  @override
  String get onlineYouResigned => 'D\'éirigh tú as.';

  @override
  String get back => 'Siar';

  @override
  String get onlineCheckmateWin => 'Marbhsháinn – buann tú!';

  @override
  String get onlineCheckmateLose => 'Marbhsháinn – cailleann tú.';

  @override
  String get onlineDrawResult => 'Comhscór.';

  @override
  String get onlineStatusConnectionLost => 'Ceangal caillte';

  @override
  String get onlineYourTurn => 'Do shealsa';

  @override
  String get onlineOpponentsTurn => 'Seal an chéile comhraic';

  @override
  String get onlineYourTurnCheck => 'Do shealsa  –  sáinn!';

  @override
  String get onlineOpponentsTurnCheck => 'Seal an chéile comhraic  –  sáinn!';

  @override
  String onlineTitle(String side) {
    return 'Ficheall ar líne ($side)';
  }

  @override
  String get onlineRoomTooltip =>
      'Seomra príobháideach (teachtaireachtaí & comhaid)';

  @override
  String get onlineFooter =>
      'Cluiche criptithe – téann gach beart thar an líne criptithe ó cheann ceann.';

  @override
  String get lineErrorFlood =>
      'tá an taobh eile ag seoladh an iomarca ag an am céanna';

  @override
  String get lineErrorUndecryptable =>
      'níorbh fhéidir teachtaireacht a dhíchriptiú';

  @override
  String get lineErrorSendFailed => 'theip ar an seoladh';

  @override
  String get roomErrorEvicted => 'Bainte den chuimhne (an iomarca comhad)';

  @override
  String roomErrorMaxChars(int max) {
    return '$max carachtar ar a mhéad.';
  }

  @override
  String get roomErrorNotSent => 'Níor seoladh';

  @override
  String get roomErrorMaxFileSize =>
      '100 MB ar a mhéad in aghaidh an chomhaid.';

  @override
  String get roomErrorTooManyTransfers =>
      'Tá an iomarca comhad ar an mbealach faoi láthair – fan go dtí go mbeidh siad tagtha.';

  @override
  String get roomErrorTransferAborted => 'Aistriú tobscortha';

  @override
  String get roomErrorCancelled => 'Curtha ar ceal';

  @override
  String get roomErrorCancelledBySender => 'Curtha ar ceal ag an seoltóir';

  @override
  String get roomErrorWrongOrder => 'Codanna san ord mícheart';

  @override
  String get roomErrorCorrupt => 'Sonraí truaillithe';

  @override
  String get roomErrorWrongLength => 'Fad mícheart ar chuid';

  @override
  String get roomErrorTornOff => 'Aistriú briste';

  @override
  String get roomErrorIncomplete => 'Comhad neamhiomlán';

  @override
  String get roomErrorChecksum => 'Seiceálsuim mhícheart – comhad diúltaithe';

  @override
  String voiceFileName(String time) {
    return 'Teachtaireacht-ghutha-$time';
  }

  @override
  String get roomFriend => 'Cara';

  @override
  String get roomYou => 'Tusa';

  @override
  String get roomRecordingDiscarded => 'Taifeadadh scriosta.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Ceangal imithe – taifeadadh scriosta.';

  @override
  String get roomNoMicrophone =>
      'Gan mhicreafón: ceadaigh rochtain ar an micreafón (brabhsálaí: deilbhín an ghlais in aice leis an seoladh).';

  @override
  String get roomRecordingTooShort =>
      'Taifeadadh róghearr nó doléite – níor seoladh tada.';

  @override
  String get roomVoiceNotSent => 'Níor seoladh an teachtaireacht ghutha.';

  @override
  String roomFileTooBig(String name) {
    return '$name: níos mó ná 100 MB – níor seoladh é.';
  }

  @override
  String get roomFileNotSent => 'Níor seoladh an comhad.';

  @override
  String get roomFileUnreadable => 'Níorbh fhéidir an comhad a léamh.';

  @override
  String get roomTitle => 'Seomra príobháideach';

  @override
  String get roomSubtitle => 'Criptithe ó cheann ceann · gan freastalaí';

  @override
  String get roomSaveFailed => 'Ní féidir sábháil.';

  @override
  String get roomEmptyTitle => 'Sibhse beirt amháin';

  @override
  String get roomEmptyBody =>
      'Téann teachtaireachtaí, íomhánna, taifeadtaí gutha, PDFanna agus físeáin go díreach ó ghléas go gléas – criptithe, gan freastalaí, gan chuntas. Ní stóráiltear aon rud áit ar bith: nuair a dhúnann sibh an seomra, bíonn an stair imithe.';

  @override
  String get roomSendFileTooltip => 'Seol comhad (íomhá, PDF, fuaim, físeán …)';

  @override
  String get roomMessageHint => 'Teachtaireacht';

  @override
  String get roomRecordVoiceTooltip => 'Taifead teachtaireacht ghutha';

  @override
  String get roomDiscardRecordingTooltip => 'Scrios an taifeadadh';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Ag taifeadadh, $minutes nóiméad $seconds soicind';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return '$seconds s fágtha';
  }

  @override
  String get roomRecordingRunning => 'Ag taifeadadh …';

  @override
  String get roomSendVoiceTooltip => 'Seol an teachtaireacht ghutha';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Comhad $name, $size';
  }

  @override
  String get roomDelivered => 'seachadta';

  @override
  String get roomSent => 'seolta';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Sábháil';

  @override
  String get roomNoPreview =>
      'Gan réamhamharc (íomhá rómhór nó formáid anaithnid) – sábháil í chun í a fheiceáil.';

  @override
  String get roomImageCannotShow => 'Ní féidir an íomhá a thaispeáint anseo';

  @override
  String get shareMessage =>
      'Honey Badger Chess – ficheall in aghaidh an ríomhaire, beirt ar an ngléas céanna, nó ar líne go díreach ó ghléas go gléas, gan chuntas:';

  @override
  String get shareOpenFailed =>
      'Níorbh fhéidir é a oscailt – is féidir an nasc a chóipeáil.';

  @override
  String get shareMenuUnavailable =>
      'Níl an roghchlár comhroinnte ar fáil – is féidir an nasc a chóipeáil.';

  @override
  String get linkCopied => 'Nasc cóipeáilte';

  @override
  String get shareTitle => 'Roinn Honey Badger Chess';

  @override
  String get shareIntro =>
      'Seol an aip chuig cairde – nó lig dóibh an cód QR a scanadh. Ní osclaítear an aip roghnaithe go dtí go dtapálann tú.';

  @override
  String get shareMoreApps => 'Aipeanna eile (roghchlár comhroinnte)';

  @override
  String get shareNoLinkApps =>
      'Níl nasc comhroinnte dá gcuid féin ag Instagram, TikTok ná Telegram. Ní thaispeántar iad sa roghchlár comhroinnte ach amháin má tá siad suiteáilte ar an ngléas.';

  @override
  String get copyLink => 'Cóipeáil an nasc';

  @override
  String get shareQrHint =>
      'Scan le ceamara an fhóin chun an aip a oscailt.\nCruthaítear an cód QR ar do ghléas.';

  @override
  String qrCodeSemantics(String data) {
    return 'Cód QR: $data';
  }

  @override
  String get getOnPhoneTitle => 'Faigh ar an bhfón é';

  @override
  String get getOnPhoneHint => 'Aip Android nó mar aip ar iPhone';

  @override
  String get androidDownload => 'Íoslódáil an aip Android';

  @override
  String get androidInstallHelp =>
      'Oscail an comhad, ansin tapáil „Suiteáil“ (Install). Fiafraíonn Android uair amháin an bhfuil cead ag an mbrabhsálaí aipeanna a shuiteáil – is gnách é sin d\'aipeanna lasmuigh den Play Store. Gan chuntas, gan fógraí.';

  @override
  String get androidOld32bit =>
      'Fón níos sine (32-giotán)? Úsáid an leagan seo';

  @override
  String get allVersionsChecksums => 'Gach leagan + seiceálsuimeanna (SHA-256)';

  @override
  String get iosHeading => 'iPhone & iPad';

  @override
  String get iosInstallHelp =>
      'Oscail an leathanach seo in Safari → deilbhín Comhroinn (cearnóg le saighead) → „Add to Home Screen“ (Cuir leis an Scáileán Baile). Tosaíonn an aip ansin cosúil le gnáthaip, gan an barra seoltaí.';

  @override
  String get noDownloadHeading => 'Gan íoslódáil (aon fhón)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: roghchlár ⋮ → „Install app“ (Suiteáil an aip) nó „Add to Home screen“ (Cuir leis an scáileán baile).';

  @override
  String get laptopToPhoneHeading => 'Ón ríomhaire glúine go dtí an fón';

  @override
  String get scanWithCamera => 'Scan le ceamara an fhóin:';

  @override
  String qrToAppAddress(String url) {
    return 'Cód QR chuig seoladh na haipe $url';
  }

  @override
  String get legalTitle => 'Dlíthiúil';

  @override
  String get legalPrivacy => 'Beartas príobháideachais';

  @override
  String get legalImprint => 'Fógra dlíthiúil (Impressum)';

  @override
  String get legalLicenses => 'Ceadúnais foinse oscailte';

  @override
  String get legalGermanBinding =>
      'Níl an téacs seo ar fáil ach i nGearmáinis. Is é an leagan Gearmáinise atá ceangailteach ó thaobh an dlí de.';

  @override
  String get languageTitle => 'Teanga';

  @override
  String get languageDevice => 'Teanga an ghléis';

  @override
  String get languageSearchHint => 'Cuardaigh teanga …';

  @override
  String get languageNoMatch => 'Níor aimsíodh teanga';

  @override
  String get supportTitle => 'Tacaigh le Honey Badger Chess';

  @override
  String get supportBody =>
      'Tá an aip saor in aisce agus gan fógraí. Ritheann cluichí ar líne go díreach idir na gléasanna. Más mian leat rud éigin a fhágáil mar sin féin, is féidir leat síntiús deonach a thabhairt trí PayPal:';

  @override
  String get copyFailedSelectLink => 'Ní féidir cóipeáil – roghnaigh an nasc';

  @override
  String get startVsBadger => 'In aghaidh an Bhroic';

  @override
  String get startVsBadgerHint => 'In aghaidh an ríomhaire · 3 leibhéal';

  @override
  String get startTwoPlayers => 'Beirt';

  @override
  String get startTwoPlayersHint => 'Gléas amháin, gach duine ina sheal';

  @override
  String get startOnline => 'Ar líne – díreach';

  @override
  String get startOnlineHint =>
      'Gan freastalaí ná cuntas, criptithe ó cheann ceann';

  @override
  String get startCipherHint => 'Folaigh téacs mar chluiche fichille';

  @override
  String get startShare => 'Roinn';

  @override
  String get startSupport => 'Tacaigh';

  @override
  String get themeDark => 'Dorcha';

  @override
  String get themeLight => 'Geal';

  @override
  String get soundOn => 'Fuaim ar siúl';

  @override
  String get soundOff => 'Fuaim múchta';

  @override
  String get startTagline => 'Ficheall le greim. Díreach ó ghléas go gléas.';

  @override
  String get logoSemantics => 'Lógó: broc meala os comhair ridire fichille';

  @override
  String updateTitel(String version) {
    return 'Leagan nua ar fáil: $version';
  }

  @override
  String get updateText =>
      'Íoslódálann an brabhsálaí an comhad. Ansin oscail é agus tapáil “Suiteáil”.';

  @override
  String get updateJetzt => 'Nuashonraigh anois';

  @override
  String get updateSpaeter => 'Níos déanaí';

  @override
  String get onlineWaitingPeer => 'Ag fanacht le haip do chéile comhraic…';

  @override
  String get onlineStatusUpdateBoth => 'Nuashonraígí an aip, sibh beirt';

  @override
  String get onlineUpdateBothTitle => 'Leaganacha difriúla den aip';

  @override
  String get onlineUpdateBothBody =>
      'Tá leagan níos sine nó níos nuaí ag an aip eile. Ní imreofar, ionas nach ndéanfar bearta míchearta. Nuashonraígí an aip, sibh beirt, agus ceanglaígí arís.';

  @override
  String get onlineDesync =>
      'Níl an dá chlár ag teacht le chéile a thuilleadh. Cuireadh deireadh leis an gcluiche ionas nach ndéanfar bearta míchearta.';

  @override
  String get onlineMoreActions => 'Tuilleadh gníomhartha';

  @override
  String get onlineOfferDraw => 'Tairg comhscór';

  @override
  String get onlineDrawOfferPending =>
      'Comhscór tairgthe – ag fanacht le freagra…';

  @override
  String get onlineDrawOfferTitle => 'Tairiscint comhscóir';

  @override
  String get onlineDrawOfferBody =>
      'Tá do chéile comhraic ag tairiscint comhscóir. Glacadh leis?';

  @override
  String get onlineAccept => 'Glac leis';

  @override
  String get onlineDecline => 'Diúltaigh';

  @override
  String get onlineDrawAgreed => 'Comhscór comhaontaithe.';

  @override
  String get onlineDrawDeclined => 'Diúltaíodh do do thairiscint comhscóir.';

  @override
  String get onlineRequestUndo => 'Iarr beart a chealú';

  @override
  String get onlineUndoPending => 'Cealú iarrtha – ag fanacht le freagra…';

  @override
  String get onlineUndoRequestTitle => 'Beart a chealú';

  @override
  String get onlineUndoRequestBody =>
      'Ba mhaith le do chéile comhraic a bheart deireanach a chealú. An aontaíonn tú?';

  @override
  String get onlineUndoDone => 'Cealaíodh an beart.';

  @override
  String get onlineUndoDeclined => 'Diúltaíodh do d\'iarratas beart a chealú.';

  @override
  String get onlineOfferExpired => 'Níl an tairiscint bailí a thuilleadh.';

  @override
  String get promotionTitle => 'Ardú céime go…';

  @override
  String get aiColorChoice => 'Roghnaigh dath';

  @override
  String get aiColorWhite => 'Imir le Bán';

  @override
  String get aiColorBlack => 'Imir le Dubh';

  @override
  String get aiColorRandom => 'Dath randamach';

  @override
  String gameYouPlayBlack(String level) {
    return 'Tá tú ag imirt le Dubh (thíos) · Leibhéal: $level';
  }

  @override
  String get shareCode => 'Roinn an cód';

  @override
  String announceMove(String piece, String square) {
    return '$piece go $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return 'Gabhann $piece ar $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: caisleáil ghearr';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: caisleáil fhada';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, ardú céime: $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Sáinn!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Marbhsháinn.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Leamhsháinn – comhscór.';
  }

  @override
  String get connHelpTitle => 'Conas ceangal';

  @override
  String get connHelpStep1 =>
      '1. Tugann duine amháin cuireadh agus seolann sé a chód cuiridh chuig an duine eile, mar shampla trína roinnt nó trína chóipeáil.';

  @override
  String get connHelpStep2 =>
      '2. Glacann an duine eile páirt, greamaíonn sé an cód agus seolann sé an cód freagra ar ais.';

  @override
  String get connHelpStep3 =>
      '3. Greamaíonn an duine a thug an cuireadh an cód freagra agus ceanglaíonn sé.';

  @override
  String get connHelpStep4 =>
      '4. Cuireann an bheirt an cód slándála i gcomparáid, ar an bhfón nó duine le duine más féidir. Ná deimhnigh ach amháin má tá sé mar an gcéanna.';

  @override
  String get connHelpNetwork =>
      'Is maith an rud é a fhios a bheith agat: chun an ceangal a bhunú, úsáideann an aip seirbhís STUN Google. Feiceann sí bhur seoltaí IP, ach ní fheiceann sí na bearta ná na teachtaireachtaí. I roinnt líonraí (m.sh. líonraí comhlachta nó líonraí soghluaiste) ní bhunaítear ceangal; ansin is minic a chabhraíonn líonra eile, mar shampla Wi-Fi in ionad sonraí soghluaiste.';

  @override
  String get close => 'Dún';
}
