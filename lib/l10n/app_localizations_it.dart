// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get onboardingSkip => 'Salta';

  @override
  String get onboardingNext => 'Avanti';

  @override
  String get onboardingStart => 'Si comincia';

  @override
  String get onboarding1Title => 'Scacchi che mordono';

  @override
  String get onboarding1Body =>
      'Contro il Tasso (il computer) o in due sullo stesso dispositivo – in vista piatta dall\'alto o in vista da tavolo.';

  @override
  String get onboarding2Title => 'Da dispositivo a dispositivo';

  @override
  String get onboarding2Body =>
      'La partita online e la stanza privata passano direttamente tra due dispositivi (WebRTC, crittografia end-to-end) – nessun server, nessun account. Vi scambiate un codice e confermate un breve codice di sicurezza. Da lì in poi mosse, messaggi, immagini, PDF, audio e video viaggiano solo tra voi due.';

  @override
  String get onboarding3Title => 'Messaggio segreto nel gioco';

  @override
  String get onboarding3Body =>
      'Con una password, un messaggio può diventare una normalissima partita a scacchi – le mosse sono il messaggio. Anche questa non è un\'app di messaggistica: la sequenza di mosse devi trasmetterla tu.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Bianco';

  @override
  String get sideBlack => 'Nero';

  @override
  String get newGame => 'Nuova partita';

  @override
  String get backToMenu => 'Al menu';

  @override
  String get gameOverTitle => 'Partita finita';

  @override
  String checkmateWins(String winner) {
    return 'Scacco matto! Vince il $winner.';
  }

  @override
  String get resultStalemate => 'Stallo – patta.';

  @override
  String get resultThreefold => 'Patta per ripetizione di posizione.';

  @override
  String get resultInsufficientMaterial => 'Patta – materiale insufficiente.';

  @override
  String get resultDraw => 'Patta.';

  @override
  String get statusCheckmate => 'Scacco matto';

  @override
  String get statusDraw => 'Patta';

  @override
  String get statusComputerThinking => 'Il computer sta pensando …';

  @override
  String statusToMove(String side) {
    return 'Muove il $side';
  }

  @override
  String statusToMoveCheck(String side) {
    return 'Muove il $side  –  scacco!';
  }

  @override
  String get boardViewTop => 'Vista dall\'alto';

  @override
  String get boardViewTable => 'Vista da tavolo';

  @override
  String get undoMove => 'Annulla mossa';

  @override
  String get difficulty => 'Difficoltà';

  @override
  String get difficultyEasy => 'Facile';

  @override
  String get difficultyMedium => 'Medio';

  @override
  String get difficultyHard => 'Difficile';

  @override
  String gameYouPlayWhite(String level) {
    return 'Giochi col Bianco (in basso) · Livello: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Partita locale a due giocatori';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 're bianco',
      'queen': 'donna bianca',
      'rook': 'torre bianca',
      'bishop': 'alfiere bianco',
      'knight': 'cavallo bianco',
      'pawn': 'pedone bianco',
      'other': 'pezzo bianco',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 're nero',
      'queen': 'donna nera',
      'rook': 'torre nera',
      'bishop': 'alfiere nero',
      'knight': 'cavallo nero',
      'pawn': 'pedone nero',
      'other': 'pezzo nero',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'vuota';

  @override
  String get squareSelected => 'selezionato';

  @override
  String get squareMovePossible => 'mossa possibile';

  @override
  String get squareCapturePossible => 'cattura possibile';

  @override
  String get squareLastMove => 'ultima mossa';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Ruota la scacchiera a sinistra';

  @override
  String get boardRotateReset => 'Raddrizza la scacchiera';

  @override
  String get boardRotateRight => 'Ruota la scacchiera a destra';

  @override
  String get cipherTitle => 'Messaggio segreto';

  @override
  String get cipherHelpTooltip => 'Che cos\'è?';

  @override
  String get cipherTabEncode => 'Cifra';

  @override
  String get cipherTabDecode => 'Decifra';

  @override
  String get cipherHelpTitle => 'Le mosse sono il messaggio';

  @override
  String get cipherHelpBody1 =>
      'Questa non è un\'app di messaggistica. Non ci sono server, né consegna, né contatti – solo una sequenza di mosse che copi tu stesso e fai arrivare in qualche modo all\'altra persona (chat, e-mail, un bigliettino, come preferite). Chi vede la sequenza senza conoscere la password vede soltanto una normalissima partita a scacchi.';

  @override
  String get cipherHelpBody2 =>
      'I messaggi brevi (all\'incirca fino a ~200 caratteri) sono i più affidabili – con messaggi più lunghi il percorso casuale sulla scacchiera può finire in anticipo in un matto o uno stallo e viene allora ritentato automaticamente.';

  @override
  String get cipherHelpWarning =>
      'Password persa = messaggio perso per sempre. Non c\'è alcun recupero, nessuna opzione «Password dimenticata».';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Password troppo corta (almeno $min caratteri).';
  }

  @override
  String get cipherMovesCopied => 'Mosse copiate';

  @override
  String get cipherEncodeIntro =>
      'Cifra un testo con una password – il risultato sembra una normalissima partita a scacchi. I messaggi brevi (all\'incirca fino a ~200 caratteri) funzionano in modo più affidabile: con messaggi più lunghi il percorso casuale sulla scacchiera può finire in anticipo in un matto o uno stallo.';

  @override
  String get cipherMessageLabel => 'Messaggio';

  @override
  String get passwordLabel => 'Password';

  @override
  String get cipherEncodeButton => 'Cifra e mostra come partita';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semimosse',
      one: '$count semimossa',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Copia mosse';

  @override
  String get cipherPlayback => 'Riproduzione:';

  @override
  String cipherLengthOk(int length) {
    return '$length caratteri – nell\'intervallo affidabile.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length caratteri – può funzionare, i nuovi tentativi diventano più probabili.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length caratteri – ben oltre l\'intervallo consigliato.';
  }

  @override
  String get cipherNoValidMoves =>
      'Nessuna mossa valida trovata nel testo inserito.';

  @override
  String get cipherDecodeIntro =>
      'Incolla la sequenza di mosse (dalla scheda Cifra) e la password per riavere il messaggio.';

  @override
  String get cipherPasteMovesLabel => 'Incolla le mosse';

  @override
  String get cipherDecodeButton => 'Decifra messaggio';

  @override
  String get cipherDecodedMessage => 'Messaggio decifrato:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Mossa $ply / $total';
  }

  @override
  String get cipherPause => 'Pausa';

  @override
  String get cipherPlay => 'Riproduci';

  @override
  String get cipherStopReset => 'Stop e azzera';

  @override
  String get cipherSpeedFast => 'Veloce';

  @override
  String get cipherSpeedNormal => 'Normale';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Messaggio troppo lungo per il cifrario visivo (limite: $limit semimosse). Usa un messaggio più corto o una password più corta.';
  }

  @override
  String get cipherErrorTerminal =>
      'Il cifrario è finito in una posizione finale (matto/stallo) a metà della codifica. Cambia il messaggio o la password.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Mossa non valida o impossibile in questo punto della sequenza: «$move».';
  }

  @override
  String get cipherErrorUnknown =>
      'Errore sconosciuto durante la codifica del cifrario.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Troppe mosse per il cifrario visivo (limite: $limit semimosse).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Sequenza cifrata non valida (intestazione mancante o errata).';

  @override
  String get cipherErrorCorrupt =>
      'Dati cifrati danneggiati (la lunghezza non corrisponde all\'intestazione).';

  @override
  String get cipherErrorWrongPassword => 'Password errata o dati danneggiati.';

  @override
  String get connNotConnected => 'Non ancora connesso';

  @override
  String get connDisconnected => 'Connessione interrotta';

  @override
  String connChatFriend(String text) {
    return 'Amico:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Io:  $text';
  }

  @override
  String get connNotDecryptable => '[non decifrabile]';

  @override
  String get connConnectedE2e => 'Connesso e cifrato end-to-end.';

  @override
  String get connConnectedNoKey => 'Connesso (nessuna chiave!).';

  @override
  String get connCreatingInvite => 'Creazione invito …';

  @override
  String get connInviteReady =>
      'Codice d\'invito pronto. Mandalo al tuo amico.';

  @override
  String get connConnecting => 'Connessione …';

  @override
  String get connKeysExchanged => 'Chiavi scambiate, connessione …';

  @override
  String get connErrorAnswerInvalid => 'Errore: codice di risposta non valido';

  @override
  String get connCreatingAnswer => 'Creazione risposta …';

  @override
  String get connAnswerReady =>
      'Codice di risposta pronto. Rimandalo indietro.';

  @override
  String get connErrorInviteInvalid => 'Errore: codice d\'invito non valido';

  @override
  String get codeCopied => 'Codice copiato';

  @override
  String get connAbortedMismatch =>
      'Connessione annullata – il codice di sicurezza non corrispondeva.';

  @override
  String get connTitle => 'Connessione online (cifrata)';

  @override
  String get connStartChess => 'INIZIA LA PARTITA';

  @override
  String get fingerprintCompareTitle => 'Confronta il codice di sicurezza';

  @override
  String get fingerprintCompareBody =>
      'Leggi questo codice al tuo amico – di persona o tramite un canale diverso da quello del codice d\'invito. Solo se entrambe le parti vedono lo stesso codice la connessione è al sicuro da un attacco man-in-the-middle.';

  @override
  String get fingerprintNoMatch => 'NON corrisponde';

  @override
  String get fingerprintMatch => 'Corrisponde';

  @override
  String get connRoleIntro =>
      'Uno invita, l\'altro si unisce. Le chiavi viaggiano dentro il codice – dalla stretta di mano in poi tutto è cifrato end-to-end.';

  @override
  String get connInviteButton => 'Invita (crea codice)';

  @override
  String get connJoinButton => 'Unisciti (inserisci codice)';

  @override
  String get copyCode => 'Copia codice';

  @override
  String get connCodeNetworkInfo =>
      'Questo codice contiene anche informazioni di rete (tra cui gli indirizzi IP locali del tuo dispositivo) e usa un server STUN pubblico di Google (stun.l.google.com) per stabilire la connessione – non solo la chiave. Condividilo solo con la persona con cui vuoi davvero giocare.';

  @override
  String get connHostStep1 => '1. Manda questo codice d\'invito al tuo amico:';

  @override
  String get connHostStep2 =>
      '2. Incolla qui il codice di risposta del tuo amico:';

  @override
  String get connPasteAnswerHint => 'Incolla il codice di risposta …';

  @override
  String get connConnectButton => 'Connetti';

  @override
  String get connGuestStep1 => '1. Incolla il codice d\'invito del tuo amico:';

  @override
  String get connPasteInviteHint => 'Incolla il codice d\'invito …';

  @override
  String get connCreateAnswerButton => 'Crea risposta';

  @override
  String get connGuestStep2 =>
      '2. Rimanda questo codice di risposta al tuo amico:';

  @override
  String get connTestChat => 'Chat di prova cifrata:';

  @override
  String get messageHint => 'Messaggio …';

  @override
  String get send => 'Invia';

  @override
  String get connWireCiphertext =>
      'Ecco cosa è passato DAVVERO sulla linea (testo cifrato):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Connessione interrotta: $reason.';
  }

  @override
  String get onlineOpponentResigned =>
      'L\'avversario ha abbandonato – hai vinto!';

  @override
  String get onlineConnectionLost => 'Connessione con l\'avversario persa.';

  @override
  String get onlineResignQuestion => 'Abbandonare?';

  @override
  String get onlineResignConfirm => 'Vuoi davvero abbandonare la partita?';

  @override
  String get cancel => 'Annulla';

  @override
  String get onlineResign => 'Abbandona';

  @override
  String get onlineYouResigned => 'Hai abbandonato.';

  @override
  String get back => 'Indietro';

  @override
  String get onlineCheckmateWin => 'Scacco matto – hai vinto!';

  @override
  String get onlineCheckmateLose => 'Scacco matto – hai perso.';

  @override
  String get onlineDrawResult => 'Patta.';

  @override
  String get onlineStatusConnectionLost => 'Connessione persa';

  @override
  String get onlineYourTurn => 'Tocca a te';

  @override
  String get onlineOpponentsTurn => 'Tocca all\'avversario';

  @override
  String get onlineYourTurnCheck => 'Tocca a te  –  scacco!';

  @override
  String get onlineOpponentsTurnCheck => 'Tocca all\'avversario  –  scacco!';

  @override
  String onlineTitle(String side) {
    return 'Scacchi online ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Stanza privata (messaggi e file)';

  @override
  String get onlineFooter =>
      'Partita cifrata – ogni mossa passa sulla linea cifrata end-to-end.';

  @override
  String get lineErrorFlood => 'l\'altra parte invia troppo in una volta';

  @override
  String get lineErrorUndecryptable => 'un messaggio non è decifrabile';

  @override
  String get lineErrorSendFailed => 'invio non riuscito';

  @override
  String get roomErrorEvicted => 'Rimosso dalla memoria (troppi file)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Al massimo $max caratteri.';
  }

  @override
  String get roomErrorNotSent => 'Non inviato';

  @override
  String get roomErrorMaxFileSize => 'Al massimo 100 MB per file.';

  @override
  String get roomErrorTooManyTransfers =>
      'Ci sono troppi file in transito – aspetta che siano arrivati.';

  @override
  String get roomErrorTransferAborted => 'Trasferimento interrotto';

  @override
  String get roomErrorCancelled => 'Annullato';

  @override
  String get roomErrorCancelledBySender => 'Annullato dal mittente';

  @override
  String get roomErrorWrongOrder => 'Parti nell\'ordine sbagliato';

  @override
  String get roomErrorCorrupt => 'Dati danneggiati';

  @override
  String get roomErrorWrongLength => 'Parte di lunghezza errata';

  @override
  String get roomErrorTornOff => 'Trasferimento troncato';

  @override
  String get roomErrorIncomplete => 'File incompleto';

  @override
  String get roomErrorChecksum => 'Checksum errato – file scartato';

  @override
  String voiceFileName(String time) {
    return 'Messaggio-vocale-$time';
  }

  @override
  String get roomFriend => 'Amico';

  @override
  String get roomYou => 'Tu';

  @override
  String get roomRecordingDiscarded => 'Registrazione scartata.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Connessione persa – registrazione scartata.';

  @override
  String get roomNoMicrophone =>
      'Nessun microfono: consenti l\'accesso al microfono (browser: icona del lucchetto accanto all\'indirizzo).';

  @override
  String get roomRecordingTooShort =>
      'Registrazione troppo breve o illeggibile – non è stato inviato nulla.';

  @override
  String get roomVoiceNotSent => 'Messaggio vocale non inviato.';

  @override
  String roomFileTooBig(String name) {
    return '$name: più di 100 MB – non inviato.';
  }

  @override
  String get roomFileNotSent => 'File non inviato.';

  @override
  String get roomFileUnreadable => 'Impossibile leggere il file.';

  @override
  String get roomTitle => 'Stanza privata';

  @override
  String get roomSubtitle => 'Cifrato end-to-end · nessun server';

  @override
  String get roomSaveFailed => 'Impossibile salvare.';

  @override
  String get roomEmptyTitle => 'Solo voi due';

  @override
  String get roomEmptyBody =>
      'Messaggi, immagini, registrazioni vocali, PDF e video vanno direttamente da dispositivo a dispositivo – cifrati, senza server, senza account. Nulla viene salvato da nessuna parte: quando chiudete la stanza, la cronologia sparisce.';

  @override
  String get roomSendFileTooltip =>
      'Invia file (immagine, PDF, audio, video …)';

  @override
  String get roomMessageHint => 'Messaggio';

  @override
  String get roomRecordVoiceTooltip => 'Registra messaggio vocale';

  @override
  String get roomDiscardRecordingTooltip => 'Scarta registrazione';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Registrazione in corso, $minutes minuti $seconds secondi';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'Ancora $seconds s';
  }

  @override
  String get roomRecordingRunning => 'Registrazione …';

  @override
  String get roomSendVoiceTooltip => 'Invia messaggio vocale';

  @override
  String roomFileSemantics(String name, String size) {
    return 'File $name, $size';
  }

  @override
  String get roomDelivered => 'consegnato';

  @override
  String get roomSent => 'inviato';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Salva';

  @override
  String get roomNoPreview =>
      'Nessuna anteprima (immagine troppo grande o formato sconosciuto) – salvala per vederla.';

  @override
  String get roomImageCannotShow => 'L\'immagine non può essere mostrata qui';

  @override
  String get shareMessage =>
      'Honey Badger Chess – scacchi contro il computer, in due sullo stesso dispositivo oppure online direttamente da dispositivo a dispositivo, senza account:';

  @override
  String get shareOpenFailed => 'Impossibile aprire – puoi copiare il link.';

  @override
  String get shareMenuUnavailable =>
      'Menu di condivisione non disponibile – puoi copiare il link.';

  @override
  String get linkCopied => 'Link copiato';

  @override
  String get shareTitle => 'Condividi Honey Badger Chess';

  @override
  String get shareIntro =>
      'Manda l\'app agli amici – o fagli scansionare il codice QR. L\'app scelta si apre solo quando tocchi.';

  @override
  String get shareMoreApps => 'Altre app (menu di condivisione)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok e Telegram non hanno un proprio link di condivisione. Compaiono nel menu di condivisione solo se sono installate sul dispositivo.';

  @override
  String get copyLink => 'Copia link';

  @override
  String get shareQrHint =>
      'Scansiona con la fotocamera del telefono per aprire l\'app.\nIl codice QR viene generato sul tuo dispositivo.';

  @override
  String qrCodeSemantics(String data) {
    return 'Codice QR: $data';
  }

  @override
  String get getOnPhoneTitle => 'Portala sul telefono';

  @override
  String get getOnPhoneHint => 'App Android o come app su iPhone';

  @override
  String get androidDownload => 'Scarica l\'app Android';

  @override
  String get androidInstallHelp =>
      'Apri il file, poi «Installa». Android chiede una volta se il browser può installare app – è normale per le app esterne al Play Store. Nessun account, nessuna pubblicità.';

  @override
  String get androidOld32bit =>
      'Telefono più vecchio (32 bit)? Usa questa versione';

  @override
  String get allVersionsChecksums => 'Tutte le versioni + checksum (SHA-256)';

  @override
  String get iosHeading => 'iPhone e iPad';

  @override
  String get iosInstallHelp =>
      'Apri questa pagina in Safari → icona Condividi (quadrato con freccia) → «Aggiungi alla schermata Home». L\'app si avvia poi come una normale app, senza barra degli indirizzi.';

  @override
  String get noDownloadHeading => 'Senza download (qualsiasi telefono)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: menu ⋮ → «Installa app» o «Aggiungi a schermata Home».';

  @override
  String get laptopToPhoneHeading => 'Dal portatile al telefono';

  @override
  String get scanWithCamera => 'Scansiona con la fotocamera del telefono:';

  @override
  String qrToAppAddress(String url) {
    return 'Codice QR per l\'indirizzo dell\'app $url';
  }

  @override
  String get legalTitle => 'Note legali';

  @override
  String get legalPrivacy => 'Privacy';

  @override
  String get legalImprint => 'Note legali (Impressum)';

  @override
  String get legalLicenses => 'Licenze open source';

  @override
  String get legalGermanBinding =>
      'Questo testo è disponibile solo in tedesco. La versione tedesca è quella giuridicamente vincolante.';

  @override
  String get languageTitle => 'Lingua';

  @override
  String get languageDevice => 'Lingua del dispositivo';

  @override
  String get languageSearchHint => 'Cerca lingua …';

  @override
  String get languageNoMatch => 'Nessuna lingua trovata';

  @override
  String get supportTitle => 'Sostieni Honey Badger Chess';

  @override
  String get supportBody =>
      'L\'app è gratuita e senza pubblicità. Le partite online passano direttamente tra i dispositivi. Se vuoi comunque lasciare qualcosa, puoi fare una donazione volontaria tramite PayPal:';

  @override
  String get copyFailedSelectLink => 'Impossibile copiare – seleziona il link';

  @override
  String get startVsBadger => 'Contro il Tasso';

  @override
  String get startVsBadgerHint => 'Contro il computer · 3 livelli';

  @override
  String get startTwoPlayers => 'In due';

  @override
  String get startTwoPlayersHint => 'Un dispositivo, a turno';

  @override
  String get startOnline => 'Online – diretto';

  @override
  String get startOnlineHint => 'Senza server né account, cifrato end-to-end';

  @override
  String get startCipherHint => 'Nascondi un testo in una partita';

  @override
  String get startShare => 'Condividi';

  @override
  String get startSupport => 'Sostieni';

  @override
  String get themeDark => 'Scuro';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get soundOn => 'Audio sì';

  @override
  String get soundOff => 'Audio no';

  @override
  String get startTagline =>
      'Scacchi che mordono. Da dispositivo a dispositivo.';

  @override
  String get logoSemantics =>
      'Logo: tasso del miele davanti a un cavallo degli scacchi';

  @override
  String updateTitel(String version) {
    return 'Nuova versione $version disponibile';
  }

  @override
  String get updateText =>
      'Il browser scarica il file. Poi aprilo e tocca «Installa».';

  @override
  String get updateJetzt => 'Aggiorna ora';

  @override
  String get updateSpaeter => 'Più tardi';

  @override
  String get onlineWaitingPeer => 'In attesa dell\'app dell\'avversario …';

  @override
  String get onlineStatusUpdateBoth => 'Aggiornate entrambi l\'app';

  @override
  String get onlineUpdateBothTitle => 'Versioni dell\'app diverse';

  @override
  String get onlineUpdateBothBody =>
      'L\'altra app ha una versione più vecchia o più recente. Per evitare mosse errate, la partita non si gioca. Aggiornate entrambi l\'app e riconnettetevi.';

  @override
  String get onlineDesync =>
      'Le due scacchiere non coincidono più. La partita è stata chiusa per evitare mosse errate.';

  @override
  String get onlineMoreActions => 'Altre azioni';

  @override
  String get onlineOfferDraw => 'Proponi patta';

  @override
  String get onlineDrawOfferPending =>
      'Patta proposta – in attesa di risposta …';

  @override
  String get onlineDrawOfferTitle => 'Proposta di patta';

  @override
  String get onlineDrawOfferBody => 'L\'avversario propone patta. Accetti?';

  @override
  String get onlineAccept => 'Accetta';

  @override
  String get onlineDecline => 'Rifiuta';

  @override
  String get onlineDrawAgreed => 'Patta concordata.';

  @override
  String get onlineDrawDeclined =>
      'La tua proposta di patta è stata rifiutata.';

  @override
  String get onlineRequestUndo => 'Chiedi di ritirare la mossa';

  @override
  String get onlineUndoPending => 'Richiesta inviata – in attesa di risposta …';

  @override
  String get onlineUndoRequestTitle => 'Ritiro della mossa';

  @override
  String get onlineUndoRequestBody =>
      'L\'avversario vuole ritirare la sua ultima mossa. Sei d\'accordo?';

  @override
  String get onlineUndoDone => 'Mossa ritirata.';

  @override
  String get onlineUndoDeclined =>
      'La tua richiesta di ritirare la mossa è stata rifiutata.';

  @override
  String get onlineOfferExpired => 'La proposta non è più valida.';

  @override
  String get promotionTitle => 'Promuovi a …';

  @override
  String get aiColorChoice => 'Scegli colore';

  @override
  String get aiColorWhite => 'Gioca col Bianco';

  @override
  String get aiColorBlack => 'Gioca col Nero';

  @override
  String get aiColorRandom => 'Colore casuale';

  @override
  String gameYouPlayBlack(String level) {
    return 'Giochi col Nero (in basso) · Livello: $level';
  }

  @override
  String get shareCode => 'Condividi codice';

  @override
  String announceMove(String piece, String square) {
    return '$piece in $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece cattura in $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: arrocco corto';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: arrocco lungo';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, promozione a $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Scacco!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Scacco matto.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Stallo – patta.';
  }

  @override
  String get connHelpTitle => 'Come connettersi';

  @override
  String get connHelpStep1 =>
      '1. Una persona invita e manda il proprio codice d\'invito all\'altra, per esempio con Condividi o Copia.';

  @override
  String get connHelpStep2 =>
      '2. L\'altra persona si unisce, incolla il codice e rimanda indietro il codice di risposta.';

  @override
  String get connHelpStep3 =>
      '3. La persona che ha invitato incolla il codice di risposta e si connette.';

  @override
  String get connHelpStep4 =>
      '4. Confrontate entrambi il codice di sicurezza, meglio al telefono o di persona. Confermate solo se è identico.';

  @override
  String get connHelpNetwork =>
      'Buono a sapersi: per stabilire la connessione l\'app usa il servizio STUN di Google. Questo vede i vostri indirizzi IP, ma non le mosse né i messaggi. In alcune reti (ad es. aziendali o mobili) la connessione non si stabilisce; spesso aiuta allora un\'altra rete, per esempio il Wi-Fi invece della rete mobile.';

  @override
  String get close => 'Chiudi';
}
