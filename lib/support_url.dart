/// Platzhalter-URL fuer den "Unterstuetzen"-Menuepunkt.
///
/// Jonny ersetzt das vor dem Release durch die echte Ko-Fi-/PayPal-URL.
/// Solange hier der Platzhalter steht, ist der Menuepunkt ausgeblendet
/// (siehe [istSupportUrlGesetzt]). Auch mit echter URL kopiert er nur den
/// Link, oeffnet keinen Browser und verarbeitet keine Zahlung. Kein Abo, kein In-App-Kauf - siehe
/// Leitplanken.
const String supportUrl = 'https://ko-fi.com/DEIN-NAME-HIER';

/// Kennzeichen der Platzhalter-URL oben.
const String supportUrlPlatzhalter = 'DEIN-NAME-HIER';

/// true, sobald [url] eine echte Adresse ist (nicht mehr der Platzhalter).
/// Solange das false ist, blendet das Hauptmenue "Unterstuetzen" aus (HB-15).
bool istSupportUrlGesetzt(String url) =>
    url.trim().isNotEmpty && !url.contains(supportUrlPlatzhalter);
