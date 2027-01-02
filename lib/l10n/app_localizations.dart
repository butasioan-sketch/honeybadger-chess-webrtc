import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bg.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_et.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ga.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_lt.dart';
import 'app_localizations_lv.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_sr.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_sw.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bg'),
    Locale('bn'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('et'),
    Locale('fa'),
    Locale('fi'),
    Locale('fil'),
    Locale('fr'),
    Locale('ga'),
    Locale('he'),
    Locale('hi'),
    Locale('hr'),
    Locale('hu'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('lt'),
    Locale('lv'),
    Locale('ms'),
    Locale('nb'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('sk'),
    Locale('sl'),
    Locale('sr'),
    Locale('sv'),
    Locale('sw'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
  ];

  /// Onboarding, Knopf oben rechts: Einführung überspringen. Kurz (max. ~14 Zeichen).
  ///
  /// In de, this message translates to:
  /// **'Überspringen'**
  String get onboardingSkip;

  /// Onboarding, Hauptknopf: nächste Seite. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Weiter'**
  String get onboardingNext;

  /// Onboarding, Hauptknopf auf der letzten Seite: App starten. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Los geht\'s'**
  String get onboardingStart;

  /// Onboarding Seite 1, Überschrift. Slogan der App (Honigdachs beißt). Max. ~25 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Schach mit Biss'**
  String get onboarding1Title;

  /// Onboarding Seite 1, Text. „Dachs“ = der Computergegner (Honigdachs-Maskottchen). 1–2 Sätze.
  ///
  /// In de, this message translates to:
  /// **'Gegen den Dachs (den Computer) oder zu zweit an einem Gerät – flach von oben oder als Tischansicht.'**
  String get onboarding1Body;

  /// Onboarding Seite 2, Überschrift. Max. ~30 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Direkt von Gerät zu Gerät'**
  String get onboarding2Title;

  /// Onboarding Seite 2, Text. Keine Anonymitäts-Versprechen hinzufügen (Store-Regeln). „WebRTC“ nicht übersetzen.
  ///
  /// In de, this message translates to:
  /// **'Online-Partie und privater Raum laufen direkt zwischen zwei Geräten (WebRTC, Ende-zu-Ende verschlüsselt) – kein Server, kein Konto. Ihr tauscht einen Code aus und bestätigt einen kurzen Sicherheitscode. Dann gehen Züge, Nachrichten, Bilder, PDFs, Audio und Videos nur zwischen euch zweien hin und her.'**
  String get onboarding2Body;

  /// Onboarding Seite 3, Überschrift. Max. ~30 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Geheimbotschaft im Spiel'**
  String get onboarding3Title;

  /// Onboarding Seite 3, Text. Du-Form (informell).
  ///
  /// In de, this message translates to:
  /// **'Eine Nachricht lässt sich mit einem Passwort in eine ganz normale Schachpartie verwandeln - die Züge sind die Nachricht. Auch das ist kein Messenger: du musst die Zugfolge selbst weitergeben.'**
  String get onboarding3Body;

  /// App-Name (Markenname). Normalerweise NICHT übersetzen.
  ///
  /// In de, this message translates to:
  /// **'Honey Badger Chess'**
  String get appTitle;

  /// Schach: Farbe/Partei Weiß (Spieler mit den hellen Figuren). Großgeschrieben als Nomen. Fachbegriff.
  ///
  /// In de, this message translates to:
  /// **'Weiß'**
  String get sideWhite;

  /// Schach: Farbe/Partei Schwarz. Großgeschrieben als Nomen. Fachbegriff.
  ///
  /// In de, this message translates to:
  /// **'Schwarz'**
  String get sideBlack;

  /// Knopf/Tooltip: neue Partie beginnen. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Neues Spiel'**
  String get newGame;

  /// Knopf im Dialog am Spielende: zurück zur Startseite. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Zum Menü'**
  String get backToMenu;

  /// Dialog-Überschrift am Partieende. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Spiel beendet'**
  String get gameOverTitle;

  /// Ergebnis-Text. Fachbegriff Schachmatt. {winner} ist „Weiß“ oder „Schwarz“ (sideWhite/sideBlack).
  ///
  /// In de, this message translates to:
  /// **'Schachmatt! {winner} gewinnt.'**
  String checkmateWins(String winner);

  /// Ergebnis-Text: Patt. Fachbegriff.
  ///
  /// In de, this message translates to:
  /// **'Patt - unentschieden.'**
  String get resultStalemate;

  /// Ergebnis-Text. Fachbegriff (dreifache Stellungswiederholung).
  ///
  /// In de, this message translates to:
  /// **'Remis durch Stellungswiederholung.'**
  String get resultThreefold;

  /// Ergebnis-Text. Fachbegriff.
  ///
  /// In de, this message translates to:
  /// **'Remis - zu wenig Material.'**
  String get resultInsufficientMaterial;

  /// Ergebnis-Text allgemein.
  ///
  /// In de, this message translates to:
  /// **'Unentschieden.'**
  String get resultDraw;

  /// Statuszeile über dem Brett. Fachbegriff. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Schachmatt'**
  String get statusCheckmate;

  /// Statuszeile über dem Brett: unentschieden. Fachbegriff. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Remis'**
  String get statusDraw;

  /// Statuszeile, während der Computer rechnet. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Computer denkt ...'**
  String get statusComputerThinking;

  /// Statuszeile. {side} = „Weiß“/„Schwarz“.
  ///
  /// In de, this message translates to:
  /// **'{side} am Zug'**
  String statusToMove(String side);

  /// Statuszeile, wenn die Partei im Schach steht. Fachbegriff Schach (check).
  ///
  /// In de, this message translates to:
  /// **'{side} am Zug  -  Schach!'**
  String statusToMoveCheck(String side);

  /// Tooltip: Brett flach von oben zeigen (2D). Kurz.
  ///
  /// In de, this message translates to:
  /// **'Draufsicht'**
  String get boardViewTop;

  /// Tooltip: Brett schräg wie auf einem Tisch zeigen (3D-Perspektive). Kurz.
  ///
  /// In de, this message translates to:
  /// **'Tischansicht'**
  String get boardViewTable;

  /// Tooltip: letzten Zug zurücknehmen. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Zug zurück'**
  String get undoMove;

  /// Tooltip des Menüs für die Computerstärke. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Schwierigkeit'**
  String get difficulty;

  /// Computerstärke leicht. Ein Wort.
  ///
  /// In de, this message translates to:
  /// **'Leicht'**
  String get difficultyEasy;

  /// Computerstärke mittel. Ein Wort.
  ///
  /// In de, this message translates to:
  /// **'Mittel'**
  String get difficultyMedium;

  /// Computerstärke schwer. Ein Wort.
  ///
  /// In de, this message translates to:
  /// **'Schwer'**
  String get difficultyHard;

  /// Fußzeile unter dem Brett gegen den Computer. {level} = Leicht/Mittel/Schwer.
  ///
  /// In de, this message translates to:
  /// **'Du spielst Weiß (unten) · Stufe: {level}'**
  String gameYouPlayWhite(String level);

  /// Fußzeile unter dem Brett bei zwei Spielern an einem Gerät.
  ///
  /// In de, this message translates to:
  /// **'Lokales 2-Spieler-Spiel'**
  String get gameLocalTwoPlayer;

  /// Screenreader-Ansage einer weißen Schachfigur auf einem Feld, z. B. „e2, weißer Bauer“. ICU-select: die Schlüssel king/queen/rook/bishop/knight/pawn/other NICHT übersetzen, nur die Texte in den Klammern. Schach-Fachbegriffe (König, Dame, Turm, Läufer, Springer, Bauer). Adjektiv nach Grammatik der Sprache beugen. Kleinschreibung mitten im Satz.
  ///
  /// In de, this message translates to:
  /// **'{piece, select, king{weißer König} queen{weiße Dame} rook{weißer Turm} bishop{weißer Läufer} knight{weißer Springer} pawn{weißer Bauer} other{weiße Figur}}'**
  String pieceWhite(String piece);

  /// Screenreader-Ansage einer schwarzen Schachfigur, z. B. „d8, schwarze Dame“. ICU-select: Schlüssel king/queen/rook/bishop/knight/pawn/other NICHT übersetzen. Schach-Fachbegriffe.
  ///
  /// In de, this message translates to:
  /// **'{piece, select, king{schwarzer König} queen{schwarze Dame} rook{schwarzer Turm} bishop{schwarzer Läufer} knight{schwarzer Springer} pawn{schwarzer Bauer} other{schwarze Figur}}'**
  String pieceBlack(String piece);

  /// Screenreader: das Feld ist leer, z. B. „e4, leer“. Ein Wort, klein.
  ///
  /// In de, this message translates to:
  /// **'leer'**
  String get squareEmpty;

  /// Screenreader: diese Figur ist ausgewählt. Ein Wort, klein.
  ///
  /// In de, this message translates to:
  /// **'ausgewählt'**
  String get squareSelected;

  /// Screenreader: auf dieses Feld kann gezogen werden. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Zug möglich'**
  String get squareMovePossible;

  /// Screenreader: die Figur auf diesem Feld kann geschlagen werden. Schach-Fachbegriff schlagen (capture). Kurz.
  ///
  /// In de, this message translates to:
  /// **'schlagen möglich'**
  String get squareCapturePossible;

  /// Screenreader: Feld gehört zum letzten Zug. Kurz.
  ///
  /// In de, this message translates to:
  /// **'letzter Zug'**
  String get squareLastMove;

  /// Trennzeichen zwischen Teilen einer Screenreader-Ansage („e2, weißer Bauer, ausgewählt“). Komma + Leerzeichen; z. B. Arabisch „، “, Chinesisch/Japanisch „、“. Leerzeichen am Ende beibehalten, wo üblich.
  ///
  /// In de, this message translates to:
  /// **', '**
  String get listSeparator;

  /// Tooltip in der Tischansicht. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Brett nach links drehen'**
  String get boardRotateLeft;

  /// Tooltip: Drehung des Bretts zurücksetzen. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Brett gerade stellen'**
  String get boardRotateReset;

  /// Tooltip in der Tischansicht. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Brett nach rechts drehen'**
  String get boardRotateRight;

  /// Titel des Bildschirms, der Text als Schachpartie versteckt. Auch Name der Kachel auf der Startseite. Max. ~18 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Geheimbotschaft'**
  String get cipherTitle;

  /// Tooltip des Hilfe-Knopfs. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Was ist das?'**
  String get cipherHelpTooltip;

  /// Reiter (Tab). Ein Wort, max. ~14 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Verschlüsseln'**
  String get cipherTabEncode;

  /// Reiter (Tab). Ein Wort, max. ~14 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Entschlüsseln'**
  String get cipherTabDecode;

  /// Überschrift im Hilfe-Fenster.
  ///
  /// In de, this message translates to:
  /// **'Die Züge sind die Nachricht'**
  String get cipherHelpTitle;

  /// Hilfe-Fenster, Absatz 1. Du-Form.
  ///
  /// In de, this message translates to:
  /// **'Das ist kein Messenger. Es gibt keine Server, keine Zustellung, keine Kontakte - nur eine Zugfolge, die du selbst kopierst und irgendwie an die andere Person bringst (Chat, E-Mail, Zettel, was auch immer ihr wollt). Wer die Zugfolge sieht, ohne das Passwort zu kennen, sieht nur eine ganz normale Schachpartie.'**
  String get cipherHelpBody1;

  /// Hilfe-Fenster, Absatz 2. Matt/Patt = Schach-Fachbegriffe.
  ///
  /// In de, this message translates to:
  /// **'Kurze Nachrichten (grob bis ~200 Zeichen) sind am zuverlässigsten - der Zufallsweg durchs Schachbrett kann bei längeren Nachrichten vorzeitig in einem Matt/Patt enden und wird dann automatisch neu versucht.'**
  String get cipherHelpBody2;

  /// Warnung (rot) im Hilfe-Fenster.
  ///
  /// In de, this message translates to:
  /// **'Passwort weg = Nachricht unwiederbringlich weg. Es gibt keine Wiederherstellung, keinen \"Passwort vergessen\"-Weg.'**
  String get cipherHelpWarning;

  /// Fehlermeldung beim Verschlüsseln.
  ///
  /// In de, this message translates to:
  /// **'Passwort zu kurz (mind. {min} Zeichen).'**
  String cipherPasswordTooShort(int min);

  /// Kurze Meldung (Snackbar) nach dem Kopieren.
  ///
  /// In de, this message translates to:
  /// **'Zugfolge kopiert'**
  String get cipherMovesCopied;

  /// Einleitungstext im Reiter Verschlüsseln.
  ///
  /// In de, this message translates to:
  /// **'Text mit Passwort verschlüsseln - das Ergebnis sieht wie eine ganz normale Schachpartie aus. Kurze Nachrichten (grob bis ~200 Zeichen) funktionieren am zuverlässigsten: der Zufallsweg durchs Schachbrett kann bei längeren Nachrichten vorzeitig in einem Matt/Patt enden.'**
  String get cipherEncodeIntro;

  /// Beschriftung des Eingabefelds für den Geheimtext. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Nachricht'**
  String get cipherMessageLabel;

  /// Beschriftung eines Passwort-Eingabefelds. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Passwort'**
  String get passwordLabel;

  /// Hauptknopf im Reiter Verschlüsseln. Max. ~40 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Verschlüsseln & als Schachpartie zeigen'**
  String get cipherEncodeButton;

  /// Anzahl der erzeugten Halbzüge (ein Zug einer Seite; Schach-Fachbegriff „ply“).
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Halbzug} other{{count} Halbzüge}}'**
  String cipherHalfMoves(int count);

  /// Knopf. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Zugfolge kopieren'**
  String get cipherCopyMoves;

  /// Überschrift über dem Brett, das die Zugfolge abspielt. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Playback:'**
  String get cipherPlayback;

  /// Live-Hinweis (grün) unter dem Nachrichtenfeld.
  ///
  /// In de, this message translates to:
  /// **'{length} Zeichen - im zuverlässigen Bereich.'**
  String cipherLengthOk(int length);

  /// Live-Hinweis (gold) unter dem Nachrichtenfeld.
  ///
  /// In de, this message translates to:
  /// **'{length} Zeichen - kann klappen, Retries werden wahrscheinlicher.'**
  String cipherLengthRisky(int length);

  /// Live-Hinweis (rot) unter dem Nachrichtenfeld.
  ///
  /// In de, this message translates to:
  /// **'{length} Zeichen - deutlich über dem empfohlenen Bereich.'**
  String cipherLengthTooLong(int length);

  /// Fehlermeldung beim Entschlüsseln.
  ///
  /// In de, this message translates to:
  /// **'Keine gültigen Züge in der Eingabe gefunden.'**
  String get cipherNoValidMoves;

  /// Einleitungstext im Reiter Entschlüsseln.
  ///
  /// In de, this message translates to:
  /// **'Zugfolge (aus dem Verschlüsseln-Tab) und Passwort einfügen, um die Nachricht zurückzubekommen.'**
  String get cipherDecodeIntro;

  /// Beschriftung des Eingabefelds für die Zugfolge.
  ///
  /// In de, this message translates to:
  /// **'Zugfolge einfügen'**
  String get cipherPasteMovesLabel;

  /// Hauptknopf im Reiter Entschlüsseln.
  ///
  /// In de, this message translates to:
  /// **'Nachricht entschlüsseln'**
  String get cipherDecodeButton;

  /// Überschrift über dem Ergebnis.
  ///
  /// In de, this message translates to:
  /// **'Entschlüsselte Nachricht:'**
  String get cipherDecodedMessage;

  /// Zähler beim Abspielen: aktueller Halbzug von gesamt.
  ///
  /// In de, this message translates to:
  /// **'Zug {ply} / {total}'**
  String cipherMoveCounter(int ply, int total);

  /// Tooltip: Abspielen anhalten. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Pause'**
  String get cipherPause;

  /// Tooltip: Zugfolge abspielen. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Abspielen'**
  String get cipherPlay;

  /// Tooltip. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Stop & zurücksetzen'**
  String get cipherStopReset;

  /// Knopf: Abspielgeschwindigkeit schnell. Ein Wort.
  ///
  /// In de, this message translates to:
  /// **'Schnell'**
  String get cipherSpeedFast;

  /// Knopf: Abspielgeschwindigkeit normal. Ein Wort.
  ///
  /// In de, this message translates to:
  /// **'Normal'**
  String get cipherSpeedNormal;

  /// Fehlermeldung Geheimbotschaft. „Cipher“ = Verschlüsselungsverfahren der App.
  ///
  /// In de, this message translates to:
  /// **'Nachricht zu lang für den visuellen Cipher (Limit: {limit} Halbzüge). Bitte kürzere Nachricht oder kürzeres Passwort verwenden.'**
  String cipherErrorTooLong(int limit);

  /// Fehlermeldung Geheimbotschaft. Matt/Patt = Schach-Fachbegriffe.
  ///
  /// In de, this message translates to:
  /// **'Der Cipher ist mitten in der Kodierung in eine Endstellung (Matt/Patt) geraten. Bitte Nachricht oder Passwort ändern.'**
  String get cipherErrorTerminal;

  /// Fehlermeldung beim Entschlüsseln. {move} ist ein Zug wie e2e4.
  ///
  /// In de, this message translates to:
  /// **'Ungültiger oder an dieser Stelle unmöglicher Zug in der Zugfolge: \"{move}\".'**
  String cipherErrorInvalidMove(String move);

  /// Fehlermeldung Geheimbotschaft.
  ///
  /// In de, this message translates to:
  /// **'Unbekannter Fehler bei der Cipher-Kodierung.'**
  String get cipherErrorUnknown;

  /// Fehlermeldung beim Entschlüsseln.
  ///
  /// In de, this message translates to:
  /// **'Zu viele Züge für den visuellen Cipher (Limit: {limit} Halbzüge).'**
  String cipherErrorTooManyMoves(int limit);

  /// Fehlermeldung beim Entschlüsseln.
  ///
  /// In de, this message translates to:
  /// **'Keine gültige Cipher-Zugfolge (Kopfdaten fehlen oder falsch).'**
  String get cipherErrorNoHeader;

  /// Fehlermeldung beim Entschlüsseln.
  ///
  /// In de, this message translates to:
  /// **'Beschädigte Cipher-Daten (Länge passt nicht zur Kopfangabe).'**
  String get cipherErrorCorrupt;

  /// Fehlermeldung beim Entschlüsseln.
  ///
  /// In de, this message translates to:
  /// **'Falsches Passwort oder beschädigte Daten.'**
  String get cipherErrorWrongPassword;

  /// Statusfeld Online-Verbindung.
  ///
  /// In de, this message translates to:
  /// **'Noch nicht verbunden'**
  String get connNotConnected;

  /// Statusfeld Online-Verbindung.
  ///
  /// In de, this message translates to:
  /// **'Verbindung getrennt'**
  String get connDisconnected;

  /// Zeile im Test-Chat: Nachricht der anderen Person. Zwei Leerzeichen nach dem Doppelpunkt beibehalten.
  ///
  /// In de, this message translates to:
  /// **'Freund:  {text}'**
  String connChatFriend(String text);

  /// Zeile im Test-Chat: eigene Nachricht.
  ///
  /// In de, this message translates to:
  /// **'Ich:  {text}'**
  String connChatMe(String text);

  /// Zeile im Test-Chat, wenn eine Nachricht nicht entschlüsselt werden konnte.
  ///
  /// In de, this message translates to:
  /// **'[nicht entschlüsselbar]'**
  String get connNotDecryptable;

  /// Statusfeld Online-Verbindung.
  ///
  /// In de, this message translates to:
  /// **'Verbunden & Ende-zu-Ende verschlüsselt.'**
  String get connConnectedE2e;

  /// Statusfeld Online-Verbindung, Fehlerfall.
  ///
  /// In de, this message translates to:
  /// **'Verbunden (kein Schlüssel!).'**
  String get connConnectedNoKey;

  /// Statusfeld Online-Verbindung.
  ///
  /// In de, this message translates to:
  /// **'Erstelle Einladung ...'**
  String get connCreatingInvite;

  /// Statusfeld Online-Verbindung.
  ///
  /// In de, this message translates to:
  /// **'Einladungs-Code bereit. An Freund schicken.'**
  String get connInviteReady;

  /// Statusfeld Online-Verbindung.
  ///
  /// In de, this message translates to:
  /// **'Verbinde ...'**
  String get connConnecting;

  /// Statusfeld Online-Verbindung.
  ///
  /// In de, this message translates to:
  /// **'Schlüssel ausgetauscht, verbinde ...'**
  String get connKeysExchanged;

  /// Statusfeld Online-Verbindung.
  ///
  /// In de, this message translates to:
  /// **'Fehler: Antwort-Code ungültig'**
  String get connErrorAnswerInvalid;

  /// Statusfeld Online-Verbindung.
  ///
  /// In de, this message translates to:
  /// **'Erstelle Antwort ...'**
  String get connCreatingAnswer;

  /// Statusfeld Online-Verbindung.
  ///
  /// In de, this message translates to:
  /// **'Antwort-Code bereit. Zurück schicken.'**
  String get connAnswerReady;

  /// Statusfeld Online-Verbindung.
  ///
  /// In de, this message translates to:
  /// **'Fehler: Einladungs-Code ungültig'**
  String get connErrorInviteInvalid;

  /// Kurze Meldung (Snackbar) nach dem Kopieren eines Codes.
  ///
  /// In de, this message translates to:
  /// **'Code kopiert'**
  String get codeCopied;

  /// Statusfeld, nachdem der Nutzer „Stimmt NICHT überein“ gewählt hat.
  ///
  /// In de, this message translates to:
  /// **'Verbindung abgebrochen - Sicherheitscode stimmte nicht überein.'**
  String get connAbortedMismatch;

  /// Titel des Verbindungsbildschirms. Max. ~32 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Online verbinden (verschlüsselt)'**
  String get connTitle;

  /// Großer Knopf für den Gastgeber nach bestätigter Verbindung. In Großbuchstaben, wenn die Schrift das kennt.
  ///
  /// In de, this message translates to:
  /// **'SCHACH STARTEN'**
  String get connStartChess;

  /// Überschrift des Kastens mit dem Sicherheitscode (Fingerprint gegen Mittelsmann-Angriffe).
  ///
  /// In de, this message translates to:
  /// **'Sicherheitscode vergleichen'**
  String get fingerprintCompareTitle;

  /// Erklärung zum Sicherheitscode. Du-Form.
  ///
  /// In de, this message translates to:
  /// **'Lies diesen Code deinem Freund vor - persönlich oder über einen anderen Kanal als den Einladungs-Code. Nur wenn beide Seiten denselben Code sehen, ist die Verbindung sicher vor einem Mittelsmann.'**
  String get fingerprintCompareBody;

  /// Knopf: Sicherheitscode stimmt nicht. „NICHT“ betont. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Stimmt NICHT überein'**
  String get fingerprintNoMatch;

  /// Knopf: Sicherheitscode stimmt. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Stimmt überein'**
  String get fingerprintMatch;

  /// Einleitung Online-Verbindung.
  ///
  /// In de, this message translates to:
  /// **'Einer lädt ein, der andere tritt bei. Die Schlüssel reisen im Code mit - ab dem Handschlag ist alles Ende-zu-Ende verschlüsselt.'**
  String get connRoleIntro;

  /// Knopf. Max. ~30 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Einladen (Code erstellen)'**
  String get connInviteButton;

  /// Knopf. Max. ~30 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Beitreten (Code eingeben)'**
  String get connJoinButton;

  /// Knopf. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Code kopieren'**
  String get copyCode;

  /// Datenschutz-Hinweis unter dem Code. „STUN“ und die Adresse nicht übersetzen.
  ///
  /// In de, this message translates to:
  /// **'Dieser Code enthält auch Netzwerk-Informationen (u.a. lokale IP-Adressen deines Geräts) und nutzt einen öffentlichen Google-STUN-Server (stun.l.google.com) für den Verbindungsaufbau - nicht nur den Schlüssel. Teile ihn nur mit der Person, mit der du wirklich spielen willst.'**
  String get connCodeNetworkInfo;

  /// Schritt 1 für den Gastgeber.
  ///
  /// In de, this message translates to:
  /// **'1. Diesen Einladungs-Code an den Freund schicken:'**
  String get connHostStep1;

  /// Schritt 2 für den Gastgeber.
  ///
  /// In de, this message translates to:
  /// **'2. Antwort-Code des Freundes hier einfügen:'**
  String get connHostStep2;

  /// Platzhalter im Eingabefeld.
  ///
  /// In de, this message translates to:
  /// **'Antwort-Code einfügen ...'**
  String get connPasteAnswerHint;

  /// Knopf. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Verbinden'**
  String get connConnectButton;

  /// Schritt 1 für den Gast.
  ///
  /// In de, this message translates to:
  /// **'1. Einladungs-Code des Freundes einfügen:'**
  String get connGuestStep1;

  /// Platzhalter im Eingabefeld.
  ///
  /// In de, this message translates to:
  /// **'Einladungs-Code einfügen ...'**
  String get connPasteInviteHint;

  /// Knopf. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Antwort erstellen'**
  String get connCreateAnswerButton;

  /// Schritt 2 für den Gast.
  ///
  /// In de, this message translates to:
  /// **'2. Diesen Antwort-Code zurück an den Freund schicken:'**
  String get connGuestStep2;

  /// Überschrift des Test-Chats.
  ///
  /// In de, this message translates to:
  /// **'Verschlüsselter Test-Chat:'**
  String get connTestChat;

  /// Platzhalter im Nachrichtenfeld.
  ///
  /// In de, this message translates to:
  /// **'Nachricht ...'**
  String get messageHint;

  /// Knopf: Nachricht senden. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Senden'**
  String get send;

  /// Hinweis über dem verschlüsselten Rohtext.
  ///
  /// In de, this message translates to:
  /// **'Das ging WIRKLICH über die Leitung (Geheimtext):'**
  String get connWireCiphertext;

  /// Dialog am Partieende. {reason} ist ein kurzer Grund aus der gesicherten Leitung (eigener Schlüssel).
  ///
  /// In de, this message translates to:
  /// **'Verbindung getrennt: {reason}.'**
  String onlineDisconnectedReason(String reason);

  /// Dialog am Partieende. Schach-Fachbegriff aufgeben (resign).
  ///
  /// In de, this message translates to:
  /// **'Der Gegner hat aufgegeben - du gewinnst!'**
  String get onlineOpponentResigned;

  /// Dialog am Partieende.
  ///
  /// In de, this message translates to:
  /// **'Verbindung zum Gegner verloren.'**
  String get onlineConnectionLost;

  /// Dialog-Überschrift. Schach-Fachbegriff aufgeben (resign).
  ///
  /// In de, this message translates to:
  /// **'Aufgeben?'**
  String get onlineResignQuestion;

  /// Dialog-Text. Du-Form.
  ///
  /// In de, this message translates to:
  /// **'Willst du die Partie wirklich aufgeben?'**
  String get onlineResignConfirm;

  /// Knopf in Dialogen: abbrechen. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Abbrechen'**
  String get cancel;

  /// Knopf/Tooltip: Partie aufgeben. Schach-Fachbegriff (resign). Kurz.
  ///
  /// In de, this message translates to:
  /// **'Aufgeben'**
  String get onlineResign;

  /// Dialog am Partieende.
  ///
  /// In de, this message translates to:
  /// **'Du hast aufgegeben.'**
  String get onlineYouResigned;

  /// Knopf: zurück. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Zurück'**
  String get back;

  /// Dialog am Partieende. Fachbegriff.
  ///
  /// In de, this message translates to:
  /// **'Schachmatt - du gewinnst!'**
  String get onlineCheckmateWin;

  /// Dialog am Partieende. Fachbegriff.
  ///
  /// In de, this message translates to:
  /// **'Schachmatt - du verlierst.'**
  String get onlineCheckmateLose;

  /// Dialog am Partieende. Fachbegriff Remis.
  ///
  /// In de, this message translates to:
  /// **'Remis.'**
  String get onlineDrawResult;

  /// Statuszeile über dem Brett.
  ///
  /// In de, this message translates to:
  /// **'Verbindung verloren'**
  String get onlineStatusConnectionLost;

  /// Statuszeile über dem Brett. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Du bist am Zug'**
  String get onlineYourTurn;

  /// Statuszeile über dem Brett. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Gegner ist am Zug'**
  String get onlineOpponentsTurn;

  /// Statuszeile, man steht im Schach. Fachbegriff.
  ///
  /// In de, this message translates to:
  /// **'Du bist am Zug  -  Schach!'**
  String get onlineYourTurnCheck;

  /// Statuszeile, der Gegner steht im Schach. Fachbegriff.
  ///
  /// In de, this message translates to:
  /// **'Gegner ist am Zug  -  Schach!'**
  String get onlineOpponentsTurnCheck;

  /// Titel. {side} = eigene Farbe „Weiß“/„Schwarz“.
  ///
  /// In de, this message translates to:
  /// **'Online-Schach ({side})'**
  String onlineTitle(String side);

  /// Tooltip des Knopfs zum privaten Raum.
  ///
  /// In de, this message translates to:
  /// **'Privater Raum (Nachrichten & Dateien)'**
  String get onlineRoomTooltip;

  /// Fußzeile unter dem Brett. E2E = Ende-zu-Ende.
  ///
  /// In de, this message translates to:
  /// **'Verschlüsselte Partie - jeder Zug geht E2E über die Leitung.'**
  String get onlineFooter;

  /// Grund für Verbindungsabbruch; wird in „Verbindung getrennt: {reason}.“ eingesetzt, daher klein und ohne Punkt.
  ///
  /// In de, this message translates to:
  /// **'Gegenseite sendet zu viel auf einmal'**
  String get lineErrorFlood;

  /// Grund für Verbindungsabbruch; klein, ohne Punkt (wird in einen Satz eingesetzt).
  ///
  /// In de, this message translates to:
  /// **'Nachricht nicht entschlüsselbar'**
  String get lineErrorUndecryptable;

  /// Grund für Verbindungsabbruch; klein, ohne Punkt.
  ///
  /// In de, this message translates to:
  /// **'Senden fehlgeschlagen'**
  String get lineErrorSendFailed;

  /// Privater Raum: Fehlerzeile unter einer Datei.
  ///
  /// In de, this message translates to:
  /// **'Aus dem Speicher entfernt (zu viele Dateien)'**
  String get roomErrorEvicted;

  /// Privater Raum: Nachricht zu lang.
  ///
  /// In de, this message translates to:
  /// **'Höchstens {max} Zeichen.'**
  String roomErrorMaxChars(int max);

  /// Privater Raum: Fehlerzeile unter einer Nachricht.
  ///
  /// In de, this message translates to:
  /// **'Nicht gesendet'**
  String get roomErrorNotSent;

  /// Privater Raum: Datei zu groß. „MB“ = Megabyte.
  ///
  /// In de, this message translates to:
  /// **'Höchstens 100 MB pro Datei.'**
  String get roomErrorMaxFileSize;

  /// Privater Raum: Hinweis.
  ///
  /// In de, this message translates to:
  /// **'Gerade laufen zu viele Dateien – bitte warten, bis sie angekommen sind.'**
  String get roomErrorTooManyTransfers;

  /// Privater Raum: Fehlerzeile unter einer Datei.
  ///
  /// In de, this message translates to:
  /// **'Übertragung abgebrochen'**
  String get roomErrorTransferAborted;

  /// Privater Raum: Fehlerzeile unter einer Datei (vom Nutzer abgebrochen).
  ///
  /// In de, this message translates to:
  /// **'Abgebrochen'**
  String get roomErrorCancelled;

  /// Privater Raum: Fehlerzeile unter einer Datei.
  ///
  /// In de, this message translates to:
  /// **'Vom Absender abgebrochen'**
  String get roomErrorCancelledBySender;

  /// Privater Raum: Datei verworfen, Grund.
  ///
  /// In de, this message translates to:
  /// **'Teile in falscher Reihenfolge'**
  String get roomErrorWrongOrder;

  /// Privater Raum: Datei verworfen, Grund.
  ///
  /// In de, this message translates to:
  /// **'Beschädigte Daten'**
  String get roomErrorCorrupt;

  /// Privater Raum: Datei verworfen, Grund.
  ///
  /// In de, this message translates to:
  /// **'Teil hat falsche Länge'**
  String get roomErrorWrongLength;

  /// Privater Raum: Datei verworfen, Grund.
  ///
  /// In de, this message translates to:
  /// **'Übertragung abgerissen'**
  String get roomErrorTornOff;

  /// Privater Raum: Datei verworfen, Grund.
  ///
  /// In de, this message translates to:
  /// **'Datei unvollständig'**
  String get roomErrorIncomplete;

  /// Privater Raum: Datei verworfen, Grund.
  ///
  /// In de, this message translates to:
  /// **'Prüfsumme falsch – Datei verworfen'**
  String get roomErrorChecksum;

  /// Dateiname einer Sprachnachricht ohne Endung. {time} = Uhrzeit als HHMMSS. Nur Zeichen, die in Dateinamen erlaubt sind (keine / \ : * ? " < > |).
  ///
  /// In de, this message translates to:
  /// **'Sprachnachricht-{time}'**
  String voiceFileName(String time);

  /// Privater Raum: Bezeichnung der anderen Person (Screenreader „Freund, 14:05: …“). Kurz, geschlechtsneutral, wenn die Sprache das kann.
  ///
  /// In de, this message translates to:
  /// **'Freund'**
  String get roomFriend;

  /// Privater Raum: Bezeichnung für die eigene Nachricht (Screenreader „Du, 14:05: …“).
  ///
  /// In de, this message translates to:
  /// **'Du'**
  String get roomYou;

  /// Privater Raum: kurze Meldung.
  ///
  /// In de, this message translates to:
  /// **'Aufnahme verworfen.'**
  String get roomRecordingDiscarded;

  /// Privater Raum: kurze Meldung.
  ///
  /// In de, this message translates to:
  /// **'Verbindung weg – Aufnahme verworfen.'**
  String get roomRecordingDiscardedOffline;

  /// Privater Raum: Meldung, wenn das Mikrofon nicht erlaubt ist.
  ///
  /// In de, this message translates to:
  /// **'Kein Mikrofon: Bitte den Zugriff auf das Mikrofon erlauben (Browser: Schloss-Symbol neben der Adresse).'**
  String get roomNoMicrophone;

  /// Privater Raum: kurze Meldung.
  ///
  /// In de, this message translates to:
  /// **'Aufnahme zu kurz oder nicht lesbar – nichts gesendet.'**
  String get roomRecordingTooShort;

  /// Privater Raum: kurze Meldung.
  ///
  /// In de, this message translates to:
  /// **'Sprachnachricht nicht gesendet.'**
  String get roomVoiceNotSent;

  /// Privater Raum: Meldung. {name} = Dateiname.
  ///
  /// In de, this message translates to:
  /// **'{name}: größer als 100 MB – nicht gesendet.'**
  String roomFileTooBig(String name);

  /// Privater Raum: kurze Meldung.
  ///
  /// In de, this message translates to:
  /// **'Datei nicht gesendet.'**
  String get roomFileNotSent;

  /// Privater Raum: kurze Meldung.
  ///
  /// In de, this message translates to:
  /// **'Datei konnte nicht gelesen werden.'**
  String get roomFileUnreadable;

  /// Titel des privaten Raums (verschlüsselter Chat zwischen zwei Geräten). Max. ~20 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Privater Raum'**
  String get roomTitle;

  /// Untertitel des privaten Raums. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Ende-zu-Ende verschlüsselt · kein Server'**
  String get roomSubtitle;

  /// Privater Raum: kurze Meldung.
  ///
  /// In de, this message translates to:
  /// **'Speichern nicht möglich.'**
  String get roomSaveFailed;

  /// Privater Raum, leer: Überschrift.
  ///
  /// In de, this message translates to:
  /// **'Nur ihr zwei'**
  String get roomEmptyTitle;

  /// Privater Raum, leer: Erklärung. Ihr-Form (beide Personen).
  ///
  /// In de, this message translates to:
  /// **'Nachrichten, Bilder, Sprachaufnahmen, PDFs und Videos gehen direkt von Gerät zu Gerät – verschlüsselt, ohne Server, ohne Konto. Nichts wird irgendwo gespeichert: Schließt ihr den Raum, ist der Verlauf weg.'**
  String get roomEmptyBody;

  /// Tooltip Büroklammer-Knopf.
  ///
  /// In de, this message translates to:
  /// **'Datei senden (Bild, PDF, Audio, Video …)'**
  String get roomSendFileTooltip;

  /// Platzhalter im Eingabefeld des privaten Raums. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Nachricht'**
  String get roomMessageHint;

  /// Tooltip Mikrofon-Knopf.
  ///
  /// In de, this message translates to:
  /// **'Sprachnachricht aufnehmen'**
  String get roomRecordVoiceTooltip;

  /// Tooltip Papierkorb während der Aufnahme.
  ///
  /// In de, this message translates to:
  /// **'Aufnahme verwerfen'**
  String get roomDiscardRecordingTooltip;

  /// Screenreader-Ansage während der Aufnahme.
  ///
  /// In de, this message translates to:
  /// **'Aufnahme läuft, {minutes} Minuten {seconds} Sekunden'**
  String roomRecordingSemantics(int minutes, String seconds);

  /// Restzeit der Aufnahme. s = Sekunden. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Noch {seconds} s'**
  String roomRecordingRemaining(int seconds);

  /// Anzeige während der Aufnahme. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Aufnahme läuft …'**
  String get roomRecordingRunning;

  /// Tooltip.
  ///
  /// In de, this message translates to:
  /// **'Sprachnachricht senden'**
  String get roomSendVoiceTooltip;

  /// Screenreader: eine Datei in der Nachrichtenliste. {size} z. B. „2.4 MB“.
  ///
  /// In de, this message translates to:
  /// **'Datei {name}, {size}'**
  String roomFileSemantics(String name, String size);

  /// Status einer eigenen Nachricht (zwei Haken). Klein.
  ///
  /// In de, this message translates to:
  /// **'angekommen'**
  String get roomDelivered;

  /// Status einer eigenen Nachricht (ein Haken). Klein.
  ///
  /// In de, this message translates to:
  /// **'gesendet'**
  String get roomSent;

  /// Screenreader-Ansage einer Nachricht. {sender} = „Du“/„Freund“, {time} = Uhrzeit HH:MM, {content} = Text oder Dateiangabe. Reihenfolge darf angepasst werden.
  ///
  /// In de, this message translates to:
  /// **'{sender}, {time}: {content}'**
  String roomBubbleSemantics(String sender, String time, String content);

  /// Tooltip/Knopf: Datei speichern. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Speichern'**
  String get save;

  /// Privater Raum: statt Bildvorschau.
  ///
  /// In de, this message translates to:
  /// **'Keine Vorschau (Bild zu groß oder unbekanntes Format) – zum Ansehen speichern.'**
  String get roomNoPreview;

  /// Privater Raum: Bildfehler.
  ///
  /// In de, this message translates to:
  /// **'Bild kann hier nicht angezeigt werden'**
  String get roomImageCannotShow;

  /// Text, der beim Teilen (WhatsApp usw.) vor den Link gestellt wird. Endet mit Doppelpunkt, danach folgt die Adresse.
  ///
  /// In de, this message translates to:
  /// **'Honey Badger Chess - Schach gegen den Computer, zu zweit am Gerät oder online direkt von Gerät zu Gerät, ohne Konto:'**
  String get shareMessage;

  /// Teilen: kurze Meldung.
  ///
  /// In de, this message translates to:
  /// **'Konnte nicht geöffnet werden - Link kopieren geht.'**
  String get shareOpenFailed;

  /// Teilen: kurze Meldung.
  ///
  /// In de, this message translates to:
  /// **'Teilen-Menü nicht verfügbar - Link kopieren geht.'**
  String get shareMenuUnavailable;

  /// Kurze Meldung nach dem Kopieren eines Links.
  ///
  /// In de, this message translates to:
  /// **'Link kopiert'**
  String get linkCopied;

  /// Überschrift im Teilen-Fenster.
  ///
  /// In de, this message translates to:
  /// **'Honey Badger Chess teilen'**
  String get shareTitle;

  /// Teilen-Fenster: Einleitung. Du-Form.
  ///
  /// In de, this message translates to:
  /// **'Schick die App an Freunde - oder lass sie den QR-Code scannen. Erst wenn du tippst, öffnet sich die gewählte App.'**
  String get shareIntro;

  /// Knopf: System-Teilen-Menü öffnen.
  ///
  /// In de, this message translates to:
  /// **'Weitere Apps (Teilen-Menü)'**
  String get shareMoreApps;

  /// Teilen-Fenster: Hinweis. App-Namen nicht übersetzen.
  ///
  /// In de, this message translates to:
  /// **'Instagram, TikTok und Telegram haben keinen eigenen Teilen-Link. Sie erscheinen nur im Teilen-Menü, wenn sie auf dem Gerät installiert sind.'**
  String get shareNoLinkApps;

  /// Knopf. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Link kopieren'**
  String get copyLink;

  /// Teilen-Fenster: Text unter dem QR-Code, zwei Zeilen (\n beibehalten).
  ///
  /// In de, this message translates to:
  /// **'Mit der Handy-Kamera scannen, um die App zu öffnen.\nDer QR-Code entsteht auf deinem Gerät.'**
  String get shareQrHint;

  /// Screenreader-Beschreibung des QR-Codes. {data} = Adresse.
  ///
  /// In de, this message translates to:
  /// **'QR-Code: {data}'**
  String qrCodeSemantics(String data);

  /// Titel der Seite und Kachel auf der Startseite (nur im Web). Max. ~22 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Aufs Handy holen'**
  String get getOnPhoneTitle;

  /// Kurzbeschreibung unter der Kachel „Aufs Handy holen“. Max. ~45 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Android-App oder als App auf dem iPhone'**
  String get getOnPhoneHint;

  /// Knopf.
  ///
  /// In de, this message translates to:
  /// **'Android-App herunterladen'**
  String get androidDownload;

  /// Anleitung Android. „Installieren“ = Beschriftung, die Android in dieser Sprache zeigt – passende Systembeschriftung verwenden.
  ///
  /// In de, this message translates to:
  /// **'Datei öffnen, dann „Installieren“. Android fragt einmal, ob der Browser Apps installieren darf – das ist normal bei Apps außerhalb des Play Stores. Kein Konto, keine Werbung.'**
  String get androidInstallHelp;

  /// Textknopf.
  ///
  /// In de, this message translates to:
  /// **'Älteres Handy (32 Bit)? Diese Version nehmen'**
  String get androidOld32bit;

  /// Textknopf.
  ///
  /// In de, this message translates to:
  /// **'Alle Versionen + Prüfsummen (SHA-256)'**
  String get allVersionsChecksums;

  /// Abschnittsüberschrift. Produktnamen nicht übersetzen.
  ///
  /// In de, this message translates to:
  /// **'iPhone & iPad'**
  String get iosHeading;

  /// Anleitung iPhone. „Zum Home-Bildschirm“ = iOS-Menüeintrag – die Beschriftung verwenden, die iOS in dieser Sprache zeigt.
  ///
  /// In de, this message translates to:
  /// **'In Safari diese Seite öffnen → Teilen-Symbol (Quadrat mit Pfeil) → „Zum Home-Bildschirm“. Die App startet dann wie eine normale App, ohne Adressleiste.'**
  String get iosInstallHelp;

  /// Abschnittsüberschrift.
  ///
  /// In de, this message translates to:
  /// **'Ohne Download (jedes Handy)'**
  String get noDownloadHeading;

  /// Anleitung. Beschriftungen wie in Chrome in dieser Sprache.
  ///
  /// In de, this message translates to:
  /// **'Android/Chrome: Menü ⋮ → „App installieren“ oder „Zum Startbildschirm hinzufügen“.'**
  String get noDownloadHelp;

  /// Abschnittsüberschrift.
  ///
  /// In de, this message translates to:
  /// **'Vom Laptop aufs Handy'**
  String get laptopToPhoneHeading;

  /// Text über dem QR-Code.
  ///
  /// In de, this message translates to:
  /// **'Mit der Handy-Kamera scannen:'**
  String get scanWithCamera;

  /// Screenreader-Beschreibung.
  ///
  /// In de, this message translates to:
  /// **'QR-Code zur App-Adresse {url}'**
  String qrToAppAddress(String url);

  /// Titel der Seite und Kachel auf der Startseite (Datenschutz, Impressum, Lizenzen). Ein Wort, max. ~14 Zeichen (kleine Kachel).
  ///
  /// In de, this message translates to:
  /// **'Rechtliches'**
  String get legalTitle;

  /// Eintrag: Datenschutzerklärung.
  ///
  /// In de, this message translates to:
  /// **'Datenschutz'**
  String get legalPrivacy;

  /// Eintrag: Anbieterkennzeichnung nach deutschem Recht. Das deutsche Wort „Impressum“ in Klammern beibehalten, wenn die Sprache keinen gleichwertigen Begriff hat.
  ///
  /// In de, this message translates to:
  /// **'Impressum'**
  String get legalImprint;

  /// Eintrag: Lizenzen der verwendeten Software.
  ///
  /// In de, this message translates to:
  /// **'Open-Source-Lizenzen'**
  String get legalLicenses;

  /// Hinweis über Datenschutzerklärung und Impressum in allen Sprachen außer Deutsch (die Rechtstexte werden bewusst NICHT übersetzt). Sinngemäß exakt übersetzen.
  ///
  /// In de, this message translates to:
  /// **'Dieser Text liegt nur auf Deutsch vor. Rechtlich verbindlich ist die deutsche Fassung.'**
  String get legalGermanBinding;

  /// Kachel auf der Startseite und Überschrift der Sprachwahl. Ein Wort, max. ~12 Zeichen (kleine Kachel).
  ///
  /// In de, this message translates to:
  /// **'Sprache'**
  String get languageTitle;

  /// Erster Eintrag der Sprachwahl: Sprache des Geräts übernehmen.
  ///
  /// In de, this message translates to:
  /// **'Gerätesprache'**
  String get languageDevice;

  /// Platzhalter im Suchfeld der Sprachwahl.
  ///
  /// In de, this message translates to:
  /// **'Sprache suchen …'**
  String get languageSearchHint;

  /// Sprachwahl: Suche ohne Treffer.
  ///
  /// In de, this message translates to:
  /// **'Keine Sprache gefunden'**
  String get languageNoMatch;

  /// Überschrift im Spenden-Fenster.
  ///
  /// In de, this message translates to:
  /// **'Honey Badger Chess unterstützen'**
  String get supportTitle;

  /// Spenden-Fenster: Text. „PayPal“ nicht übersetzen. Keine Versprechen hinzufügen.
  ///
  /// In de, this message translates to:
  /// **'Die App ist kostenlos und ohne Werbung. Online-Partien laufen direkt zwischen den Geräten. Wer trotzdem etwas dalassen will, kann über PayPal freiwillig spenden:'**
  String get supportBody;

  /// Kurze Meldung, wenn die Zwischenablage nicht geht.
  ///
  /// In de, this message translates to:
  /// **'Kopieren nicht möglich – bitte Link markieren'**
  String get copyFailedSelectLink;

  /// Startseite, große Wabe: gegen den Computer spielen. „Dachs“ = Honigdachs-Maskottchen. Max. ~18 Zeichen, notfalls zweizeilig.
  ///
  /// In de, this message translates to:
  /// **'Gegen den Dachs'**
  String get startVsBadger;

  /// Startseite: Kurzbeschreibung unter „Gegen den Dachs“. Max. ~35 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Gegen den Computer · 3 Stärken'**
  String get startVsBadgerHint;

  /// Startseite, große Wabe: zwei Personen an einem Gerät. Max. ~18 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Zu zweit'**
  String get startTwoPlayers;

  /// Startseite: Kurzbeschreibung. Max. ~35 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Ein Gerät, abwechselnd ziehen'**
  String get startTwoPlayersHint;

  /// Startseite, große Wabe: Online-Partie ohne Server. Max. ~18 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Online – direkt'**
  String get startOnline;

  /// Startseite: Kurzbeschreibung. Max. ~50 Zeichen (zweizeilig).
  ///
  /// In de, this message translates to:
  /// **'Ohne Server und Konto, Ende-zu-Ende verschlüsselt'**
  String get startOnlineHint;

  /// Startseite: Kurzbeschreibung unter „Geheimbotschaft“. Max. ~35 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Text als Schachpartie verstecken'**
  String get startCipherHint;

  /// Kleine Kachel auf der Startseite. Ein Wort, max. ~12 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Teilen'**
  String get startShare;

  /// Kleine Kachel auf der Startseite: spenden. Ein Wort, max. ~12 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Unterstützen'**
  String get startSupport;

  /// Knopf/Kachel: zum dunklen Thema wechseln. Ein Wort, max. ~12 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Dunkel'**
  String get themeDark;

  /// Knopf/Kachel: zum hellen Thema wechseln. Ein Wort, max. ~12 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Hell'**
  String get themeLight;

  /// Kleine Kachel: Töne sind an. Max. ~12 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Klang an'**
  String get soundOn;

  /// Kleine Kachel: Töne sind aus. Max. ~12 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Klang aus'**
  String get soundOff;

  /// Slogan unter dem App-Namen auf der Startseite. Max. ~50 Zeichen.
  ///
  /// In de, this message translates to:
  /// **'Schach mit Biss. Direkt von Gerät zu Gerät.'**
  String get startTagline;

  /// Screenreader-Beschreibung des Logos. Springer = Schachfigur (knight).
  ///
  /// In de, this message translates to:
  /// **'Logo: Honigdachs vor einem Schach-Springer'**
  String get logoSemantics;

  /// Titel des Hinweises, wenn eine neuere Android-APK bereitsteht. {version} = Versionsname, z. B. 1.0.0-beta.
  ///
  /// In de, this message translates to:
  /// **'Neue Version {version} verfügbar'**
  String updateTitel(String version);

  /// Erklärung im Update-Hinweis: Der Browser lädt die APK, danach tippt man in Android auf den Knopf „Installieren“ (Android-Systemtext).
  ///
  /// In de, this message translates to:
  /// **'Der Browser lädt die Datei herunter. Öffne sie danach und tippe auf „Installieren“.'**
  String get updateText;

  /// Knopf im Update-Hinweis: öffnet die neue APK im Browser.
  ///
  /// In de, this message translates to:
  /// **'Jetzt aktualisieren'**
  String get updateJetzt;

  /// Knopf im Update-Hinweis: bis zum nächsten App-Start nicht mehr fragen.
  ///
  /// In de, this message translates to:
  /// **'Später'**
  String get updateSpaeter;

  /// Statuszeile über dem Brett, solange die beiden Apps ihre Protokollversion abgleichen (wenige Sekunden). Kurz.
  ///
  /// In de, this message translates to:
  /// **'Warte auf die App deines Gegenübers …'**
  String get onlineWaitingPeer;

  /// Statuszeile über dem Brett, wenn die andere App eine ältere oder neuere Version hat. Aufforderung an beide Spieler. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Bitte beide die App aktualisieren'**
  String get onlineStatusUpdateBoth;

  /// Dialogtitel: die beiden Apps haben verschiedene Versionen. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Verschiedene App-Versionen'**
  String get onlineUpdateBothTitle;

  /// Dialogtext bei verschiedenen App-Versionen. Sachlich, ohne Schuldzuweisung.
  ///
  /// In de, this message translates to:
  /// **'Die andere App hat eine ältere oder neuere Version. Damit keine falschen Züge entstehen, wird nicht gespielt. Bitte beide die App aktualisieren und neu verbinden.'**
  String get onlineUpdateBothBody;

  /// Meldung am Partieende, wenn der Stellungsabgleich zwischen beiden Geräten fehlschlägt.
  ///
  /// In de, this message translates to:
  /// **'Die beiden Bretter stimmen nicht mehr überein. Die Partie wurde beendet, damit keine falschen Züge entstehen.'**
  String get onlineDesync;

  /// Tooltip des Menüknopfs (drei Punkte) in der Online-Partie. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Weitere Aktionen'**
  String get onlineMoreActions;

  /// Menüeintrag: dem Gegner ein Unentschieden (Remis) anbieten. Schach-Fachbegriff. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Remis anbieten'**
  String get onlineOfferDraw;

  /// Statuszeile, nachdem man Remis angeboten hat. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Remis angeboten – warte auf Antwort …'**
  String get onlineDrawOfferPending;

  /// Dialogtitel: der Gegner bietet Remis an. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Remis-Angebot'**
  String get onlineDrawOfferTitle;

  /// Dialogtext: der Gegner bietet ein Unentschieden an.
  ///
  /// In de, this message translates to:
  /// **'Dein Gegenüber bietet Remis an. Annehmen?'**
  String get onlineDrawOfferBody;

  /// Knopf im Dialog: Angebot oder Bitte annehmen. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Annehmen'**
  String get onlineAccept;

  /// Knopf im Dialog: Angebot oder Bitte ablehnen. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Ablehnen'**
  String get onlineDecline;

  /// Meldung am Partieende: beide haben sich auf Remis geeinigt.
  ///
  /// In de, this message translates to:
  /// **'Remis vereinbart.'**
  String get onlineDrawAgreed;

  /// Kurze Meldung (Snackbar).
  ///
  /// In de, this message translates to:
  /// **'Dein Remis-Angebot wurde abgelehnt.'**
  String get onlineDrawDeclined;

  /// Menüeintrag: den Gegner bitten, den eigenen letzten Zug zurücknehmen zu dürfen. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Zugrücknahme erbitten'**
  String get onlineRequestUndo;

  /// Statuszeile, nachdem man um Zugrücknahme gebeten hat. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Zugrücknahme erbeten – warte auf Antwort …'**
  String get onlineUndoPending;

  /// Dialogtitel: der Gegner bittet um Zugrücknahme. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Zugrücknahme'**
  String get onlineUndoRequestTitle;

  /// Dialogtext: der Gegner bittet, seinen letzten Zug zurückzunehmen.
  ///
  /// In de, this message translates to:
  /// **'Dein Gegenüber möchte seinen letzten Zug zurücknehmen. Einverstanden?'**
  String get onlineUndoRequestBody;

  /// Kurze Meldung (Snackbar) nach einer vereinbarten Zugrücknahme.
  ///
  /// In de, this message translates to:
  /// **'Zug zurückgenommen.'**
  String get onlineUndoDone;

  /// Kurze Meldung (Snackbar).
  ///
  /// In de, this message translates to:
  /// **'Deine Bitte um Zugrücknahme wurde abgelehnt.'**
  String get onlineUndoDeclined;

  /// Kurze Meldung (Snackbar), wenn ein Angebot inzwischen durch einen Zug ungültig wurde.
  ///
  /// In de, this message translates to:
  /// **'Das Angebot gilt nicht mehr.'**
  String get onlineOfferExpired;

  /// Dialogtitel bei der Bauernumwandlung: Auswahl Dame, Turm, Läufer oder Springer. Schach-Fachbegriff (promotion). Kurz.
  ///
  /// In de, this message translates to:
  /// **'Umwandeln in …'**
  String get promotionTitle;

  /// Tooltip des Menüs gegen den Computer: mit welcher Farbe man spielt. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Farbe wählen'**
  String get aiColorChoice;

  /// Menüeintrag: neue Partie, man spielt Weiß. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Mit Weiß spielen'**
  String get aiColorWhite;

  /// Menüeintrag: neue Partie, man spielt Schwarz. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Mit Schwarz spielen'**
  String get aiColorBlack;

  /// Menüeintrag: neue Partie, die Farbe wird ausgelost. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Farbe zufällig'**
  String get aiColorRandom;

  /// Fußzeile unter dem Brett gegen den Computer. {level} = Leicht/Mittel/Schwer.
  ///
  /// In de, this message translates to:
  /// **'Du spielst Schwarz (unten) · Stufe: {level}'**
  String gameYouPlayBlack(String level);

  /// Knopf: den Einladungs- oder Antwort-Code über das Teilen-Menü des Geräts verschicken. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Code teilen'**
  String get shareCode;

  /// Bildschirmleser-Ansage eines Zuges. {piece} = z. B. „weißer Springer“ (aus pieceWhite/pieceBlack), {square} = Feld wie f3.
  ///
  /// In de, this message translates to:
  /// **'{piece} nach {square}'**
  String announceMove(String piece, String square);

  /// Bildschirmleser-Ansage eines Schlagzuges. {piece} = z. B. „schwarze Dame“, {square} = Feld wie e4.
  ///
  /// In de, this message translates to:
  /// **'{piece} schlägt auf {square}'**
  String announceCapture(String piece, String square);

  /// Bildschirmleser-Ansage. {side} = Weiß/Schwarz. Schach-Fachbegriff (kingside castling).
  ///
  /// In de, this message translates to:
  /// **'{side}: kurze Rochade'**
  String announceCastleShort(String side);

  /// Bildschirmleser-Ansage. {side} = Weiß/Schwarz. Schach-Fachbegriff (queenside castling).
  ///
  /// In de, this message translates to:
  /// **'{side}: lange Rochade'**
  String announceCastleLong(String side);

  /// Bildschirmleser-Ansage: Zug mit Bauernumwandlung. {move} = Zugansage, {piece} = z. B. „weißer Springer“.
  ///
  /// In de, this message translates to:
  /// **'{move}, Umwandlung in {piece}'**
  String announcePromotion(String move, String piece);

  /// Bildschirmleser-Ansage: der Zug gibt Schach. {move} = Zugansage.
  ///
  /// In de, this message translates to:
  /// **'{move}. Schach!'**
  String announceCheck(String move);

  /// Bildschirmleser-Ansage: der Zug setzt matt. {move} = Zugansage.
  ///
  /// In de, this message translates to:
  /// **'{move}. Schachmatt.'**
  String announceCheckmate(String move);

  /// Bildschirmleser-Ansage: nach dem Zug ist Patt (unentschieden). {move} = Zugansage.
  ///
  /// In de, this message translates to:
  /// **'{move}. Patt – Remis.'**
  String announceStalemate(String move);

  /// Titel der Kurz-Hilfe zum Online-Verbinden und Tooltip des Hilfe-Knopfs. Kurz.
  ///
  /// In de, this message translates to:
  /// **'So verbindest du dich'**
  String get connHelpTitle;

  /// Kurz-Hilfe, Schritt 1 von 4. Nummer am Anfang behalten.
  ///
  /// In de, this message translates to:
  /// **'1. Eine Person lädt ein und schickt ihren Einladungscode an die andere, zum Beispiel über Teilen oder Kopieren.'**
  String get connHelpStep1;

  /// Kurz-Hilfe, Schritt 2 von 4. Nummer am Anfang behalten.
  ///
  /// In de, this message translates to:
  /// **'2. Die andere Person tritt bei, fügt den Code ein und schickt den Antwort-Code zurück.'**
  String get connHelpStep2;

  /// Kurz-Hilfe, Schritt 3 von 4. Nummer am Anfang behalten.
  ///
  /// In de, this message translates to:
  /// **'3. Die einladende Person fügt den Antwort-Code ein und verbindet.'**
  String get connHelpStep3;

  /// Kurz-Hilfe, Schritt 4 von 4. Nummer am Anfang behalten.
  ///
  /// In de, this message translates to:
  /// **'4. Beide vergleichen den Sicherheitscode, am besten am Telefon oder persönlich. Nur wenn er gleich ist, bestätigen.'**
  String get connHelpStep4;

  /// Ehrlicher Hinweis in der Kurz-Hilfe. „STUN“ nicht übersetzen. Keine Versprechen wie „immer“ oder „100 %“ hinzufügen.
  ///
  /// In de, this message translates to:
  /// **'Gut zu wissen: Für den Verbindungsaufbau nutzt die App den STUN-Dienst von Google. Er sieht dabei eure IP-Adressen, aber nicht die Züge oder Nachrichten. In manchen Netzen (z. B. Firmen- oder Mobilfunknetzen) kommt keine Verbindung zustande; dann hilft oft ein anderes Netz, etwa WLAN statt Mobilfunk.'**
  String get connHelpNetwork;

  /// Knopf in Dialogen: schließen. Kurz.
  ///
  /// In de, this message translates to:
  /// **'Schließen'**
  String get close;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bg',
    'bn',
    'cs',
    'da',
    'de',
    'el',
    'en',
    'es',
    'et',
    'fa',
    'fi',
    'fil',
    'fr',
    'ga',
    'he',
    'hi',
    'hr',
    'hu',
    'id',
    'it',
    'ja',
    'ko',
    'lt',
    'lv',
    'ms',
    'nb',
    'nl',
    'pl',
    'pt',
    'ro',
    'ru',
    'sk',
    'sl',
    'sr',
    'sv',
    'sw',
    'th',
    'tr',
    'uk',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bg':
      return AppLocalizationsBg();
    case 'bn':
      return AppLocalizationsBn();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'et':
      return AppLocalizationsEt();
    case 'fa':
      return AppLocalizationsFa();
    case 'fi':
      return AppLocalizationsFi();
    case 'fil':
      return AppLocalizationsFil();
    case 'fr':
      return AppLocalizationsFr();
    case 'ga':
      return AppLocalizationsGa();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'hr':
      return AppLocalizationsHr();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'lt':
      return AppLocalizationsLt();
    case 'lv':
      return AppLocalizationsLv();
    case 'ms':
      return AppLocalizationsMs();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sk':
      return AppLocalizationsSk();
    case 'sl':
      return AppLocalizationsSl();
    case 'sr':
      return AppLocalizationsSr();
    case 'sv':
      return AppLocalizationsSv();
    case 'sw':
      return AppLocalizationsSw();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
