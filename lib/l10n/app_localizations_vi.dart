// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get onboardingSkip => 'Bỏ qua';

  @override
  String get onboardingNext => 'Tiếp';

  @override
  String get onboardingStart => 'Bắt đầu';

  @override
  String get onboarding1Title => 'Cờ vua có răng';

  @override
  String get onboarding1Body =>
      'Đấu với Lửng (máy tính) hoặc hai người trên một thiết bị – nhìn phẳng từ trên xuống hoặc ở chế độ bàn cờ.';

  @override
  String get onboarding2Title => 'Trực tiếp giữa hai thiết bị';

  @override
  String get onboarding2Body =>
      'Ván đấu trực tuyến và phòng riêng chạy trực tiếp giữa hai thiết bị (WebRTC, mã hóa đầu cuối) – không máy chủ, không tài khoản. Hai bạn trao đổi một mã và xác nhận một mã bảo mật ngắn. Sau đó, nước đi, tin nhắn, hình ảnh, PDF, âm thanh và video chỉ đi qua lại giữa hai bạn.';

  @override
  String get onboarding3Title => 'Thông điệp bí mật trong ván cờ';

  @override
  String get onboarding3Body =>
      'Với một mật khẩu, tin nhắn có thể biến thành một ván cờ vua hoàn toàn bình thường – các nước đi chính là tin nhắn. Đây cũng không phải ứng dụng nhắn tin: bạn phải tự chuyển chuỗi nước đi cho người kia.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'Trắng';

  @override
  String get sideBlack => 'Đen';

  @override
  String get newGame => 'Ván mới';

  @override
  String get backToMenu => 'Về menu';

  @override
  String get gameOverTitle => 'Ván cờ kết thúc';

  @override
  String checkmateWins(String winner) {
    return 'Chiếu hết! $winner thắng.';
  }

  @override
  String get resultStalemate => 'Hết nước đi (pat) – hòa.';

  @override
  String get resultThreefold => 'Hòa do lặp lại thế cờ ba lần.';

  @override
  String get resultInsufficientMaterial => 'Hòa – không đủ quân để chiếu hết.';

  @override
  String get resultDraw => 'Hòa.';

  @override
  String get statusCheckmate => 'Chiếu hết';

  @override
  String get statusDraw => 'Hòa';

  @override
  String get statusComputerThinking => 'Máy đang suy nghĩ …';

  @override
  String statusToMove(String side) {
    return '$side đi';
  }

  @override
  String statusToMoveCheck(String side) {
    return '$side đi  –  chiếu!';
  }

  @override
  String get boardViewTop => 'Nhìn từ trên';

  @override
  String get boardViewTable => 'Chế độ bàn';

  @override
  String get undoMove => 'Đi lại';

  @override
  String get difficulty => 'Độ khó';

  @override
  String get difficultyEasy => 'Dễ';

  @override
  String get difficultyMedium => 'Vừa';

  @override
  String get difficultyHard => 'Khó';

  @override
  String gameYouPlayWhite(String level) {
    return 'Bạn cầm quân Trắng (bên dưới) · Cấp độ: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'Chơi 2 người trên một máy';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'vua trắng',
      'queen': 'hậu trắng',
      'rook': 'xe trắng',
      'bishop': 'tượng trắng',
      'knight': 'mã trắng',
      'pawn': 'tốt trắng',
      'other': 'quân trắng',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'vua đen',
      'queen': 'hậu đen',
      'rook': 'xe đen',
      'bishop': 'tượng đen',
      'knight': 'mã đen',
      'pawn': 'tốt đen',
      'other': 'quân đen',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'trống';

  @override
  String get squareSelected => 'đã chọn';

  @override
  String get squareMovePossible => 'có thể đi';

  @override
  String get squareCapturePossible => 'có thể ăn';

  @override
  String get squareLastMove => 'nước vừa đi';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'Xoay bàn cờ sang trái';

  @override
  String get boardRotateReset => 'Đặt thẳng bàn cờ';

  @override
  String get boardRotateRight => 'Xoay bàn cờ sang phải';

  @override
  String get cipherTitle => 'Thông điệp bí mật';

  @override
  String get cipherHelpTooltip => 'Đây là gì?';

  @override
  String get cipherTabEncode => 'Mã hóa';

  @override
  String get cipherTabDecode => 'Giải mã';

  @override
  String get cipherHelpTitle => 'Nước đi chính là tin nhắn';

  @override
  String get cipherHelpBody1 =>
      'Đây không phải ứng dụng nhắn tin. Không có máy chủ, không có việc gửi đi, không có danh bạ – chỉ có một chuỗi nước đi mà bạn tự sao chép và chuyển cho người kia bằng cách nào đó (chat, email, mẩu giấy, tùy các bạn). Ai nhìn thấy chuỗi nước đi mà không biết mật khẩu thì chỉ thấy một ván cờ vua bình thường.';

  @override
  String get cipherHelpBody2 =>
      'Tin nhắn ngắn (khoảng tối đa ~200 ký tự) là đáng tin cậy nhất – với tin nhắn dài hơn, đường đi ngẫu nhiên trên bàn cờ có thể kết thúc sớm bằng chiếu hết/hết nước đi và khi đó sẽ tự động thử lại.';

  @override
  String get cipherHelpWarning =>
      'Mất mật khẩu = mất tin nhắn vĩnh viễn. Không có cách khôi phục và không có tùy chọn “quên mật khẩu”.';

  @override
  String cipherPasswordTooShort(int min) {
    return 'Mật khẩu quá ngắn (ít nhất $min ký tự).';
  }

  @override
  String get cipherMovesCopied => 'Đã sao chép nước đi';

  @override
  String get cipherEncodeIntro =>
      'Mã hóa văn bản bằng mật khẩu – kết quả trông như một ván cờ vua bình thường. Tin nhắn ngắn (khoảng tối đa ~200 ký tự) hoạt động ổn định nhất: với tin nhắn dài hơn, đường đi ngẫu nhiên trên bàn cờ có thể kết thúc sớm bằng chiếu hết/hết nước đi.';

  @override
  String get cipherMessageLabel => 'Tin nhắn';

  @override
  String get passwordLabel => 'Mật khẩu';

  @override
  String get cipherEncodeButton => 'Mã hóa & hiện thành ván cờ';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nửa nước',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'Sao chép nước đi';

  @override
  String get cipherPlayback => 'Phát lại:';

  @override
  String cipherLengthOk(int length) {
    return '$length ký tự – trong phạm vi ổn định.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length ký tự – có thể được, nhưng dễ phải thử lại hơn.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length ký tự – vượt xa phạm vi khuyến nghị.';
  }

  @override
  String get cipherNoValidMoves =>
      'Không tìm thấy nước đi hợp lệ trong dữ liệu nhập.';

  @override
  String get cipherDecodeIntro =>
      'Dán chuỗi nước đi (từ thẻ Mã hóa) và mật khẩu để lấy lại tin nhắn.';

  @override
  String get cipherPasteMovesLabel => 'Dán nước đi';

  @override
  String get cipherDecodeButton => 'Giải mã tin nhắn';

  @override
  String get cipherDecodedMessage => 'Tin nhắn đã giải mã:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'Nước $ply / $total';
  }

  @override
  String get cipherPause => 'Tạm dừng';

  @override
  String get cipherPlay => 'Phát';

  @override
  String get cipherStopReset => 'Dừng & đặt lại';

  @override
  String get cipherSpeedFast => 'Nhanh';

  @override
  String get cipherSpeedNormal => 'Thường';

  @override
  String cipherErrorTooLong(int limit) {
    return 'Tin nhắn quá dài cho mật mã trực quan (giới hạn: $limit nửa nước). Vui lòng dùng tin nhắn ngắn hơn hoặc mật khẩu ngắn hơn.';
  }

  @override
  String get cipherErrorTerminal =>
      'Mật mã rơi vào thế cờ kết thúc (chiếu hết/hết nước đi) giữa chừng khi mã hóa. Vui lòng đổi tin nhắn hoặc mật khẩu.';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'Nước đi không hợp lệ hoặc không thể đi tại vị trí này trong chuỗi: “$move”.';
  }

  @override
  String get cipherErrorUnknown => 'Lỗi không xác định khi mã hóa mật mã.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'Quá nhiều nước đi cho mật mã trực quan (giới hạn: $limit nửa nước).';
  }

  @override
  String get cipherErrorNoHeader =>
      'Không phải chuỗi nước đi mật mã hợp lệ (thiếu hoặc sai phần đầu).';

  @override
  String get cipherErrorCorrupt =>
      'Dữ liệu mật mã bị hỏng (độ dài không khớp với phần đầu).';

  @override
  String get cipherErrorWrongPassword => 'Sai mật khẩu hoặc dữ liệu bị hỏng.';

  @override
  String get connNotConnected => 'Chưa kết nối';

  @override
  String get connDisconnected => 'Mất kết nối';

  @override
  String connChatFriend(String text) {
    return 'Bạn bè:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'Tôi:  $text';
  }

  @override
  String get connNotDecryptable => '[không thể giải mã]';

  @override
  String get connConnectedE2e => 'Đã kết nối & mã hóa đầu cuối.';

  @override
  String get connConnectedNoKey => 'Đã kết nối (không có khóa!).';

  @override
  String get connCreatingInvite => 'Đang tạo lời mời …';

  @override
  String get connInviteReady => 'Mã mời đã sẵn sàng. Hãy gửi cho bạn của bạn.';

  @override
  String get connConnecting => 'Đang kết nối …';

  @override
  String get connKeysExchanged => 'Đã trao đổi khóa, đang kết nối …';

  @override
  String get connErrorAnswerInvalid => 'Lỗi: mã phản hồi không hợp lệ';

  @override
  String get connCreatingAnswer => 'Đang tạo phản hồi …';

  @override
  String get connAnswerReady => 'Mã phản hồi đã sẵn sàng. Hãy gửi lại.';

  @override
  String get connErrorInviteInvalid => 'Lỗi: mã mời không hợp lệ';

  @override
  String get codeCopied => 'Đã sao chép mã';

  @override
  String get connAbortedMismatch => 'Đã hủy kết nối – mã bảo mật không khớp.';

  @override
  String get connTitle => 'Kết nối trực tuyến (mã hóa)';

  @override
  String get connStartChess => 'BẮT ĐẦU CHƠI CỜ';

  @override
  String get fingerprintCompareTitle => 'So sánh mã bảo mật';

  @override
  String get fingerprintCompareBody =>
      'Hãy đọc mã này cho bạn của bạn – trực tiếp hoặc qua một kênh khác với kênh gửi mã mời. Chỉ khi cả hai bên thấy cùng một mã, kết nối mới an toàn trước kẻ trung gian (man-in-the-middle).';

  @override
  String get fingerprintNoMatch => 'KHÔNG khớp';

  @override
  String get fingerprintMatch => 'Khớp';

  @override
  String get connRoleIntro =>
      'Một người mời, người kia tham gia. Khóa đi kèm trong mã – từ lúc bắt tay, mọi thứ đều được mã hóa đầu cuối.';

  @override
  String get connInviteButton => 'Mời (tạo mã)';

  @override
  String get connJoinButton => 'Tham gia (nhập mã)';

  @override
  String get copyCode => 'Sao chép mã';

  @override
  String get connCodeNetworkInfo =>
      'Mã này còn chứa thông tin mạng (bao gồm địa chỉ IP cục bộ của thiết bị bạn) và dùng một máy chủ STUN công khai của Google (stun.l.google.com) để thiết lập kết nối – không chỉ có khóa. Chỉ chia sẻ mã với người bạn thật sự muốn chơi cùng.';

  @override
  String get connHostStep1 => '1. Gửi mã mời này cho bạn của bạn:';

  @override
  String get connHostStep2 => '2. Dán mã phản hồi của bạn bè vào đây:';

  @override
  String get connPasteAnswerHint => 'Dán mã phản hồi …';

  @override
  String get connConnectButton => 'Kết nối';

  @override
  String get connGuestStep1 => '1. Dán mã mời của bạn bè:';

  @override
  String get connPasteInviteHint => 'Dán mã mời …';

  @override
  String get connCreateAnswerButton => 'Tạo phản hồi';

  @override
  String get connGuestStep2 => '2. Gửi lại mã phản hồi này cho bạn của bạn:';

  @override
  String get connTestChat => 'Chat thử được mã hóa:';

  @override
  String get messageHint => 'Tin nhắn …';

  @override
  String get send => 'Gửi';

  @override
  String get connWireCiphertext =>
      'Đây là những gì THỰC SỰ đã đi qua đường truyền (bản mã):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'Mất kết nối: $reason.';
  }

  @override
  String get onlineOpponentResigned => 'Đối thủ đã xin thua – bạn thắng!';

  @override
  String get onlineConnectionLost => 'Mất kết nối với đối thủ.';

  @override
  String get onlineResignQuestion => 'Xin thua?';

  @override
  String get onlineResignConfirm =>
      'Bạn có thật sự muốn xin thua ván này không?';

  @override
  String get cancel => 'Hủy';

  @override
  String get onlineResign => 'Xin thua';

  @override
  String get onlineYouResigned => 'Bạn đã xin thua.';

  @override
  String get back => 'Quay lại';

  @override
  String get onlineCheckmateWin => 'Chiếu hết – bạn thắng!';

  @override
  String get onlineCheckmateLose => 'Chiếu hết – bạn thua.';

  @override
  String get onlineDrawResult => 'Hòa.';

  @override
  String get onlineStatusConnectionLost => 'Mất kết nối';

  @override
  String get onlineYourTurn => 'Lượt của bạn';

  @override
  String get onlineOpponentsTurn => 'Lượt đối thủ';

  @override
  String get onlineYourTurnCheck => 'Lượt của bạn  –  chiếu!';

  @override
  String get onlineOpponentsTurnCheck => 'Lượt đối thủ  –  chiếu!';

  @override
  String onlineTitle(String side) {
    return 'Cờ vua trực tuyến ($side)';
  }

  @override
  String get onlineRoomTooltip => 'Phòng riêng (tin nhắn & tệp)';

  @override
  String get onlineFooter =>
      'Ván cờ được mã hóa – mọi nước đi đều được mã hóa đầu cuối khi truyền đi.';

  @override
  String get lineErrorFlood => 'bên kia gửi quá nhiều cùng lúc';

  @override
  String get lineErrorUndecryptable => 'một tin nhắn không thể giải mã';

  @override
  String get lineErrorSendFailed => 'gửi thất bại';

  @override
  String get roomErrorEvicted => 'Đã xóa khỏi bộ nhớ (quá nhiều tệp)';

  @override
  String roomErrorMaxChars(int max) {
    return 'Tối đa $max ký tự.';
  }

  @override
  String get roomErrorNotSent => 'Chưa gửi';

  @override
  String get roomErrorMaxFileSize => 'Tối đa 100 MB mỗi tệp.';

  @override
  String get roomErrorTooManyTransfers =>
      'Đang có quá nhiều tệp được truyền – vui lòng đợi đến khi chúng đến nơi.';

  @override
  String get roomErrorTransferAborted => 'Đã hủy truyền';

  @override
  String get roomErrorCancelled => 'Đã hủy';

  @override
  String get roomErrorCancelledBySender => 'Người gửi đã hủy';

  @override
  String get roomErrorWrongOrder => 'Các phần sai thứ tự';

  @override
  String get roomErrorCorrupt => 'Dữ liệu bị hỏng';

  @override
  String get roomErrorWrongLength => 'Phần có độ dài sai';

  @override
  String get roomErrorTornOff => 'Truyền bị gián đoạn';

  @override
  String get roomErrorIncomplete => 'Tệp không đầy đủ';

  @override
  String get roomErrorChecksum => 'Sai tổng kiểm tra – đã bỏ tệp';

  @override
  String voiceFileName(String time) {
    return 'Tin-nhắn-thoại-$time';
  }

  @override
  String get roomFriend => 'Bạn bè';

  @override
  String get roomYou => 'Bạn';

  @override
  String get roomRecordingDiscarded => 'Đã bỏ bản ghi âm.';

  @override
  String get roomRecordingDiscardedOffline => 'Mất kết nối – đã bỏ bản ghi âm.';

  @override
  String get roomNoMicrophone =>
      'Không có micrô: vui lòng cho phép truy cập micrô (trình duyệt: biểu tượng ổ khóa cạnh địa chỉ).';

  @override
  String get roomRecordingTooShort =>
      'Bản ghi quá ngắn hoặc không đọc được – chưa gửi gì.';

  @override
  String get roomVoiceNotSent => 'Chưa gửi tin nhắn thoại.';

  @override
  String roomFileTooBig(String name) {
    return '$name: lớn hơn 100 MB – chưa gửi.';
  }

  @override
  String get roomFileNotSent => 'Chưa gửi tệp.';

  @override
  String get roomFileUnreadable => 'Không thể đọc tệp.';

  @override
  String get roomTitle => 'Phòng riêng';

  @override
  String get roomSubtitle => 'Mã hóa đầu cuối · không máy chủ';

  @override
  String get roomSaveFailed => 'Không thể lưu.';

  @override
  String get roomEmptyTitle => 'Chỉ hai bạn';

  @override
  String get roomEmptyBody =>
      'Tin nhắn, hình ảnh, ghi âm, PDF và video đi thẳng từ thiết bị đến thiết bị – được mã hóa, không máy chủ, không tài khoản. Không có gì được lưu ở đâu cả: khi hai bạn đóng phòng, lịch sử sẽ mất.';

  @override
  String get roomSendFileTooltip => 'Gửi tệp (ảnh, PDF, âm thanh, video …)';

  @override
  String get roomMessageHint => 'Tin nhắn';

  @override
  String get roomRecordVoiceTooltip => 'Ghi tin nhắn thoại';

  @override
  String get roomDiscardRecordingTooltip => 'Bỏ bản ghi âm';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'Đang ghi âm, $minutes phút $seconds giây';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'Còn $seconds giây';
  }

  @override
  String get roomRecordingRunning => 'Đang ghi âm …';

  @override
  String get roomSendVoiceTooltip => 'Gửi tin nhắn thoại';

  @override
  String roomFileSemantics(String name, String size) {
    return 'Tệp $name, $size';
  }

  @override
  String get roomDelivered => 'đã nhận';

  @override
  String get roomSent => 'đã gửi';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'Lưu';

  @override
  String get roomNoPreview =>
      'Không có bản xem trước (ảnh quá lớn hoặc định dạng không rõ) – hãy lưu để xem.';

  @override
  String get roomImageCannotShow => 'Không thể hiển thị ảnh ở đây';

  @override
  String get shareMessage =>
      'Honey Badger Chess – cờ vua đấu với máy, hai người trên một thiết bị, hoặc trực tuyến trực tiếp giữa các thiết bị, không cần tài khoản:';

  @override
  String get shareOpenFailed => 'Không mở được – vẫn có thể sao chép liên kết.';

  @override
  String get shareMenuUnavailable =>
      'Không có menu chia sẻ – vẫn có thể sao chép liên kết.';

  @override
  String get linkCopied => 'Đã sao chép liên kết';

  @override
  String get shareTitle => 'Chia sẻ Honey Badger Chess';

  @override
  String get shareIntro =>
      'Gửi ứng dụng cho bạn bè – hoặc để họ quét mã QR. Ứng dụng đã chọn chỉ mở khi bạn chạm.';

  @override
  String get shareMoreApps => 'Ứng dụng khác (menu chia sẻ)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok và Telegram không có liên kết chia sẻ riêng. Chúng chỉ xuất hiện trong menu chia sẻ nếu đã được cài trên thiết bị.';

  @override
  String get copyLink => 'Sao chép liên kết';

  @override
  String get shareQrHint =>
      'Quét bằng camera điện thoại để mở ứng dụng.\nMã QR được tạo trên thiết bị của bạn.';

  @override
  String qrCodeSemantics(String data) {
    return 'Mã QR: $data';
  }

  @override
  String get getOnPhoneTitle => 'Cài lên điện thoại';

  @override
  String get getOnPhoneHint =>
      'Ứng dụng Android hoặc dưới dạng ứng dụng trên iPhone';

  @override
  String get androidDownload => 'Tải ứng dụng Android';

  @override
  String get androidInstallHelp =>
      'Mở tệp, rồi chạm vào “Cài đặt”. Android sẽ hỏi một lần xem trình duyệt có được phép cài ứng dụng không – điều này là bình thường với ứng dụng ngoài Cửa hàng Play. Không tài khoản, không quảng cáo.';

  @override
  String get androidOld32bit => 'Điện thoại cũ (32-bit)? Dùng phiên bản này';

  @override
  String get allVersionsChecksums =>
      'Tất cả phiên bản + tổng kiểm tra (SHA-256)';

  @override
  String get iosHeading => 'iPhone & iPad';

  @override
  String get iosInstallHelp =>
      'Mở trang này trong Safari → biểu tượng Chia sẻ (hình vuông có mũi tên) → “Thêm vào MH chính”. Sau đó ứng dụng sẽ khởi động như một ứng dụng bình thường, không có thanh địa chỉ.';

  @override
  String get noDownloadHeading => 'Không cần tải (mọi điện thoại)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: menu ⋮ → “Cài đặt ứng dụng” hoặc “Thêm vào màn hình chính”.';

  @override
  String get laptopToPhoneHeading => 'Từ laptop sang điện thoại';

  @override
  String get scanWithCamera => 'Quét bằng camera điện thoại:';

  @override
  String qrToAppAddress(String url) {
    return 'Mã QR cho địa chỉ ứng dụng $url';
  }

  @override
  String get legalTitle => 'Pháp lý';

  @override
  String get legalPrivacy => 'Chính sách quyền riêng tư';

  @override
  String get legalImprint => 'Thông tin nhà cung cấp (Impressum)';

  @override
  String get legalLicenses => 'Giấy phép nguồn mở';

  @override
  String get legalGermanBinding =>
      'Văn bản này chỉ có bằng tiếng Đức. Bản tiếng Đức có giá trị pháp lý.';

  @override
  String get languageTitle => 'Ngôn ngữ';

  @override
  String get languageDevice => 'Ngôn ngữ thiết bị';

  @override
  String get languageSearchHint => 'Tìm ngôn ngữ …';

  @override
  String get languageNoMatch => 'Không tìm thấy ngôn ngữ';

  @override
  String get supportTitle => 'Ủng hộ Honey Badger Chess';

  @override
  String get supportBody =>
      'Ứng dụng miễn phí và không có quảng cáo. Ván đấu trực tuyến chạy trực tiếp giữa các thiết bị. Nếu bạn vẫn muốn để lại chút gì đó, bạn có thể tự nguyện quyên góp qua PayPal:';

  @override
  String get copyFailedSelectLink =>
      'Không thể sao chép – vui lòng chọn liên kết';

  @override
  String get startVsBadger => 'Đấu với Lửng';

  @override
  String get startVsBadgerHint => 'Đấu với máy · 3 cấp độ';

  @override
  String get startTwoPlayers => 'Hai người chơi';

  @override
  String get startTwoPlayersHint => 'Một thiết bị, đi luân phiên';

  @override
  String get startOnline => 'Online – trực tiếp';

  @override
  String get startOnlineHint =>
      'Không máy chủ, không tài khoản, mã hóa đầu cuối';

  @override
  String get startCipherHint => 'Giấu văn bản thành ván cờ';

  @override
  String get startShare => 'Chia sẻ';

  @override
  String get startSupport => 'Ủng hộ';

  @override
  String get themeDark => 'Tối';

  @override
  String get themeLight => 'Sáng';

  @override
  String get soundOn => 'Bật âm';

  @override
  String get soundOff => 'Tắt âm';

  @override
  String get startTagline => 'Cờ vua có răng. Trực tiếp giữa hai thiết bị.';

  @override
  String get logoSemantics => 'Logo: lửng mật trước quân mã cờ vua';

  @override
  String updateTitel(String version) {
    return 'Đã có phiên bản mới $version';
  }

  @override
  String get updateText =>
      'Trình duyệt sẽ tải tệp xuống. Sau đó mở tệp và chạm vào “Cài đặt”.';

  @override
  String get updateJetzt => 'Cập nhật ngay';

  @override
  String get updateSpaeter => 'Để sau';

  @override
  String get onlineWaitingPeer => 'Đang chờ ứng dụng của đối phương …';

  @override
  String get onlineStatusUpdateBoth => 'Cả hai hãy cập nhật ứng dụng';

  @override
  String get onlineUpdateBothTitle => 'Phiên bản ứng dụng khác nhau';

  @override
  String get onlineUpdateBothBody =>
      'Ứng dụng bên kia có phiên bản cũ hơn hoặc mới hơn. Để tránh nước đi sai, ván cờ sẽ không bắt đầu. Cả hai hãy cập nhật ứng dụng rồi kết nối lại.';

  @override
  String get onlineDesync =>
      'Hai bàn cờ không còn khớp nhau. Ván cờ đã kết thúc để tránh nước đi sai.';

  @override
  String get onlineMoreActions => 'Thao tác khác';

  @override
  String get onlineOfferDraw => 'Đề nghị hòa';

  @override
  String get onlineDrawOfferPending => 'Đã đề nghị hòa – đang chờ trả lời …';

  @override
  String get onlineDrawOfferTitle => 'Lời đề nghị hòa';

  @override
  String get onlineDrawOfferBody => 'Đối phương đề nghị hòa. Chấp nhận?';

  @override
  String get onlineAccept => 'Chấp nhận';

  @override
  String get onlineDecline => 'Từ chối';

  @override
  String get onlineDrawAgreed => 'Hai bên đồng ý hòa.';

  @override
  String get onlineDrawDeclined => 'Lời đề nghị hòa của bạn đã bị từ chối.';

  @override
  String get onlineRequestUndo => 'Xin đi lại';

  @override
  String get onlineUndoPending => 'Đã xin đi lại – đang chờ trả lời …';

  @override
  String get onlineUndoRequestTitle => 'Yêu cầu đi lại';

  @override
  String get onlineUndoRequestBody =>
      'Đối phương muốn đi lại nước vừa rồi của mình. Bạn đồng ý không?';

  @override
  String get onlineUndoDone => 'Đã đi lại nước cờ.';

  @override
  String get onlineUndoDeclined => 'Yêu cầu đi lại của bạn đã bị từ chối.';

  @override
  String get onlineOfferExpired => 'Lời đề nghị không còn hiệu lực.';

  @override
  String get promotionTitle => 'Phong cấp thành …';

  @override
  String get aiColorChoice => 'Chọn màu';

  @override
  String get aiColorWhite => 'Cầm quân Trắng';

  @override
  String get aiColorBlack => 'Cầm quân Đen';

  @override
  String get aiColorRandom => 'Màu ngẫu nhiên';

  @override
  String gameYouPlayBlack(String level) {
    return 'Bạn cầm quân Đen (bên dưới) · Cấp độ: $level';
  }

  @override
  String get shareCode => 'Chia sẻ mã';

  @override
  String announceMove(String piece, String square) {
    return '$piece đến $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece ăn quân ở $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: nhập thành ngắn';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: nhập thành dài';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, phong cấp thành $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. Chiếu!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. Chiếu hết.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. Hết nước đi (pat) – hòa.';
  }

  @override
  String get connHelpTitle => 'Cách kết nối';

  @override
  String get connHelpStep1 =>
      '1. Một người mời và gửi mã mời của mình cho người kia, ví dụ qua Chia sẻ hoặc Sao chép.';

  @override
  String get connHelpStep2 =>
      '2. Người kia tham gia, dán mã và gửi lại mã phản hồi.';

  @override
  String get connHelpStep3 => '3. Người mời dán mã phản hồi và kết nối.';

  @override
  String get connHelpStep4 =>
      '4. Cả hai so sánh mã bảo mật, tốt nhất qua điện thoại hoặc gặp trực tiếp. Chỉ xác nhận khi mã giống nhau.';

  @override
  String get connHelpNetwork =>
      'Nên biết: Để thiết lập kết nối, ứng dụng dùng dịch vụ STUN của Google. Dịch vụ này thấy địa chỉ IP của các bạn, nhưng không thấy nước đi hay tin nhắn. Ở một số mạng (ví dụ mạng công ty hoặc mạng di động) sẽ không kết nối được; khi đó dùng mạng khác thường giúp ích, chẳng hạn Wi-Fi thay cho dữ liệu di động.';

  @override
  String get close => 'Đóng';
}
