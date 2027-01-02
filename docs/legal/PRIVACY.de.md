# Datenschutzerklärung

Stand: 31.12.2026

## Verantwortlicher

Ioan Butas
Kaiserstraße 143
45699 Herten
Deutschland
E-Mail: butasioan@googlemail.com
Telefon: +49 157 77283535

## Kurz gesagt

Honey Badger Chess braucht kein Konto, hat keinen eigenen Server, zeigt
keine Werbung und enthält kein Tracking, keine Analyse-Werkzeuge und kein
Crash-Reporting an Dritte.

## Was auf deinem Gerät gespeichert wird

Die App speichert nur vier Einstellungen lokal auf deinem Gerät
(`shared_preferences`):

- die gewählte Stärke des Computergegners,
- ob das Brett in 2D oder 3D angezeigt wird,
- ob die Einführung beim ersten Start schon gezeigt wurde,
- ob der Klang an oder aus ist.

Diese Einstellungen werden nicht übertragen. Du löschst sie, indem du die
App-Daten löschst oder die App deinstallierst (in der Web-Version: die
Website-Daten im Browser löschen).

Passwörter für den „Visuellen Cipher" werden weder gespeichert noch
übertragen. Sie werden nur kurz im Arbeitsspeicher zum Ver- und
Entschlüsseln verwendet. Chat-Nachrichten im Online-Modus stehen nur im
Arbeitsspeicher und sind nach dem Schließen des Bildschirms weg.

## Spiel gegen den Computer und zu zweit an einem Gerät

Diese Modi laufen vollständig auf deinem Gerät. Dabei werden keine Daten
gesendet.

## Online-Partie direkt von Gerät zu Gerät

Im Online-Modus verbinden sich zwei Geräte direkt miteinander (WebRTC).
Züge und Nachrichten sind Ende-zu-Ende verschlüsselt (X25519-Schlüsseltausch,
ChaCha20-Poly1305). Es gibt keinen Server von uns, über den die Partie läuft.

- **STUN-Server von Google:** Für den Verbindungsaufbau fragt die App den
  öffentlichen STUN-Server `stun.l.google.com:19302` (Google) nach der
  öffentlichen Adresse deines Geräts. Dabei sieht Google die öffentliche
  IP-Adresse deines Geräts und den Zeitpunkt der Anfrage. Züge und
  Nachrichten sieht Google nicht; sie laufen verschlüsselt direkt zwischen
  den Geräten. Rechtsgrundlage ist die Durchführung des von dir
  gewünschten Online-Modus (Art. 6 Abs. 1 lit. b DSGVO) [prüfen lassen].
  Google kann diese Daten auch in den USA verarbeiten [prüfen lassen:
  Angaben zur Übermittlung in Drittländer].
- **Einladungs- und Antwort-Code:** Den Code tauschst du selbst aus,
  z. B. über einen Messenger deiner Wahl. Er enthält Netzwerk-Informationen
  deines Geräts (u. a. lokale und öffentliche IP-Adressen). Darauf weist die
  App direkt beim Code hin. Für die Übertragung gilt der Datenschutz des
  Dienstes, den du dafür nutzt.
- **Sicherheitscode:** Beide Seiten vergleichen einen sechsstelligen Code,
  bevor die Partie beginnt. Das schützt vor einem Mitleser in der Mitte und
  wird nirgends gespeichert.

Die App nutzt keinen TURN-Server (Weiterleitungs-Server).

## Privater Raum: Nachrichten und Dateien

Während einer Online-Verbindung könnt ihr euch Textnachrichten und Dateien
(z. B. Bilder, PDFs, Audio, Videos, bis 100 MB pro Datei) schicken. Sie
laufen über dieselbe Ende-zu-Ende-verschlüsselte Direktverbindung wie die
Schachzüge – nicht über einen Server des Anbieters, und kein Dritter kann
sie lesen. Nachrichten und Dateien liegen nur im Arbeitsspeicher der beiden
Geräte, solange der Raum offen ist; die App speichert sie nicht dauerhaft
(Ausnahme: die kurzzeitige Zwischendatei einer Sprachaufnahme, siehe unten).
Eine Datei landet nur dann auf deinem Gerät, wenn du sie selbst speicherst
oder teilst. Was die Gegenseite mit empfangenen Inhalten macht (z. B.
speichern oder weitergeben), liegt außerhalb der App.

**Sprachnachrichten:** Das Mikrofon wird nur benutzt, wenn du im Raum auf das
Mikrofon-Symbol tippst und die Nutzung des Mikrofons in deinem Gerät bzw.
Browser erlaubt hast. Diese Erlaubnis kannst du dort jederzeit wieder
entziehen; je nach System wird sie auch erneut abgefragt. Die Aufnahme läuft
nur, bis du sie sendest oder verwirfst. Nach höchstens 5 Minuten endet sie
und wird automatisch gesendet. Verlässt du den Raum, geht die App in den
Hintergrund oder reißt die Verbindung ab, wird eine laufende Aufnahme
verworfen und nicht gesendet. Die Aufnahme wird wie eine Datei
Ende-zu-Ende-verschlüsselt direkt an deinen Spielpartner geschickt, nicht
über einen Server des Anbieters. In der Android- und iPhone-App entsteht dabei
eine temporäre Datei im App-Cache, die die App nach dem Senden oder Verwerfen
löscht; im Browser bleibt die Aufnahme im Arbeitsspeicher. Rechtsgrundlage
ist die Durchführung der von dir genutzten Funktion (Art. 6 Abs. 1 lit. b
DSGVO); der Zugriff auf das Mikrofon erfolgt nur auf deine Anforderung
(§ 25 Abs. 2 Nr. 2 TDDDG). [prüfen lassen]

Wie bei jeder Internetverbindung sind die IP-Adressen der beiden Geräte
füreinander und für die beteiligten Netzbetreiber sichtbar; die Inhalte
sind es nicht.

## Teilen und QR-Code

Der QR-Code wird auf deinem Gerät berechnet, ohne fremden QR-Dienst.
Erst wenn du auf „WhatsApp", „Facebook" oder das Teilen-Menü tippst, wird
die jeweilige App oder Website geöffnet. Dann gilt der Datenschutz dieses
Anbieters. Vorher wird nichts gesendet.

## Freiwillige Spende (PayPal)

Der Menüpunkt „Unterstützen" zeigt nur einen Link zu PayPal.Me und kann ihn
kopieren. Die App öffnet PayPal nicht selbst und sendet keine Daten. Erst wenn
du den Link selbst im Browser öffnest, gilt der Datenschutz von PayPal.

## Web-Version (honey-badger-chess.vercel.app)

Die Web-Version wird bei Vercel Inc. gehostet, das als Auftragsverarbeiter
im Sinne von Art. 28 DSGVO für uns tätig wird. Beim Aufruf verarbeitet Vercel technisch
notwendige Zugriffsdaten (u. a. IP-Adresse, Zeitpunkt, aufgerufene Seite)
für einen kurzen Zeitraum, um den Betrieb sicherzustellen (Art. 6 Abs. 1
lit. f DSGVO). Vercel kann diese Daten auch in den USA verarbeiten.

Die Web-Version lädt alle Schrift- und Programmdateien von der eigenen
Adresse. Es werden keine Dateien von fremden Servern nachgeladen.

## Update-Prüfung der Android-App [prüfen lassen]

Die Android-App (APK) fragt bei jedem Start und beim Zurückkehren in die
App (dann höchstens alle 6 Stunden) die kleine Datei
honey-badger-chess.vercel.app/apk-version.json ab. Sie enthält nur die
neueste Versionsnummer, die Download-Adressen, eine Prüfsumme und
gegebenenfalls einen kurzen Hinweistext. Die App sendet dabei keine
Kennung, kein Konto und keine Spieldaten. Wie bei jedem Seitenaufruf
verarbeitet Vercel dabei die IP-Adresse, den Zeitpunkt und die abgerufene
Datei (siehe Web-Version; Art. 6 Abs. 1 lit. f DSGVO, berechtigtes Interesse:
Hinweis auf Fehlerbehebungen und Sicherheitsupdates) [prüfen lassen].
Gibt es eine neuere Version, zeigt die App einen Hinweis. Erst wenn du
„Jetzt aktualisieren“ tippst, öffnet dein Browser die Download-Adresse bei
GitHub; dann gilt der Datenschutz von GitHub. Installiert wird nur, wenn du in Android
auf „Installieren“ tippst. Die Web-Version prüft nicht.

## Deine Rechte

Du hast das Recht auf Auskunft, Berichtigung, Löschung und Einschränkung der
Verarbeitung deiner personenbezogenen Daten, auf Datenübertragbarkeit und
auf Widerspruch gegen die Verarbeitung, sowie ein Beschwerderecht bei einer
Datenschutz-Aufsichtsbehörde. Da die App außer der Update-Prüfung (ohne Kennung) keine Daten an einen
Server von uns sendet, liegen bei uns in der Regel keine personenbezogenen Daten von
dir vor.

Zuständige Aufsichtsbehörde: Landesbeauftragte für Datenschutz und
Informationsfreiheit Nordrhein-Westfalen (LDI NRW), Kavalleriestraße 2–4,
40213 Düsseldorf.

## Kontakt für Datenschutzanfragen

E-Mail: butasioan@googlemail.com
