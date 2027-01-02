/// Platzhalter-URL fuer den "Unterstuetzen"-Menuepunkt.
///
/// Jonnys PayPal.Me-Link (freigegeben 01.01.2027, geprüft: Profil „Ioan Butas @ioanbutas“).
/// Steht hier wieder der Platzhalter, ist der Menuepunkt ausgeblendet
/// (siehe [istSupportUrlGesetzt]). Auch mit echter URL kopiert er nur den
/// Link, oeffnet keinen Browser und verarbeitet keine Zahlung. Kein Abo, kein In-App-Kauf - siehe
/// Leitplanken.
const String supportUrl = 'https://paypal.me/ioanbutas';

/// Kennzeichen der Platzhalter-URL oben.
const String supportUrlPlatzhalter = 'DEIN-NAME-HIER';

/// true, sobald [url] eine echte Adresse ist (nicht mehr der Platzhalter).
/// Solange das false ist, blendet das Hauptmenue "Unterstuetzen" aus (HB-15).
bool istSupportUrlGesetzt(String url) =>
    url.trim().isNotEmpty && !url.contains(supportUrlPlatzhalter);
