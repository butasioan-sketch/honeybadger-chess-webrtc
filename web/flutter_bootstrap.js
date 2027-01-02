{{flutter_js}}
{{flutter_build_config}}

// Ersatzschriften (Arabisch, Chinesisch, Hindi, Emoji …) von der eigenen
// Adresse statt von Googles Schriftserver laden: keine fremden Server (siehe
// Datenschutz). Die Dateien legt tool/schriften_holen.sh nach dem Build
// nach build/web/schriften/.
_flutter.loader.load({
  config: { fontFallbackBaseUrl: "schriften/" },
});
