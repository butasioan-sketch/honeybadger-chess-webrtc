// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get onboardingSkip => 'ข้าม';

  @override
  String get onboardingNext => 'ถัดไป';

  @override
  String get onboardingStart => 'เริ่มเลย';

  @override
  String get onboarding1Title => 'หมากรุกที่กัดไม่ปล่อย';

  @override
  String get onboarding1Body =>
      'เล่นกับแบดเจอร์ (คอมพิวเตอร์) หรือเล่นสองคนบนเครื่องเดียว – มุมมองแบนจากด้านบนหรือมุมมองบนโต๊ะ';

  @override
  String get onboarding2Title => 'ตรงจากเครื่องถึงเครื่อง';

  @override
  String get onboarding2Body =>
      'เกมออนไลน์และห้องส่วนตัวทำงานโดยตรงระหว่างสองเครื่อง (WebRTC เข้ารหัสแบบต้นทางถึงปลายทาง) – ไม่มีเซิร์ฟเวอร์ ไม่ต้องมีบัญชี คุณแลกเปลี่ยนรหัสกันและยืนยันรหัสความปลอดภัยสั้นๆ หลังจากนั้น การเดิน ข้อความ รูปภาพ PDF เสียง และวิดีโอจะส่งกันเฉพาะระหว่างคุณสองคนเท่านั้น';

  @override
  String get onboarding3Title => 'ข้อความลับในเกมหมากรุก';

  @override
  String get onboarding3Body =>
      'ข้อความสามารถเปลี่ยนเป็นเกมหมากรุกธรรมดาทั่วไปได้ด้วยรหัสผ่าน – ตาเดินคือข้อความ นี่ก็ไม่ใช่แอปส่งข้อความเช่นกัน: คุณต้องส่งลำดับตาเดินต่อให้อีกฝ่ายเอง';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => 'ฝ่ายขาว';

  @override
  String get sideBlack => 'ฝ่ายดำ';

  @override
  String get newGame => 'เกมใหม่';

  @override
  String get backToMenu => 'กลับไปที่เมนู';

  @override
  String get gameOverTitle => 'จบเกม';

  @override
  String checkmateWins(String winner) {
    return 'รุกฆาต! $winnerชนะ';
  }

  @override
  String get resultStalemate => 'อับ – เสมอ';

  @override
  String get resultThreefold => 'เสมอเพราะตำแหน่งซ้ำสามครั้ง';

  @override
  String get resultInsufficientMaterial => 'เสมอ – หมากไม่พอรุกฆาต';

  @override
  String get resultDraw => 'เสมอ';

  @override
  String get statusCheckmate => 'รุกฆาต';

  @override
  String get statusDraw => 'เสมอ';

  @override
  String get statusComputerThinking => 'คอมพิวเตอร์กำลังคิด …';

  @override
  String statusToMove(String side) {
    return 'ตาของ$side';
  }

  @override
  String statusToMoveCheck(String side) {
    return 'ตาของ$side  –  รุก!';
  }

  @override
  String get boardViewTop => 'มุมมองด้านบน';

  @override
  String get boardViewTable => 'มุมมองบนโต๊ะ';

  @override
  String get undoMove => 'ย้อนตาเดิน';

  @override
  String get difficulty => 'ระดับความยาก';

  @override
  String get difficultyEasy => 'ง่าย';

  @override
  String get difficultyMedium => 'ปานกลาง';

  @override
  String get difficultyHard => 'ยาก';

  @override
  String gameYouPlayWhite(String level) {
    return 'คุณเล่นฝ่ายขาว (ด้านล่าง) · ระดับ: $level';
  }

  @override
  String get gameLocalTwoPlayer => 'เล่นสองคนบนเครื่องเดียว';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'คิงขาว',
      'queen': 'ควีนขาว',
      'rook': 'เรือขาว',
      'bishop': 'บิชอปขาว',
      'knight': 'ม้าขาว',
      'pawn': 'เบี้ยขาว',
      'other': 'หมากขาว',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': 'คิงดำ',
      'queen': 'ควีนดำ',
      'rook': 'เรือดำ',
      'bishop': 'บิชอปดำ',
      'knight': 'ม้าดำ',
      'pawn': 'เบี้ยดำ',
      'other': 'หมากดำ',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => 'ว่าง';

  @override
  String get squareSelected => 'เลือกแล้ว';

  @override
  String get squareMovePossible => 'เดินได้';

  @override
  String get squareCapturePossible => 'กินได้';

  @override
  String get squareLastMove => 'ตาเดินล่าสุด';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => 'หมุนกระดานไปทางซ้าย';

  @override
  String get boardRotateReset => 'ตั้งกระดานให้ตรง';

  @override
  String get boardRotateRight => 'หมุนกระดานไปทางขวา';

  @override
  String get cipherTitle => 'ข้อความลับ';

  @override
  String get cipherHelpTooltip => 'นี่คืออะไร?';

  @override
  String get cipherTabEncode => 'เข้ารหัส';

  @override
  String get cipherTabDecode => 'ถอดรหัส';

  @override
  String get cipherHelpTitle => 'ตาเดินคือข้อความ';

  @override
  String get cipherHelpBody1 =>
      'นี่ไม่ใช่แอปส่งข้อความ ไม่มีเซิร์ฟเวอร์ ไม่มีการจัดส่ง ไม่มีรายชื่อติดต่อ – มีเพียงลำดับตาเดินที่คุณคัดลอกเองแล้วส่งให้อีกคนด้วยวิธีใดก็ได้ (แชท อีเมล กระดาษโน้ต หรืออะไรก็ได้ตามสะดวก) ใครที่เห็นลำดับตาเดินโดยไม่รู้รหัสผ่าน จะเห็นเพียงเกมหมากรุกธรรมดาเท่านั้น';

  @override
  String get cipherHelpBody2 =>
      'ข้อความสั้น (ประมาณไม่เกิน ~200 ตัวอักษร) เชื่อถือได้มากที่สุด – สำหรับข้อความที่ยาวกว่า เส้นทางสุ่มบนกระดานอาจจบก่อนกำหนดด้วยรุกฆาต/อับ แล้วระบบจะลองใหม่โดยอัตโนมัติ';

  @override
  String get cipherHelpWarning =>
      'รหัสผ่านหาย = ข้อความหายไปตลอดกาล ไม่มีการกู้คืน และไม่มีตัวเลือก “ลืมรหัสผ่าน”';

  @override
  String cipherPasswordTooShort(int min) {
    return 'รหัสผ่านสั้นเกินไป (อย่างน้อย $min ตัวอักษร)';
  }

  @override
  String get cipherMovesCopied => 'คัดลอกตาเดินแล้ว';

  @override
  String get cipherEncodeIntro =>
      'เข้ารหัสข้อความด้วยรหัสผ่าน – ผลลัพธ์จะดูเหมือนเกมหมากรุกธรรมดา ข้อความสั้น (ประมาณไม่เกิน ~200 ตัวอักษร) ใช้งานได้เสถียรที่สุด: สำหรับข้อความที่ยาวกว่า เส้นทางสุ่มบนกระดานอาจจบก่อนกำหนดด้วยรุกฆาต/อับ';

  @override
  String get cipherMessageLabel => 'ข้อความ';

  @override
  String get passwordLabel => 'รหัสผ่าน';

  @override
  String get cipherEncodeButton => 'เข้ารหัสและแสดงเป็นเกมหมากรุก';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ครึ่งตา',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => 'คัดลอกตาเดิน';

  @override
  String get cipherPlayback => 'เล่นย้อน:';

  @override
  String cipherLengthOk(int length) {
    return '$length ตัวอักษร – อยู่ในช่วงที่เชื่อถือได้';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length ตัวอักษร – อาจใช้ได้ แต่มีโอกาสต้องลองใหม่มากขึ้น';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length ตัวอักษร – เกินช่วงที่แนะนำไปมาก';
  }

  @override
  String get cipherNoValidMoves => 'ไม่พบตาเดินที่ถูกต้องในข้อมูลที่ป้อน';

  @override
  String get cipherDecodeIntro =>
      'วางลำดับตาเดิน (จากแท็บเข้ารหัส) และรหัสผ่าน เพื่อรับข้อความกลับคืน';

  @override
  String get cipherPasteMovesLabel => 'วางตาเดิน';

  @override
  String get cipherDecodeButton => 'ถอดรหัสข้อความ';

  @override
  String get cipherDecodedMessage => 'ข้อความที่ถอดรหัสแล้ว:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return 'ตาที่ $ply / $total';
  }

  @override
  String get cipherPause => 'หยุดชั่วคราว';

  @override
  String get cipherPlay => 'เล่น';

  @override
  String get cipherStopReset => 'หยุดและรีเซ็ต';

  @override
  String get cipherSpeedFast => 'เร็ว';

  @override
  String get cipherSpeedNormal => 'ปกติ';

  @override
  String cipherErrorTooLong(int limit) {
    return 'ข้อความยาวเกินไปสำหรับรหัสลับแบบภาพ (จำกัด: $limit ครึ่งตา) โปรดใช้ข้อความที่สั้นลงหรือรหัสผ่านที่สั้นลง';
  }

  @override
  String get cipherErrorTerminal =>
      'รหัสลับเข้าสู่ตำแหน่งจบเกม (รุกฆาต/อับ) ระหว่างการเข้ารหัส โปรดเปลี่ยนข้อความหรือรหัสผ่าน';

  @override
  String cipherErrorInvalidMove(String move) {
    return 'ตาเดินไม่ถูกต้องหรือเป็นไปไม่ได้ ณ จุดนี้ในลำดับ: “$move”';
  }

  @override
  String get cipherErrorUnknown => 'เกิดข้อผิดพลาดที่ไม่รู้จักขณะเข้ารหัส';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'ตาเดินมากเกินไปสำหรับรหัสลับแบบภาพ (จำกัด: $limit ครึ่งตา)';
  }

  @override
  String get cipherErrorNoHeader =>
      'ไม่ใช่ลำดับตาเดินรหัสลับที่ถูกต้อง (ส่วนหัวหายไปหรือผิด)';

  @override
  String get cipherErrorCorrupt =>
      'ข้อมูลรหัสลับเสียหาย (ความยาวไม่ตรงกับส่วนหัว)';

  @override
  String get cipherErrorWrongPassword => 'รหัสผ่านไม่ถูกต้องหรือข้อมูลเสียหาย';

  @override
  String get connNotConnected => 'ยังไม่ได้เชื่อมต่อ';

  @override
  String get connDisconnected => 'การเชื่อมต่อขาดหาย';

  @override
  String connChatFriend(String text) {
    return 'เพื่อน:  $text';
  }

  @override
  String connChatMe(String text) {
    return 'ฉัน:  $text';
  }

  @override
  String get connNotDecryptable => '[ถอดรหัสไม่ได้]';

  @override
  String get connConnectedE2e => 'เชื่อมต่อแล้วและเข้ารหัสแบบต้นทางถึงปลายทาง';

  @override
  String get connConnectedNoKey => 'เชื่อมต่อแล้ว (ไม่มีกุญแจ!)';

  @override
  String get connCreatingInvite => 'กำลังสร้างคำเชิญ …';

  @override
  String get connInviteReady => 'รหัสคำเชิญพร้อมแล้ว ส่งให้เพื่อนของคุณ';

  @override
  String get connConnecting => 'กำลังเชื่อมต่อ …';

  @override
  String get connKeysExchanged => 'แลกเปลี่ยนกุญแจแล้ว กำลังเชื่อมต่อ …';

  @override
  String get connErrorAnswerInvalid => 'ข้อผิดพลาด: รหัสตอบกลับไม่ถูกต้อง';

  @override
  String get connCreatingAnswer => 'กำลังสร้างการตอบกลับ …';

  @override
  String get connAnswerReady => 'รหัสตอบกลับพร้อมแล้ว ส่งกลับไปได้เลย';

  @override
  String get connErrorInviteInvalid => 'ข้อผิดพลาด: รหัสคำเชิญไม่ถูกต้อง';

  @override
  String get codeCopied => 'คัดลอกรหัสแล้ว';

  @override
  String get connAbortedMismatch =>
      'ยกเลิกการเชื่อมต่อแล้ว – รหัสความปลอดภัยไม่ตรงกัน';

  @override
  String get connTitle => 'เชื่อมต่อออนไลน์ (เข้ารหัส)';

  @override
  String get connStartChess => 'เริ่มเล่นหมากรุก';

  @override
  String get fingerprintCompareTitle => 'เปรียบเทียบรหัสความปลอดภัย';

  @override
  String get fingerprintCompareBody =>
      'อ่านรหัสนี้ให้เพื่อนฟัง – ต่อหน้าหรือผ่านช่องทางอื่นที่ไม่ใช่ช่องทางที่ส่งรหัสคำเชิญ การเชื่อมต่อจะปลอดภัยจากการโจมตีแบบคนกลางก็ต่อเมื่อทั้งสองฝ่ายเห็นรหัสเดียวกันเท่านั้น';

  @override
  String get fingerprintNoMatch => 'ไม่ตรงกัน';

  @override
  String get fingerprintMatch => 'ตรงกัน';

  @override
  String get connRoleIntro =>
      'คนหนึ่งเชิญ อีกคนเข้าร่วม กุญแจเดินทางไปพร้อมกับรหัส – ตั้งแต่การแฮนด์เชคเป็นต้นไป ทุกอย่างเข้ารหัสแบบต้นทางถึงปลายทาง';

  @override
  String get connInviteButton => 'เชิญ (สร้างรหัส)';

  @override
  String get connJoinButton => 'เข้าร่วม (ใส่รหัส)';

  @override
  String get copyCode => 'คัดลอกรหัส';

  @override
  String get connCodeNetworkInfo =>
      'รหัสนี้ไม่ได้มีแค่กุญแจ แต่ยังมีข้อมูลเครือข่าย (รวมถึงที่อยู่ IP ภายในของอุปกรณ์คุณ) และใช้เซิร์ฟเวอร์ STUN สาธารณะของ Google (stun.l.google.com) เพื่อตั้งค่าการเชื่อมต่อ แชร์เฉพาะกับคนที่คุณอยากเล่นด้วยจริงๆ เท่านั้น';

  @override
  String get connHostStep1 => '1. ส่งรหัสคำเชิญนี้ให้เพื่อนของคุณ:';

  @override
  String get connHostStep2 => '2. วางรหัสตอบกลับของเพื่อนที่นี่:';

  @override
  String get connPasteAnswerHint => 'วางรหัสตอบกลับ …';

  @override
  String get connConnectButton => 'เชื่อมต่อ';

  @override
  String get connGuestStep1 => '1. วางรหัสคำเชิญของเพื่อน:';

  @override
  String get connPasteInviteHint => 'วางรหัสคำเชิญ …';

  @override
  String get connCreateAnswerButton => 'สร้างการตอบกลับ';

  @override
  String get connGuestStep2 => '2. ส่งรหัสตอบกลับนี้กลับไปให้เพื่อน:';

  @override
  String get connTestChat => 'แชททดสอบแบบเข้ารหัส:';

  @override
  String get messageHint => 'ข้อความ …';

  @override
  String get send => 'ส่ง';

  @override
  String get connWireCiphertext =>
      'นี่คือสิ่งที่ถูกส่งผ่านสายจริงๆ (ข้อความเข้ารหัส):';

  @override
  String onlineDisconnectedReason(String reason) {
    return 'การเชื่อมต่อขาดหาย: $reason';
  }

  @override
  String get onlineOpponentResigned => 'คู่แข่งยอมแพ้ – คุณชนะ!';

  @override
  String get onlineConnectionLost => 'การเชื่อมต่อกับคู่แข่งขาดหาย';

  @override
  String get onlineResignQuestion => 'ยอมแพ้?';

  @override
  String get onlineResignConfirm => 'คุณต้องการยอมแพ้ในเกมนี้จริงหรือ?';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get onlineResign => 'ยอมแพ้';

  @override
  String get onlineYouResigned => 'คุณยอมแพ้แล้ว';

  @override
  String get back => 'กลับ';

  @override
  String get onlineCheckmateWin => 'รุกฆาต – คุณชนะ!';

  @override
  String get onlineCheckmateLose => 'รุกฆาต – คุณแพ้';

  @override
  String get onlineDrawResult => 'เสมอ';

  @override
  String get onlineStatusConnectionLost => 'การเชื่อมต่อขาดหาย';

  @override
  String get onlineYourTurn => 'ตาของคุณ';

  @override
  String get onlineOpponentsTurn => 'ตาของคู่แข่ง';

  @override
  String get onlineYourTurnCheck => 'ตาของคุณ  –  รุก!';

  @override
  String get onlineOpponentsTurnCheck => 'ตาของคู่แข่ง  –  รุก!';

  @override
  String onlineTitle(String side) {
    return 'หมากรุกออนไลน์ ($side)';
  }

  @override
  String get onlineRoomTooltip => 'ห้องส่วนตัว (ข้อความและไฟล์)';

  @override
  String get onlineFooter =>
      'เกมที่เข้ารหัส – ทุกตาเดินถูกส่งแบบเข้ารหัสต้นทางถึงปลายทาง';

  @override
  String get lineErrorFlood => 'อีกฝ่ายส่งข้อมูลมากเกินไปในคราวเดียว';

  @override
  String get lineErrorUndecryptable => 'มีข้อความที่ถอดรหัสไม่ได้';

  @override
  String get lineErrorSendFailed => 'ส่งไม่สำเร็จ';

  @override
  String get roomErrorEvicted => 'ลบออกจากหน่วยความจำแล้ว (ไฟล์มากเกินไป)';

  @override
  String roomErrorMaxChars(int max) {
    return 'ไม่เกิน $max ตัวอักษร';
  }

  @override
  String get roomErrorNotSent => 'ยังไม่ได้ส่ง';

  @override
  String get roomErrorMaxFileSize => 'ไม่เกิน 100 MB ต่อไฟล์';

  @override
  String get roomErrorTooManyTransfers =>
      'ขณะนี้มีไฟล์กำลังส่งอยู่มากเกินไป – โปรดรอจนกว่าจะส่งถึง';

  @override
  String get roomErrorTransferAborted => 'การส่งถูกยกเลิก';

  @override
  String get roomErrorCancelled => 'ยกเลิกแล้ว';

  @override
  String get roomErrorCancelledBySender => 'ผู้ส่งยกเลิกแล้ว';

  @override
  String get roomErrorWrongOrder => 'ชิ้นส่วนเรียงลำดับผิด';

  @override
  String get roomErrorCorrupt => 'ข้อมูลเสียหาย';

  @override
  String get roomErrorWrongLength => 'ชิ้นส่วนมีความยาวไม่ถูกต้อง';

  @override
  String get roomErrorTornOff => 'การส่งถูกขัดจังหวะ';

  @override
  String get roomErrorIncomplete => 'ไฟล์ไม่สมบูรณ์';

  @override
  String get roomErrorChecksum => 'checksum ไม่ถูกต้อง – ทิ้งไฟล์แล้ว';

  @override
  String voiceFileName(String time) {
    return 'ข้อความเสียง-$time';
  }

  @override
  String get roomFriend => 'เพื่อน';

  @override
  String get roomYou => 'คุณ';

  @override
  String get roomRecordingDiscarded => 'ทิ้งการบันทึกแล้ว';

  @override
  String get roomRecordingDiscardedOffline =>
      'การเชื่อมต่อหายไป – ทิ้งการบันทึกแล้ว';

  @override
  String get roomNoMicrophone =>
      'ไม่มีไมโครโฟน: โปรดอนุญาตให้เข้าถึงไมโครโฟน (เบราว์เซอร์: ไอคอนแม่กุญแจข้างที่อยู่)';

  @override
  String get roomRecordingTooShort =>
      'การบันทึกสั้นเกินไปหรืออ่านไม่ได้ – ไม่ได้ส่งอะไร';

  @override
  String get roomVoiceNotSent => 'ไม่ได้ส่งข้อความเสียง';

  @override
  String roomFileTooBig(String name) {
    return '$name: ใหญ่กว่า 100 MB – ไม่ได้ส่ง';
  }

  @override
  String get roomFileNotSent => 'ไม่ได้ส่งไฟล์';

  @override
  String get roomFileUnreadable => 'อ่านไฟล์ไม่ได้';

  @override
  String get roomTitle => 'ห้องส่วนตัว';

  @override
  String get roomSubtitle => 'เข้ารหัสต้นทางถึงปลายทาง · ไม่มีเซิร์ฟเวอร์';

  @override
  String get roomSaveFailed => 'บันทึกไม่ได้';

  @override
  String get roomEmptyTitle => 'มีแค่คุณสองคน';

  @override
  String get roomEmptyBody =>
      'ข้อความ รูปภาพ เสียงบันทึก PDF และวิดีโอ ส่งตรงจากเครื่องถึงเครื่อง – เข้ารหัส ไม่มีเซิร์ฟเวอร์ ไม่ต้องมีบัญชี ไม่มีอะไรถูกเก็บไว้ที่ไหนเลย: เมื่อคุณปิดห้อง ประวัติก็หายไป';

  @override
  String get roomSendFileTooltip => 'ส่งไฟล์ (รูปภาพ, PDF, เสียง, วิดีโอ …)';

  @override
  String get roomMessageHint => 'ข้อความ';

  @override
  String get roomRecordVoiceTooltip => 'บันทึกข้อความเสียง';

  @override
  String get roomDiscardRecordingTooltip => 'ทิ้งการบันทึก';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return 'กำลังบันทึก $minutes นาที $seconds วินาที';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return 'เหลือ $seconds วิ';
  }

  @override
  String get roomRecordingRunning => 'กำลังบันทึก …';

  @override
  String get roomSendVoiceTooltip => 'ส่งข้อความเสียง';

  @override
  String roomFileSemantics(String name, String size) {
    return 'ไฟล์ $name, $size';
  }

  @override
  String get roomDelivered => 'ส่งถึงแล้ว';

  @override
  String get roomSent => 'ส่งแล้ว';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => 'บันทึก';

  @override
  String get roomNoPreview =>
      'ไม่มีตัวอย่าง (รูปใหญ่เกินไปหรือไม่รู้จักรูปแบบ) – บันทึกเพื่อดู';

  @override
  String get roomImageCannotShow => 'ไม่สามารถแสดงรูปภาพที่นี่ได้';

  @override
  String get shareMessage =>
      'Honey Badger Chess – หมากรุกเล่นกับคอมพิวเตอร์ เล่นสองคนบนเครื่องเดียว หรือออนไลน์ตรงจากเครื่องถึงเครื่อง ไม่ต้องมีบัญชี:';

  @override
  String get shareOpenFailed => 'เปิดไม่ได้ – คัดลอกลิงก์ได้';

  @override
  String get shareMenuUnavailable => 'ไม่มีเมนูแชร์ – คัดลอกลิงก์ได้';

  @override
  String get linkCopied => 'คัดลอกลิงก์แล้ว';

  @override
  String get shareTitle => 'แชร์ Honey Badger Chess';

  @override
  String get shareIntro =>
      'ส่งแอปให้เพื่อน – หรือให้เพื่อนสแกนคิวอาร์โค้ด แอปที่เลือกจะเปิดขึ้นเมื่อคุณแตะเท่านั้น';

  @override
  String get shareMoreApps => 'แอปอื่นๆ (เมนูแชร์)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok และ Telegram ไม่มีลิงก์แชร์ของตัวเอง แอปเหล่านี้จะปรากฏในเมนูแชร์เฉพาะเมื่อติดตั้งไว้ในอุปกรณ์';

  @override
  String get copyLink => 'คัดลอกลิงก์';

  @override
  String get shareQrHint =>
      'สแกนด้วยกล้องโทรศัพท์เพื่อเปิดแอป\nคิวอาร์โค้ดสร้างขึ้นบนอุปกรณ์ของคุณ';

  @override
  String qrCodeSemantics(String data) {
    return 'คิวอาร์โค้ด: $data';
  }

  @override
  String get getOnPhoneTitle => 'ใช้บนโทรศัพท์';

  @override
  String get getOnPhoneHint => 'แอป Android หรือเป็นแอปบน iPhone';

  @override
  String get androidDownload => 'ดาวน์โหลดแอป Android';

  @override
  String get androidInstallHelp =>
      'เปิดไฟล์ แล้วแตะ “ติดตั้ง” Android จะถามหนึ่งครั้งว่าอนุญาตให้เบราว์เซอร์ติดตั้งแอปหรือไม่ – เป็นเรื่องปกติสำหรับแอปจากนอก Play Store ไม่ต้องมีบัญชี ไม่มีโฆษณา';

  @override
  String get androidOld32bit => 'โทรศัพท์รุ่นเก่า (32 บิต)? ใช้เวอร์ชันนี้';

  @override
  String get allVersionsChecksums => 'ทุกเวอร์ชัน + checksum (SHA-256)';

  @override
  String get iosHeading => 'iPhone และ iPad';

  @override
  String get iosInstallHelp =>
      'เปิดหน้านี้ใน Safari → ไอคอนแชร์ (สี่เหลี่ยมมีลูกศร) → “เพิ่มไปยังหน้าจอโฮม” จากนั้นแอปจะเปิดเหมือนแอปทั่วไป โดยไม่มีแถบที่อยู่';

  @override
  String get noDownloadHeading => 'ไม่ต้องดาวน์โหลด (โทรศัพท์ทุกรุ่น)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: เมนู ⋮ → “ติดตั้งแอป” หรือ “เพิ่มลงในหน้าจอหลัก”';

  @override
  String get laptopToPhoneHeading => 'จากแล็ปท็อปไปยังโทรศัพท์';

  @override
  String get scanWithCamera => 'สแกนด้วยกล้องโทรศัพท์:';

  @override
  String qrToAppAddress(String url) {
    return 'คิวอาร์โค้ดสำหรับที่อยู่แอป $url';
  }

  @override
  String get legalTitle => 'กฎหมาย';

  @override
  String get legalPrivacy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get legalImprint => 'ข้อมูลผู้ให้บริการ (Impressum)';

  @override
  String get legalLicenses => 'สัญญาอนุญาตโอเพนซอร์ส';

  @override
  String get legalGermanBinding =>
      'ข้อความนี้มีเฉพาะภาษาเยอรมันเท่านั้น ฉบับภาษาเยอรมันมีผลผูกพันทางกฎหมาย';

  @override
  String get languageTitle => 'ภาษา';

  @override
  String get languageDevice => 'ภาษาของอุปกรณ์';

  @override
  String get languageSearchHint => 'ค้นหาภาษา …';

  @override
  String get languageNoMatch => 'ไม่พบภาษา';

  @override
  String get supportTitle => 'สนับสนุน Honey Badger Chess';

  @override
  String get supportBody =>
      'แอปนี้ใช้ฟรีและไม่มีโฆษณา เกมออนไลน์เล่นโดยตรงระหว่างอุปกรณ์ หากคุณยังอยากมอบอะไรไว้ สามารถบริจาคโดยสมัครใจผ่าน PayPal ได้:';

  @override
  String get copyFailedSelectLink => 'คัดลอกไม่ได้ – โปรดเลือกลิงก์';

  @override
  String get startVsBadger => 'เล่นกับแบดเจอร์';

  @override
  String get startVsBadgerHint => 'เล่นกับคอมพิวเตอร์ · 3 ระดับ';

  @override
  String get startTwoPlayers => 'สองผู้เล่น';

  @override
  String get startTwoPlayersHint => 'เครื่องเดียว ผลัดกันเดิน';

  @override
  String get startOnline => 'ออนไลน์ – ตรง';

  @override
  String get startOnlineHint =>
      'ไม่มีเซิร์ฟเวอร์และบัญชี เข้ารหัสต้นทางถึงปลายทาง';

  @override
  String get startCipherHint => 'ซ่อนข้อความเป็นเกมหมากรุก';

  @override
  String get startShare => 'แชร์';

  @override
  String get startSupport => 'สนับสนุน';

  @override
  String get themeDark => 'มืด';

  @override
  String get themeLight => 'สว่าง';

  @override
  String get soundOn => 'เปิดเสียง';

  @override
  String get soundOff => 'ปิดเสียง';

  @override
  String get startTagline => 'หมากรุกที่กัดไม่ปล่อย ตรงจากเครื่องถึงเครื่อง';

  @override
  String get logoSemantics => 'โลโก้: ฮันนีแบดเจอร์หน้าม้าหมากรุก';

  @override
  String updateTitel(String version) {
    return 'มีเวอร์ชันใหม่ $version';
  }

  @override
  String get updateText =>
      'เบราว์เซอร์จะดาวน์โหลดไฟล์ จากนั้นเปิดไฟล์แล้วแตะ “ติดตั้ง”';

  @override
  String get updateJetzt => 'อัปเดตเลย';

  @override
  String get updateSpaeter => 'ไว้ทีหลัง';

  @override
  String get onlineWaitingPeer => 'กำลังรอแอปของอีกฝ่าย …';

  @override
  String get onlineStatusUpdateBoth => 'กรุณาอัปเดตแอปทั้งสองฝ่าย';

  @override
  String get onlineUpdateBothTitle => 'เวอร์ชันแอปไม่ตรงกัน';

  @override
  String get onlineUpdateBothBody =>
      'แอปของอีกฝ่ายเป็นเวอร์ชันที่เก่ากว่าหรือใหม่กว่า เพื่อไม่ให้เกิดการเดินที่ผิดพลาด จึงจะไม่เริ่มเล่น กรุณาอัปเดตแอปทั้งสองฝ่ายแล้วเชื่อมต่อใหม่';

  @override
  String get onlineDesync =>
      'กระดานของทั้งสองเครื่องไม่ตรงกันแล้ว เกมจึงถูกยุติเพื่อไม่ให้เกิดการเดินที่ผิดพลาด';

  @override
  String get onlineMoreActions => 'การทำงานเพิ่มเติม';

  @override
  String get onlineOfferDraw => 'ขอเสมอ';

  @override
  String get onlineDrawOfferPending => 'ขอเสมอแล้ว – กำลังรอคำตอบ …';

  @override
  String get onlineDrawOfferTitle => 'ข้อเสนอขอเสมอ';

  @override
  String get onlineDrawOfferBody => 'อีกฝ่ายขอเสมอ ยอมรับไหม?';

  @override
  String get onlineAccept => 'ยอมรับ';

  @override
  String get onlineDecline => 'ปฏิเสธ';

  @override
  String get onlineDrawAgreed => 'ตกลงเสมอกัน';

  @override
  String get onlineDrawDeclined => 'ข้อเสนอขอเสมอของคุณถูกปฏิเสธ';

  @override
  String get onlineRequestUndo => 'ขอย้อนตาเดิน';

  @override
  String get onlineUndoPending => 'ขอย้อนตาเดินแล้ว – กำลังรอคำตอบ …';

  @override
  String get onlineUndoRequestTitle => 'การย้อนตาเดิน';

  @override
  String get onlineUndoRequestBody =>
      'อีกฝ่ายต้องการย้อนตาเดินล่าสุดของตน ตกลงไหม?';

  @override
  String get onlineUndoDone => 'ย้อนตาเดินแล้ว';

  @override
  String get onlineUndoDeclined => 'คำขอย้อนตาเดินของคุณถูกปฏิเสธ';

  @override
  String get onlineOfferExpired => 'ข้อเสนอนี้ใช้ไม่ได้แล้ว';

  @override
  String get promotionTitle => 'เลื่อนขั้นเป็น …';

  @override
  String get aiColorChoice => 'เลือกสี';

  @override
  String get aiColorWhite => 'เล่นฝ่ายขาว';

  @override
  String get aiColorBlack => 'เล่นฝ่ายดำ';

  @override
  String get aiColorRandom => 'สุ่มสี';

  @override
  String gameYouPlayBlack(String level) {
    return 'คุณเล่นฝ่ายดำ (ด้านล่าง) · ระดับ: $level';
  }

  @override
  String get shareCode => 'แชร์รหัส';

  @override
  String announceMove(String piece, String square) {
    return '$piece ไปที่ $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece กินที่ $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: เข้าป้อมฝั่งสั้น';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: เข้าป้อมฝั่งยาว';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move เลื่อนขั้นเป็น $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move รุก!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move รุกฆาต';
  }

  @override
  String announceStalemate(String move) {
    return '$move อับ – เสมอ';
  }

  @override
  String get connHelpTitle => 'วิธีเชื่อมต่อ';

  @override
  String get connHelpStep1 =>
      '1. คนหนึ่งเชิญและส่งรหัสเชิญของตนให้อีกคน เช่น ผ่านการแชร์หรือคัดลอก';

  @override
  String get connHelpStep2 =>
      '2. อีกคนเข้าร่วม วางรหัส แล้วส่งรหัสตอบกลับกลับไป';

  @override
  String get connHelpStep3 => '3. คนที่เชิญวางรหัสตอบกลับแล้วเชื่อมต่อ';

  @override
  String get connHelpStep4 =>
      '4. ทั้งสองฝ่ายเปรียบเทียบรหัสความปลอดภัย ดีที่สุดคือทางโทรศัพท์หรือเจอกันตัวต่อตัว ยืนยันเฉพาะเมื่อรหัสตรงกันเท่านั้น';

  @override
  String get connHelpNetwork =>
      'ควรรู้: แอปใช้บริการ STUN ของ Google ในการสร้างการเชื่อมต่อ บริการนี้จะเห็นที่อยู่ IP ของพวกคุณ แต่ไม่เห็นการเดินหรือข้อความ ในบางเครือข่าย (เช่น เครือข่ายบริษัทหรือเครือข่ายมือถือ) จะเชื่อมต่อไม่ได้ ซึ่งมักแก้ได้ด้วยการใช้เครือข่ายอื่น เช่น Wi-Fi แทนเน็ตมือถือ';

  @override
  String get close => 'ปิด';
}
