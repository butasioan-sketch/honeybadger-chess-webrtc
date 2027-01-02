// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get onboardingSkip => 'Omitir';

  @override
  String get onboardingNext => 'Siguiente';

  @override
  String get onboardingStart => '¡Vamos!';

  @override
  String get onboarding1Title => 'Ajedrez con mordida';

  @override
  String get onboarding1Body =>
      'Contra el Tejón (el ordenador) o entre dos en un mismo dispositivo – en vista plana desde arriba o en vista de mesa.';

  @override
  String get onboarding2Title => 'De dispositivo a dispositivo';

  @override
  String get onboarding2Body =>
      'La partida online y la sala privada van directamente entre dos dispositivos (WebRTC, cifrado de extremo a extremo) – sin servidor, sin cuenta. Intercambiáis un código y confirmáis un breve código de seguridad. Después, las jugadas, mensajes, imágenes, PDF, audios y vídeos solo circulan entre vosotros dos.';

  @override
  String get onboarding3Title => 'Mensaje secreto en la partida';

  @override
  String get onboarding3Body =>
      'Con una contraseña, un mensaje se puede convertir en una partida de ajedrez totalmente normal – las jugadas son el mensaje. Tampoco es un servicio de mensajería: tienes que pasar tú mismo la secuencia de jugadas.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Blancas';

  @override
  String get sideBlack => 'Negras';

  @override
  String get newGame => 'Nueva partida';

  @override
  String get backToMenu => 'Al menú';

  @override
  String get gameOverTitle => 'Partida terminada';

  @override
  String checkmateWins(String winner) {
    return '¡Jaque mate! Ganan $winner.';
  }

  @override
  String get resultStalemate => 'Ahogado – tablas.';

  @override
  String get resultThreefold => 'Tablas por repetición de posición.';

  @override
  String get resultInsufficientMaterial => 'Tablas – material insuficiente.';

  @override
  String get resultDraw => 'Tablas.';

  @override
  String get statusCheckmate => 'Jaque mate';

  @override
  String get statusDraw => 'Tablas';

  @override
  String get statusComputerThinking => 'El ordenador está pensando …';

  @override
  String statusToMove(String side) {
    return 'Juegan $side';
  }

  @override
  String statusToMoveCheck(String side) {
    return 'Juegan $side  –  ¡jaque!';
  }

  @override
  String get boardViewTop => 'Vista superior';

  @override
  String get boardViewTable => 'Vista de mesa';

  @override
  String get undoMove => 'Deshacer jugada';

  @override
  String get difficulty => 'Dificultad';

  @override
  String get difficultyEasy => 'Fácil';

  @override
  String get difficultyMedium => 'Media';

  @override
  String get difficultyHard => 'Difícil';

  @override
  String gameYouPlayWhite(String level) {
    return 'Juegas con blancas (abajo) · Nivel: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Partida local de dos jugadores';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'rey blanco',
      'queen': 'dama blanca',
      'rook': 'torre blanca',
      'bishop': 'alfil blanco',
      'knight': 'caballo blanco',
      'pawn': 'peón blanco',
      'other': 'pieza blanca',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'rey negro',
      'queen': 'dama negra',
      'rook': 'torre negra',
      'bishop': 'alfil negro',
      'knight': 'caballo negro',
      'pawn': 'peón negro',
      'other': 'pieza negra',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'vacía';

  @override
  String get squareSelected => 'seleccionado';

  @override
  String get squareMovePossible => 'jugada posible';

  @override
  String get squareCapturePossible => 'captura posible';

  @override
  String get squareLastMove => 'última jugada';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Girar tablero a la izquierda';

  @override
  String get boardRotateReset => 'Enderezar tablero';

  @override
  String get boardRotateRight => 'Girar tablero a la derecha';

  @override
  String get cipherTitle => 'Mensaje secreto';

  @override
  String get cipherHelpTooltip => '¿Qué es esto?';

  @override
  String get cipherTabEncode => 'Cifrar';

  @override
  String get cipherTabDecode => 'Descifrar';

  @override
  String get cipherHelpTitle => 'Las jugadas son el mensaje';

  @override
  String get cipherHelpBody1 =>
      'Esto no es un servicio de mensajería. No hay servidores, ni entrega, ni contactos – solo una secuencia de jugadas que copias tú mismo y haces llegar de algún modo a la otra persona (chat, correo, un papelito, lo que queráis). Quien vea la secuencia sin conocer la contraseña solo ve una partida de ajedrez totalmente normal.';

  @override
  String get cipherHelpBody2 =>
      'Los mensajes cortos (hasta unos ~200 caracteres) son los más fiables – con mensajes más largos, el recorrido aleatorio por el tablero puede terminar antes de tiempo en mate o ahogado y entonces se reintenta automáticamente.';

  @override
  String get cipherHelpWarning =>
      'Contraseña perdida = mensaje perdido para siempre. No hay recuperación ni opción de «¿Olvidaste la contraseña?».';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Contraseña demasiado corta (mín. $min caracteres).';
  }

  @override
  String get cipherMovesCopied => 'Jugadas copiadas';

  @override
  String get cipherEncodeIntro =>
      'Cifra un texto con una contraseña – el resultado parece una partida de ajedrez totalmente normal. Los mensajes cortos (hasta unos ~200 caracteres) funcionan de forma más fiable: con mensajes más largos, el recorrido aleatorio por el tablero puede terminar antes de tiempo en mate o ahogado.';

  @override
  String get cipherMessageLabel => 'Mensaje';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get cipherEncodeButton => 'Cifrar y mostrar como partida';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count medias jugadas',
      one: '$count media jugada',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Copiar jugadas';

  @override
  String get cipherPlayback => 'Reproducción:';

  @override
  String cipherLengthOk(int length) {
    return '$length caracteres – dentro del rango fiable.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length caracteres – puede funcionar, los reintentos son más probables.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length caracteres – muy por encima del rango recomendado.';
  }

  @override
  String get cipherNoValidMoves =>
      'No se encontraron jugadas válidas en la entrada.';

  @override
  String get cipherDecodeIntro =>
      'Pega la secuencia de jugadas (de la pestaña Cifrar) y la contraseña para recuperar el mensaje.';

  @override
  String get cipherPasteMovesLabel => 'Pegar jugadas';

  @override
  String get cipherDecodeButton => 'Descifrar mensaje';

  @override
  String get cipherDecodedMessage => 'Mensaje descifrado:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Jugada $ply / $total';
  }

  @override
  String get cipherPause => 'Pausa';

  @override
  String get cipherPlay => 'Reproducir';

  @override
  String get cipherStopReset => 'Detener y reiniciar';

  @override
  String get cipherSpeedFast => 'Rápido';

  @override
  String get cipherSpeedNormal => 'Normal';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Mensaje demasiado largo para el cifrado visual (límite: $limit medias jugadas). Usa un mensaje o una contraseña más cortos.';
  }

  @override
  String get cipherErrorTerminal =>
      'El cifrado ha llegado a una posición final (mate/ahogado) a mitad de la codificación. Cambia el mensaje o la contraseña.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Jugada no válida o imposible en este punto de la secuencia: «$move».';
  }

  @override
  String get cipherErrorUnknown => 'Error desconocido al codificar el cifrado.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Demasiadas jugadas para el cifrado visual (límite: $limit medias jugadas).';
  }

  @override
  String get cipherErrorNoHeader =>
      'No es una secuencia cifrada válida (cabecera ausente o incorrecta).';

  @override
  String get cipherErrorCorrupt =>
      'Datos cifrados dañados (la longitud no coincide con la cabecera).';

  @override
  String get cipherErrorWrongPassword =>
      'Contraseña incorrecta o datos dañados.';

  @override
  String get connNotConnected => 'Aún no conectado';

  @override
  String get connDisconnected => 'Conexión cortada';

  @override
  String connChatFriend(String text) {
    return 'Amigo:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Yo:  $text';
  }

  @override
  String get connNotDecryptable => '[no se puede descifrar]';

  @override
  String get connConnectedE2e => 'Conectado y cifrado de extremo a extremo.';

  @override
  String get connConnectedNoKey => 'Conectado (¡sin clave!).';

  @override
  String get connCreatingInvite => 'Creando invitación …';

  @override
  String get connInviteReady =>
      'Código de invitación listo. Envíaselo a tu amigo.';

  @override
  String get connConnecting => 'Conectando …';

  @override
  String get connKeysExchanged => 'Claves intercambiadas, conectando …';

  @override
  String get connErrorAnswerInvalid => 'Error: código de respuesta no válido';

  @override
  String get connCreatingAnswer => 'Creando respuesta …';

  @override
  String get connAnswerReady => 'Código de respuesta listo. Envíalo de vuelta.';

  @override
  String get connErrorInviteInvalid => 'Error: código de invitación no válido';

  @override
  String get codeCopied => 'Código copiado';

  @override
  String get connAbortedMismatch =>
      'Conexión cancelada – el código de seguridad no coincidía.';

  @override
  String get connTitle => 'Conectar online (cifrado)';

  @override
  String get connStartChess => 'EMPEZAR PARTIDA';

  @override
  String get fingerprintCompareTitle => 'Comparar código de seguridad';

  @override
  String get fingerprintCompareBody =>
      'Léele este código en voz alta a tu amigo – en persona o por un canal distinto al del código de invitación. Solo si ambos lados ven el mismo código, la conexión está a salvo de un ataque de intermediario.';

  @override
  String get fingerprintNoMatch => 'NO coincide';

  @override
  String get fingerprintMatch => 'Coincide';

  @override
  String get connRoleIntro =>
      'Uno invita y el otro se une. Las claves viajan dentro del código – a partir del apretón de manos, todo va cifrado de extremo a extremo.';

  @override
  String get connInviteButton => 'Invitar (crear código)';

  @override
  String get connJoinButton => 'Unirse (introducir código)';

  @override
  String get copyCode => 'Copiar código';

  @override
  String get connCodeNetworkInfo =>
      'Este código también contiene información de red (entre otras, las direcciones IP locales de tu dispositivo) y usa un servidor STUN público de Google (stun.l.google.com) para establecer la conexión – no solo la clave. Compártelo solo con la persona con la que de verdad quieres jugar.';

  @override
  String get connHostStep1 => '1. Envía este código de invitación a tu amigo:';

  @override
  String get connHostStep2 =>
      '2. Pega aquí el código de respuesta de tu amigo:';

  @override
  String get connPasteAnswerHint => 'Pegar código de respuesta …';

  @override
  String get connConnectButton => 'Conectar';

  @override
  String get connGuestStep1 => '1. Pega el código de invitación de tu amigo:';

  @override
  String get connPasteInviteHint => 'Pegar código de invitación …';

  @override
  String get connCreateAnswerButton => 'Crear respuesta';

  @override
  String get connGuestStep2 =>
      '2. Envía este código de respuesta de vuelta a tu amigo:';

  @override
  String get connTestChat => 'Chat de prueba cifrado:';

  @override
  String get messageHint => 'Mensaje …';

  @override
  String get send => 'Enviar';

  @override
  String get connWireCiphertext =>
      'Esto es lo que REALMENTE pasó por la línea (texto cifrado):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Conexión cortada: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Tu rival ha abandonado – ¡ganas!';

  @override
  String get onlineConnectionLost => 'Se perdió la conexión con el rival.';

  @override
  String get onlineResignQuestion => '¿Abandonar?';

  @override
  String get onlineResignConfirm => '¿De verdad quieres abandonar la partida?';

  @override
  String get cancel => 'Cancelar';

  @override
  String get onlineResign => 'Abandonar';

  @override
  String get onlineYouResigned => 'Has abandonado.';

  @override
  String get back => 'Atrás';

  @override
  String get onlineCheckmateWin => 'Jaque mate – ¡ganas!';

  @override
  String get onlineCheckmateLose => 'Jaque mate – pierdes.';

  @override
  String get onlineDrawResult => 'Tablas.';

  @override
  String get onlineStatusConnectionLost => 'Conexión perdida';

  @override
  String get onlineYourTurn => 'Te toca';

  @override
  String get onlineOpponentsTurn => 'Le toca al rival';

  @override
  String get onlineYourTurnCheck => 'Te toca  –  ¡jaque!';

  @override
  String get onlineOpponentsTurnCheck => 'Le toca al rival  –  ¡jaque!';

  @override
  String onlineTitle(String side) {
    return 'Ajedrez online ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Sala privada (mensajes y archivos)';

  @override
  String get onlineFooter =>
      'Partida cifrada – cada jugada viaja por la línea cifrada de extremo a extremo (E2E).';

  @override
  String get lineErrorFlood => 'el otro lado envía demasiado a la vez';

  @override
  String get lineErrorUndecryptable => 'no se pudo descifrar un mensaje';

  @override
  String get lineErrorSendFailed => 'error al enviar';

  @override
  String get roomErrorEvicted =>
      'Eliminado de la memoria (demasiados archivos)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Máximo $max caracteres.';
  }

  @override
  String get roomErrorNotSent => 'No enviado';

  @override
  String get roomErrorMaxFileSize => 'Máximo 100 MB por archivo.';

  @override
  String get roomErrorTooManyTransfers =>
      'Ahora mismo hay demasiados archivos en camino – espera a que lleguen.';

  @override
  String get roomErrorTransferAborted => 'Transferencia interrumpida';

  @override
  String get roomErrorCancelled => 'Cancelado';

  @override
  String get roomErrorCancelledBySender => 'Cancelado por el remitente';

  @override
  String get roomErrorWrongOrder => 'Partes en orden incorrecto';

  @override
  String get roomErrorCorrupt => 'Datos dañados';

  @override
  String get roomErrorWrongLength => 'Parte con longitud incorrecta';

  @override
  String get roomErrorTornOff => 'Transferencia cortada';

  @override
  String get roomErrorIncomplete => 'Archivo incompleto';

  @override
  String get roomErrorChecksum =>
      'Suma de comprobación incorrecta – archivo descartado';

  @override
  String voiceFileName(String time) {
    return 'Mensaje-de-voz-$time';
  }

  @override
  String get roomFriend => 'Amigo';

  @override
  String get roomYou => 'Tú';

  @override
  String get roomRecordingDiscarded => 'Grabación descartada.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Sin conexión – grabación descartada.';

  @override
  String get roomNoMicrophone =>
      'Sin micrófono: permite el acceso al micrófono (navegador: icono del candado junto a la dirección).';

  @override
  String get roomRecordingTooShort =>
      'Grabación demasiado corta o ilegible – no se envió nada.';

  @override
  String get roomVoiceNotSent => 'Mensaje de voz no enviado.';

  @override
  String roomFileTooBig(String name) {
    return '$name: más de 100 MB – no enviado.';
  }

  @override
  String get roomFileNotSent => 'Archivo no enviado.';

  @override
  String get roomFileUnreadable => 'No se pudo leer el archivo.';

  @override
  String get roomTitle => 'Sala privada';

  @override
  String get roomSubtitle => 'Cifrado de extremo a extremo · sin servidor';

  @override
  String get roomSaveFailed => 'No se puede guardar.';

  @override
  String get roomEmptyTitle => 'Solo vosotros dos';

  @override
  String get roomEmptyBody =>
      'Mensajes, imágenes, grabaciones de voz, PDF y vídeos van directamente de dispositivo a dispositivo – cifrados, sin servidor, sin cuenta. No se guarda nada en ningún sitio: si cerráis la sala, el historial desaparece.';

  @override
  String get roomSendFileTooltip =>
      'Enviar archivo (imagen, PDF, audio, vídeo …)';

  @override
  String get roomMessageHint => 'Mensaje';

  @override
  String get roomRecordVoiceTooltip => 'Grabar mensaje de voz';

  @override
  String get roomDiscardRecordingTooltip => 'Descartar grabación';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Grabando, $minutes minutos $seconds segundos';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'Quedan $seconds s';
  }

  @override
  String get roomRecordingRunning => 'Grabando …';

  @override
  String get roomSendVoiceTooltip => 'Enviar mensaje de voz';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Archivo $name, $size';
  }

  @override
  String get roomDelivered => 'entregado';

  @override
  String get roomSent => 'enviado';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Guardar';

  @override
  String get roomNoPreview =>
      'Sin vista previa (imagen demasiado grande o formato desconocido) – guárdala para verla.';

  @override
  String get roomImageCannotShow => 'La imagen no se puede mostrar aquí';

  @override
  String get shareMessage =>
      'Honey Badger Chess – ajedrez contra el ordenador, entre dos en un dispositivo u online directamente de dispositivo a dispositivo, sin cuenta:';

  @override
  String get shareOpenFailed => 'No se pudo abrir – puedes copiar el enlace.';

  @override
  String get shareMenuUnavailable =>
      'Menú de compartir no disponible – puedes copiar el enlace.';

  @override
  String get linkCopied => 'Enlace copiado';

  @override
  String get shareTitle => 'Compartir Honey Badger Chess';

  @override
  String get shareIntro =>
      'Envía la app a tus amigos – o deja que escaneen el código QR. La app elegida solo se abre cuando tocas.';

  @override
  String get shareMoreApps => 'Más apps (menú de compartir)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok y Telegram no tienen enlace propio para compartir. Solo aparecen en el menú de compartir si están instaladas en el dispositivo.';

  @override
  String get copyLink => 'Copiar enlace';

  @override
  String get shareQrHint =>
      'Escanéalo con la cámara del móvil para abrir la app.\nEl código QR se genera en tu dispositivo.';

  @override
  String qrCodeSemantics(String data) {
    return 'Código QR: $data';
  }

  @override
  String get getOnPhoneTitle => 'Llévala al móvil';

  @override
  String get getOnPhoneHint => 'App de Android o como app en el iPhone';

  @override
  String get androidDownload => 'Descargar app de Android';

  @override
  String get androidInstallHelp =>
      'Abre el archivo y luego «Instalar». Android pregunta una vez si el navegador puede instalar apps – es normal en apps de fuera de Play Store. Sin cuenta, sin anuncios.';

  @override
  String get androidOld32bit =>
      '¿Móvil más antiguo (32 bits)? Usa esta versión';

  @override
  String get allVersionsChecksums =>
      'Todas las versiones + sumas de comprobación (SHA-256)';

  @override
  String get iosHeading => 'iPhone y iPad';

  @override
  String get iosInstallHelp =>
      'Abre esta página en Safari → icono Compartir (cuadrado con flecha) → «Añadir a pantalla de inicio». La app se abrirá entonces como una app normal, sin barra de direcciones.';

  @override
  String get noDownloadHeading => 'Sin descarga (cualquier móvil)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: menú ⋮ → «Instalar aplicación» o «Añadir a pantalla de inicio».';

  @override
  String get laptopToPhoneHeading => 'Del portátil al móvil';

  @override
  String get scanWithCamera => 'Escanéalo con la cámara del móvil:';

  @override
  String qrToAppAddress(String url) {
    return 'Código QR a la dirección de la app $url';
  }

  @override
  String get legalTitle => 'Legal';

  @override
  String get legalPrivacy => 'Privacidad';

  @override
  String get legalImprint => 'Aviso legal (Impressum)';

  @override
  String get legalLicenses => 'Licencias de código abierto';

  @override
  String get legalGermanBinding =>
      'Este texto solo está disponible en alemán. La versión alemana es la jurídicamente vinculante.';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageDevice => 'Idioma del dispositivo';

  @override
  String get languageSearchHint => 'Buscar idioma …';

  @override
  String get languageNoMatch => 'No se encontró ningún idioma';

  @override
  String get supportTitle => 'Apoyar Honey Badger Chess';

  @override
  String get supportBody =>
      'La app es gratuita y sin anuncios. Las partidas online van directamente entre los dispositivos. Si aun así quieres dejar algo, puedes hacer un donativo voluntario por PayPal:';

  @override
  String get copyFailedSelectLink =>
      'No se puede copiar – selecciona el enlace';

  @override
  String get startVsBadger => 'Contra el Tejón';

  @override
  String get startVsBadgerHint => 'Contra el ordenador · 3 niveles';

  @override
  String get startTwoPlayers => 'Entre dos';

  @override
  String get startTwoPlayersHint => 'Un dispositivo, por turnos';

  @override
  String get startOnline => 'Online – directo';

  @override
  String get startOnlineHint =>
      'Sin servidor ni cuenta, cifrado de extremo a extremo';

  @override
  String get startCipherHint => 'Ocultar texto en una partida';

  @override
  String get startShare => 'Compartir';

  @override
  String get startSupport => 'Apoyar';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeLight => 'Claro';

  @override
  String get soundOn => 'Sonido sí';

  @override
  String get soundOff => 'Sonido no';

  @override
  String get startTagline =>
      'Ajedrez con mordida. De dispositivo a dispositivo.';

  @override
  String get logoSemantics =>
      'Logo: ratel (tejón de la miel) delante de un caballo de ajedrez';

  @override
  String updateTitel(String version) {
    return 'Nueva versión $version disponible';
  }

  @override
  String get updateText =>
      'El navegador descarga el archivo. Después ábrelo y toca «Instalar».';

  @override
  String get updateJetzt => 'Actualizar ahora';

  @override
  String get updateSpaeter => 'Más tarde';

  @override
  String get onlineWaitingPeer => 'Esperando la app de tu rival…';

  @override
  String get onlineStatusUpdateBoth => 'Ambos deben actualizar la app';

  @override
  String get onlineUpdateBothTitle => 'Versiones de la app distintas';

  @override
  String get onlineUpdateBothBody =>
      'La otra app tiene una versión más antigua o más reciente. Para evitar jugadas erróneas, no se juega. Ambos deben actualizar la app y volver a conectarse.';

  @override
  String get onlineDesync =>
      'Los dos tableros ya no coinciden. La partida ha terminado para evitar jugadas erróneas.';

  @override
  String get onlineMoreActions => 'Más acciones';

  @override
  String get onlineOfferDraw => 'Ofrecer tablas';

  @override
  String get onlineDrawOfferPending =>
      'Tablas ofrecidas – esperando respuesta…';

  @override
  String get onlineDrawOfferTitle => 'Oferta de tablas';

  @override
  String get onlineDrawOfferBody => 'Tu rival ofrece tablas. ¿Aceptas?';

  @override
  String get onlineAccept => 'Aceptar';

  @override
  String get onlineDecline => 'Rechazar';

  @override
  String get onlineDrawAgreed => 'Tablas acordadas.';

  @override
  String get onlineDrawDeclined => 'Tu oferta de tablas fue rechazada.';

  @override
  String get onlineRequestUndo => 'Pedir deshacer jugada';

  @override
  String get onlineUndoPending => 'Petición enviada – esperando respuesta…';

  @override
  String get onlineUndoRequestTitle => 'Deshacer jugada';

  @override
  String get onlineUndoRequestBody =>
      'Tu rival quiere deshacer su última jugada. ¿Estás de acuerdo?';

  @override
  String get onlineUndoDone => 'Jugada deshecha.';

  @override
  String get onlineUndoDeclined =>
      'Tu petición de deshacer la jugada fue rechazada.';

  @override
  String get onlineOfferExpired => 'La oferta ya no es válida.';

  @override
  String get promotionTitle => 'Coronar en…';

  @override
  String get aiColorChoice => 'Elegir color';

  @override
  String get aiColorWhite => 'Jugar con blancas';

  @override
  String get aiColorBlack => 'Jugar con negras';

  @override
  String get aiColorRandom => 'Color al azar';

  @override
  String gameYouPlayBlack(String level) {
    return 'Juegas con negras (abajo) · Nivel: $level';
  }

  @override
  String get shareCode => 'Compartir código';

  @override
  String announceMove(String piece, String square) {
    return '$piece a $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece captura en $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: enroque corto';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: enroque largo';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, coronación: $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. ¡Jaque!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Jaque mate.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Ahogado – tablas.';
  }

  @override
  String get connHelpTitle => 'Cómo conectarse';

  @override
  String get connHelpStep1 =>
      '1. Una persona invita y envía su código de invitación a la otra, por ejemplo compartiéndolo o copiándolo.';

  @override
  String get connHelpStep2 =>
      '2. La otra persona se une, pega el código y devuelve el código de respuesta.';

  @override
  String get connHelpStep3 =>
      '3. Quien invitó pega el código de respuesta y conecta.';

  @override
  String get connHelpStep4 =>
      '4. Ambos comparan el código de seguridad, mejor por teléfono o en persona. Confirma solo si coincide.';

  @override
  String get connHelpNetwork =>
      'Bueno saberlo: para establecer la conexión, la app usa el servicio STUN de Google. Este ve las direcciones IP de ambos, pero no las jugadas ni los mensajes. En algunas redes (p. ej., de empresa o móviles) no se logra la conexión; entonces suele ayudar otra red, por ejemplo wifi en lugar de datos móviles.';

  @override
  String get close => 'Cerrar';
}
