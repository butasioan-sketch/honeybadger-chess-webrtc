// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get onboardingSkip => 'Überspringen';

  @override
  String get onboardingNext => 'Weiter';

  @override
  String get onboardingStart => 'Los geht\'s';

  @override
  String get onboarding1Title => 'Schach mit Biss';

  @override
  String get onboarding1Body =>
      'Gegen den Dachs (den Computer) oder zu zweit an einem Gerät – flach von oben oder als Tischansicht.';

  @override
  String get onboarding2Title => 'Direkt von Gerät zu Gerät';

  @override
  String get onboarding2Body =>
      'Online-Partie und privater Raum laufen direkt zwischen zwei Geräten (WebRTC, Ende-zu-Ende verschlüsselt) – kein Server, kein Konto. Ihr tauscht einen Code aus und bestätigt einen kurzen Sicherheitscode. Dann gehen Züge, Nachrichten, Bilder, PDFs, Audio und Videos nur zwischen euch zweien hin und her.';

  @override
  String get onboarding3Title => 'Geheimbotschaft im Spiel';

  @override
  String get onboarding3Body =>
      'Eine Nachricht lässt sich mit einem Passwort in eine ganz normale Schachpartie verwandeln - die Züge sind die Nachricht. Auch das ist kein Messenger: du musst die Zugfolge selbst weitergeben.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Weiß';

  @override
  String get sideBlack => 'Schwarz';

  @override
  String get newGame => 'Neues Spiel';

  @override
  String get backToMenu => 'Zum Menü';

  @override
  String get gameOverTitle => 'Spiel beendet';

  @override
  String checkmateWins(String winner) {
    return 'Schachmatt! $winner gewinnt.';
  }

  @override
  String get resultStalemate => 'Patt - unentschieden.';

  @override
  String get resultThreefold => 'Remis durch Stellungswiederholung.';

  @override
  String get resultInsufficientMaterial => 'Remis - zu wenig Material.';

  @override
  String get resultDraw => 'Unentschieden.';

  @override
  String get statusCheckmate => 'Schachmatt';

  @override
  String get statusDraw => 'Remis';

  @override
  String get statusComputerThinking => 'Computer denkt ...';

  @override
  String statusToMove(String side) {
    return '$side am Zug';
  }

  @override
  String statusToMoveCheck(String side) {
    return '$side am Zug  -  Schach!';
  }

  @override
  String get boardViewTop => 'Draufsicht';

  @override
  String get boardViewTable => 'Tischansicht';

  @override
  String get undoMove => 'Zug zurück';

  @override
  String get difficulty => 'Schwierigkeit';

  @override
  String get difficultyEasy => 'Leicht';

  @override
  String get difficultyMedium => 'Mittel';

  @override
  String get difficultyHard => 'Schwer';

  @override
  String gameYouPlayWhite(String level) {
    return 'Du spielst Weiß (unten) · Stufe: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Lokales 2-Spieler-Spiel';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'weißer König',
      'queen': 'weiße Dame',
      'rook': 'weißer Turm',
      'bishop': 'weißer Läufer',
      'knight': 'weißer Springer',
      'pawn': 'weißer Bauer',
      'other': 'weiße Figur',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'schwarzer König',
      'queen': 'schwarze Dame',
      'rook': 'schwarzer Turm',
      'bishop': 'schwarzer Läufer',
      'knight': 'schwarzer Springer',
      'pawn': 'schwarzer Bauer',
      'other': 'schwarze Figur',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'leer';

  @override
  String get squareSelected => 'ausgewählt';

  @override
  String get squareMovePossible => 'Zug möglich';

  @override
  String get squareCapturePossible => 'schlagen möglich';

  @override
  String get squareLastMove => 'letzter Zug';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Brett nach links drehen';

  @override
  String get boardRotateReset => 'Brett gerade stellen';

  @override
  String get boardRotateRight => 'Brett nach rechts drehen';

  @override
  String get cipherTitle => 'Geheimbotschaft';

  @override
  String get cipherHelpTooltip => 'Was ist das?';

  @override
  String get cipherTabEncode => 'Verschlüsseln';

  @override
  String get cipherTabDecode => 'Entschlüsseln';

  @override
  String get cipherHelpTitle => 'Die Züge sind die Nachricht';

  @override
  String get cipherHelpBody1 =>
      'Das ist kein Messenger. Es gibt keine Server, keine Zustellung, keine Kontakte - nur eine Zugfolge, die du selbst kopierst und irgendwie an die andere Person bringst (Chat, E-Mail, Zettel, was auch immer ihr wollt). Wer die Zugfolge sieht, ohne das Passwort zu kennen, sieht nur eine ganz normale Schachpartie.';

  @override
  String get cipherHelpBody2 =>
      'Kurze Nachrichten (grob bis ~200 Zeichen) sind am zuverlässigsten - der Zufallsweg durchs Schachbrett kann bei längeren Nachrichten vorzeitig in einem Matt/Patt enden und wird dann automatisch neu versucht.';

  @override
  String get cipherHelpWarning =>
      'Passwort weg = Nachricht unwiederbringlich weg. Es gibt keine Wiederherstellung, keinen \"Passwort vergessen\"-Weg.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Passwort zu kurz (mind. $min Zeichen).';
  }

  @override
  String get cipherMovesCopied => 'Zugfolge kopiert';

  @override
  String get cipherEncodeIntro =>
      'Text mit Passwort verschlüsseln - das Ergebnis sieht wie eine ganz normale Schachpartie aus. Kurze Nachrichten (grob bis ~200 Zeichen) funktionieren am zuverlässigsten: der Zufallsweg durchs Schachbrett kann bei längeren Nachrichten vorzeitig in einem Matt/Patt enden.';

  @override
  String get cipherMessageLabel => 'Nachricht';

  @override
  String get passwordLabel => 'Passwort';

  @override
  String get cipherEncodeButton => 'Verschlüsseln & als Schachpartie zeigen';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Halbzüge',
      one: '1 Halbzug',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Zugfolge kopieren';

  @override
  String get cipherPlayback => 'Playback:';

  @override
  String cipherLengthOk(int length) {
    return '$length Zeichen - im zuverlässigen Bereich.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length Zeichen - kann klappen, Retries werden wahrscheinlicher.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length Zeichen - deutlich über dem empfohlenen Bereich.';
  }

  @override
  String get cipherNoValidMoves =>
      'Keine gültigen Züge in der Eingabe gefunden.';

  @override
  String get cipherDecodeIntro =>
      'Zugfolge (aus dem Verschlüsseln-Tab) und Passwort einfügen, um die Nachricht zurückzubekommen.';

  @override
  String get cipherPasteMovesLabel => 'Zugfolge einfügen';

  @override
  String get cipherDecodeButton => 'Nachricht entschlüsseln';

  @override
  String get cipherDecodedMessage => 'Entschlüsselte Nachricht:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Zug $ply / $total';
  }

  @override
  String get cipherPause => 'Pause';

  @override
  String get cipherPlay => 'Abspielen';

  @override
  String get cipherStopReset => 'Stop & zurücksetzen';

  @override
  String get cipherSpeedFast => 'Schnell';

  @override
  String get cipherSpeedNormal => 'Normal';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Nachricht zu lang für den visuellen Cipher (Limit: $limit Halbzüge). Bitte kürzere Nachricht oder kürzeres Passwort verwenden.';
  }

  @override
  String get cipherErrorTerminal =>
      'Der Cipher ist mitten in der Kodierung in eine Endstellung (Matt/Patt) geraten. Bitte Nachricht oder Passwort ändern.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Ungültiger oder an dieser Stelle unmöglicher Zug in der Zugfolge: \"$move\".';
  }

  @override
  String get cipherErrorUnknown =>
      'Unbekannter Fehler bei der Cipher-Kodierung.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Zu viele Züge für den visuellen Cipher (Limit: $limit Halbzüge).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Keine gültige Cipher-Zugfolge (Kopfdaten fehlen oder falsch).';

  @override
  String get cipherErrorCorrupt =>
      'Beschädigte Cipher-Daten (Länge passt nicht zur Kopfangabe).';

  @override
  String get cipherErrorWrongPassword =>
      'Falsches Passwort oder beschädigte Daten.';

  @override
  String get connNotConnected => 'Noch nicht verbunden';

  @override
  String get connDisconnected => 'Verbindung getrennt';

  @override
  String connChatFriend(String text) {
    return 'Freund:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Ich:  $text';
  }

  @override
  String get connNotDecryptable => '[nicht entschlüsselbar]';

  @override
  String get connConnectedE2e => 'Verbunden & Ende-zu-Ende verschlüsselt.';

  @override
  String get connConnectedNoKey => 'Verbunden (kein Schlüssel!).';

  @override
  String get connCreatingInvite => 'Erstelle Einladung ...';

  @override
  String get connInviteReady => 'Einladungs-Code bereit. An Freund schicken.';

  @override
  String get connConnecting => 'Verbinde ...';

  @override
  String get connKeysExchanged => 'Schlüssel ausgetauscht, verbinde ...';

  @override
  String get connErrorAnswerInvalid => 'Fehler: Antwort-Code ungültig';

  @override
  String get connCreatingAnswer => 'Erstelle Antwort ...';

  @override
  String get connAnswerReady => 'Antwort-Code bereit. Zurück schicken.';

  @override
  String get connErrorInviteInvalid => 'Fehler: Einladungs-Code ungültig';

  @override
  String get codeCopied => 'Code kopiert';

  @override
  String get connAbortedMismatch =>
      'Verbindung abgebrochen - Sicherheitscode stimmte nicht überein.';

  @override
  String get connTitle => 'Online verbinden (verschlüsselt)';

  @override
  String get connStartChess => 'SCHACH STARTEN';

  @override
  String get fingerprintCompareTitle => 'Sicherheitscode vergleichen';

  @override
  String get fingerprintCompareBody =>
      'Lies diesen Code deinem Freund vor - persönlich oder über einen anderen Kanal als den Einladungs-Code. Nur wenn beide Seiten denselben Code sehen, ist die Verbindung sicher vor einem Mittelsmann.';

  @override
  String get fingerprintNoMatch => 'Stimmt NICHT überein';

  @override
  String get fingerprintMatch => 'Stimmt überein';

  @override
  String get connRoleIntro =>
      'Einer lädt ein, der andere tritt bei. Die Schlüssel reisen im Code mit - ab dem Handschlag ist alles Ende-zu-Ende verschlüsselt.';

  @override
  String get connInviteButton => 'Einladen (Code erstellen)';

  @override
  String get connJoinButton => 'Beitreten (Code eingeben)';

  @override
  String get copyCode => 'Code kopieren';

  @override
  String get connCodeNetworkInfo =>
      'Dieser Code enthält auch Netzwerk-Informationen (u.a. lokale IP-Adressen deines Geräts) und nutzt einen öffentlichen Google-STUN-Server (stun.l.google.com) für den Verbindungsaufbau - nicht nur den Schlüssel. Teile ihn nur mit der Person, mit der du wirklich spielen willst.';

  @override
  String get connHostStep1 =>
      '1. Diesen Einladungs-Code an den Freund schicken:';

  @override
  String get connHostStep2 => '2. Antwort-Code des Freundes hier einfügen:';

  @override
  String get connPasteAnswerHint => 'Antwort-Code einfügen ...';

  @override
  String get connConnectButton => 'Verbinden';

  @override
  String get connGuestStep1 => '1. Einladungs-Code des Freundes einfügen:';

  @override
  String get connPasteInviteHint => 'Einladungs-Code einfügen ...';

  @override
  String get connCreateAnswerButton => 'Antwort erstellen';

  @override
  String get connGuestStep2 =>
      '2. Diesen Antwort-Code zurück an den Freund schicken:';

  @override
  String get connTestChat => 'Verschlüsselter Test-Chat:';

  @override
  String get messageHint => 'Nachricht ...';

  @override
  String get send => 'Senden';

  @override
  String get connWireCiphertext =>
      'Das ging WIRKLICH über die Leitung (Geheimtext):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Verbindung getrennt: $reason.';
  }

  @override
  String get onlineOpponentResigned =>
      'Der Gegner hat aufgegeben - du gewinnst!';

  @override
  String get onlineConnectionLost => 'Verbindung zum Gegner verloren.';

  @override
  String get onlineResignQuestion => 'Aufgeben?';

  @override
  String get onlineResignConfirm => 'Willst du die Partie wirklich aufgeben?';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get onlineResign => 'Aufgeben';

  @override
  String get onlineYouResigned => 'Du hast aufgegeben.';

  @override
  String get back => 'Zurück';

  @override
  String get onlineCheckmateWin => 'Schachmatt - du gewinnst!';

  @override
  String get onlineCheckmateLose => 'Schachmatt - du verlierst.';

  @override
  String get onlineDrawResult => 'Remis.';

  @override
  String get onlineStatusConnectionLost => 'Verbindung verloren';

  @override
  String get onlineYourTurn => 'Du bist am Zug';

  @override
  String get onlineOpponentsTurn => 'Gegner ist am Zug';

  @override
  String get onlineYourTurnCheck => 'Du bist am Zug  -  Schach!';

  @override
  String get onlineOpponentsTurnCheck => 'Gegner ist am Zug  -  Schach!';

  @override
  String onlineTitle(String side) {
    return 'Online-Schach ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Privater Raum (Nachrichten & Dateien)';

  @override
  String get onlineFooter =>
      'Verschlüsselte Partie - jeder Zug geht E2E über die Leitung.';

  @override
  String get lineErrorFlood => 'Gegenseite sendet zu viel auf einmal';

  @override
  String get lineErrorUndecryptable => 'Nachricht nicht entschlüsselbar';

  @override
  String get lineErrorSendFailed => 'Senden fehlgeschlagen';

  @override
  String get roomErrorEvicted => 'Aus dem Speicher entfernt (zu viele Dateien)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Höchstens $max Zeichen.';
  }

  @override
  String get roomErrorNotSent => 'Nicht gesendet';

  @override
  String get roomErrorMaxFileSize => 'Höchstens 100 MB pro Datei.';

  @override
  String get roomErrorTooManyTransfers =>
      'Gerade laufen zu viele Dateien – bitte warten, bis sie angekommen sind.';

  @override
  String get roomErrorTransferAborted => 'Übertragung abgebrochen';

  @override
  String get roomErrorCancelled => 'Abgebrochen';

  @override
  String get roomErrorCancelledBySender => 'Vom Absender abgebrochen';

  @override
  String get roomErrorWrongOrder => 'Teile in falscher Reihenfolge';

  @override
  String get roomErrorCorrupt => 'Beschädigte Daten';

  @override
  String get roomErrorWrongLength => 'Teil hat falsche Länge';

  @override
  String get roomErrorTornOff => 'Übertragung abgerissen';

  @override
  String get roomErrorIncomplete => 'Datei unvollständig';

  @override
  String get roomErrorChecksum => 'Prüfsumme falsch – Datei verworfen';

  @override
  String voiceFileName(String time) {
    return 'Sprachnachricht-$time';
  }

  @override
  String get roomFriend => 'Freund';

  @override
  String get roomYou => 'Du';

  @override
  String get roomRecordingDiscarded => 'Aufnahme verworfen.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Verbindung weg – Aufnahme verworfen.';

  @override
  String get roomNoMicrophone =>
      'Kein Mikrofon: Bitte den Zugriff auf das Mikrofon erlauben (Browser: Schloss-Symbol neben der Adresse).';

  @override
  String get roomRecordingTooShort =>
      'Aufnahme zu kurz oder nicht lesbar – nichts gesendet.';

  @override
  String get roomVoiceNotSent => 'Sprachnachricht nicht gesendet.';

  @override
  String roomFileTooBig(String name) {
    return '$name: größer als 100 MB – nicht gesendet.';
  }

  @override
  String get roomFileNotSent => 'Datei nicht gesendet.';

  @override
  String get roomFileUnreadable => 'Datei konnte nicht gelesen werden.';

  @override
  String get roomTitle => 'Privater Raum';

  @override
  String get roomSubtitle => 'Ende-zu-Ende verschlüsselt · kein Server';

  @override
  String get roomSaveFailed => 'Speichern nicht möglich.';

  @override
  String get roomEmptyTitle => 'Nur ihr zwei';

  @override
  String get roomEmptyBody =>
      'Nachrichten, Bilder, Sprachaufnahmen, PDFs und Videos gehen direkt von Gerät zu Gerät – verschlüsselt, ohne Server, ohne Konto. Nichts wird irgendwo gespeichert: Schließt ihr den Raum, ist der Verlauf weg.';

  @override
  String get roomSendFileTooltip => 'Datei senden (Bild, PDF, Audio, Video …)';

  @override
  String get roomMessageHint => 'Nachricht';

  @override
  String get roomRecordVoiceTooltip => 'Sprachnachricht aufnehmen';

  @override
  String get roomDiscardRecordingTooltip => 'Aufnahme verwerfen';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Aufnahme läuft, $minutes Minuten $seconds Sekunden';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'Noch $seconds s';
  }

  @override
  String get roomRecordingRunning => 'Aufnahme läuft …';

  @override
  String get roomSendVoiceTooltip => 'Sprachnachricht senden';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Datei $name, $size';
  }

  @override
  String get roomDelivered => 'angekommen';

  @override
  String get roomSent => 'gesendet';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Speichern';

  @override
  String get roomNoPreview =>
      'Keine Vorschau (Bild zu groß oder unbekanntes Format) – zum Ansehen speichern.';

  @override
  String get roomImageCannotShow => 'Bild kann hier nicht angezeigt werden';

  @override
  String get shareMessage =>
      'Honey Badger Chess - Schach gegen den Computer, zu zweit am Gerät oder online direkt von Gerät zu Gerät, ohne Konto:';

  @override
  String get shareOpenFailed =>
      'Konnte nicht geöffnet werden - Link kopieren geht.';

  @override
  String get shareMenuUnavailable =>
      'Teilen-Menü nicht verfügbar - Link kopieren geht.';

  @override
  String get linkCopied => 'Link kopiert';

  @override
  String get shareTitle => 'Honey Badger Chess teilen';

  @override
  String get shareIntro =>
      'Schick die App an Freunde - oder lass sie den QR-Code scannen. Erst wenn du tippst, öffnet sich die gewählte App.';

  @override
  String get shareMoreApps => 'Weitere Apps (Teilen-Menü)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok und Telegram haben keinen eigenen Teilen-Link. Sie erscheinen nur im Teilen-Menü, wenn sie auf dem Gerät installiert sind.';

  @override
  String get copyLink => 'Link kopieren';

  @override
  String get shareQrHint =>
      'Mit der Handy-Kamera scannen, um die App zu öffnen.\nDer QR-Code entsteht auf deinem Gerät.';

  @override
  String qrCodeSemantics(String data) {
    return 'QR-Code: $data';
  }

  @override
  String get getOnPhoneTitle => 'Aufs Handy holen';

  @override
  String get getOnPhoneHint => 'Android-App oder als App auf dem iPhone';

  @override
  String get androidDownload => 'Android-App herunterladen';

  @override
  String get androidInstallHelp =>
      'Datei öffnen, dann „Installieren“. Android fragt einmal, ob der Browser Apps installieren darf – das ist normal bei Apps außerhalb des Play Stores. Kein Konto, keine Werbung.';

  @override
  String get androidOld32bit => 'Älteres Handy (32 Bit)? Diese Version nehmen';

  @override
  String get allVersionsChecksums => 'Alle Versionen + Prüfsummen (SHA-256)';

  @override
  String get iosHeading => 'iPhone & iPad';

  @override
  String get iosInstallHelp =>
      'In Safari diese Seite öffnen → Teilen-Symbol (Quadrat mit Pfeil) → „Zum Home-Bildschirm“. Die App startet dann wie eine normale App, ohne Adressleiste.';

  @override
  String get noDownloadHeading => 'Ohne Download (jedes Handy)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: Menü ⋮ → „App installieren“ oder „Zum Startbildschirm hinzufügen“.';

  @override
  String get laptopToPhoneHeading => 'Vom Laptop aufs Handy';

  @override
  String get scanWithCamera => 'Mit der Handy-Kamera scannen:';

  @override
  String qrToAppAddress(String url) {
    return 'QR-Code zur App-Adresse $url';
  }

  @override
  String get legalTitle => 'Rechtliches';

  @override
  String get legalPrivacy => 'Datenschutz';

  @override
  String get legalImprint => 'Impressum';

  @override
  String get legalLicenses => 'Open-Source-Lizenzen';

  @override
  String get legalGermanBinding =>
      'Dieser Text liegt nur auf Deutsch vor. Rechtlich verbindlich ist die deutsche Fassung.';

  @override
  String get languageTitle => 'Sprache';

  @override
  String get languageDevice => 'Gerätesprache';

  @override
  String get languageSearchHint => 'Sprache suchen …';

  @override
  String get languageNoMatch => 'Keine Sprache gefunden';

  @override
  String get supportTitle => 'Honey Badger Chess unterstützen';

  @override
  String get supportBody =>
      'Die App ist kostenlos und ohne Werbung. Online-Partien laufen direkt zwischen den Geräten. Wer trotzdem etwas dalassen will, kann über PayPal freiwillig spenden:';

  @override
  String get copyFailedSelectLink =>
      'Kopieren nicht möglich – bitte Link markieren';

  @override
  String get startVsBadger => 'Gegen den Dachs';

  @override
  String get startVsBadgerHint => 'Gegen den Computer · 3 Stärken';

  @override
  String get startTwoPlayers => 'Zu zweit';

  @override
  String get startTwoPlayersHint => 'Ein Gerät, abwechselnd ziehen';

  @override
  String get startOnline => 'Online – direkt';

  @override
  String get startOnlineHint =>
      'Ohne Server und Konto, Ende-zu-Ende verschlüsselt';

  @override
  String get startCipherHint => 'Text als Schachpartie verstecken';

  @override
  String get startShare => 'Teilen';

  @override
  String get startSupport => 'Unterstützen';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeLight => 'Hell';

  @override
  String get soundOn => 'Klang an';

  @override
  String get soundOff => 'Klang aus';

  @override
  String get startTagline => 'Schach mit Biss. Direkt von Gerät zu Gerät.';

  @override
  String get logoSemantics => 'Logo: Honigdachs vor einem Schach-Springer';

  @override
  String updateTitel(String version) {
    return 'Neue Version $version verfügbar';
  }

  @override
  String get updateText =>
      'Der Browser lädt die Datei herunter. Öffne sie danach und tippe auf „Installieren“.';

  @override
  String get updateJetzt => 'Jetzt aktualisieren';

  @override
  String get updateSpaeter => 'Später';

  @override
  String get onlineWaitingPeer => 'Warte auf die App deines Gegenübers …';

  @override
  String get onlineStatusUpdateBoth => 'Bitte beide die App aktualisieren';

  @override
  String get onlineUpdateBothTitle => 'Verschiedene App-Versionen';

  @override
  String get onlineUpdateBothBody =>
      'Die andere App hat eine ältere oder neuere Version. Damit keine falschen Züge entstehen, wird nicht gespielt. Bitte beide die App aktualisieren und neu verbinden.';

  @override
  String get onlineDesync =>
      'Die beiden Bretter stimmen nicht mehr überein. Die Partie wurde beendet, damit keine falschen Züge entstehen.';

  @override
  String get onlineMoreActions => 'Weitere Aktionen';

  @override
  String get onlineOfferDraw => 'Remis anbieten';

  @override
  String get onlineDrawOfferPending => 'Remis angeboten – warte auf Antwort …';

  @override
  String get onlineDrawOfferTitle => 'Remis-Angebot';

  @override
  String get onlineDrawOfferBody => 'Dein Gegenüber bietet Remis an. Annehmen?';

  @override
  String get onlineAccept => 'Annehmen';

  @override
  String get onlineDecline => 'Ablehnen';

  @override
  String get onlineDrawAgreed => 'Remis vereinbart.';

  @override
  String get onlineDrawDeclined => 'Dein Remis-Angebot wurde abgelehnt.';

  @override
  String get onlineRequestUndo => 'Zugrücknahme erbitten';

  @override
  String get onlineUndoPending => 'Zugrücknahme erbeten – warte auf Antwort …';

  @override
  String get onlineUndoRequestTitle => 'Zugrücknahme';

  @override
  String get onlineUndoRequestBody =>
      'Dein Gegenüber möchte seinen letzten Zug zurücknehmen. Einverstanden?';

  @override
  String get onlineUndoDone => 'Zug zurückgenommen.';

  @override
  String get onlineUndoDeclined =>
      'Deine Bitte um Zugrücknahme wurde abgelehnt.';

  @override
  String get onlineOfferExpired => 'Das Angebot gilt nicht mehr.';

  @override
  String get promotionTitle => 'Umwandeln in …';

  @override
  String get aiColorChoice => 'Farbe wählen';

  @override
  String get aiColorWhite => 'Mit Weiß spielen';

  @override
  String get aiColorBlack => 'Mit Schwarz spielen';

  @override
  String get aiColorRandom => 'Farbe zufällig';

  @override
  String gameYouPlayBlack(String level) {
    return 'Du spielst Schwarz (unten) · Stufe: $level';
  }

  @override
  String get shareCode => 'Code teilen';

  @override
  String announceMove(String piece, String square) {
    return '$piece nach $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece schlägt auf $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: kurze Rochade';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: lange Rochade';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, Umwandlung in $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Schach!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Schachmatt.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Patt – Remis.';
  }

  @override
  String get connHelpTitle => 'So verbindest du dich';

  @override
  String get connHelpStep1 =>
      '1. Eine Person lädt ein und schickt ihren Einladungscode an die andere, zum Beispiel über Teilen oder Kopieren.';

  @override
  String get connHelpStep2 =>
      '2. Die andere Person tritt bei, fügt den Code ein und schickt den Antwort-Code zurück.';

  @override
  String get connHelpStep3 =>
      '3. Die einladende Person fügt den Antwort-Code ein und verbindet.';

  @override
  String get connHelpStep4 =>
      '4. Beide vergleichen den Sicherheitscode, am besten am Telefon oder persönlich. Nur wenn er gleich ist, bestätigen.';

  @override
  String get connHelpNetwork =>
      'Gut zu wissen: Für den Verbindungsaufbau nutzt die App den STUN-Dienst von Google. Er sieht dabei eure IP-Adressen, aber nicht die Züge oder Nachrichten. In manchen Netzen (z. B. Firmen- oder Mobilfunknetzen) kommt keine Verbindung zustande; dann hilft oft ein anderes Netz, etwa WLAN statt Mobilfunk.';

  @override
  String get close => 'Schließen';
}
