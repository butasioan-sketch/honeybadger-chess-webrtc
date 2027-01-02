// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get onboardingSkip => 'Langkau';

  @override
  String get onboardingNext => 'Seterusnya';

  @override
  String get onboardingStart => 'Jom mula';

  @override
  String get onboarding1Title => 'Catur yang menggigit';

  @override
  String get onboarding1Body =>
      'Lawan si Badger (komputer) atau main berdua pada satu peranti – paparan rata dari atas atau paparan meja.';

  @override
  String get onboarding2Title => 'Terus dari peranti ke peranti';

  @override
  String get onboarding2Body =>
      'Permainan dalam talian dan bilik peribadi berjalan terus antara dua peranti (WebRTC, disulitkan hujung ke hujung) – tiada pelayan, tiada akaun. Anda bertukar kod dan mengesahkan kod keselamatan yang pendek. Selepas itu, langkah, mesej, gambar, PDF, audio dan video hanya bergerak antara anda berdua.';

  @override
  String get onboarding3Title => 'Mesej rahsia dalam permainan';

  @override
  String get onboarding3Body =>
      'Dengan kata laluan, mesej boleh ditukar menjadi permainan catur yang biasa sahaja – langkah-langkahnya ialah mesej itu. Ini juga bukan aplikasi pemesejan: anda sendiri perlu menghantar urutan langkah itu.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Putih';

  @override
  String get sideBlack => 'Hitam';

  @override
  String get newGame => 'Permainan baharu';

  @override
  String get backToMenu => 'Ke menu';

  @override
  String get gameOverTitle => 'Permainan tamat';

  @override
  String checkmateWins(String winner) {
    return 'Syahmat! $winner menang.';
  }

  @override
  String get resultStalemate => 'Buntu – seri.';

  @override
  String get resultThreefold => 'Seri kerana kedudukan berulang tiga kali.';

  @override
  String get resultInsufficientMaterial => 'Seri – buah tidak mencukupi.';

  @override
  String get resultDraw => 'Seri.';

  @override
  String get statusCheckmate => 'Syahmat';

  @override
  String get statusDraw => 'Seri';

  @override
  String get statusComputerThinking => 'Komputer sedang berfikir …';

  @override
  String statusToMove(String side) {
    return 'Giliran $side';
  }

  @override
  String statusToMoveCheck(String side) {
    return 'Giliran $side  –  syah!';
  }

  @override
  String get boardViewTop => 'Paparan atas';

  @override
  String get boardViewTable => 'Paparan meja';

  @override
  String get undoMove => 'Buat asal langkah';

  @override
  String get difficulty => 'Kesukaran';

  @override
  String get difficultyEasy => 'Mudah';

  @override
  String get difficultyMedium => 'Sederhana';

  @override
  String get difficultyHard => 'Sukar';

  @override
  String gameYouPlayWhite(String level) {
    return 'Anda bermain Putih (bawah) · Tahap: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Permainan 2 pemain setempat';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'raja putih',
      'queen': 'permaisuri putih',
      'rook': 'tir putih',
      'bishop': 'gajah putih',
      'knight': 'kuda putih',
      'pawn': 'bidak putih',
      'other': 'buah putih',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'raja hitam',
      'queen': 'permaisuri hitam',
      'rook': 'tir hitam',
      'bishop': 'gajah hitam',
      'knight': 'kuda hitam',
      'pawn': 'bidak hitam',
      'other': 'buah hitam',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'kosong';

  @override
  String get squareSelected => 'dipilih';

  @override
  String get squareMovePossible => 'boleh bergerak';

  @override
  String get squareCapturePossible => 'boleh makan';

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
  String get cipherTitle => 'Mesej rahsia';

  @override
  String get cipherHelpTooltip => 'Apakah ini?';

  @override
  String get cipherTabEncode => 'Sulitkan';

  @override
  String get cipherTabDecode => 'Nyahsulit';

  @override
  String get cipherHelpTitle => 'Langkah ialah mesejnya';

  @override
  String get cipherHelpBody1 =>
      'Ini bukan aplikasi pemesejan. Tiada pelayan, tiada penghantaran, tiada kenalan – hanya urutan langkah yang anda salin sendiri dan sampaikan kepada orang lain dengan apa-apa cara (sembang, e-mel, sekeping kertas, apa sahaja yang anda mahu). Sesiapa yang melihat langkah itu tanpa mengetahui kata laluan hanya nampak permainan catur biasa.';

  @override
  String get cipherHelpBody2 =>
      'Mesej pendek (lebih kurang sehingga ~200 aksara) paling boleh dipercayai – bagi mesej yang lebih panjang, laluan rawak di papan boleh berakhir awal dengan syahmat/buntu dan kemudian dicuba semula secara automatik.';

  @override
  String get cipherHelpWarning =>
      'Kata laluan hilang = mesej hilang selama-lamanya. Tiada pemulihan dan tiada pilihan “lupa kata laluan”.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Kata laluan terlalu pendek (sekurang-kurangnya $min aksara).';
  }

  @override
  String get cipherMovesCopied => 'Langkah disalin';

  @override
  String get cipherEncodeIntro =>
      'Sulitkan teks dengan kata laluan – hasilnya kelihatan seperti permainan catur biasa. Mesej pendek (lebih kurang sehingga ~200 aksara) paling boleh dipercayai: bagi mesej yang lebih panjang, laluan rawak di papan boleh berakhir awal dengan syahmat/buntu.';

  @override
  String get cipherMessageLabel => 'Mesej';

  @override
  String get passwordLabel => 'Kata laluan';

  @override
  String get cipherEncodeButton => 'Sulitkan & tunjuk sebagai catur';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count separuh langkah',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Salin langkah';

  @override
  String get cipherPlayback => 'Main semula:';

  @override
  String cipherLengthOk(int length) {
    return '$length aksara – dalam julat yang boleh dipercayai.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length aksara – mungkin berjaya, cubaan semula lebih mungkin berlaku.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length aksara – jauh melebihi julat yang disyorkan.';
  }

  @override
  String get cipherNoValidMoves => 'Tiada langkah sah ditemui dalam input.';

  @override
  String get cipherDecodeIntro =>
      'Tampal langkah (dari tab Sulitkan) dan kata laluan untuk mendapatkan semula mesej.';

  @override
  String get cipherPasteMovesLabel => 'Tampal langkah';

  @override
  String get cipherDecodeButton => 'Nyahsulit mesej';

  @override
  String get cipherDecodedMessage => 'Mesej yang dinyahsulit:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Langkah $ply / $total';
  }

  @override
  String get cipherPause => 'Jeda';

  @override
  String get cipherPlay => 'Main';

  @override
  String get cipherStopReset => 'Henti & tetap semula';

  @override
  String get cipherSpeedFast => 'Pantas';

  @override
  String get cipherSpeedNormal => 'Biasa';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Mesej terlalu panjang untuk sifer visual (had: $limit separuh langkah). Sila gunakan mesej yang lebih pendek atau kata laluan yang lebih pendek.';
  }

  @override
  String get cipherErrorTerminal =>
      'Sifer sampai ke kedudukan akhir (syahmat/buntu) di tengah-tengah pengekodan. Sila tukar mesej atau kata laluan.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Langkah tidak sah atau mustahil pada titik ini dalam urutan: “$move”.';
  }

  @override
  String get cipherErrorUnknown =>
      'Ralat tidak diketahui semasa mengekod sifer.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Terlalu banyak langkah untuk sifer visual (had: $limit separuh langkah).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Bukan urutan langkah sifer yang sah (pengepala tiada atau salah).';

  @override
  String get cipherErrorCorrupt =>
      'Data sifer rosak (panjang tidak sepadan dengan pengepala).';

  @override
  String get cipherErrorWrongPassword => 'Kata laluan salah atau data rosak.';

  @override
  String get connNotConnected => 'Belum disambungkan';

  @override
  String get connDisconnected => 'Sambungan terputus';

  @override
  String connChatFriend(String text) {
    return 'Rakan:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Saya:  $text';
  }

  @override
  String get connNotDecryptable => '[tidak dapat dinyahsulit]';

  @override
  String get connConnectedE2e => 'Disambungkan & disulitkan hujung ke hujung.';

  @override
  String get connConnectedNoKey => 'Disambungkan (tiada kunci!).';

  @override
  String get connCreatingInvite => 'Mencipta jemputan …';

  @override
  String get connInviteReady => 'Kod jemputan sedia. Hantar kepada rakan anda.';

  @override
  String get connConnecting => 'Menyambung …';

  @override
  String get connKeysExchanged => 'Kunci telah ditukar, menyambung …';

  @override
  String get connErrorAnswerInvalid => 'Ralat: kod balasan tidak sah';

  @override
  String get connCreatingAnswer => 'Mencipta balasan …';

  @override
  String get connAnswerReady => 'Kod balasan sedia. Hantar semula.';

  @override
  String get connErrorInviteInvalid => 'Ralat: kod jemputan tidak sah';

  @override
  String get codeCopied => 'Kod disalin';

  @override
  String get connAbortedMismatch =>
      'Sambungan dibatalkan – kod keselamatan tidak sepadan.';

  @override
  String get connTitle => 'Sambung dalam talian (disulitkan)';

  @override
  String get connStartChess => 'MULA CATUR';

  @override
  String get fingerprintCompareTitle => 'Bandingkan kod keselamatan';

  @override
  String get fingerprintCompareBody =>
      'Bacakan kod ini kepada rakan anda – secara bersemuka atau melalui saluran lain daripada kod jemputan. Hanya jika kedua-dua pihak melihat kod yang sama, sambungan itu selamat daripada serangan orang tengah.';

  @override
  String get fingerprintNoMatch => 'TIDAK sepadan';

  @override
  String get fingerprintMatch => 'Sepadan';

  @override
  String get connRoleIntro =>
      'Seorang menjemput, seorang lagi menyertai. Kunci dibawa bersama kod – sejak jabat tangan, semuanya disulitkan hujung ke hujung.';

  @override
  String get connInviteButton => 'Jemput (cipta kod)';

  @override
  String get connJoinButton => 'Sertai (masukkan kod)';

  @override
  String get copyCode => 'Salin kod';

  @override
  String get connCodeNetworkInfo =>
      'Kod ini juga mengandungi maklumat rangkaian (termasuk alamat IP setempat peranti anda) dan menggunakan pelayan STUN awam Google (stun.l.google.com) untuk membina sambungan – bukan hanya kunci. Kongsikan hanya dengan orang yang anda benar-benar mahu bermain bersama.';

  @override
  String get connHostStep1 => '1. Hantar kod jemputan ini kepada rakan anda:';

  @override
  String get connHostStep2 => '2. Tampal kod balasan rakan anda di sini:';

  @override
  String get connPasteAnswerHint => 'Tampal kod balasan …';

  @override
  String get connConnectButton => 'Sambung';

  @override
  String get connGuestStep1 => '1. Tampal kod jemputan rakan anda:';

  @override
  String get connPasteInviteHint => 'Tampal kod jemputan …';

  @override
  String get connCreateAnswerButton => 'Cipta balasan';

  @override
  String get connGuestStep2 =>
      '2. Hantar semula kod balasan ini kepada rakan anda:';

  @override
  String get connTestChat => 'Sembang ujian yang disulitkan:';

  @override
  String get messageHint => 'Mesej …';

  @override
  String get send => 'Hantar';

  @override
  String get connWireCiphertext =>
      'Inilah yang BENAR-BENAR melalui talian (teks sifer):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Sambungan terputus: $reason.';
  }

  @override
  String get onlineOpponentResigned =>
      'Lawan anda menyerah kalah – anda menang!';

  @override
  String get onlineConnectionLost => 'Sambungan dengan lawan terputus.';

  @override
  String get onlineResignQuestion => 'Menyerah kalah?';

  @override
  String get onlineResignConfirm =>
      'Adakah anda benar-benar mahu menyerah kalah dalam permainan ini?';

  @override
  String get cancel => 'Batal';

  @override
  String get onlineResign => 'Menyerah';

  @override
  String get onlineYouResigned => 'Anda menyerah kalah.';

  @override
  String get back => 'Kembali';

  @override
  String get onlineCheckmateWin => 'Syahmat – anda menang!';

  @override
  String get onlineCheckmateLose => 'Syahmat – anda kalah.';

  @override
  String get onlineDrawResult => 'Seri.';

  @override
  String get onlineStatusConnectionLost => 'Sambungan terputus';

  @override
  String get onlineYourTurn => 'Giliran anda';

  @override
  String get onlineOpponentsTurn => 'Giliran lawan';

  @override
  String get onlineYourTurnCheck => 'Giliran anda  –  syah!';

  @override
  String get onlineOpponentsTurnCheck => 'Giliran lawan  –  syah!';

  @override
  String onlineTitle(String side) {
    return 'Catur dalam talian ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Bilik peribadi (mesej & fail)';

  @override
  String get onlineFooter =>
      'Permainan disulitkan – setiap langkah dihantar secara disulitkan hujung ke hujung.';

  @override
  String get lineErrorFlood =>
      'pihak sebelah menghantar terlalu banyak sekali gus';

  @override
  String get lineErrorUndecryptable => 'satu mesej tidak dapat dinyahsulit';

  @override
  String get lineErrorSendFailed => 'penghantaran gagal';

  @override
  String get roomErrorEvicted =>
      'Dialih keluar dari memori (terlalu banyak fail)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Maksimum $max aksara.';
  }

  @override
  String get roomErrorNotSent => 'Tidak dihantar';

  @override
  String get roomErrorMaxFileSize => 'Maksimum 100 MB setiap fail.';

  @override
  String get roomErrorTooManyTransfers =>
      'Terlalu banyak fail sedang dihantar sekarang – sila tunggu sehingga semuanya tiba.';

  @override
  String get roomErrorTransferAborted => 'Pemindahan dihentikan';

  @override
  String get roomErrorCancelled => 'Dibatalkan';

  @override
  String get roomErrorCancelledBySender => 'Dibatalkan oleh penghantar';

  @override
  String get roomErrorWrongOrder => 'Bahagian dalam urutan yang salah';

  @override
  String get roomErrorCorrupt => 'Data rosak';

  @override
  String get roomErrorWrongLength => 'Panjang bahagian salah';

  @override
  String get roomErrorTornOff => 'Pemindahan terganggu';

  @override
  String get roomErrorIncomplete => 'Fail tidak lengkap';

  @override
  String get roomErrorChecksum => 'Checksum salah – fail dibuang';

  @override
  String voiceFileName(String time) {
    return 'Mesej-suara-$time';
  }

  @override
  String get roomFriend => 'Rakan';

  @override
  String get roomYou => 'Anda';

  @override
  String get roomRecordingDiscarded => 'Rakaman dibuang.';

  @override
  String get roomRecordingDiscardedOffline =>
      'Sambungan hilang – rakaman dibuang.';

  @override
  String get roomNoMicrophone =>
      'Tiada mikrofon: sila benarkan akses kepada mikrofon (pelayar: ikon mangga di sebelah alamat).';

  @override
  String get roomRecordingTooShort =>
      'Rakaman terlalu pendek atau tidak dapat dibaca – tiada apa-apa dihantar.';

  @override
  String get roomVoiceNotSent => 'Mesej suara tidak dihantar.';

  @override
  String roomFileTooBig(String name) {
    return '$name: lebih besar daripada 100 MB – tidak dihantar.';
  }

  @override
  String get roomFileNotSent => 'Fail tidak dihantar.';

  @override
  String get roomFileUnreadable => 'Fail tidak dapat dibaca.';

  @override
  String get roomTitle => 'Bilik peribadi';

  @override
  String get roomSubtitle => 'Disulitkan hujung ke hujung · tiada pelayan';

  @override
  String get roomSaveFailed => 'Tidak dapat disimpan.';

  @override
  String get roomEmptyTitle => 'Hanya anda berdua';

  @override
  String get roomEmptyBody =>
      'Mesej, gambar, rakaman suara, PDF dan video dihantar terus dari peranti ke peranti – disulitkan, tanpa pelayan, tanpa akaun. Tiada apa-apa disimpan di mana-mana: sebaik sahaja anda menutup bilik, sejarahnya hilang.';

  @override
  String get roomSendFileTooltip => 'Hantar fail (gambar, PDF, audio, video …)';

  @override
  String get roomMessageHint => 'Mesej';

  @override
  String get roomRecordVoiceTooltip => 'Rakam mesej suara';

  @override
  String get roomDiscardRecordingTooltip => 'Buang rakaman';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Merakam, $minutes minit $seconds saat';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return '$seconds s lagi';
  }

  @override
  String get roomRecordingRunning => 'Merakam …';

  @override
  String get roomSendVoiceTooltip => 'Hantar mesej suara';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Fail $name, $size';
  }

  @override
  String get roomDelivered => 'diterima';

  @override
  String get roomSent => 'dihantar';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Simpan';

  @override
  String get roomNoPreview =>
      'Tiada pratonton (gambar terlalu besar atau format tidak diketahui) – simpan untuk melihatnya.';

  @override
  String get roomImageCannotShow => 'Gambar tidak dapat dipaparkan di sini';

  @override
  String get shareMessage =>
      'Honey Badger Chess – catur melawan komputer, berdua pada satu peranti, atau dalam talian terus dari peranti ke peranti, tanpa akaun:';

  @override
  String get shareOpenFailed =>
      'Tidak dapat dibuka – menyalin pautan masih boleh.';

  @override
  String get shareMenuUnavailable =>
      'Menu kongsi tidak tersedia – menyalin pautan masih boleh.';

  @override
  String get linkCopied => 'Pautan disalin';

  @override
  String get shareTitle => 'Kongsi Honey Badger Chess';

  @override
  String get shareIntro =>
      'Hantar aplikasi kepada rakan – atau biar mereka mengimbas kod QR. Aplikasi yang dipilih hanya dibuka selepas anda ketik.';

  @override
  String get shareMoreApps => 'Lebih banyak aplikasi (menu kongsi)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok dan Telegram tiada pautan kongsi sendiri. Aplikasi itu hanya muncul dalam menu kongsi jika dipasang pada peranti.';

  @override
  String get copyLink => 'Salin pautan';

  @override
  String get shareQrHint =>
      'Imbas dengan kamera telefon untuk membuka aplikasi.\nKod QR dijana pada peranti anda.';

  @override
  String qrCodeSemantics(String data) {
    return 'Kod QR: $data';
  }

  @override
  String get getOnPhoneTitle => 'Dapatkan di telefon';

  @override
  String get getOnPhoneHint =>
      'Aplikasi Android atau sebagai aplikasi di iPhone';

  @override
  String get androidDownload => 'Muat turun aplikasi Android';

  @override
  String get androidInstallHelp =>
      'Buka fail, kemudian ketik “Pasang”. Android akan bertanya sekali sama ada pelayar dibenarkan memasang aplikasi – itu biasa bagi aplikasi dari luar Gedung Play. Tiada akaun, tiada iklan.';

  @override
  String get androidOld32bit => 'Telefon lama (32-bit)? Gunakan versi ini';

  @override
  String get allVersionsChecksums => 'Semua versi + checksum (SHA-256)';

  @override
  String get iosHeading => 'iPhone & iPad';

  @override
  String get iosInstallHelp =>
      'Buka halaman ini dalam Safari → ikon Kongsi (segi empat dengan anak panah) → “Tambah ke Skrin Utama”. Aplikasi kemudian bermula seperti aplikasi biasa, tanpa bar alamat.';

  @override
  String get noDownloadHeading => 'Tanpa muat turun (mana-mana telefon)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: menu ⋮ → “Pasang apl” atau “Tambah pada skrin Utama”.';

  @override
  String get laptopToPhoneHeading => 'Dari komputer riba ke telefon';

  @override
  String get scanWithCamera => 'Imbas dengan kamera telefon:';

  @override
  String qrToAppAddress(String url) {
    return 'Kod QR untuk alamat aplikasi $url';
  }

  @override
  String get legalTitle => 'Undang-undang';

  @override
  String get legalPrivacy => 'Dasar privasi';

  @override
  String get legalImprint => 'Maklumat penyedia (Impressum)';

  @override
  String get legalLicenses => 'Lesen sumber terbuka';

  @override
  String get legalGermanBinding =>
      'Teks ini hanya tersedia dalam bahasa Jerman. Versi bahasa Jerman yang mengikat dari segi undang-undang.';

  @override
  String get languageTitle => 'Bahasa';

  @override
  String get languageDevice => 'Bahasa peranti';

  @override
  String get languageSearchHint => 'Cari bahasa …';

  @override
  String get languageNoMatch => 'Tiada bahasa ditemui';

  @override
  String get supportTitle => 'Sokong Honey Badger Chess';

  @override
  String get supportBody =>
      'Aplikasi ini percuma dan tanpa iklan. Permainan dalam talian berjalan terus antara peranti. Jika anda masih mahu meninggalkan sesuatu, anda boleh menderma secara sukarela melalui PayPal:';

  @override
  String get copyFailedSelectLink => 'Tidak dapat menyalin – sila pilih pautan';

  @override
  String get startVsBadger => 'Lawan si Badger';

  @override
  String get startVsBadgerHint => 'Melawan komputer · 3 tahap';

  @override
  String get startTwoPlayers => 'Dua pemain';

  @override
  String get startTwoPlayersHint => 'Satu peranti, bergilir-gilir';

  @override
  String get startOnline => 'Dalam talian – terus';

  @override
  String get startOnlineHint =>
      'Tanpa pelayan & akaun, disulitkan hujung ke hujung';

  @override
  String get startCipherHint => 'Sembunyikan teks sebagai catur';

  @override
  String get startShare => 'Kongsi';

  @override
  String get startSupport => 'Sokong';

  @override
  String get themeDark => 'Gelap';

  @override
  String get themeLight => 'Cerah';

  @override
  String get soundOn => 'Bunyi hidup';

  @override
  String get soundOff => 'Bunyi mati';

  @override
  String get startTagline =>
      'Catur yang menggigit. Terus dari peranti ke peranti.';

  @override
  String get logoSemantics => 'Logo: ratel di hadapan kuda catur';

  @override
  String updateTitel(String version) {
    return 'Versi baharu $version tersedia';
  }

  @override
  String get updateText =>
      'Pelayar memuat turun fail. Kemudian buka fail itu dan ketik “Pasang”.';

  @override
  String get updateJetzt => 'Kemas kini sekarang';

  @override
  String get updateSpaeter => 'Nanti';

  @override
  String get onlineWaitingPeer => 'Menunggu aplikasi lawan anda …';

  @override
  String get onlineStatusUpdateBoth =>
      'Kedua-dua pemain perlu kemas kini aplikasi';

  @override
  String get onlineUpdateBothTitle => 'Versi aplikasi berbeza';

  @override
  String get onlineUpdateBothBody =>
      'Aplikasi yang satu lagi mempunyai versi lebih lama atau lebih baharu. Supaya tiada langkah yang salah, permainan tidak dimainkan. Kedua-dua pemain perlu mengemas kini aplikasi dan menyambung semula.';

  @override
  String get onlineDesync =>
      'Kedua-dua papan tidak lagi sepadan. Permainan ditamatkan supaya tiada langkah yang salah.';

  @override
  String get onlineMoreActions => 'Tindakan lain';

  @override
  String get onlineOfferDraw => 'Tawarkan seri';

  @override
  String get onlineDrawOfferPending => 'Seri ditawarkan – menunggu jawapan …';

  @override
  String get onlineDrawOfferTitle => 'Tawaran seri';

  @override
  String get onlineDrawOfferBody => 'Lawan anda menawarkan seri. Terima?';

  @override
  String get onlineAccept => 'Terima';

  @override
  String get onlineDecline => 'Tolak';

  @override
  String get onlineDrawAgreed => 'Seri dipersetujui.';

  @override
  String get onlineDrawDeclined => 'Tawaran seri anda ditolak.';

  @override
  String get onlineRequestUndo => 'Minta buat asal langkah';

  @override
  String get onlineUndoPending => 'Permintaan dihantar – menunggu jawapan …';

  @override
  String get onlineUndoRequestTitle => 'Permintaan buat asal';

  @override
  String get onlineUndoRequestBody =>
      'Lawan anda mahu membuat asal langkah terakhirnya. Setuju?';

  @override
  String get onlineUndoDone => 'Langkah dibuat asal.';

  @override
  String get onlineUndoDeclined =>
      'Permintaan anda untuk buat asal langkah ditolak.';

  @override
  String get onlineOfferExpired => 'Tawaran itu tidak lagi sah.';

  @override
  String get promotionTitle => 'Naik pangkat kepada …';

  @override
  String get aiColorChoice => 'Pilih warna';

  @override
  String get aiColorWhite => 'Main sebagai Putih';

  @override
  String get aiColorBlack => 'Main sebagai Hitam';

  @override
  String get aiColorRandom => 'Warna rawak';

  @override
  String gameYouPlayBlack(String level) {
    return 'Anda bermain Hitam (bawah) · Tahap: $level';
  }

  @override
  String get shareCode => 'Kongsi kod';

  @override
  String announceMove(String piece, String square) {
    return '$piece ke $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece menangkap di $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: kastling pendek';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: kastling panjang';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, naik pangkat kepada $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Syah!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Syahmat.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Buntu – seri.';
  }

  @override
  String get connHelpTitle => 'Cara menyambung';

  @override
  String get connHelpStep1 =>
      '1. Seorang menjemput dan menghantar kod jemputannya kepada yang lain, contohnya melalui Kongsi atau Salin.';

  @override
  String get connHelpStep2 =>
      '2. Orang yang satu lagi menyertai, menampal kod itu dan menghantar semula kod balasan.';

  @override
  String get connHelpStep3 =>
      '3. Orang yang menjemput menampal kod balasan dan menyambung.';

  @override
  String get connHelpStep4 =>
      '4. Kedua-duanya membandingkan kod keselamatan, sebaik-baiknya melalui telefon atau secara bersemuka. Sahkan hanya jika kod itu sama.';

  @override
  String get connHelpNetwork =>
      'Untuk makluman: untuk mewujudkan sambungan, aplikasi ini menggunakan perkhidmatan STUN daripada Google. Perkhidmatan ini melihat alamat IP anda berdua, tetapi bukan langkah atau mesej. Dalam sesetengah rangkaian (contohnya rangkaian syarikat atau mudah alih) sambungan tidak dapat diwujudkan; dalam keadaan ini rangkaian lain sering membantu, misalnya Wi-Fi dan bukan data mudah alih.';

  @override
  String get close => 'Tutup';
}
