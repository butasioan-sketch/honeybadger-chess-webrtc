// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get onboardingSkip => 'Atla';

  @override
  String get onboardingNext => 'İleri';

  @override
  String get onboardingStart => 'Başlayalım';

  @override
  String get onboarding1Title => 'Isıran satranç';

  @override
  String get onboarding1Body =>
      'Porsuğa (bilgisayara) karşı ya da iki kişi tek cihazda oynayın – yukarıdan düz görünümle veya masa görünümüyle.';

  @override
  String get onboarding2Title => 'Doğrudan cihazdan cihaza';

  @override
  String get onboarding2Body =>
      'Çevrimiçi oyun ve özel oda doğrudan iki cihaz arasında çalışır (WebRTC, uçtan uca şifreli) – sunucu yok, hesap yok. Bir kod paylaşır ve kısa bir güvenlik kodunu onaylarsınız. Ardından hamleler, mesajlar, resimler, PDF\'ler, ses ve videolar yalnızca ikiniz arasında gider gelir.';

  @override
  String get onboarding3Title => 'Oyunda gizli mesaj';

  @override
  String get onboarding3Body =>
      'Bir mesaj, bir parola ile tamamen sıradan bir satranç oyununa dönüştürülebilir – hamleler mesajın kendisidir. Bu da bir mesajlaşma uygulaması değildir: hamle dizisini kendiniz iletmeniz gerekir.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Beyaz';

  @override
  String get sideBlack => 'Siyah';

  @override
  String get newGame => 'Yeni oyun';

  @override
  String get backToMenu => 'Menüye dön';

  @override
  String get gameOverTitle => 'Oyun bitti';

  @override
  String checkmateWins(String winner) {
    return 'Şah mat! $winner kazandı.';
  }

  @override
  String get resultStalemate => 'Pat – berabere.';

  @override
  String get resultThreefold => 'Üç kez konum tekrarıyla berabere.';

  @override
  String get resultInsufficientMaterial => 'Berabere – yetersiz materyal.';

  @override
  String get resultDraw => 'Berabere.';

  @override
  String get statusCheckmate => 'Şah mat';

  @override
  String get statusDraw => 'Berabere';

  @override
  String get statusComputerThinking => 'Bilgisayar düşünüyor …';

  @override
  String statusToMove(String side) {
    return 'Hamle sırası: $side';
  }

  @override
  String statusToMoveCheck(String side) {
    return 'Hamle sırası: $side  –  şah!';
  }

  @override
  String get boardViewTop => 'Üstten görünüm';

  @override
  String get boardViewTable => 'Masa görünümü';

  @override
  String get undoMove => 'Hamleyi geri al';

  @override
  String get difficulty => 'Zorluk';

  @override
  String get difficultyEasy => 'Kolay';

  @override
  String get difficultyMedium => 'Orta';

  @override
  String get difficultyHard => 'Zor';

  @override
  String gameYouPlayWhite(String level) {
    return 'Beyazla oynuyorsunuz (altta) · Seviye: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Yerel iki kişilik oyun';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'beyaz şah',
      'queen': 'beyaz vezir',
      'rook': 'beyaz kale',
      'bishop': 'beyaz fil',
      'knight': 'beyaz at',
      'pawn': 'beyaz piyon',
      'other': 'beyaz taş',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'siyah şah',
      'queen': 'siyah vezir',
      'rook': 'siyah kale',
      'bishop': 'siyah fil',
      'knight': 'siyah at',
      'pawn': 'siyah piyon',
      'other': 'siyah taş',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'boş';

  @override
  String get squareSelected => 'seçili';

  @override
  String get squareMovePossible => 'hamle mümkün';

  @override
  String get squareCapturePossible => 'alınabilir';

  @override
  String get squareLastMove => 'son hamle';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Tahtayı sola döndür';

  @override
  String get boardRotateReset => 'Tahtayı düzelt';

  @override
  String get boardRotateRight => 'Tahtayı sağa döndür';

  @override
  String get cipherTitle => 'Gizli mesaj';

  @override
  String get cipherHelpTooltip => 'Bu nedir?';

  @override
  String get cipherTabEncode => 'Şifrele';

  @override
  String get cipherTabDecode => 'Şifreyi çöz';

  @override
  String get cipherHelpTitle => 'Hamleler mesajın kendisidir';

  @override
  String get cipherHelpBody1 =>
      'Bu bir mesajlaşma uygulaması değildir. Sunucu, teslimat ya da kişi listesi yoktur – yalnızca kendiniz kopyalayıp karşı tarafa bir şekilde ulaştırdığınız bir hamle dizisi vardır (sohbet, e-posta, kâğıt parçası, nasıl isterseniz). Parolayı bilmeden hamleleri gören kişi yalnızca sıradan bir satranç oyunu görür.';

  @override
  String get cipherHelpBody2 =>
      'Kısa mesajlar (kabaca ~200 karaktere kadar) en güvenilir olanlardır – uzun mesajlarda tahta üzerindeki rastgele yol erkenden mat/pat ile bitebilir ve bu durumda otomatik olarak yeniden denenir.';

  @override
  String get cipherHelpWarning =>
      'Parola kayıp = mesaj sonsuza dek kayıp. Kurtarma yoktur, “Parolamı unuttum” seçeneği de yoktur.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Parola çok kısa (en az $min karakter).';
  }

  @override
  String get cipherMovesCopied => 'Hamleler kopyalandı';

  @override
  String get cipherEncodeIntro =>
      'Metni bir parola ile şifreleyin – sonuç sıradan bir satranç oyunu gibi görünür. Kısa mesajlar (kabaca ~200 karaktere kadar) en güvenilir şekilde çalışır: uzun mesajlarda tahta üzerindeki rastgele yol erkenden mat/pat ile bitebilir.';

  @override
  String get cipherMessageLabel => 'Mesaj';

  @override
  String get passwordLabel => 'Parola';

  @override
  String get cipherEncodeButton => 'Şifrele ve satranç oyunu olarak göster';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yarım hamle',
      one: '$count yarım hamle',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Hamleleri kopyala';

  @override
  String get cipherPlayback => 'Oynatma:';

  @override
  String cipherLengthOk(int length) {
    return '$length karakter – güvenilir aralıkta.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length karakter – işe yarayabilir, yeniden deneme olasılığı artar.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length karakter – önerilen aralığın çok üzerinde.';
  }

  @override
  String get cipherNoValidMoves => 'Girişte geçerli hamle bulunamadı.';

  @override
  String get cipherDecodeIntro =>
      'Mesajı geri almak için hamleleri (Şifrele sekmesinden) ve parolayı yapıştırın.';

  @override
  String get cipherPasteMovesLabel => 'Hamleleri yapıştır';

  @override
  String get cipherDecodeButton => 'Mesajın şifresini çöz';

  @override
  String get cipherDecodedMessage => 'Çözülen mesaj:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Hamle $ply / $total';
  }

  @override
  String get cipherPause => 'Duraklat';

  @override
  String get cipherPlay => 'Oynat';

  @override
  String get cipherStopReset => 'Durdur ve sıfırla';

  @override
  String get cipherSpeedFast => 'Hızlı';

  @override
  String get cipherSpeedNormal => 'Normal';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Mesaj görsel şifre için çok uzun (sınır: $limit yarım hamle). Lütfen daha kısa bir mesaj veya daha kısa bir parola kullanın.';
  }

  @override
  String get cipherErrorTerminal =>
      'Şifre, kodlamanın ortasında bir son konuma (mat/pat) ulaştı. Lütfen mesajı veya parolayı değiştirin.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Dizinin bu noktasında geçersiz veya imkânsız hamle: “$move”.';
  }

  @override
  String get cipherErrorUnknown => 'Şifre kodlanırken bilinmeyen hata.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Görsel şifre için çok fazla hamle (sınır: $limit yarım hamle).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Geçerli bir şifre hamle dizisi değil (başlık eksik veya hatalı).';

  @override
  String get cipherErrorCorrupt =>
      'Bozuk şifre verisi (uzunluk başlıkla uyuşmuyor).';

  @override
  String get cipherErrorWrongPassword => 'Yanlış parola veya bozuk veri.';

  @override
  String get connNotConnected => 'Henüz bağlı değil';

  @override
  String get connDisconnected => 'Bağlantı kesildi';

  @override
  String connChatFriend(String text) {
    return 'Arkadaş:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Ben:  $text';
  }

  @override
  String get connNotDecryptable => '[şifresi çözülemiyor]';

  @override
  String get connConnectedE2e => 'Bağlandı ve uçtan uca şifreli.';

  @override
  String get connConnectedNoKey => 'Bağlandı (anahtar yok!).';

  @override
  String get connCreatingInvite => 'Davet oluşturuluyor …';

  @override
  String get connInviteReady => 'Davet kodu hazır. Arkadaşınıza gönderin.';

  @override
  String get connConnecting => 'Bağlanıyor …';

  @override
  String get connKeysExchanged => 'Anahtarlar paylaşıldı, bağlanıyor …';

  @override
  String get connErrorAnswerInvalid => 'Hata: yanıt kodu geçersiz';

  @override
  String get connCreatingAnswer => 'Yanıt oluşturuluyor …';

  @override
  String get connAnswerReady => 'Yanıt kodu hazır. Geri gönderin.';

  @override
  String get connErrorInviteInvalid => 'Hata: davet kodu geçersiz';

  @override
  String get codeCopied => 'Kod kopyalandı';

  @override
  String get connAbortedMismatch =>
      'Bağlantı iptal edildi – güvenlik kodu eşleşmedi.';

  @override
  String get connTitle => 'Çevrimiçi bağlan (şifreli)';

  @override
  String get connStartChess => 'SATRANCI BAŞLAT';

  @override
  String get fingerprintCompareTitle => 'Güvenlik kodunu karşılaştır';

  @override
  String get fingerprintCompareBody =>
      'Bu kodu arkadaşınıza okuyun – yüz yüze ya da davet kodundan farklı bir kanal üzerinden. Bağlantı yalnızca her iki taraf da aynı kodu görüyorsa ortadaki adam saldırısına karşı güvenlidir.';

  @override
  String get fingerprintNoMatch => 'EŞLEŞMİYOR';

  @override
  String get fingerprintMatch => 'Eşleşiyor';

  @override
  String get connRoleIntro =>
      'Biri davet eder, diğeri katılır. Anahtarlar kodun içinde taşınır – el sıkışmadan itibaren her şey uçtan uca şifrelidir.';

  @override
  String get connInviteButton => 'Davet et (kod oluştur)';

  @override
  String get connJoinButton => 'Katıl (kod gir)';

  @override
  String get copyCode => 'Kodu kopyala';

  @override
  String get connCodeNetworkInfo =>
      'Bu kod yalnızca anahtarı değil, ağ bilgilerini de (cihazınızın yerel IP adresleri dahil) içerir ve bağlantıyı kurmak için herkese açık bir Google STUN sunucusu (stun.l.google.com) kullanır. Kodu yalnızca gerçekten oynamak istediğiniz kişiyle paylaşın.';

  @override
  String get connHostStep1 => '1. Bu davet kodunu arkadaşınıza gönderin:';

  @override
  String get connHostStep2 =>
      '2. Arkadaşınızın yanıt kodunu buraya yapıştırın:';

  @override
  String get connPasteAnswerHint => 'Yanıt kodunu yapıştırın …';

  @override
  String get connConnectButton => 'Bağlan';

  @override
  String get connGuestStep1 => '1. Arkadaşınızın davet kodunu yapıştırın:';

  @override
  String get connPasteInviteHint => 'Davet kodunu yapıştırın …';

  @override
  String get connCreateAnswerButton => 'Yanıt oluştur';

  @override
  String get connGuestStep2 => '2. Bu yanıt kodunu arkadaşınıza geri gönderin:';

  @override
  String get connTestChat => 'Şifreli test sohbeti:';

  @override
  String get messageHint => 'Mesaj …';

  @override
  String get send => 'Gönder';

  @override
  String get connWireCiphertext =>
      'Hattan GERÇEKTEN geçen buydu (şifreli metin):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Bağlantı kesildi: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Rakibiniz terk etti – kazandınız!';

  @override
  String get onlineConnectionLost => 'Rakiple bağlantı koptu.';

  @override
  String get onlineResignQuestion => 'Terk et?';

  @override
  String get onlineResignConfirm =>
      'Oyunu gerçekten terk etmek istiyor musunuz?';

  @override
  String get cancel => 'İptal';

  @override
  String get onlineResign => 'Terk et';

  @override
  String get onlineYouResigned => 'Terk ettiniz.';

  @override
  String get back => 'Geri';

  @override
  String get onlineCheckmateWin => 'Şah mat – kazandınız!';

  @override
  String get onlineCheckmateLose => 'Şah mat – kaybettiniz.';

  @override
  String get onlineDrawResult => 'Berabere.';

  @override
  String get onlineStatusConnectionLost => 'Bağlantı koptu';

  @override
  String get onlineYourTurn => 'Sıra sizde';

  @override
  String get onlineOpponentsTurn => 'Sıra rakipte';

  @override
  String get onlineYourTurnCheck => 'Sıra sizde  –  şah!';

  @override
  String get onlineOpponentsTurnCheck => 'Sıra rakipte  –  şah!';

  @override
  String onlineTitle(String side) {
    return 'Çevrimiçi satranç ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Özel oda (mesajlar ve dosyalar)';

  @override
  String get onlineFooter =>
      'Şifreli oyun – her hamle hat üzerinden uçtan uca şifreli gider.';

  @override
  String get lineErrorFlood =>
      'karşı taraf aynı anda çok fazla veri gönderiyor';

  @override
  String get lineErrorUndecryptable => 'bir mesajın şifresi çözülemedi';

  @override
  String get lineErrorSendFailed => 'gönderme başarısız';

  @override
  String get roomErrorEvicted => 'Bellekten kaldırıldı (çok fazla dosya)';

  @override
  String roomErrorMaxChars(int max) {
    return 'En fazla $max karakter.';
  }

  @override
  String get roomErrorNotSent => 'Gönderilmedi';

  @override
  String get roomErrorMaxFileSize => 'Dosya başına en fazla 100 MB.';

  @override
  String get roomErrorTooManyTransfers =>
      'Şu anda çok fazla dosya aktarılıyor – lütfen ulaşmalarını bekleyin.';

  @override
  String get roomErrorTransferAborted => 'Aktarım iptal edildi';

  @override
  String get roomErrorCancelled => 'İptal edildi';

  @override
  String get roomErrorCancelledBySender => 'Gönderen tarafından iptal edildi';

  @override
  String get roomErrorWrongOrder => 'Parçalar yanlış sırada';

  @override
  String get roomErrorCorrupt => 'Bozuk veri';

  @override
  String get roomErrorWrongLength => 'Parçanın uzunluğu yanlış';

  @override
  String get roomErrorTornOff => 'Aktarım kesildi';

  @override
  String get roomErrorIncomplete => 'Dosya eksik';

  @override
  String get roomErrorChecksum => 'Sağlama toplamı yanlış – dosya reddedildi';

  @override
  String voiceFileName(String time) {
    return 'Sesli-mesaj-$time';
  }

  @override
  String get roomFriend => 'Arkadaş';

  @override
  String get roomYou => 'Siz';

  @override
  String get roomRecordingDiscarded => 'Kayıt silindi.';

  @override
  String get roomRecordingDiscardedOffline => 'Bağlantı yok – kayıt silindi.';

  @override
  String get roomNoMicrophone =>
      'Mikrofon yok: Lütfen mikrofona erişime izin verin (tarayıcı: adresin yanındaki kilit simgesi).';

  @override
  String get roomRecordingTooShort =>
      'Kayıt çok kısa veya okunamıyor – hiçbir şey gönderilmedi.';

  @override
  String get roomVoiceNotSent => 'Sesli mesaj gönderilmedi.';

  @override
  String roomFileTooBig(String name) {
    return '$name: 100 MB\'tan büyük – gönderilmedi.';
  }

  @override
  String get roomFileNotSent => 'Dosya gönderilmedi.';

  @override
  String get roomFileUnreadable => 'Dosya okunamadı.';

  @override
  String get roomTitle => 'Özel oda';

  @override
  String get roomSubtitle => 'Uçtan uca şifreli · sunucu yok';

  @override
  String get roomSaveFailed => 'Kaydetmek mümkün değil.';

  @override
  String get roomEmptyTitle => 'Yalnızca ikiniz';

  @override
  String get roomEmptyBody =>
      'Mesajlar, resimler, ses kayıtları, PDF\'ler ve videolar doğrudan cihazdan cihaza gider – şifreli, sunucusuz, hesapsız. Hiçbir yerde hiçbir şey saklanmaz: odayı kapattığınızda geçmiş de gider.';

  @override
  String get roomSendFileTooltip => 'Dosya gönder (resim, PDF, ses, video …)';

  @override
  String get roomMessageHint => 'Mesaj';

  @override
  String get roomRecordVoiceTooltip => 'Sesli mesaj kaydet';

  @override
  String get roomDiscardRecordingTooltip => 'Kaydı sil';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Kayıt yapılıyor, $minutes dakika $seconds saniye';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return '$seconds sn kaldı';
  }

  @override
  String get roomRecordingRunning => 'Kaydediliyor …';

  @override
  String get roomSendVoiceTooltip => 'Sesli mesaj gönder';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Dosya $name, $size';
  }

  @override
  String get roomDelivered => 'ulaştı';

  @override
  String get roomSent => 'gönderildi';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Kaydet';

  @override
  String get roomNoPreview =>
      'Önizleme yok (resim çok büyük veya biçim bilinmiyor) – görüntülemek için kaydedin.';

  @override
  String get roomImageCannotShow => 'Resim burada görüntülenemiyor';

  @override
  String get shareMessage =>
      'Honey Badger Chess – bilgisayara karşı, iki kişi tek cihazda veya çevrimiçi doğrudan cihazdan cihaza satranç, hesap gerekmez:';

  @override
  String get shareOpenFailed => 'Açılamadı – bağlantıyı kopyalamak çalışıyor.';

  @override
  String get shareMenuUnavailable =>
      'Paylaşım menüsü kullanılamıyor – bağlantıyı kopyalamak çalışıyor.';

  @override
  String get linkCopied => 'Bağlantı kopyalandı';

  @override
  String get shareTitle => 'Honey Badger Chess\'i paylaş';

  @override
  String get shareIntro =>
      'Uygulamayı arkadaşlarınıza gönderin – ya da QR kodunu taratın. Seçilen uygulama ancak siz dokunduğunuzda açılır.';

  @override
  String get shareMoreApps => 'Diğer uygulamalar (paylaşım menüsü)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok ve Telegram\'ın kendi paylaşım bağlantısı yoktur. Bunlar yalnızca cihazda yüklüyse paylaşım menüsünde görünür.';

  @override
  String get copyLink => 'Bağlantıyı kopyala';

  @override
  String get shareQrHint =>
      'Uygulamayı açmak için telefon kamerasıyla tarayın.\nQR kodu cihazınızda oluşturulur.';

  @override
  String qrCodeSemantics(String data) {
    return 'QR kodu: $data';
  }

  @override
  String get getOnPhoneTitle => 'Telefona yükle';

  @override
  String get getOnPhoneHint => 'Android uygulaması veya iPhone\'da uygulama';

  @override
  String get androidDownload => 'Android uygulamasını indir';

  @override
  String get androidInstallHelp =>
      'Dosyayı açın, ardından “Yükle”ye dokunun. Android, tarayıcının uygulama yükleyip yükleyemeyeceğini bir kez sorar – bu, Play Store dışından gelen uygulamalarda normaldir. Hesap yok, reklam yok.';

  @override
  String get androidOld32bit => 'Eski telefon (32 bit)? Bu sürümü kullanın';

  @override
  String get allVersionsChecksums =>
      'Tüm sürümler + sağlama toplamları (SHA-256)';

  @override
  String get iosHeading => 'iPhone & iPad';

  @override
  String get iosInstallHelp =>
      'Bu sayfayı Safari\'de açın → Paylaş simgesi (oklu kare) → “Ana Ekrana Ekle”. Uygulama daha sonra adres çubuğu olmadan normal bir uygulama gibi açılır.';

  @override
  String get noDownloadHeading => 'İndirmeden (her telefonda)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: menü ⋮ → “Uygulamayı yükle” veya “Ana ekrana ekle”.';

  @override
  String get laptopToPhoneHeading => 'Dizüstünden telefona';

  @override
  String get scanWithCamera => 'Telefon kamerasıyla tarayın:';

  @override
  String qrToAppAddress(String url) {
    return 'Uygulama adresi için QR kodu: $url';
  }

  @override
  String get legalTitle => 'Yasal';

  @override
  String get legalPrivacy => 'Gizlilik politikası';

  @override
  String get legalImprint => 'Künye (Impressum)';

  @override
  String get legalLicenses => 'Açık kaynak lisansları';

  @override
  String get legalGermanBinding =>
      'Bu metin yalnızca Almanca olarak mevcuttur. Hukuken bağlayıcı olan Almanca sürümdür.';

  @override
  String get languageTitle => 'Dil';

  @override
  String get languageDevice => 'Cihaz dili';

  @override
  String get languageSearchHint => 'Dil ara …';

  @override
  String get languageNoMatch => 'Dil bulunamadı';

  @override
  String get supportTitle => 'Honey Badger Chess\'i destekle';

  @override
  String get supportBody =>
      'Uygulama ücretsizdir ve reklam içermez. Çevrimiçi oyunlar doğrudan cihazlar arasında çalışır. Yine de bir şey bırakmak isterseniz PayPal üzerinden gönüllü bağış yapabilirsiniz:';

  @override
  String get copyFailedSelectLink => 'Kopyalanamıyor – lütfen bağlantıyı seçin';

  @override
  String get startVsBadger => 'Porsuğa karşı';

  @override
  String get startVsBadgerHint => 'Bilgisayara karşı · 3 seviye';

  @override
  String get startTwoPlayers => 'İki kişi';

  @override
  String get startTwoPlayersHint => 'Tek cihaz, sırayla oynayın';

  @override
  String get startOnline => 'Çevrimiçi – direkt';

  @override
  String get startOnlineHint => 'Sunucusuz ve hesapsız, uçtan uca şifreli';

  @override
  String get startCipherHint => 'Metni satranç oyununda gizle';

  @override
  String get startShare => 'Paylaş';

  @override
  String get startSupport => 'Destekle';

  @override
  String get themeDark => 'Koyu';

  @override
  String get themeLight => 'Açık';

  @override
  String get soundOn => 'Ses açık';

  @override
  String get soundOff => 'Ses kapalı';

  @override
  String get startTagline => 'Isıran satranç. Doğrudan cihazdan cihaza.';

  @override
  String get logoSemantics => 'Logo: satranç atının önünde bal porsuğu';

  @override
  String updateTitel(String version) {
    return 'Yeni sürüm $version hazır';
  }

  @override
  String get updateText =>
      'Tarayıcı dosyayı indirir. Ardından dosyayı açın ve “Yükle”ye dokunun.';

  @override
  String get updateJetzt => 'Şimdi güncelle';

  @override
  String get updateSpaeter => 'Daha sonra';

  @override
  String get onlineWaitingPeer => 'Karşı tarafın uygulaması bekleniyor …';

  @override
  String get onlineStatusUpdateBoth =>
      'Lütfen ikiniz de uygulamayı güncelleyin';

  @override
  String get onlineUpdateBothTitle => 'Farklı uygulama sürümleri';

  @override
  String get onlineUpdateBothBody =>
      'Diğer uygulamanın sürümü daha eski veya daha yeni. Hatalı hamleler oluşmaması için oyun oynanmıyor. Lütfen ikiniz de uygulamayı güncelleyip yeniden bağlanın.';

  @override
  String get onlineDesync =>
      'İki tahta artık birbiriyle uyuşmuyor. Hatalı hamleler oluşmaması için oyun sonlandırıldı.';

  @override
  String get onlineMoreActions => 'Diğer işlemler';

  @override
  String get onlineOfferDraw => 'Beraberlik teklif et';

  @override
  String get onlineDrawOfferPending =>
      'Beraberlik teklif edildi – yanıt bekleniyor …';

  @override
  String get onlineDrawOfferTitle => 'Beraberlik teklifi';

  @override
  String get onlineDrawOfferBody =>
      'Rakibiniz beraberlik teklif ediyor. Kabul ediyor musunuz?';

  @override
  String get onlineAccept => 'Kabul et';

  @override
  String get onlineDecline => 'Reddet';

  @override
  String get onlineDrawAgreed => 'Beraberlikte anlaşıldı.';

  @override
  String get onlineDrawDeclined => 'Beraberlik teklifiniz reddedildi.';

  @override
  String get onlineRequestUndo => 'Hamleyi geri almayı iste';

  @override
  String get onlineUndoPending => 'Geri alma istendi – yanıt bekleniyor …';

  @override
  String get onlineUndoRequestTitle => 'Hamle geri alma';

  @override
  String get onlineUndoRequestBody =>
      'Rakibiniz son hamlesini geri almak istiyor. Kabul ediyor musunuz?';

  @override
  String get onlineUndoDone => 'Hamle geri alındı.';

  @override
  String get onlineUndoDeclined => 'Hamle geri alma isteğiniz reddedildi.';

  @override
  String get onlineOfferExpired => 'Teklif artık geçerli değil.';

  @override
  String get promotionTitle => 'Terfi ettir: …';

  @override
  String get aiColorChoice => 'Renk seçin';

  @override
  String get aiColorWhite => 'Beyazla oyna';

  @override
  String get aiColorBlack => 'Siyahla oyna';

  @override
  String get aiColorRandom => 'Rastgele renk';

  @override
  String gameYouPlayBlack(String level) {
    return 'Siyahla oynuyorsunuz (altta) · Seviye: $level';
  }

  @override
  String get shareCode => 'Kodu paylaş';

  @override
  String announceMove(String piece, String square) {
    return '$piece $square karesine';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece $square karesinde taş alıyor';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: kısa rok';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: uzun rok';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, terfi: $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Şah!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Şah mat.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Pat – berabere.';
  }

  @override
  String get connHelpTitle => 'Nasıl bağlanılır';

  @override
  String get connHelpStep1 =>
      '1. Bir kişi davet eder ve davet kodunu diğerine gönderir, örneğin Paylaş veya Kopyala ile.';

  @override
  String get connHelpStep2 =>
      '2. Diğer kişi katılır, kodu yapıştırır ve yanıt kodunu geri gönderir.';

  @override
  String get connHelpStep3 =>
      '3. Davet eden kişi yanıt kodunu yapıştırır ve bağlanır.';

  @override
  String get connHelpStep4 =>
      '4. İkiniz de güvenlik kodunu karşılaştırın; en iyisi telefonda veya yüz yüze. Yalnızca aynıysa onaylayın.';

  @override
  String get connHelpNetwork =>
      'Bilmekte fayda var: Uygulama, bağlantıyı kurmak için Google\'ın STUN hizmetini kullanır. Bu hizmet IP adreslerinizi görür, ancak hamleleri veya mesajları görmez. Bazı ağlarda (ör. şirket veya mobil ağlarda) bağlantı kurulamaz; bu durumda genellikle başka bir ağ, örneğin mobil veri yerine Wi-Fi yardımcı olur.';

  @override
  String get close => 'Kapat';
}
