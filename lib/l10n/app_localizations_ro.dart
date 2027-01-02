// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get onboardingSkip => 'Omite';

  @override
  String get onboardingNext => 'Înainte';

  @override
  String get onboardingStart => 'Să începem';

  @override
  String get onboarding1Title => 'Șah cu colți';

  @override
  String get onboarding1Body =>
      'Joacă împotriva Bursucului (calculatorul) sau în doi pe același dispozitiv – plat, de sus, sau în vedere de masă.';

  @override
  String get onboarding2Title => 'De la dispozitiv la dispozitiv';

  @override
  String get onboarding2Body =>
      'Partida online și camera privată rulează direct între două dispozitive (WebRTC, criptat integral) – fără server, fără cont. Schimbați un cod și confirmați un cod de securitate scurt. Apoi mutările, mesajele, imaginile, PDF-urile, fișierele audio și videoclipurile circulă doar între voi doi.';

  @override
  String get onboarding3Title => 'Mesaj secret în partidă';

  @override
  String get onboarding3Body =>
      'Un mesaj poate fi transformat cu o parolă într-o partidă de șah cât se poate de obișnuită – mutările sunt mesajul. Nici aceasta nu e o aplicație de mesagerie: trebuie să transmiți singur secvența de mutări.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Albul';

  @override
  String get sideBlack => 'Negrul';

  @override
  String get newGame => 'Partidă nouă';

  @override
  String get backToMenu => 'Înapoi la meniu';

  @override
  String get gameOverTitle => 'Partidă încheiată';

  @override
  String checkmateWins(String winner) {
    return 'Șah mat! $winner câștigă.';
  }

  @override
  String get resultStalemate => 'Pat – remiză.';

  @override
  String get resultThreefold => 'Remiză prin repetarea de trei ori a poziției.';

  @override
  String get resultInsufficientMaterial => 'Remiză – material insuficient.';

  @override
  String get resultDraw => 'Remiză.';

  @override
  String get statusCheckmate => 'Șah mat';

  @override
  String get statusDraw => 'Remiză';

  @override
  String get statusComputerThinking => 'Calculatorul gândește …';

  @override
  String statusToMove(String side) {
    return '$side la mutare';
  }

  @override
  String statusToMoveCheck(String side) {
    return '$side la mutare  –  șah!';
  }

  @override
  String get boardViewTop => 'Vedere de sus';

  @override
  String get boardViewTable => 'Vedere de masă';

  @override
  String get undoMove => 'Anulează mutarea';

  @override
  String get difficulty => 'Dificultate';

  @override
  String get difficultyEasy => 'Ușor';

  @override
  String get difficultyMedium => 'Mediu';

  @override
  String get difficultyHard => 'Greu';

  @override
  String gameYouPlayWhite(String level) {
    return 'Joci cu albele (jos) · Nivel: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Partidă în doi pe același dispozitiv';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'rege alb',
      'queen': 'regină albă',
      'rook': 'turn alb',
      'bishop': 'nebun alb',
      'knight': 'cal alb',
      'pawn': 'pion alb',
      'other': 'piesă albă',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'rege negru',
      'queen': 'regină neagră',
      'rook': 'turn negru',
      'bishop': 'nebun negru',
      'knight': 'cal negru',
      'pawn': 'pion negru',
      'other': 'piesă neagră',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'gol';

  @override
  String get squareSelected => 'selectat';

  @override
  String get squareMovePossible => 'mutare posibilă';

  @override
  String get squareCapturePossible => 'captură posibilă';

  @override
  String get squareLastMove => 'ultima mutare';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Rotește tabla la stânga';

  @override
  String get boardRotateReset => 'Îndreaptă tabla';

  @override
  String get boardRotateRight => 'Rotește tabla la dreapta';

  @override
  String get cipherTitle => 'Mesaj secret';

  @override
  String get cipherHelpTooltip => 'Ce este asta?';

  @override
  String get cipherTabEncode => 'Criptare';

  @override
  String get cipherTabDecode => 'Decriptare';

  @override
  String get cipherHelpTitle => 'Mutările sunt mesajul';

  @override
  String get cipherHelpBody1 =>
      'Aceasta nu este o aplicație de mesagerie. Nu există servere, livrare sau contacte – doar o secvență de mutări pe care o copiezi singur și i-o transmiți cumva celuilalt (chat, e-mail, un bilețel, cum vrei). Cine vede mutările fără să știe parola nu vede decât o partidă de șah obișnuită.';

  @override
  String get cipherHelpBody2 =>
      'Mesajele scurte (aproximativ până la ~200 de caractere) sunt cele mai sigure – la mesaje mai lungi, drumul aleatoriu pe tablă se poate încheia prea devreme cu mat/pat și atunci se reîncearcă automat.';

  @override
  String get cipherHelpWarning =>
      'Parolă pierdută = mesaj pierdut definitiv. Nu există recuperare și nici opțiunea „Am uitat parola”.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Parolă prea scurtă (cel puțin $min caractere).';
  }

  @override
  String get cipherMovesCopied => 'Mutări copiate';

  @override
  String get cipherEncodeIntro =>
      'Criptează un text cu o parolă – rezultatul arată ca o partidă de șah obișnuită. Mesajele scurte (aproximativ până la ~200 de caractere) funcționează cel mai sigur: la mesaje mai lungi, drumul aleatoriu pe tablă se poate încheia prea devreme cu mat/pat.';

  @override
  String get cipherMessageLabel => 'Mesaj';

  @override
  String get passwordLabel => 'Parolă';

  @override
  String get cipherEncodeButton => 'Criptează și arată ca partidă';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de semimutări',
      few: '$count semimutări',
      one: '$count semimutare',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Copiază mutările';

  @override
  String get cipherPlayback => 'Redare:';

  @override
  String cipherLengthOk(int length) {
    return '$length caractere – în intervalul sigur.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length caractere – poate funcționa, reîncercările devin mai probabile.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length caractere – mult peste intervalul recomandat.';
  }

  @override
  String get cipherNoValidMoves => 'Nu s-au găsit mutări valide în text.';

  @override
  String get cipherDecodeIntro =>
      'Lipește mutările (din fila Criptare) și parola pentru a recupera mesajul.';

  @override
  String get cipherPasteMovesLabel => 'Lipește mutările';

  @override
  String get cipherDecodeButton => 'Decriptează mesajul';

  @override
  String get cipherDecodedMessage => 'Mesaj decriptat:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Mutarea $ply / $total';
  }

  @override
  String get cipherPause => 'Pauză';

  @override
  String get cipherPlay => 'Redă';

  @override
  String get cipherStopReset => 'Oprește și resetează';

  @override
  String get cipherSpeedFast => 'Rapid';

  @override
  String get cipherSpeedNormal => 'Normal';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Mesaj prea lung pentru cifrul vizual (limită: $limit semimutări). Folosește un mesaj mai scurt sau o parolă mai scurtă.';
  }

  @override
  String get cipherErrorTerminal =>
      'Cifrul a ajuns într-o poziție finală (mat/pat) în timpul codificării. Modifică mesajul sau parola.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Mutare invalidă sau imposibilă în acest punct al secvenței: „$move”.';
  }

  @override
  String get cipherErrorUnknown =>
      'Eroare necunoscută la codificarea cifrului.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Prea multe mutări pentru cifrul vizual (limită: $limit semimutări).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Nu este o secvență de mutări cifrată validă (antet lipsă sau greșit).';

  @override
  String get cipherErrorCorrupt =>
      'Date cifrate corupte (lungimea nu corespunde antetului).';

  @override
  String get cipherErrorWrongPassword => 'Parolă greșită sau date corupte.';

  @override
  String get connNotConnected => 'Încă neconectat';

  @override
  String get connDisconnected => 'Conexiune pierdută';

  @override
  String connChatFriend(String text) {
    return 'Prieten:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Eu:  $text';
  }

  @override
  String get connNotDecryptable => '[nu poate fi decriptat]';

  @override
  String get connConnectedE2e => 'Conectat și criptat integral.';

  @override
  String get connConnectedNoKey => 'Conectat (fără cheie!).';

  @override
  String get connCreatingInvite => 'Se creează invitația …';

  @override
  String get connInviteReady =>
      'Codul de invitație e gata. Trimite-l prietenului tău.';

  @override
  String get connConnecting => 'Se conectează …';

  @override
  String get connKeysExchanged => 'Chei schimbate, se conectează …';

  @override
  String get connErrorAnswerInvalid => 'Eroare: cod de răspuns invalid';

  @override
  String get connCreatingAnswer => 'Se creează răspunsul …';

  @override
  String get connAnswerReady => 'Codul de răspuns e gata. Trimite-l înapoi.';

  @override
  String get connErrorInviteInvalid => 'Eroare: cod de invitație invalid';

  @override
  String get codeCopied => 'Cod copiat';

  @override
  String get connAbortedMismatch =>
      'Conexiune anulată – codul de securitate nu s-a potrivit.';

  @override
  String get connTitle => 'Conectare online (criptată)';

  @override
  String get connStartChess => 'ÎNCEPE ȘAHUL';

  @override
  String get fingerprintCompareTitle => 'Compară codul de securitate';

  @override
  String get fingerprintCompareBody =>
      'Citește acest cod prietenului tău – personal sau pe alt canal decât cel al codului de invitație. Doar dacă ambele părți văd același cod, conexiunea este protejată împotriva unui atac de tip man-in-the-middle.';

  @override
  String get fingerprintNoMatch => 'NU se potrivește';

  @override
  String get fingerprintMatch => 'Se potrivește';

  @override
  String get connRoleIntro =>
      'Unul invită, celălalt se alătură. Cheile călătoresc în cod – de la handshake încolo, totul este criptat integral.';

  @override
  String get connInviteButton => 'Invită (creează cod)';

  @override
  String get connJoinButton => 'Alătură-te (introdu cod)';

  @override
  String get copyCode => 'Copiază codul';

  @override
  String get connCodeNetworkInfo =>
      'Acest cod conține și informații de rețea (inclusiv adresele IP locale ale dispozitivului tău) și folosește un server STUN public Google (stun.l.google.com) pentru stabilirea conexiunii – nu doar cheia. Trimite-l doar persoanei cu care vrei cu adevărat să joci.';

  @override
  String get connHostStep1 =>
      '1. Trimite acest cod de invitație prietenului tău:';

  @override
  String get connHostStep2 =>
      '2. Lipește aici codul de răspuns al prietenului tău:';

  @override
  String get connPasteAnswerHint => 'Lipește codul de răspuns …';

  @override
  String get connConnectButton => 'Conectează';

  @override
  String get connGuestStep1 =>
      '1. Lipește codul de invitație al prietenului tău:';

  @override
  String get connPasteInviteHint => 'Lipește codul de invitație …';

  @override
  String get connCreateAnswerButton => 'Creează răspuns';

  @override
  String get connGuestStep2 =>
      '2. Trimite acest cod de răspuns înapoi prietenului tău:';

  @override
  String get connTestChat => 'Chat de test criptat:';

  @override
  String get messageHint => 'Mesaj …';

  @override
  String get send => 'Trimite';

  @override
  String get connWireCiphertext =>
      'Asta a trecut CU ADEVĂRAT prin conexiune (text cifrat):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Conexiune pierdută: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Adversarul a abandonat – ai câștigat!';

  @override
  String get onlineConnectionLost => 'Conexiunea cu adversarul s-a pierdut.';

  @override
  String get onlineResignQuestion => 'Abandonezi?';

  @override
  String get onlineResignConfirm => 'Sigur vrei să abandonezi partida?';

  @override
  String get cancel => 'Anulează';

  @override
  String get onlineResign => 'Abandonează';

  @override
  String get onlineYouResigned => 'Ai abandonat.';

  @override
  String get back => 'Înapoi';

  @override
  String get onlineCheckmateWin => 'Șah mat – ai câștigat!';

  @override
  String get onlineCheckmateLose => 'Șah mat – ai pierdut.';

  @override
  String get onlineDrawResult => 'Remiză.';

  @override
  String get onlineStatusConnectionLost => 'Conexiune pierdută';

  @override
  String get onlineYourTurn => 'Tu muți';

  @override
  String get onlineOpponentsTurn => 'Adversarul mută';

  @override
  String get onlineYourTurnCheck => 'Tu muți  –  șah!';

  @override
  String get onlineOpponentsTurnCheck => 'Adversarul mută  –  șah!';

  @override
  String onlineTitle(String side) {
    return 'Șah online ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Cameră privată (mesaje și fișiere)';

  @override
  String get onlineFooter =>
      'Partidă criptată – fiecare mutare circulă criptată integral prin conexiune.';

  @override
  String get lineErrorFlood => 'cealaltă parte trimite prea mult deodată';

  @override
  String get lineErrorUndecryptable => 'un mesaj nu a putut fi decriptat';

  @override
  String get lineErrorSendFailed => 'trimiterea a eșuat';

  @override
  String get roomErrorEvicted => 'Eliminat din memorie (prea multe fișiere)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Cel mult $max caractere.';
  }

  @override
  String get roomErrorNotSent => 'Netrimis';

  @override
  String get roomErrorMaxFileSize => 'Cel mult 100 MB per fișier.';

  @override
  String get roomErrorTooManyTransfers =>
      'Prea multe fișiere sunt în transfer acum – așteaptă până ajung.';

  @override
  String get roomErrorTransferAborted => 'Transfer întrerupt';

  @override
  String get roomErrorCancelled => 'Anulat';

  @override
  String get roomErrorCancelledBySender => 'Anulat de expeditor';

  @override
  String get roomErrorWrongOrder => 'Părți în ordine greșită';

  @override
  String get roomErrorCorrupt => 'Date corupte';

  @override
  String get roomErrorWrongLength => 'Partea are lungimea greșită';

  @override
  String get roomErrorTornOff => 'Transfer întrerupt brusc';

  @override
  String get roomErrorIncomplete => 'Fișier incomplet';

  @override
  String get roomErrorChecksum => 'Sumă de control greșită – fișier eliminat';

  @override
  String voiceFileName(String time) {
    return 'Mesaj-vocal-$time';
  }

  @override
  String get roomFriend => 'Prieten';

  @override
  String get roomYou => 'Tu';

  @override
  String get roomRecordingDiscarded => 'Înregistrare eliminată.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Conexiune pierdută – înregistrare eliminată.';

  @override
  String get roomNoMicrophone =>
      'Fără microfon: permite accesul la microfon (în browser: pictograma lacăt de lângă adresă).';

  @override
  String get roomRecordingTooShort =>
      'Înregistrare prea scurtă sau ilizibilă – nu s-a trimis nimic.';

  @override
  String get roomVoiceNotSent => 'Mesajul vocal nu a fost trimis.';

  @override
  String roomFileTooBig(String name) {
    return '$name: mai mare de 100 MB – netrimis.';
  }

  @override
  String get roomFileNotSent => 'Fișierul nu a fost trimis.';

  @override
  String get roomFileUnreadable => 'Fișierul nu a putut fi citit.';

  @override
  String get roomTitle => 'Cameră privată';

  @override
  String get roomSubtitle => 'Criptat integral · fără server';

  @override
  String get roomSaveFailed => 'Salvarea nu este posibilă.';

  @override
  String get roomEmptyTitle => 'Doar voi doi';

  @override
  String get roomEmptyBody =>
      'Mesajele, imaginile, înregistrările vocale, PDF-urile și videoclipurile merg direct de la dispozitiv la dispozitiv – criptat, fără server, fără cont. Nimic nu se stochează nicăieri: când închideți camera, istoricul dispare.';

  @override
  String get roomSendFileTooltip =>
      'Trimite fișier (imagine, PDF, audio, video …)';

  @override
  String get roomMessageHint => 'Mesaj';

  @override
  String get roomRecordVoiceTooltip => 'Înregistrează mesaj vocal';

  @override
  String get roomDiscardRecordingTooltip => 'Elimină înregistrarea';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Înregistrare, $minutes minute $seconds secunde';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'încă $seconds s';
  }

  @override
  String get roomRecordingRunning => 'Se înregistrează …';

  @override
  String get roomSendVoiceTooltip => 'Trimite mesajul vocal';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Fișier $name, $size';
  }

  @override
  String get roomDelivered => 'livrat';

  @override
  String get roomSent => 'trimis';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Salvează';

  @override
  String get roomNoPreview =>
      'Fără previzualizare (imagine prea mare sau format necunoscut) – salveaz-o pentru a o vedea.';

  @override
  String get roomImageCannotShow => 'Imaginea nu poate fi afișată aici';

  @override
  String get shareMessage =>
      'Honey Badger Chess – șah împotriva calculatorului, în doi pe același dispozitiv sau online direct de la dispozitiv la dispozitiv, fără cont:';

  @override
  String get shareOpenFailed =>
      'Nu s-a putut deschide – copierea linkului funcționează.';

  @override
  String get shareMenuUnavailable =>
      'Meniul de partajare nu este disponibil – copierea linkului funcționează.';

  @override
  String get linkCopied => 'Link copiat';

  @override
  String get shareTitle => 'Distribuie Honey Badger Chess';

  @override
  String get shareIntro =>
      'Trimite aplicația prietenilor – sau lasă-i să scaneze codul QR. Aplicația aleasă se deschide doar după ce atingi.';

  @override
  String get shareMoreApps => 'Alte aplicații (meniu de partajare)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok și Telegram nu au un link de partajare propriu. Apar în meniul de partajare doar dacă sunt instalate pe dispozitiv.';

  @override
  String get copyLink => 'Copiază linkul';

  @override
  String get shareQrHint =>
      'Scanează cu camera telefonului pentru a deschide aplicația.\nCodul QR este generat pe dispozitivul tău.';

  @override
  String qrCodeSemantics(String data) {
    return 'Cod QR: $data';
  }

  @override
  String get getOnPhoneTitle => 'Instalează pe telefon';

  @override
  String get getOnPhoneHint => 'Aplicație Android sau ca aplicație pe iPhone';

  @override
  String get androidDownload => 'Descarcă aplicația Android';

  @override
  String get androidInstallHelp =>
      'Deschide fișierul, apoi atinge „Instalează”. Android întreabă o dată dacă browserul are voie să instaleze aplicații – e normal pentru aplicații din afara Play Store. Fără cont, fără reclame.';

  @override
  String get androidOld32bit =>
      'Telefon mai vechi (32 de biți)? Folosește această versiune';

  @override
  String get allVersionsChecksums =>
      'Toate versiunile + sume de control (SHA-256)';

  @override
  String get iosHeading => 'iPhone și iPad';

  @override
  String get iosInstallHelp =>
      'Deschide această pagină în Safari → pictograma Partajează (pătrat cu săgeată) → „Adaugă pe ecranul principal”. Aplicația pornește apoi ca o aplicație normală, fără bara de adrese.';

  @override
  String get noDownloadHeading => 'Fără descărcare (orice telefon)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: meniul ⋮ → „Instalează aplicația” sau „Adaugă pe ecranul de pornire”.';

  @override
  String get laptopToPhoneHeading => 'De pe laptop pe telefon';

  @override
  String get scanWithCamera => 'Scanează cu camera telefonului:';

  @override
  String qrToAppAddress(String url) {
    return 'Cod QR pentru adresa aplicației $url';
  }

  @override
  String get legalTitle => 'Juridic';

  @override
  String get legalPrivacy => 'Politica de confidențialitate';

  @override
  String get legalImprint => 'Informații legale (Impressum)';

  @override
  String get legalLicenses => 'Licențe open-source';

  @override
  String get legalGermanBinding =>
      'Acest text este disponibil doar în limba germană. Versiunea germană este cea obligatorie din punct de vedere juridic.';

  @override
  String get languageTitle => 'Limbă';

  @override
  String get languageDevice => 'Limba dispozitivului';

  @override
  String get languageSearchHint => 'Caută limba …';

  @override
  String get languageNoMatch => 'Nicio limbă găsită';

  @override
  String get supportTitle => 'Susține Honey Badger Chess';

  @override
  String get supportBody =>
      'Aplicația este gratuită și fără reclame. Partidele online rulează direct între dispozitive. Dacă totuși vrei să lași ceva, poți face o donație voluntară prin PayPal:';

  @override
  String get copyFailedSelectLink =>
      'Copierea nu este posibilă – selectează linkul';

  @override
  String get startVsBadger => 'Contra Bursucului';

  @override
  String get startVsBadgerHint => 'Contra calculatorului · 3 niveluri';

  @override
  String get startTwoPlayers => 'Doi jucători';

  @override
  String get startTwoPlayersHint => 'Un dispozitiv, pe rând';

  @override
  String get startOnline => 'Online – direct';

  @override
  String get startOnlineHint => 'Fără server sau cont, criptat integral';

  @override
  String get startCipherHint => 'Ascunde text ca partidă de șah';

  @override
  String get startShare => 'Distribuie';

  @override
  String get startSupport => 'Susține';

  @override
  String get themeDark => 'Întunecat';

  @override
  String get themeLight => 'Luminos';

  @override
  String get soundOn => 'Sunet pornit';

  @override
  String get soundOff => 'Sunet oprit';

  @override
  String get startTagline => 'Șah cu colți. De la dispozitiv la dispozitiv.';

  @override
  String get logoSemantics => 'Logo: bursuc de miere în fața unui cal de șah';

  @override
  String updateTitel(String version) {
    return 'Versiune nouă disponibilă: $version';
  }

  @override
  String get updateText =>
      'Browserul descarcă fișierul. Apoi deschide-l și atinge „Instalează”.';

  @override
  String get updateJetzt => 'Actualizează acum';

  @override
  String get updateSpaeter => 'Mai târziu';

  @override
  String get onlineWaitingPeer => 'Se așteaptă aplicația partenerului …';

  @override
  String get onlineStatusUpdateBoth => 'Actualizați amândoi aplicația';

  @override
  String get onlineUpdateBothTitle => 'Versiuni diferite ale aplicației';

  @override
  String get onlineUpdateBothBody =>
      'Cealaltă aplicație are o versiune mai veche sau mai nouă. Ca să nu apară mutări greșite, partida nu se joacă. Actualizați amândoi aplicația și reconectați-vă.';

  @override
  String get onlineDesync =>
      'Cele două table nu mai coincid. Partida a fost încheiată ca să nu apară mutări greșite.';

  @override
  String get onlineMoreActions => 'Mai multe acțiuni';

  @override
  String get onlineOfferDraw => 'Propune remiză';

  @override
  String get onlineDrawOfferPending =>
      'Remiză propusă – se așteaptă răspunsul …';

  @override
  String get onlineDrawOfferTitle => 'Propunere de remiză';

  @override
  String get onlineDrawOfferBody => 'Partenerul tău propune remiză. Accepți?';

  @override
  String get onlineAccept => 'Acceptă';

  @override
  String get onlineDecline => 'Refuză';

  @override
  String get onlineDrawAgreed => 'Remiză convenită.';

  @override
  String get onlineDrawDeclined => 'Propunerea ta de remiză a fost refuzată.';

  @override
  String get onlineRequestUndo => 'Cere anularea mutării';

  @override
  String get onlineUndoPending => 'Anulare cerută – se așteaptă răspunsul …';

  @override
  String get onlineUndoRequestTitle => 'Anularea mutării';

  @override
  String get onlineUndoRequestBody =>
      'Partenerul tău vrea să-și retragă ultima mutare. Ești de acord?';

  @override
  String get onlineUndoDone => 'Mutare anulată.';

  @override
  String get onlineUndoDeclined =>
      'Cererea ta de anulare a mutării a fost refuzată.';

  @override
  String get onlineOfferExpired => 'Oferta nu mai este valabilă.';

  @override
  String get promotionTitle => 'Transformă în …';

  @override
  String get aiColorChoice => 'Alege culoarea';

  @override
  String get aiColorWhite => 'Joacă cu albele';

  @override
  String get aiColorBlack => 'Joacă cu negrele';

  @override
  String get aiColorRandom => 'Culoare aleatorie';

  @override
  String gameYouPlayBlack(String level) {
    return 'Joci cu negrele (jos) · Nivel: $level';
  }

  @override
  String get shareCode => 'Distribuie codul';

  @override
  String announceMove(String piece, String square) {
    return '$piece mută la $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece capturează la $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: rocadă mică';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: rocadă mare';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, transformare în $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Șah!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Șah mat.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Pat – remiză.';
  }

  @override
  String get connHelpTitle => 'Cum te conectezi';

  @override
  String get connHelpStep1 =>
      '1. O persoană invită și îi trimite celeilalte codul de invitație, de exemplu prin Distribuie sau Copiază.';

  @override
  String get connHelpStep2 =>
      '2. Cealaltă persoană se alătură, lipește codul și trimite înapoi codul de răspuns.';

  @override
  String get connHelpStep3 =>
      '3. Persoana care a invitat lipește codul de răspuns și se conectează.';

  @override
  String get connHelpStep4 =>
      '4. Comparați amândoi codul de securitate, ideal la telefon sau în persoană. Confirmați doar dacă este identic.';

  @override
  String get connHelpNetwork =>
      'Bine de știut: pentru stabilirea conexiunii, aplicația folosește serviciul STUN de la Google. Acesta vede adresele voastre IP, dar nu și mutările sau mesajele. În unele rețele (de ex. rețele de firmă sau mobile) conexiunea nu se realizează; atunci ajută adesea o altă rețea, de exemplu Wi-Fi în loc de date mobile.';

  @override
  String get close => 'Închide';
}
