// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get onboardingSkip => 'Lewati';

  @override
  String get onboardingNext => 'Lanjut';

  @override
  String get onboardingStart => 'Ayo mulai';

  @override
  String get onboarding1Title => 'Catur yang menggigit';

  @override
  String get onboarding1Body =>
      'Lawan si Luak (komputer) atau main berdua di satu perangkat – tampilan datar dari atas atau tampilan meja.';

  @override
  String get onboarding2Title => 'Langsung antarperangkat';

  @override
  String get onboarding2Body =>
      'Permainan online dan ruang privat berjalan langsung di antara dua perangkat (WebRTC, terenkripsi end-to-end) – tanpa server, tanpa akun. Kalian bertukar kode dan mengonfirmasi kode keamanan singkat. Setelah itu, langkah, pesan, gambar, PDF, audio, dan video hanya berpindah di antara kalian berdua.';

  @override
  String get onboarding3Title => 'Pesan rahasia dalam permainan';

  @override
  String get onboarding3Body =>
      'Dengan kata sandi, sebuah pesan bisa diubah menjadi permainan catur yang sepenuhnya biasa – langkah-langkahnya adalah pesannya. Ini juga bukan aplikasi pesan: kamu sendiri yang harus meneruskan urutan langkahnya.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Putih';

  @override
  String get sideBlack => 'Hitam';

  @override
  String get newGame => 'Permainan baru';

  @override
  String get backToMenu => 'Ke menu';

  @override
  String get gameOverTitle => 'Permainan selesai';

  @override
  String checkmateWins(String winner) {
    return 'Skakmat! $winner menang.';
  }

  @override
  String get resultStalemate => 'Pat – remis.';

  @override
  String get resultThreefold => 'Remis karena pengulangan posisi tiga kali.';

  @override
  String get resultInsufficientMaterial => 'Remis – materi tidak cukup.';

  @override
  String get resultDraw => 'Remis.';

  @override
  String get statusCheckmate => 'Skakmat';

  @override
  String get statusDraw => 'Remis';

  @override
  String get statusComputerThinking => 'Komputer sedang berpikir …';

  @override
  String statusToMove(String side) {
    return 'Giliran $side';
  }

  @override
  String statusToMoveCheck(String side) {
    return 'Giliran $side  –  skak!';
  }

  @override
  String get boardViewTop => 'Tampilan atas';

  @override
  String get boardViewTable => 'Tampilan meja';

  @override
  String get undoMove => 'Batalkan langkah';

  @override
  String get difficulty => 'Tingkat kesulitan';

  @override
  String get difficultyEasy => 'Mudah';

  @override
  String get difficultyMedium => 'Sedang';

  @override
  String get difficultyHard => 'Sulit';

  @override
  String gameYouPlayWhite(String level) {
    return 'Kamu bermain Putih (bawah) · Level: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Permainan 2 pemain lokal';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'raja putih',
      'queen': 'menteri putih',
      'rook': 'benteng putih',
      'bishop': 'gajah putih',
      'knight': 'kuda putih',
      'pawn': 'pion putih',
      'other': 'buah putih',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'raja hitam',
      'queen': 'menteri hitam',
      'rook': 'benteng hitam',
      'bishop': 'gajah hitam',
      'knight': 'kuda hitam',
      'pawn': 'pion hitam',
      'other': 'buah hitam',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'kosong';

  @override
  String get squareSelected => 'dipilih';

  @override
  String get squareMovePossible => 'bisa melangkah';

  @override
  String get squareCapturePossible => 'bisa dimakan';

  @override
  String get squareLastMove => 'langkah terakhir';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Putar papan ke kiri';

  @override
  String get boardRotateReset => 'Luruskan papan';

  @override
  String get boardRotateRight => 'Putar papan ke kanan';

  @override
  String get cipherTitle => 'Pesan rahasia';

  @override
  String get cipherHelpTooltip => 'Apa ini?';

  @override
  String get cipherTabEncode => 'Enkripsi';

  @override
  String get cipherTabDecode => 'Dekripsi';

  @override
  String get cipherHelpTitle => 'Langkahnya adalah pesannya';

  @override
  String get cipherHelpBody1 =>
      'Ini bukan aplikasi pesan. Tidak ada server, tidak ada pengiriman, tidak ada kontak – hanya urutan langkah yang kamu salin sendiri lalu sampaikan ke orang lain dengan cara apa pun (chat, email, secarik kertas, terserah kalian). Siapa pun yang melihat langkah-langkahnya tanpa tahu kata sandinya hanya melihat permainan catur biasa.';

  @override
  String get cipherHelpBody2 =>
      'Pesan pendek (kira-kira hingga ~200 karakter) paling andal – pada pesan yang lebih panjang, jalur acak di papan bisa berakhir lebih awal dengan skakmat/pat, lalu otomatis dicoba ulang.';

  @override
  String get cipherHelpWarning =>
      'Kata sandi hilang = pesan hilang selamanya. Tidak ada pemulihan dan tidak ada opsi “lupa kata sandi”.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Kata sandi terlalu pendek (minimal $min karakter).';
  }

  @override
  String get cipherMovesCopied => 'Langkah disalin';

  @override
  String get cipherEncodeIntro =>
      'Enkripsi teks dengan kata sandi – hasilnya terlihat seperti permainan catur biasa. Pesan pendek (kira-kira hingga ~200 karakter) paling andal: pada pesan yang lebih panjang, jalur acak di papan bisa berakhir lebih awal dengan skakmat/pat.';

  @override
  String get cipherMessageLabel => 'Pesan';

  @override
  String get passwordLabel => 'Kata sandi';

  @override
  String get cipherEncodeButton => 'Enkripsi & tampilkan sebagai catur';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count setengah langkah',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Salin langkah';

  @override
  String get cipherPlayback => 'Putar ulang:';

  @override
  String cipherLengthOk(int length) {
    return '$length karakter – dalam rentang yang andal.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length karakter – mungkin berhasil, percobaan ulang lebih mungkin terjadi.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length karakter – jauh di atas rentang yang disarankan.';
  }

  @override
  String get cipherNoValidMoves => 'Tidak ada langkah valid dalam masukan.';

  @override
  String get cipherDecodeIntro =>
      'Tempel langkah-langkahnya (dari tab Enkripsi) dan kata sandinya untuk mendapatkan pesan kembali.';

  @override
  String get cipherPasteMovesLabel => 'Tempel langkah';

  @override
  String get cipherDecodeButton => 'Dekripsi pesan';

  @override
  String get cipherDecodedMessage => 'Pesan yang didekripsi:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Langkah $ply / $total';
  }

  @override
  String get cipherPause => 'Jeda';

  @override
  String get cipherPlay => 'Putar';

  @override
  String get cipherStopReset => 'Berhenti & atur ulang';

  @override
  String get cipherSpeedFast => 'Cepat';

  @override
  String get cipherSpeedNormal => 'Normal';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Pesan terlalu panjang untuk sandi visual (batas: $limit setengah langkah). Gunakan pesan yang lebih pendek atau kata sandi yang lebih pendek.';
  }

  @override
  String get cipherErrorTerminal =>
      'Sandi mencapai posisi akhir (skakmat/pat) di tengah pengodean. Ubah pesan atau kata sandinya.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Langkah tidak valid atau tidak mungkin pada titik ini dalam urutan: “$move”.';
  }

  @override
  String get cipherErrorUnknown =>
      'Kesalahan tidak dikenal saat mengodekan sandi.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Terlalu banyak langkah untuk sandi visual (batas: $limit setengah langkah).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Bukan urutan langkah sandi yang valid (header hilang atau salah).';

  @override
  String get cipherErrorCorrupt =>
      'Data sandi rusak (panjang tidak cocok dengan header).';

  @override
  String get cipherErrorWrongPassword => 'Kata sandi salah atau data rusak.';

  @override
  String get connNotConnected => 'Belum terhubung';

  @override
  String get connDisconnected => 'Koneksi terputus';

  @override
  String connChatFriend(String text) {
    return 'Teman:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Saya:  $text';
  }

  @override
  String get connNotDecryptable => '[tidak bisa didekripsi]';

  @override
  String get connConnectedE2e => 'Terhubung & terenkripsi end-to-end.';

  @override
  String get connConnectedNoKey => 'Terhubung (tanpa kunci!).';

  @override
  String get connCreatingInvite => 'Membuat undangan …';

  @override
  String get connInviteReady => 'Kode undangan siap. Kirim ke temanmu.';

  @override
  String get connConnecting => 'Menghubungkan …';

  @override
  String get connKeysExchanged => 'Kunci sudah ditukar, menghubungkan …';

  @override
  String get connErrorAnswerInvalid => 'Kesalahan: kode balasan tidak valid';

  @override
  String get connCreatingAnswer => 'Membuat balasan …';

  @override
  String get connAnswerReady => 'Kode balasan siap. Kirim kembali.';

  @override
  String get connErrorInviteInvalid => 'Kesalahan: kode undangan tidak valid';

  @override
  String get codeCopied => 'Kode disalin';

  @override
  String get connAbortedMismatch =>
      'Koneksi dibatalkan – kode keamanan tidak cocok.';

  @override
  String get connTitle => 'Hubungkan online (terenkripsi)';

  @override
  String get connStartChess => 'MULAI CATUR';

  @override
  String get fingerprintCompareTitle => 'Bandingkan kode keamanan';

  @override
  String get fingerprintCompareBody =>
      'Bacakan kode ini kepada temanmu – secara langsung atau lewat saluran lain selain kode undangan. Hanya jika kedua pihak melihat kode yang sama, koneksi aman dari serangan man-in-the-middle.';

  @override
  String get fingerprintNoMatch => 'TIDAK cocok';

  @override
  String get fingerprintMatch => 'Cocok';

  @override
  String get connRoleIntro =>
      'Satu orang mengundang, yang lain bergabung. Kuncinya ikut di dalam kode – sejak jabat tangan, semuanya terenkripsi end-to-end.';

  @override
  String get connInviteButton => 'Undang (buat kode)';

  @override
  String get connJoinButton => 'Gabung (masukkan kode)';

  @override
  String get copyCode => 'Salin kode';

  @override
  String get connCodeNetworkInfo =>
      'Kode ini juga berisi informasi jaringan (termasuk alamat IP lokal perangkatmu) dan menggunakan server STUN publik Google (stun.l.google.com) untuk membangun koneksi – bukan hanya kuncinya. Bagikan hanya kepada orang yang benar-benar ingin kamu ajak bermain.';

  @override
  String get connHostStep1 => '1. Kirim kode undangan ini ke temanmu:';

  @override
  String get connHostStep2 => '2. Tempel kode balasan temanmu di sini:';

  @override
  String get connPasteAnswerHint => 'Tempel kode balasan …';

  @override
  String get connConnectButton => 'Hubungkan';

  @override
  String get connGuestStep1 => '1. Tempel kode undangan temanmu:';

  @override
  String get connPasteInviteHint => 'Tempel kode undangan …';

  @override
  String get connCreateAnswerButton => 'Buat balasan';

  @override
  String get connGuestStep2 => '2. Kirim kode balasan ini kembali ke temanmu:';

  @override
  String get connTestChat => 'Chat uji terenkripsi:';

  @override
  String get messageHint => 'Pesan …';

  @override
  String get send => 'Kirim';

  @override
  String get connWireCiphertext =>
      'Inilah yang BENAR-BENAR dikirim lewat jaringan (ciphertext):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Koneksi terputus: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Lawanmu menyerah – kamu menang!';

  @override
  String get onlineConnectionLost => 'Koneksi ke lawan terputus.';

  @override
  String get onlineResignQuestion => 'Menyerah?';

  @override
  String get onlineResignConfirm => 'Yakin ingin menyerah dalam permainan ini?';

  @override
  String get cancel => 'Batal';

  @override
  String get onlineResign => 'Menyerah';

  @override
  String get onlineYouResigned => 'Kamu menyerah.';

  @override
  String get back => 'Kembali';

  @override
  String get onlineCheckmateWin => 'Skakmat – kamu menang!';

  @override
  String get onlineCheckmateLose => 'Skakmat – kamu kalah.';

  @override
  String get onlineDrawResult => 'Remis.';

  @override
  String get onlineStatusConnectionLost => 'Koneksi terputus';

  @override
  String get onlineYourTurn => 'Giliranmu';

  @override
  String get onlineOpponentsTurn => 'Giliran lawan';

  @override
  String get onlineYourTurnCheck => 'Giliranmu  –  skak!';

  @override
  String get onlineOpponentsTurnCheck => 'Giliran lawan  –  skak!';

  @override
  String onlineTitle(String side) {
    return 'Catur online ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Ruang privat (pesan & file)';

  @override
  String get onlineFooter =>
      'Permainan terenkripsi – setiap langkah dikirim dengan enkripsi end-to-end.';

  @override
  String get lineErrorFlood => 'pihak lain mengirim terlalu banyak sekaligus';

  @override
  String get lineErrorUndecryptable => 'sebuah pesan tidak bisa didekripsi';

  @override
  String get lineErrorSendFailed => 'pengiriman gagal';

  @override
  String get roomErrorEvicted => 'Dihapus dari memori (terlalu banyak file)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Maksimal $max karakter.';
  }

  @override
  String get roomErrorNotSent => 'Tidak terkirim';

  @override
  String get roomErrorMaxFileSize => 'Maksimal 100 MB per file.';

  @override
  String get roomErrorTooManyTransfers =>
      'Terlalu banyak file sedang dikirim – tunggu sampai semuanya tiba.';

  @override
  String get roomErrorTransferAborted => 'Transfer dibatalkan';

  @override
  String get roomErrorCancelled => 'Dibatalkan';

  @override
  String get roomErrorCancelledBySender => 'Dibatalkan oleh pengirim';

  @override
  String get roomErrorWrongOrder => 'Bagian dalam urutan yang salah';

  @override
  String get roomErrorCorrupt => 'Data rusak';

  @override
  String get roomErrorWrongLength => 'Panjang bagian salah';

  @override
  String get roomErrorTornOff => 'Transfer terputus';

  @override
  String get roomErrorIncomplete => 'File tidak lengkap';

  @override
  String get roomErrorChecksum => 'Checksum salah – file dibuang';

  @override
  String voiceFileName(String time) {
    return 'Pesan-suara-$time';
  }

  @override
  String get roomFriend => 'Teman';

  @override
  String get roomYou => 'Kamu';

  @override
  String get roomRecordingDiscarded => 'Rekaman dibuang.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Koneksi hilang – rekaman dibuang.';

  @override
  String get roomNoMicrophone =>
      'Tidak ada mikrofon: izinkan akses ke mikrofon (browser: ikon gembok di samping alamat).';

  @override
  String get roomRecordingTooShort =>
      'Rekaman terlalu pendek atau tidak terbaca – tidak ada yang dikirim.';

  @override
  String get roomVoiceNotSent => 'Pesan suara tidak terkirim.';

  @override
  String roomFileTooBig(String name) {
    return '$name: lebih dari 100 MB – tidak terkirim.';
  }

  @override
  String get roomFileNotSent => 'File tidak terkirim.';

  @override
  String get roomFileUnreadable => 'File tidak bisa dibaca.';

  @override
  String get roomTitle => 'Ruang privat';

  @override
  String get roomSubtitle => 'Terenkripsi end-to-end · tanpa server';

  @override
  String get roomSaveFailed => 'Tidak bisa menyimpan.';

  @override
  String get roomEmptyTitle => 'Hanya kalian berdua';

  @override
  String get roomEmptyBody =>
      'Pesan, gambar, rekaman suara, PDF, dan video dikirim langsung dari perangkat ke perangkat – terenkripsi, tanpa server, tanpa akun. Tidak ada yang disimpan di mana pun: begitu kalian menutup ruang, riwayatnya hilang.';

  @override
  String get roomSendFileTooltip => 'Kirim file (gambar, PDF, audio, video …)';

  @override
  String get roomMessageHint => 'Pesan';

  @override
  String get roomRecordVoiceTooltip => 'Rekam pesan suara';

  @override
  String get roomDiscardRecordingTooltip => 'Buang rekaman';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Merekam, $minutes menit $seconds detik';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'Sisa $seconds d';
  }

  @override
  String get roomRecordingRunning => 'Merekam …';

  @override
  String get roomSendVoiceTooltip => 'Kirim pesan suara';

  @override
  String roomFileSemantics(String name, String size) {
    return 'File $name, $size';
  }

  @override
  String get roomDelivered => 'diterima';

  @override
  String get roomSent => 'terkirim';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Simpan';

  @override
  String get roomNoPreview =>
      'Tidak ada pratinjau (gambar terlalu besar atau format tidak dikenal) – simpan untuk melihatnya.';

  @override
  String get roomImageCannotShow => 'Gambar tidak bisa ditampilkan di sini';

  @override
  String get shareMessage =>
      'Honey Badger Chess – catur melawan komputer, berdua di satu perangkat, atau online langsung antarperangkat, tanpa perlu akun:';

  @override
  String get shareOpenFailed =>
      'Tidak bisa dibuka – menyalin tautan tetap bisa.';

  @override
  String get shareMenuUnavailable =>
      'Menu berbagi tidak tersedia – menyalin tautan tetap bisa.';

  @override
  String get linkCopied => 'Tautan disalin';

  @override
  String get shareTitle => 'Bagikan Honey Badger Chess';

  @override
  String get shareIntro =>
      'Kirim aplikasinya ke teman – atau biarkan mereka memindai kode QR. Aplikasi yang dipilih baru terbuka setelah kamu mengetuk.';

  @override
  String get shareMoreApps => 'Aplikasi lain (menu berbagi)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok, dan Telegram tidak punya tautan berbagi sendiri. Aplikasi itu hanya muncul di menu berbagi jika terpasang di perangkat.';

  @override
  String get copyLink => 'Salin tautan';

  @override
  String get shareQrHint =>
      'Pindai dengan kamera ponsel untuk membuka aplikasi.\nKode QR dibuat di perangkatmu.';

  @override
  String qrCodeSemantics(String data) {
    return 'Kode QR: $data';
  }

  @override
  String get getOnPhoneTitle => 'Pasang di ponsel';

  @override
  String get getOnPhoneHint =>
      'Aplikasi Android atau sebagai aplikasi di iPhone';

  @override
  String get androidDownload => 'Unduh aplikasi Android';

  @override
  String get androidInstallHelp =>
      'Buka file, lalu ketuk “Instal”. Android akan bertanya sekali apakah browser boleh menginstal aplikasi – itu normal untuk aplikasi dari luar Play Store. Tanpa akun, tanpa iklan.';

  @override
  String get androidOld32bit => 'Ponsel lama (32-bit)? Gunakan versi ini';

  @override
  String get allVersionsChecksums => 'Semua versi + checksum (SHA-256)';

  @override
  String get iosHeading => 'iPhone & iPad';

  @override
  String get iosInstallHelp =>
      'Buka halaman ini di Safari → ikon Bagikan (kotak dengan panah) → “Tambah ke Layar Utama”. Aplikasi kemudian berjalan seperti aplikasi biasa, tanpa bilah alamat.';

  @override
  String get noDownloadHeading => 'Tanpa unduhan (ponsel apa pun)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: menu ⋮ → “Instal aplikasi” atau “Tambahkan ke layar utama”.';

  @override
  String get laptopToPhoneHeading => 'Dari laptop ke ponsel';

  @override
  String get scanWithCamera => 'Pindai dengan kamera ponsel:';

  @override
  String qrToAppAddress(String url) {
    return 'Kode QR untuk alamat aplikasi $url';
  }

  @override
  String get legalTitle => 'Hukum';

  @override
  String get legalPrivacy => 'Kebijakan privasi';

  @override
  String get legalImprint => 'Informasi penyedia (Impressum)';

  @override
  String get legalLicenses => 'Lisensi sumber terbuka';

  @override
  String get legalGermanBinding =>
      'Teks ini hanya tersedia dalam bahasa Jerman. Versi bahasa Jerman yang mengikat secara hukum.';

  @override
  String get languageTitle => 'Bahasa';

  @override
  String get languageDevice => 'Bahasa perangkat';

  @override
  String get languageSearchHint => 'Cari bahasa …';

  @override
  String get languageNoMatch => 'Bahasa tidak ditemukan';

  @override
  String get supportTitle => 'Dukung Honey Badger Chess';

  @override
  String get supportBody =>
      'Aplikasi ini gratis dan tanpa iklan. Permainan online berjalan langsung di antara perangkat. Jika kamu tetap ingin meninggalkan sesuatu, kamu bisa berdonasi sukarela lewat PayPal:';

  @override
  String get copyFailedSelectLink => 'Tidak bisa menyalin – pilih tautannya';

  @override
  String get startVsBadger => 'Lawan si Luak';

  @override
  String get startVsBadgerHint => 'Melawan komputer · 3 level';

  @override
  String get startTwoPlayers => 'Dua pemain';

  @override
  String get startTwoPlayersHint => 'Satu perangkat, bergantian';

  @override
  String get startOnline => 'Online – langsung';

  @override
  String get startOnlineHint => 'Tanpa server & akun, terenkripsi end-to-end';

  @override
  String get startCipherHint => 'Sembunyikan teks dalam catur';

  @override
  String get startShare => 'Bagikan';

  @override
  String get startSupport => 'Dukung';

  @override
  String get themeDark => 'Gelap';

  @override
  String get themeLight => 'Terang';

  @override
  String get soundOn => 'Suara aktif';

  @override
  String get soundOff => 'Suara mati';

  @override
  String get startTagline => 'Catur yang menggigit. Langsung antarperangkat.';

  @override
  String get logoSemantics => 'Logo: luak madu di depan kuda catur';

  @override
  String updateTitel(String version) {
    return 'Versi baru $version tersedia';
  }

  @override
  String get updateText =>
      'Browser mengunduh file. Lalu buka file itu dan ketuk “Instal”.';

  @override
  String get updateJetzt => 'Perbarui sekarang';

  @override
  String get updateSpaeter => 'Nanti';

  @override
  String get onlineWaitingPeer => 'Menunggu aplikasi lawanmu …';

  @override
  String get onlineStatusUpdateBoth =>
      'Kalian berdua perlu memperbarui aplikasi';

  @override
  String get onlineUpdateBothTitle => 'Versi aplikasi berbeda';

  @override
  String get onlineUpdateBothBody =>
      'Aplikasi lawan memiliki versi yang lebih lama atau lebih baru. Agar tidak terjadi langkah yang salah, permainan tidak dimulai. Kalian berdua perlu memperbarui aplikasi dan menyambung ulang.';

  @override
  String get onlineDesync =>
      'Kedua papan tidak lagi sama. Permainan dihentikan agar tidak terjadi langkah yang salah.';

  @override
  String get onlineMoreActions => 'Tindakan lain';

  @override
  String get onlineOfferDraw => 'Tawarkan remis';

  @override
  String get onlineDrawOfferPending => 'Remis ditawarkan – menunggu jawaban …';

  @override
  String get onlineDrawOfferTitle => 'Tawaran remis';

  @override
  String get onlineDrawOfferBody => 'Lawanmu menawarkan remis. Terima?';

  @override
  String get onlineAccept => 'Terima';

  @override
  String get onlineDecline => 'Tolak';

  @override
  String get onlineDrawAgreed => 'Remis disepakati.';

  @override
  String get onlineDrawDeclined => 'Tawaran remismu ditolak.';

  @override
  String get onlineRequestUndo => 'Minta batalkan langkah';

  @override
  String get onlineUndoPending => 'Permintaan terkirim – menunggu jawaban …';

  @override
  String get onlineUndoRequestTitle => 'Permintaan pembatalan';

  @override
  String get onlineUndoRequestBody =>
      'Lawanmu ingin membatalkan langkah terakhirnya. Setuju?';

  @override
  String get onlineUndoDone => 'Langkah dibatalkan.';

  @override
  String get onlineUndoDeclined =>
      'Permintaanmu untuk membatalkan langkah ditolak.';

  @override
  String get onlineOfferExpired => 'Tawaran sudah tidak berlaku.';

  @override
  String get promotionTitle => 'Promosikan menjadi …';

  @override
  String get aiColorChoice => 'Pilih warna';

  @override
  String get aiColorWhite => 'Main sebagai Putih';

  @override
  String get aiColorBlack => 'Main sebagai Hitam';

  @override
  String get aiColorRandom => 'Warna acak';

  @override
  String gameYouPlayBlack(String level) {
    return 'Kamu bermain Hitam (bawah) · Level: $level';
  }

  @override
  String get shareCode => 'Bagikan kode';

  @override
  String announceMove(String piece, String square) {
    return '$piece ke $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece memakan di $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: rokade pendek';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: rokade panjang';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, promosi menjadi $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Skak!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Skakmat.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Pat – remis.';
  }

  @override
  String get connHelpTitle => 'Cara menyambung';

  @override
  String get connHelpStep1 =>
      '1. Satu orang mengundang dan mengirim kode undangannya ke orang lain, misalnya lewat Bagikan atau Salin.';

  @override
  String get connHelpStep2 =>
      '2. Orang lain itu bergabung, menempelkan kode, lalu mengirim balik kode balasan.';

  @override
  String get connHelpStep3 =>
      '3. Orang yang mengundang menempelkan kode balasan dan menyambung.';

  @override
  String get connHelpStep4 =>
      '4. Kalian berdua membandingkan kode keamanan, sebaiknya lewat telepon atau secara langsung. Konfirmasi hanya jika kodenya sama.';

  @override
  String get connHelpNetwork =>
      'Perlu diketahui: untuk membangun koneksi, aplikasi memakai layanan STUN dari Google. Layanan ini melihat alamat IP kalian, tetapi tidak melihat langkah atau pesan. Di beberapa jaringan (misalnya jaringan kantor atau seluler) koneksi tidak terbentuk; dalam hal ini jaringan lain sering membantu, misalnya Wi-Fi alih-alih data seluler.';

  @override
  String get close => 'Tutup';
}
