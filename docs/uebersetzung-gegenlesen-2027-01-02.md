# Gegenlesen der Übersetzungen – 2. Januar 2027

Sprachen: Hebräisch (he), Urdu (ur), Bengalisch (bn), Irisch (ga), Litauisch (lt), Suaheli (sw), Malaiisch (ms).
Grundlage: `lib/l10n/app_en.arb` (Englisch) gegen die jeweilige Zieldatei, 243 Texte je Sprache.

## Wichtiger Hinweis

Das hier ist **kein Ersatz für Muttersprachler**. Alle drei Prüfer sind KI-Modelle. Sie haben sich in
dieser Runde oft geirrt, zum Teil mit großer Sicherheit: erfundene Schachbegriffe („cúl seice“ im Irischen,
„biskapas“ im Litauischen, „Šachas“ für Matt), falsche Fälle und Vorschläge, die mit dem Ist-Text
identisch waren. Deshalb wurde nichts ungeprüft übernommen. Vor einer offiziellen Freigabe in diesen
Sprachen sollte je eine Person mit dieser Muttersprache die Liste „strittig“ und die übernommenen
Änderungen ansehen.

## Prüfer und Ablauf

| Prüfer | Modell | Stand |
|---|---|---|
| Codex | `codex exec`, read-only, ganze Datei | alle 7 Sprachen geprüft |
| Gemini | `gemini-3.5-flash-lite` | Standardmodell zweimal mit HTTP 503 überlastet, `gemini-3.5-flash` Tageskontingent aufgebraucht (429). Deshalb das kleinste Modell. Es ist schwächer und fand bei he nichts („NONE“). |
| Groq | `openai/gpt-oss-120b`, Datei in zwei Hälften | **Ersatz für Grok**: Grok antwortete mit HTTP 402 („usage balance exhausted“). |
| DeepSeek | – | nicht verwendet, kein Guthaben (HTTP 402). |

Alle Prüfer bekamen denselben Auftrag: nur echte Fehler melden (Bedeutung, Grammatik, maschinelle
Formulierung, Schachbegriff, Schrift/Richtung, Aussagen zu Verschlüsselung/Datenschutz), Format
`Schlüssel | Ist | Vorschlag | Grund`, Platzhalter und ICU-Struktur unverändert.

Entscheidungsregel: Änderung übernommen, wenn mindestens zwei Prüfer denselben Schlüssel sinngleich
bemängeln. Einzelmeldungen nur, wenn eindeutig (falsche Bedeutung, Schachbegriff, Verschlüsselungs-
oder Datenschutzaussage) oder wenn sie eine übernommene Änderung in derselben Datei einheitlich machen.
Eine Zweiermeldung wurde **nicht** übernommen, wenn die Begründung nachweislich falsch war. Das ist
unten jeweils begründet.

## Meldungen je Prüfer

| Sprache | Codex | Groq | Gemini | übernommen |
|---|---|---|---|---|
| he | 6 | 26 | 0 | 2 |
| ur | 21 | 6 | 2 | 1 |
| bn | 10 | 17 | 5 | 4 |
| ga | 19 | 32 | 8 | 6 |
| lt | 21 | 21 | 1 | 6 |
| sw | 28 | 16 | 6 | 17 |
| ms | 23 | 18 | 8 | 6 |

## Übernommene Änderungen

### Hebräisch (he)
- `cipherLengthRisky`: „…ניסיונות חוזרים נעשים סבירים יותר“ → „זה עשוי לעבוד, אך גדל הסיכוי שיידרשו ניסיונות חוזרים“. Codex und Groq: wörtlich aus dem Englischen, unnatürlich. Codex-Formulierung genommen.
- `connStartChess`: „התחלת שחמט“ → „התחלת משחק שחמט“. Codex und Groq: „Schach beginnen“ ohne „Partie“ klingt falsch. Die Nomen-Form wurde beibehalten, weil hebräische Oberflächen geschlechtsneutrale Nomen statt männlicher Imperative benutzen.

### Urdu (ur)
- `logoSemantics`: „شہد بجو“ → „شہد خور بجو“ (Honigdachs). Codex und Groq: keine übliche Zusammensetzung. Groqs „بجر“ ist eine Lautumschrift von „badger“ und wurde nicht genommen.

### Bengalisch (bn)
- `onboarding1Title`, `startTagline`: „দাঁতওয়ালা দাবা“ (Schach mit Zähnen) → „ধারালো দাবা“ (scharfes Schach). Codex und Gemini: wörtlich und unnatürlich. „scharf“ ist auch im Schach ein üblicher Ausdruck für taktische Stellungen.
- `connWireCiphertext`: „লাইনে আসলে যা গিয়েছে“ → „নেটওয়ার্কে আসলে যা পাঠানো হয়েছে“. Codex und Groq: „auf die Leitung gegangen“ ist wörtlich.
- `startOnlineHint`: „এনক্রিপ্ট“ → „এনক্রিপ্টেড“. Codex und Groq: Verb statt Partizip „verschlüsselt“.

### Irisch (ga)
- `onboarding1Body`: fehlendes Verb ergänzt („Imir in aghaidh an Bhroic … nó bígí ag imirt beirt …“). Codex und Groq. Groqs „Le an“ ist grammatisch falsch und wurde nicht genommen.
- `onboarding3Body`: „Ní teachtaire é seo“ → „Ní aip teachtaireachtaí í seo“. Codex und Groq. „teachtaire“ ist ein Bote (Person), keine Messenger-App.
- `cipherHelpBody1`: dieselbe Korrektur wie `onboarding3Body`, dazu „is mian libh“ → „is mian leat“ (Einzahl wie im übrigen Satz). Einzelmeldung Codex, zur Einheitlichkeit übernommen.
- `fingerprintCompareBody`: „ein anderer Kanal als der Einladungscode“ → „ein anderer Kanal als der, über den der Einladungscode ging“. Codex und Groq. Codex-Fassung genommen, die Sicherheitsaussage bleibt gleich.
- `legalPrivacy`: „Príobháideachas“ → „Beartas príobháideachais“. Codex und Groq: „policy“ fehlte, „Datenschutzerklärung“ hieß nur „Datenschutz“.
- `resultThreefold`: „Comhscór de bharr athrá suímh“ (Remis durch Stellungswiederholung) → „Comhscór toisc gur tháinig an suíomh céanna chun cinn trí huaire“. Einzelmeldung Codex, übernommen, weil der Schachbegriff „dreifach“ fehlte.

### Litauisch (lt)
- `cipherHelpBody2`, `cipherEncodeIntro`: Satzbau neu („Patikimiausia šifruoti trumpas žinutes … atsitiktinė ėjimų seka …“). Codex und Groq: Im Ist-Text gingen die Nachrichten selbst einen Zufallsweg, und „anksčiau laiko“ war unnatürlich.
- `connWireCiphertext`: „perduota linija“ → „perduota tinklu“. Codex und Groq.
- `onlineFooter`: „kiekvienas ėjimas linija keliauja visapusiškai šifruotas“ → „kiekvienas ėjimas perduodamas tinklu visapusiškai šifruotas“. Codex und Groq bemängeln Wortstellung und „linija“. Der Begriff „visapusiškai“ blieb, damit er in der Datei einheitlich ist (siehe strittig).
- `startOnline`: „Internetu tiesiai“ → „Tiesioginis ryšys internetu“. Codex und Groq.
- `cipherErrorNoHeader`: „ne tinkama“ → „netinkama“. Einzelmeldung Codex. Das ist eine feste Rechtschreibregel: Verneinung mit Adjektiv wird zusammengeschrieben.

### Suaheli (sw)
- `cipherTabEncode`, `cipherEncodeIntro`, `cipherEncodeButton`, `cipherDecodeIntro`: „Simba“ → „Simba fiche“. Alle drei Prüfer bemängeln es. „kusimba“ heißt nur „kodieren“, „kusimba fiche“ heißt „verschlüsseln“. Groq und Gemini begründeten falsch („Simba = Löwe“, „simbisha“), deshalb gilt die Codex-Fassung. Die Datei sagte schon an anderer Stelle „usimbaji fiche“ (onboarding2Body).
- `connConnectedE2e`, `connTitle`, `connRoleIntro`, `connTestChat`, `roomSubtitle`, `roomEmptyBody`, `startOnlineHint`, `onlineFooter`: „imesimbwa“ → „imesimbwa fiche“ (verschlüsselt statt bloß kodiert). Codex meldete das, einheitlich zur Korrektur oben. Es betrifft Aussagen zur Verschlüsselung.
- `undoMove`, `squareLastMove`, `onlineFooter`: „nyendo“ → „hatua“ (ein Zug). Codex und Gemini. „nyendo“ ist Mehrzahl und passt nicht zu „kila“ oder zur Einzahl.
- `cipherMoveCounter`, `cipherErrorInvalidMove`: „Nyendo“ → „Hatua“. Einzelmeldung Codex, gleiche Begründung (Einzahl, „isiyowezekana“ verlangt Einzahl), zur Einheitlichkeit übernommen.
- `connAnswerReady`: „Utume tena“ → „Mrudishie rafiki yako“. Einzelmeldung Codex mit falscher Bedeutung: „tena“ heißt „noch einmal“, gemeint ist „zurückschicken“. Die neue Fassung steht wortgleich schon in `connGuestStep2`.

### Malaiisch (ms)
- `onboarding1Body`, `startVsBadger`: „si Bagar“ → „si Badger“. Alle drei Prüfer: „Bagar“ ist kein malaiisches Wort. „Badger“ ist Teil des App-Namens.
- `logoSemantics`: „bagar madu“ → „ratel“. Codex und Gemini („badger madu“). „Ratel“ ist der malaiische Tiername des Honigdachses.
- `statusToMoveCheck`, `onlineYourTurnCheck`, `onlineOpponentsTurnCheck`: „sah!“ → „syah!“. Alle drei Prüfer: „sah“ heißt „gültig“. Vorschläge waren „syah“, „cek“ und „skak“. „syah“ passt zu dem schon verwendeten „Syahmat“ (malaysisches Malaiisch). „skak“ ist Indonesisch.

## Bewusst nicht übernommen, obwohl zwei oder mehr Prüfer meldeten

- **bn `statusToMoveCheck`, `onlineYourTurnCheck`, `onlineOpponentsTurnCheck`** („কিস্তি“ → „চেক“, Groq und Gemini): „কিস্তি“ ist der überlieferte bengalische Begriff für Schach bieten, passend zu „কিস্তিমাত“ (Matt). Geminis Begründung („Rate/Schuld“) verwechselt ein gleich geschriebenes Wort. Ein Muttersprachler soll entscheiden, ob die Umgangssprache „চেক/চেকমেট“ lieber gesehen wird. Dann müsste es in allen 6 Texten gleich geändert werden.
- **ga `statusToMoveCheck`, `onlineYourTurnCheck`, `onlineOpponentsTurnCheck`** („sáinn“ → „seic“/„seiceáil“, Groq und Gemini): „sáinn“ ist der irische Fachbegriff für Schach, „marbhsháinn“ ist Matt, „leamhsháinn“ ist Patt. Gemini behauptete falsch, „marbhsháinn“ sei Patt.
- **ga `connWireCiphertext`** („I nDÁIRÍRE“ → „i ndáiríre“, Groq und Gemini): Die Großschreibung übernimmt die Betonung „REALLY“ aus dem Original. „nD“ ist die richtige irische Großschreibung bei Eklipse.
- **lt `cipherHalfMoves`** („pusėjimis“ → „pusėjimas“, Groq und Gemini): Zusammensetzungen mit „pus-“ enden auf -is (pusvalandis, pusmetis). „pusėjimis“ ist sehr wahrscheinlich richtig, bitte prüfen lassen.
- **lt `cipherErrorTerminal`, `roomEmptyBody`**: zwei Meldungen, aber zu verschiedenen Punkten. Groqs „patas“ nach „pasiekė“ wäre falsch (Akkusativ „patą“ ist richtig).
- **ms `pieceWhite`, `pieceBlack`** („tir“ → „benteng“, Groq und Gemini): „tir“ ist der malaysische Begriff für den Turm, „benteng“ ist Indonesisch. Die Datei benutzt durchgehend malaysisches Malaiisch (permaisuri, syahmat).

## Strittig – bitte von Muttersprachlern entscheiden lassen

### Hebräisch
- `squareEmpty` „ריק“ → „ריקה“? (Codex: das Feld „משבצת“ ist weiblich. Der Screenreader liest aber nur „e4, ריק“ ohne Nomen.)
- `roomErrorWrongLength` „לחלק יש אורך שגוי“ → „אורך החלק שגוי“ (Codex: natürlicher).
- `startTwoPlayersHint` „מכשיר אחד, לסירוגין“ → „מכשיר אחד, משחקים בתורות“ (Codex).
- `backToMenu` „לתפריט“ → „חזרה לתפריט“ (Groq).
- Nicht übernommen: Groqs Wunsch nach Imperativen (שלח, העתק, התחבר …). Hebräische Apps benutzen meist Nomen (שליחה, העתקה), das ist kein Fehler. `squareSelected` „נבחר“ bleibt männlich, weil die Figur (כלי, männlich) gemeint ist.

### Urdu
- „ڈیوائس سے ڈیوائس“ in `onboarding2Title`, `startTagline`, `roomEmptyBody`, `shareMessage` → „ایک ڈیوائس سے دوسری ڈیوائس تک“ (Codex: Nachsetzwort fehlt).
- `onboarding1Title`, `startTagline` „دانتوں والی شطرنج“ → „کاٹ دار شطرنج“ (Codex: wörtlich).
- `legalGermanBinding`: Codex hält „پابند“ für missverständlich. Der Vorschlag „جرمن متن کی پابندی قانونی طور پر لازم ہے“ ändert aber den Sinn. Bitte juristisch sauber von einem Muttersprachler prüfen lassen.
- `fingerprintCompareBody` „درمیانی آدمی کے حملے“ → Fachwort „مین اِن دی مڈل حملے“ (Codex).
- `connRoleIntro`: Codex schlägt „ab Beginn des Handshakes“ vor. Das wäre stärker als das Original und wurde deshalb abgelehnt.
- Weitere Stilhinweise von Codex: `onboarding1Body`, `gameYouPlayWhite`, `cipherHelpWarning`, `cipherStopReset`, `connWireCiphertext`, `onlineFooter`, `lineErrorFlood`, `lineErrorSendFailed`, `roomErrorTornOff`, `roomRecordingTooShort`, `shareOpenFailed`, `shareMenuUnavailable`.

### Bengalisch
- `cipherHelpWarning` (Zeitform) und `cipherLengthRisky` (Codex).
- `connRoleIntro`: Codex schlägt „ab Beginn des Handshakes“ vor. Das wäre stärker als das Original und wurde abgelehnt.
- `onlineFooter` „লাইনে যায়“ → „নেটওয়ার্কের মাধ্যমে পাঠানো হয়“ (Codex).
- `roomErrorTornOff` „ছিন্ন“ → „বাধাগ্রস্ত“ (Codex).
- Groqs Figurennamen (রাণী, হাতি für Turm, উট) und „অতিরিক্ত“ für Aufgeben sind falsch und wurden abgelehnt.

### Irisch
- „cipher“ mit irischer Beugung (chipher, an chipher) in `cipherErrorTooLong`, `cipherErrorTerminal`, `cipherErrorUnknown`, `cipherErrorTooManyMoves`, `cipherErrorNoHeader`, `cipherErrorCorrupt` → „sifear“ (Codex). Das wären 6 Texte auf einmal.
- „ó cheann ceann“ oder „ó cheann go ceann“ für Ende-zu-Ende (Groq, mehrere Texte).
- `roomErrorChecksum` „diúltaithe“ (abgelehnt) → „scriosta“ (gelöscht) (Codex).
- `cipherEncodeButton` „mar chluiche“ → „mar chluiche fichille“ (Codex: „Schach“ fehlt).
- `connCodeNetworkInfo`: Satzbau (Codex). Die Datenschutzaussage ist inhaltlich gleich.
- `onboarding1Title`, `startTagline` „le greim“ → „le fiacla“ (Codex).
- `gameYouPlayWhite` „le Bán“ → „leis na píosaí bána“ (Codex).

### Litauisch
- **Begriff Ende-zu-Ende**: Codex hält „visapusiškai šifruota“ für ungenau („umfassend“) und schlägt „ištisinis šifravimas“ vor. Betroffen sind `onboarding2Body`, `connConnectedE2e`, `connRoleIntro`, `roomSubtitle`, `startOnlineHint`, `onlineFooter`. Das ist eine Datenschutzaussage und sollte einheitlich entschieden werden.
- `connStartChess` „PRADĖTI ŠACHMATUS“ → „PRADĖTI PARTIJĄ“ (Codex).
- `boardRotateReset` „Ištiesinti lentą“ → „Grąžinti lentą į pradinę padėtį“ (Codex).
- `connRoleIntro` „rankos paspaudimas“ für den technischen Handshake (Codex).
- `cipherErrorTerminal`, `roomEmptyBody` („Niekas niekur nesaugomas“?), `cipherLengthRisky`, `cipherStopReset`, `getOnPhoneTitle`, `getOnPhoneHint`, `connCodeNetworkInfo` (Codex).

### Suaheli
- `cipherHalfMoves`, `cipherErrorTooLong`, `cipherErrorTooManyMoves`: „nusu-nyendo“ → „nusu hatua“ (Codex). Das würde zum neuen „hatua“ passen.
- `cipherErrorTooLong`, `cipherErrorTooManyMoves`: „usimbaji wa kuona“ (Bildchiffre) → „usimbaji fiche kwa njia ya picha“ (Codex).
- `connKeysExchanged` „zimebadilishwa“ (geändert oder getauscht?) (Codex).
- `connRoleIntro` „kupeana mkono“ für den technischen Handshake (Codex).
- `roomEmptyBody` „mkifunga“ (ihr) → „ukifunga“ (du) (Codex).
- `onboarding1Body`, `cipherLengthRisky`, `cipherErrorTerminal`, `connCodeNetworkInfo`, `lineErrorFlood`, `roomNoPreview`, `supportBody` (Codex).
- Groqs Vorschlag „mfalme“ (König) für den Läufer war falsch und wurde abgelehnt. Ob „tembo“ oder „askofu“ für den Läufer üblicher ist, sollte ein Muttersprachler sagen.

### Malaiisch
- `legalGermanBinding` „Versi bahasa Jerman yang mengikat …“ → ohne „yang“ (Codex). Beide Fassungen sind möglich, bitte juristisch prüfen lassen.
- „sebagai catur“ in `cipherEncodeButton`, `startCipherHint` → „sebagai/dalam bentuk permainan catur“ (Codex).
- `soundOn`/`soundOff` „Bunyi hidup/mati“ → „Bunyi dihidupkan/dimatikan“ (Codex).
- „menyerah kalah“ → „menyerah“ in 4 Texten (Groq). „menyerah kalah“ ist im Malaiischen aber üblich.
- `gameYouPlayWhite`, `cipherLengthRisky`, `connKeysExchanged`, `fingerprintCompareBody`, `connRoleIntro`, `connCodeNetworkInfo`, `onlineFooter`, `lineErrorFlood`, `shareOpenFailed`, `shareMenuUnavailable`, `shareIntro`, `supportBody` (Codex).

## Prüfung nach der Änderung

- `flutter gen-l10n`, `flutter analyze`, `flutter test test/sprachen_test.dart`
- `arb_pruefen.py`: Schlüssel, Platzhalter und ICU-Struktur gegen `app_de.arb`

Die Rohantworten der Prüfer liegen nur auf dem Rechner, auf dem geprüft wurde (Arbeitsordner), und sind nicht im Repository.
