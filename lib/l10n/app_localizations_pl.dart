// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get onboardingSkip => 'Pomiń';

  @override
  String get onboardingNext => 'Dalej';

  @override
  String get onboardingStart => 'Zaczynamy';

  @override
  String get onboarding1Title => 'Szachy z pazurem';

  @override
  String get onboarding1Body =>
      'Graj z Borsukiem (komputerem) albo we dwoje na jednym urządzeniu – płasko z góry lub w widoku stołu.';

  @override
  String get onboarding2Title => 'Z urządzenia na urządzenie';

  @override
  String get onboarding2Body =>
      'Partia online i prywatny pokój działają bezpośrednio między dwoma urządzeniami (WebRTC, szyfrowanie end-to-end) – bez serwera, bez konta. Wymieniacie się kodem i potwierdzacie krótki kod bezpieczeństwa. Potem ruchy, wiadomości, zdjęcia, pliki PDF, audio i wideo krążą tylko między wami dwojgiem.';

  @override
  String get onboarding3Title => 'Tajna wiadomość w partii';

  @override
  String get onboarding3Body =>
      'Wiadomość można za pomocą hasła zamienić w zupełnie zwyczajną partię szachów – ruchy są wiadomością. To też nie jest komunikator: sekwencję ruchów musisz przekazać sam.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Białe';

  @override
  String get sideBlack => 'Czarne';

  @override
  String get newGame => 'Nowa partia';

  @override
  String get backToMenu => 'Do menu';

  @override
  String get gameOverTitle => 'Koniec partii';

  @override
  String checkmateWins(String winner) {
    return 'Szach mat! Wygrywają $winner.';
  }

  @override
  String get resultStalemate => 'Pat – remis.';

  @override
  String get resultThreefold => 'Remis przez trzykrotne powtórzenie pozycji.';

  @override
  String get resultInsufficientMaterial => 'Remis – niewystarczający materiał.';

  @override
  String get resultDraw => 'Remis.';

  @override
  String get statusCheckmate => 'Szach mat';

  @override
  String get statusDraw => 'Remis';

  @override
  String get statusComputerThinking => 'Komputer myśli …';

  @override
  String statusToMove(String side) {
    return 'Ruch: $side';
  }

  @override
  String statusToMoveCheck(String side) {
    return 'Ruch: $side  –  szach!';
  }

  @override
  String get boardViewTop => 'Widok z góry';

  @override
  String get boardViewTable => 'Widok stołu';

  @override
  String get undoMove => 'Cofnij ruch';

  @override
  String get difficulty => 'Poziom trudności';

  @override
  String get difficultyEasy => 'Łatwy';

  @override
  String get difficultyMedium => 'Średni';

  @override
  String get difficultyHard => 'Trudny';

  @override
  String gameYouPlayWhite(String level) {
    return 'Grasz białymi (na dole) · Poziom: $level';
  }

  @override
  String get gameLocalTwoPlayer =>
      'Partia dla dwóch graczy na jednym urządzeniu';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'biały król',
      'queen': 'biały hetman',
      'rook': 'biała wieża',
      'bishop': 'biały goniec',
      'knight': 'biały skoczek',
      'pawn': 'biały pion',
      'other': 'biała figura',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'czarny król',
      'queen': 'czarny hetman',
      'rook': 'czarna wieża',
      'bishop': 'czarny goniec',
      'knight': 'czarny skoczek',
      'pawn': 'czarny pion',
      'other': 'czarna figura',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'puste';

  @override
  String get squareSelected => 'wybrane';

  @override
  String get squareMovePossible => 'ruch możliwy';

  @override
  String get squareCapturePossible => 'bicie możliwe';

  @override
  String get squareLastMove => 'ostatni ruch';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Obróć szachownicę w lewo';

  @override
  String get boardRotateReset => 'Wyprostuj szachownicę';

  @override
  String get boardRotateRight => 'Obróć szachownicę w prawo';

  @override
  String get cipherTitle => 'Tajna wiadomość';

  @override
  String get cipherHelpTooltip => 'Co to jest?';

  @override
  String get cipherTabEncode => 'Zaszyfruj';

  @override
  String get cipherTabDecode => 'Odszyfruj';

  @override
  String get cipherHelpTitle => 'Ruchy są wiadomością';

  @override
  String get cipherHelpBody1 =>
      'To nie jest komunikator. Nie ma serwerów, doręczania ani kontaktów – jest tylko sekwencja ruchów, którą sam kopiujesz i w dowolny sposób przekazujesz drugiej osobie (czat, e-mail, karteczka, jak chcesz). Kto zobaczy ruchy bez znajomości hasła, zobaczy tylko zwyczajną partię szachów.';

  @override
  String get cipherHelpBody2 =>
      'Najpewniej działają krótkie wiadomości (mniej więcej do ~200 znaków) – przy dłuższych losowa ścieżka po szachownicy może przedwcześnie zakończyć się matem/patem i wtedy jest automatycznie powtarzana.';

  @override
  String get cipherHelpWarning =>
      'Utracone hasło = wiadomość utracona na zawsze. Nie ma odzyskiwania ani opcji „nie pamiętam hasła”.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Hasło jest za krótkie (co najmniej $min znaków).';
  }

  @override
  String get cipherMovesCopied => 'Skopiowano ruchy';

  @override
  String get cipherEncodeIntro =>
      'Zaszyfruj tekst hasłem – wynik wygląda jak zwyczajna partia szachów. Najpewniej działają krótkie wiadomości (mniej więcej do ~200 znaków): przy dłuższych losowa ścieżka po szachownicy może przedwcześnie zakończyć się matem/patem.';

  @override
  String get cipherMessageLabel => 'Wiadomość';

  @override
  String get passwordLabel => 'Hasło';

  @override
  String get cipherEncodeButton => 'Zaszyfruj i pokaż jako partię';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count półruchu',
      many: '$count półruchów',
      few: '$count półruchy',
      one: '1 półruch',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Kopiuj ruchy';

  @override
  String get cipherPlayback => 'Odtwarzanie:';

  @override
  String cipherLengthOk(int length) {
    return '$length znaków – w bezpiecznym zakresie.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length znaków – może się udać, ponowne próby są bardziej prawdopodobne.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length znaków – znacznie powyżej zalecanego zakresu.';
  }

  @override
  String get cipherNoValidMoves =>
      'Nie znaleziono prawidłowych ruchów we wpisanym tekście.';

  @override
  String get cipherDecodeIntro =>
      'Wklej ruchy (z karty Zaszyfruj) i hasło, aby odzyskać wiadomość.';

  @override
  String get cipherPasteMovesLabel => 'Wklej ruchy';

  @override
  String get cipherDecodeButton => 'Odszyfruj wiadomość';

  @override
  String get cipherDecodedMessage => 'Odszyfrowana wiadomość:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Ruch $ply / $total';
  }

  @override
  String get cipherPause => 'Pauza';

  @override
  String get cipherPlay => 'Odtwórz';

  @override
  String get cipherStopReset => 'Zatrzymaj i wyzeruj';

  @override
  String get cipherSpeedFast => 'Szybko';

  @override
  String get cipherSpeedNormal => 'Normalnie';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Wiadomość jest za długa dla szyfru wizualnego (limit: $limit półruchów). Użyj krótszej wiadomości lub krótszego hasła.';
  }

  @override
  String get cipherErrorTerminal =>
      'Szyfr w trakcie kodowania doszedł do pozycji końcowej (mat/pat). Zmień wiadomość lub hasło.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Nieprawidłowy lub niemożliwy ruch w tym miejscu sekwencji: „$move”.';
  }

  @override
  String get cipherErrorUnknown => 'Nieznany błąd podczas kodowania szyfru.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Za dużo ruchów dla szyfru wizualnego (limit: $limit półruchów).';
  }

  @override
  String get cipherErrorNoHeader =>
      'To nie jest prawidłowa sekwencja ruchów szyfru (brak nagłówka lub błędny nagłówek).';

  @override
  String get cipherErrorCorrupt =>
      'Uszkodzone dane szyfru (długość nie zgadza się z nagłówkiem).';

  @override
  String get cipherErrorWrongPassword => 'Błędne hasło lub uszkodzone dane.';

  @override
  String get connNotConnected => 'Jeszcze nie połączono';

  @override
  String get connDisconnected => 'Połączenie przerwane';

  @override
  String connChatFriend(String text) {
    return 'Znajomy:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Ja:  $text';
  }

  @override
  String get connNotDecryptable => '[nie można odszyfrować]';

  @override
  String get connConnectedE2e => 'Połączono i zaszyfrowano end-to-end.';

  @override
  String get connConnectedNoKey => 'Połączono (brak klucza!).';

  @override
  String get connCreatingInvite => 'Tworzenie zaproszenia …';

  @override
  String get connInviteReady => 'Kod zaproszenia gotowy. Wyślij go znajomemu.';

  @override
  String get connConnecting => 'Łączenie …';

  @override
  String get connKeysExchanged => 'Klucze wymienione, łączenie …';

  @override
  String get connErrorAnswerInvalid => 'Błąd: nieprawidłowy kod odpowiedzi';

  @override
  String get connCreatingAnswer => 'Tworzenie odpowiedzi …';

  @override
  String get connAnswerReady => 'Kod odpowiedzi gotowy. Odeślij go.';

  @override
  String get connErrorInviteInvalid => 'Błąd: nieprawidłowy kod zaproszenia';

  @override
  String get codeCopied => 'Skopiowano kod';

  @override
  String get connAbortedMismatch =>
      'Połączenie anulowane – kod bezpieczeństwa się nie zgadzał.';

  @override
  String get connTitle => 'Połącz online (szyfrowane)';

  @override
  String get connStartChess => 'ZACZNIJ PARTIĘ';

  @override
  String get fingerprintCompareTitle => 'Porównaj kod bezpieczeństwa';

  @override
  String get fingerprintCompareBody =>
      'Przeczytaj ten kod znajomemu – osobiście lub innym kanałem niż kod zaproszenia. Tylko jeśli obie strony widzą ten sam kod, połączenie jest bezpieczne przed atakiem man-in-the-middle.';

  @override
  String get fingerprintNoMatch => 'NIE zgadza się';

  @override
  String get fingerprintMatch => 'Zgadza się';

  @override
  String get connRoleIntro =>
      'Jedna osoba zaprasza, druga dołącza. Klucze są w kodzie – od zakończenia procedury handshake wszystko jest szyfrowane end-to-end.';

  @override
  String get connInviteButton => 'Zaproś (utwórz kod)';

  @override
  String get connJoinButton => 'Dołącz (wpisz kod)';

  @override
  String get copyCode => 'Kopiuj kod';

  @override
  String get connCodeNetworkInfo =>
      'Ten kod zawiera nie tylko klucz, ale też informacje sieciowe (w tym lokalne adresy IP twojego urządzenia), a do nawiązania połączenia używa publicznego serwera STUN Google (stun.l.google.com). Udostępniaj go tylko osobie, z którą naprawdę chcesz grać.';

  @override
  String get connHostStep1 => '1. Wyślij ten kod zaproszenia znajomemu:';

  @override
  String get connHostStep2 => '2. Wklej tutaj kod odpowiedzi znajomego:';

  @override
  String get connPasteAnswerHint => 'Wklej kod odpowiedzi …';

  @override
  String get connConnectButton => 'Połącz';

  @override
  String get connGuestStep1 => '1. Wklej kod zaproszenia od znajomego:';

  @override
  String get connPasteInviteHint => 'Wklej kod zaproszenia …';

  @override
  String get connCreateAnswerButton => 'Utwórz odpowiedź';

  @override
  String get connGuestStep2 => '2. Odeślij ten kod odpowiedzi znajomemu:';

  @override
  String get connTestChat => 'Szyfrowany czat testowy:';

  @override
  String get messageHint => 'Wiadomość …';

  @override
  String get send => 'Wyślij';

  @override
  String get connWireCiphertext =>
      'To NAPRAWDĘ poszło przez łącze (szyfrogram):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Połączenie przerwane: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Przeciwnik się poddał – wygrywasz!';

  @override
  String get onlineConnectionLost => 'Utracono połączenie z przeciwnikiem.';

  @override
  String get onlineResignQuestion => 'Poddać partię?';

  @override
  String get onlineResignConfirm => 'Czy na pewno chcesz poddać partię?';

  @override
  String get cancel => 'Anuluj';

  @override
  String get onlineResign => 'Poddaj';

  @override
  String get onlineYouResigned => 'Poddano partię.';

  @override
  String get back => 'Wstecz';

  @override
  String get onlineCheckmateWin => 'Szach mat – wygrywasz!';

  @override
  String get onlineCheckmateLose => 'Szach mat – przegrywasz.';

  @override
  String get onlineDrawResult => 'Remis.';

  @override
  String get onlineStatusConnectionLost => 'Połączenie przerwane';

  @override
  String get onlineYourTurn => 'Twój ruch';

  @override
  String get onlineOpponentsTurn => 'Ruch przeciwnika';

  @override
  String get onlineYourTurnCheck => 'Twój ruch  –  szach!';

  @override
  String get onlineOpponentsTurnCheck => 'Ruch przeciwnika  –  szach!';

  @override
  String onlineTitle(String side) {
    return 'Szachy online ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Prywatny pokój (wiadomości i pliki)';

  @override
  String get onlineFooter =>
      'Szyfrowana partia – każdy ruch idzie przez łącze zaszyfrowany end-to-end.';

  @override
  String get lineErrorFlood => 'druga strona wysyła za dużo naraz';

  @override
  String get lineErrorUndecryptable => 'nie udało się odszyfrować wiadomości';

  @override
  String get lineErrorSendFailed => 'wysyłanie nie powiodło się';

  @override
  String get roomErrorEvicted => 'Usunięto z pamięci (za dużo plików)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Maksymalnie $max znaków.';
  }

  @override
  String get roomErrorNotSent => 'Nie wysłano';

  @override
  String get roomErrorMaxFileSize => 'Maksymalnie 100 MB na plik.';

  @override
  String get roomErrorTooManyTransfers =>
      'W drodze jest teraz za dużo plików – poczekaj, aż dotrą.';

  @override
  String get roomErrorTransferAborted => 'Przesyłanie przerwane';

  @override
  String get roomErrorCancelled => 'Anulowano';

  @override
  String get roomErrorCancelledBySender => 'Anulowane przez nadawcę';

  @override
  String get roomErrorWrongOrder => 'Części w złej kolejności';

  @override
  String get roomErrorCorrupt => 'Uszkodzone dane';

  @override
  String get roomErrorWrongLength => 'Część ma złą długość';

  @override
  String get roomErrorTornOff => 'Przesyłanie zostało nagle przerwane';

  @override
  String get roomErrorIncomplete => 'Plik niekompletny';

  @override
  String get roomErrorChecksum => 'Błędna suma kontrolna – plik odrzucony';

  @override
  String voiceFileName(String time) {
    return 'Wiadomosc-glosowa-$time';
  }

  @override
  String get roomFriend => 'Znajomy';

  @override
  String get roomYou => 'Ty';

  @override
  String get roomRecordingDiscarded => 'Nagranie odrzucone.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Brak połączenia – nagranie odrzucone.';

  @override
  String get roomNoMicrophone =>
      'Brak mikrofonu: zezwól na dostęp do mikrofonu (przeglądarka: ikona kłódki obok adresu).';

  @override
  String get roomRecordingTooShort =>
      'Nagranie za krótkie lub nieczytelne – nic nie wysłano.';

  @override
  String get roomVoiceNotSent => 'Nie wysłano wiadomości głosowej.';

  @override
  String roomFileTooBig(String name) {
    return '$name: większy niż 100 MB – nie wysłano.';
  }

  @override
  String get roomFileNotSent => 'Nie wysłano pliku.';

  @override
  String get roomFileUnreadable => 'Nie udało się odczytać pliku.';

  @override
  String get roomTitle => 'Prywatny pokój';

  @override
  String get roomSubtitle => 'Szyfrowanie end-to-end · bez serwera';

  @override
  String get roomSaveFailed => 'Nie można zapisać.';

  @override
  String get roomEmptyTitle => 'Tylko wy dwoje';

  @override
  String get roomEmptyBody =>
      'Wiadomości, zdjęcia, nagrania głosowe, pliki PDF i wideo idą prosto z urządzenia na urządzenie – zaszyfrowane, bez serwera, bez konta. Nic nie jest nigdzie zapisywane: gdy zamkniecie pokój, historia znika.';

  @override
  String get roomSendFileTooltip =>
      'Wyślij plik (zdjęcie, PDF, audio, wideo …)';

  @override
  String get roomMessageHint => 'Wiadomość';

  @override
  String get roomRecordVoiceTooltip => 'Nagraj wiadomość głosową';

  @override
  String get roomDiscardRecordingTooltip => 'Odrzuć nagranie';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Nagrywanie, $minutes min $seconds s';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'Zostało $seconds s';
  }

  @override
  String get roomRecordingRunning => 'Nagrywanie …';

  @override
  String get roomSendVoiceTooltip => 'Wyślij wiadomość głosową';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Plik $name, $size';
  }

  @override
  String get roomDelivered => 'dostarczono';

  @override
  String get roomSent => 'wysłano';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Zapisz';

  @override
  String get roomNoPreview =>
      'Brak podglądu (obraz za duży lub nieznany format) – zapisz, aby obejrzeć.';

  @override
  String get roomImageCannotShow => 'Nie można tu wyświetlić obrazu';

  @override
  String get shareMessage =>
      'Honey Badger Chess – szachy z komputerem, we dwoje na jednym urządzeniu lub online prosto z urządzenia na urządzenie, bez konta:';

  @override
  String get shareOpenFailed =>
      'Nie udało się otworzyć – skopiowanie linku działa.';

  @override
  String get shareMenuUnavailable =>
      'Menu udostępniania niedostępne – skopiowanie linku działa.';

  @override
  String get linkCopied => 'Skopiowano link';

  @override
  String get shareTitle => 'Udostępnij Honey Badger Chess';

  @override
  String get shareIntro =>
      'Wyślij aplikację znajomym – albo niech zeskanują kod QR. Wybrana aplikacja otworzy się dopiero po stuknięciu.';

  @override
  String get shareMoreApps => 'Więcej aplikacji (menu udostępniania)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok i Telegram nie mają własnego linku do udostępniania. Pojawiają się w menu udostępniania tylko wtedy, gdy są zainstalowane na urządzeniu.';

  @override
  String get copyLink => 'Kopiuj link';

  @override
  String get shareQrHint =>
      'Zeskanuj aparatem telefonu, aby otworzyć aplikację.\nKod QR powstaje na twoim urządzeniu.';

  @override
  String qrCodeSemantics(String data) {
    return 'Kod QR: $data';
  }

  @override
  String get getOnPhoneTitle => 'Na telefon';

  @override
  String get getOnPhoneHint => 'Android lub jako aplikacja na iPhonie';

  @override
  String get androidDownload => 'Pobierz aplikację na Androida';

  @override
  String get androidInstallHelp =>
      'Otwórz plik, a potem stuknij „Zainstaluj”. Android raz zapyta, czy przeglądarka może instalować aplikacje – to normalne w przypadku aplikacji spoza Sklepu Play. Bez konta, bez reklam.';

  @override
  String get androidOld32bit => 'Starszy telefon (32-bit)? Użyj tej wersji';

  @override
  String get allVersionsChecksums =>
      'Wszystkie wersje + sumy kontrolne (SHA-256)';

  @override
  String get iosHeading => 'iPhone i iPad';

  @override
  String get iosInstallHelp =>
      'Otwórz tę stronę w Safari → ikona Udostępnij (kwadrat ze strzałką) → „Do ekranu początkowego”. Aplikacja uruchamia się wtedy jak zwykła aplikacja, bez paska adresu.';

  @override
  String get noDownloadHeading => 'Bez pobierania (każdy telefon)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: menu ⋮ → „Zainstaluj aplikację” lub „Dodaj do ekranu głównego”.';

  @override
  String get laptopToPhoneHeading => 'Z laptopa na telefon';

  @override
  String get scanWithCamera => 'Zeskanuj aparatem telefonu:';

  @override
  String qrToAppAddress(String url) {
    return 'Kod QR z adresem aplikacji $url';
  }

  @override
  String get legalTitle => 'Prawne';

  @override
  String get legalPrivacy => 'Polityka prywatności';

  @override
  String get legalImprint => 'Nota prawna (Impressum)';

  @override
  String get legalLicenses => 'Licencje open source';

  @override
  String get legalGermanBinding =>
      'Ten tekst jest dostępny tylko po niemiecku. Prawnie wiążąca jest wersja niemiecka.';

  @override
  String get languageTitle => 'Język';

  @override
  String get languageDevice => 'Język urządzenia';

  @override
  String get languageSearchHint => 'Szukaj języka …';

  @override
  String get languageNoMatch => 'Nie znaleziono języka';

  @override
  String get supportTitle => 'Wesprzyj Honey Badger Chess';

  @override
  String get supportBody =>
      'Aplikacja jest darmowa i bez reklam. Partie online odbywają się bezpośrednio między urządzeniami. Jeśli mimo to chcesz coś zostawić, możesz przekazać dobrowolną darowiznę przez PayPal:';

  @override
  String get copyFailedSelectLink => 'Kopiowanie niemożliwe – zaznacz link';

  @override
  String get startVsBadger => 'Graj z Borsukiem';

  @override
  String get startVsBadgerHint => 'Z komputerem · 3 poziomy';

  @override
  String get startTwoPlayers => 'Dwóch graczy';

  @override
  String get startTwoPlayersHint => 'Jedno urządzenie, na zmianę';

  @override
  String get startOnline => 'Online – wprost';

  @override
  String get startOnlineHint => 'Bez serwera i konta, szyfrowanie end-to-end';

  @override
  String get startCipherHint => 'Ukryj tekst jako partię szachów';

  @override
  String get startShare => 'Udostępnij';

  @override
  String get startSupport => 'Wesprzyj';

  @override
  String get themeDark => 'Ciemny';

  @override
  String get themeLight => 'Jasny';

  @override
  String get soundOn => 'Dźwięk wł.';

  @override
  String get soundOff => 'Dźwięk wył.';

  @override
  String get startTagline => 'Szachy z pazurem. Z urządzenia na urządzenie.';

  @override
  String get logoSemantics => 'Logo: miodożer przed szachowym skoczkiem';

  @override
  String updateTitel(String version) {
    return 'Dostępna nowa wersja $version';
  }

  @override
  String get updateText =>
      'Przeglądarka pobierze plik. Potem otwórz go i stuknij „Zainstaluj”.';

  @override
  String get updateJetzt => 'Aktualizuj teraz';

  @override
  String get updateSpaeter => 'Później';

  @override
  String get onlineWaitingPeer => 'Oczekiwanie na aplikację przeciwnika …';

  @override
  String get onlineStatusUpdateBoth => 'Oboje zaktualizujcie aplikację';

  @override
  String get onlineUpdateBothTitle => 'Różne wersje aplikacji';

  @override
  String get onlineUpdateBothBody =>
      'Druga aplikacja ma starszą lub nowszą wersję. Aby nie doszło do błędnych ruchów, partia nie jest rozgrywana. Oboje zaktualizujcie aplikację i połączcie się ponownie.';

  @override
  String get onlineDesync =>
      'Obie szachownice przestały się zgadzać. Partię zakończono, aby nie doszło do błędnych ruchów.';

  @override
  String get onlineMoreActions => 'Więcej działań';

  @override
  String get onlineOfferDraw => 'Zaproponuj remis';

  @override
  String get onlineDrawOfferPending =>
      'Remis zaproponowany – oczekiwanie na odpowiedź …';

  @override
  String get onlineDrawOfferTitle => 'Propozycja remisu';

  @override
  String get onlineDrawOfferBody => 'Przeciwnik proponuje remis. Przyjąć?';

  @override
  String get onlineAccept => 'Przyjmij';

  @override
  String get onlineDecline => 'Odrzuć';

  @override
  String get onlineDrawAgreed => 'Uzgodniono remis.';

  @override
  String get onlineDrawDeclined => 'Twoja propozycja remisu została odrzucona.';

  @override
  String get onlineRequestUndo => 'Poproś o cofnięcie ruchu';

  @override
  String get onlineUndoPending => 'Prośba wysłana – oczekiwanie na odpowiedź …';

  @override
  String get onlineUndoRequestTitle => 'Cofnięcie ruchu';

  @override
  String get onlineUndoRequestBody =>
      'Przeciwnik chce cofnąć swój ostatni ruch. Zgadzasz się?';

  @override
  String get onlineUndoDone => 'Ruch cofnięty.';

  @override
  String get onlineUndoDeclined =>
      'Twoja prośba o cofnięcie ruchu została odrzucona.';

  @override
  String get onlineOfferExpired => 'Propozycja jest już nieaktualna.';

  @override
  String get promotionTitle => 'Promocja na …';

  @override
  String get aiColorChoice => 'Wybierz kolor';

  @override
  String get aiColorWhite => 'Graj białymi';

  @override
  String get aiColorBlack => 'Graj czarnymi';

  @override
  String get aiColorRandom => 'Losowy kolor';

  @override
  String gameYouPlayBlack(String level) {
    return 'Grasz czarnymi (na dole) · Poziom: $level';
  }

  @override
  String get shareCode => 'Udostępnij kod';

  @override
  String announceMove(String piece, String square) {
    return '$piece na $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece bije na $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: krótka roszada';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: długa roszada';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, promocja: $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Szach!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Szach mat.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Pat – remis.';
  }

  @override
  String get connHelpTitle => 'Jak się połączyć';

  @override
  String get connHelpStep1 =>
      '1. Jedna osoba zaprasza i wysyła swój kod zaproszenia drugiej, na przykład przez Udostępnij lub Kopiuj.';

  @override
  String get connHelpStep2 =>
      '2. Druga osoba dołącza, wkleja kod i odsyła kod odpowiedzi.';

  @override
  String get connHelpStep3 =>
      '3. Osoba zapraszająca wkleja kod odpowiedzi i łączy się.';

  @override
  String get connHelpStep4 =>
      '4. Oboje porównajcie kod bezpieczeństwa, najlepiej przez telefon lub osobiście. Potwierdźcie tylko wtedy, gdy jest taki sam.';

  @override
  String get connHelpNetwork =>
      'Dobrze wiedzieć: do nawiązania połączenia aplikacja używa usługi STUN firmy Google. Widzi ona wasze adresy IP, ale nie ruchy ani wiadomości. W niektórych sieciach (np. firmowych lub komórkowych) połączenie nie dochodzi do skutku; wtedy często pomaga inna sieć, na przykład Wi-Fi zamiast sieci komórkowej.';

  @override
  String get close => 'Zamknij';
}
