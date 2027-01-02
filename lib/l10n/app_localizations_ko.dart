// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get onboardingSkip => '건너뛰기';

  @override
  String get onboardingNext => '다음';

  @override
  String get onboardingStart => '시작해요';

  @override
  String get onboarding1Title => '한 입 무는 체스';

  @override
  String get onboarding1Body =>
      '오소리(컴퓨터)와 두거나 한 기기에서 둘이 함께 둘 수 있어요. 위에서 본 평면 보기나 테이블 보기로 즐겨요.';

  @override
  String get onboarding2Title => '기기에서 기기로 바로';

  @override
  String get onboarding2Body =>
      '온라인 대국과 비공개 방은 두 기기 사이에서 직접 연결돼요(WebRTC, 종단 간 암호화). 서버도 계정도 없어요. 코드를 주고받고 짧은 보안 코드를 확인해요. 그다음부터 수, 메시지, 이미지, PDF, 오디오, 동영상은 두 사람 사이에서만 오가요.';

  @override
  String get onboarding3Title => '대국 속 비밀 메시지';

  @override
  String get onboarding3Body =>
      '비밀번호로 메시지를 아주 평범한 체스 대국으로 바꿀 수 있어요. 수가 곧 메시지예요. 이것도 메신저가 아니에요. 수순은 직접 상대에게 전달해야 해요.';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => '백';

  @override
  String get sideBlack => '흑';

  @override
  String get newGame => '새 대국';

  @override
  String get backToMenu => '메뉴로';

  @override
  String get gameOverTitle => '대국 종료';

  @override
  String checkmateWins(String winner) {
    return '체크메이트! $winner 승리예요.';
  }

  @override
  String get resultStalemate => '스테일메이트 – 무승부예요.';

  @override
  String get resultThreefold => '3회 동형 반복으로 무승부예요.';

  @override
  String get resultInsufficientMaterial => '무승부 – 기물 부족이에요.';

  @override
  String get resultDraw => '무승부예요.';

  @override
  String get statusCheckmate => '체크메이트';

  @override
  String get statusDraw => '무승부';

  @override
  String get statusComputerThinking => '컴퓨터가 생각 중…';

  @override
  String statusToMove(String side) {
    return '$side 차례';
  }

  @override
  String statusToMoveCheck(String side) {
    return '$side 차례  –  체크!';
  }

  @override
  String get boardViewTop => '위에서 보기';

  @override
  String get boardViewTable => '테이블 보기';

  @override
  String get undoMove => '한 수 무르기';

  @override
  String get difficulty => '난이도';

  @override
  String get difficultyEasy => '쉬움';

  @override
  String get difficultyMedium => '보통';

  @override
  String get difficultyHard => '어려움';

  @override
  String gameYouPlayWhite(String level) {
    return '나는 백(아래) · 난이도: $level';
  }

  @override
  String get gameLocalTwoPlayer => '한 기기 2인 대국';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': '백 킹',
      'queen': '백 퀸',
      'rook': '백 룩',
      'bishop': '백 비숍',
      'knight': '백 나이트',
      'pawn': '백 폰',
      'other': '백 기물',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': '흑 킹',
      'queen': '흑 퀸',
      'rook': '흑 룩',
      'bishop': '흑 비숍',
      'knight': '흑 나이트',
      'pawn': '흑 폰',
      'other': '흑 기물',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => '비어 있음';

  @override
  String get squareSelected => '선택됨';

  @override
  String get squareMovePossible => '이동 가능';

  @override
  String get squareCapturePossible => '잡기 가능';

  @override
  String get squareLastMove => '마지막 수';

  @override
  String get listSeparator => ', ';

  @override
  String get boardRotateLeft => '보드를 왼쪽으로 회전';

  @override
  String get boardRotateReset => '보드 똑바로 놓기';

  @override
  String get boardRotateRight => '보드를 오른쪽으로 회전';

  @override
  String get cipherTitle => '비밀 메시지';

  @override
  String get cipherHelpTooltip => '이게 뭐예요?';

  @override
  String get cipherTabEncode => '암호화';

  @override
  String get cipherTabDecode => '복호화';

  @override
  String get cipherHelpTitle => '수가 곧 메시지예요';

  @override
  String get cipherHelpBody1 =>
      '이건 메신저가 아니에요. 서버도, 전송도, 연락처도 없어요. 직접 복사해서 어떻게든 상대에게 전하는 수순만 있을 뿐이에요(채팅, 이메일, 쪽지 등 원하는 방법으로). 비밀번호를 모르는 사람이 수순을 보면 평범한 체스 대국으로만 보여요.';

  @override
  String get cipherHelpBody2 =>
      '짧은 메시지(대략 200자 이하)가 가장 안정적이에요. 메시지가 길면 보드 위의 무작위 경로가 중간에 체크메이트/스테일메이트로 끝날 수 있고, 그러면 자동으로 다시 시도해요.';

  @override
  String get cipherHelpWarning =>
      '비밀번호 분실 = 메시지 영구 분실이에요. 복구 방법도, \'비밀번호 찾기\' 기능도 없어요.';

  @override
  String cipherPasswordTooShort(int min) {
    return '비밀번호가 너무 짧아요(최소 $min자).';
  }

  @override
  String get cipherMovesCopied => '수순을 복사했어요';

  @override
  String get cipherEncodeIntro =>
      '비밀번호로 텍스트를 암호화해요. 결과는 평범한 체스 대국처럼 보여요. 짧은 메시지(대략 200자 이하)가 가장 안정적이에요. 메시지가 길면 보드 위의 무작위 경로가 중간에 체크메이트/스테일메이트로 끝날 수 있어요.';

  @override
  String get cipherMessageLabel => '메시지';

  @override
  String get passwordLabel => '비밀번호';

  @override
  String get cipherEncodeButton => '암호화하고 체스 대국으로 보기';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '반수 $count개',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => '수순 복사';

  @override
  String get cipherPlayback => '재생:';

  @override
  String cipherLengthOk(int length) {
    return '$length자 – 안정적인 범위예요.';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length자 – 될 수도 있지만 재시도가 늘어날 수 있어요.';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length자 – 권장 범위를 크게 넘었어요.';
  }

  @override
  String get cipherNoValidMoves => '입력에서 유효한 수를 찾지 못했어요.';

  @override
  String get cipherDecodeIntro =>
      '수순(\'암호화\' 탭에서 만든 것)과 비밀번호를 붙여 넣으면 메시지를 되찾을 수 있어요.';

  @override
  String get cipherPasteMovesLabel => '수순 붙여넣기';

  @override
  String get cipherDecodeButton => '메시지 복호화';

  @override
  String get cipherDecodedMessage => '복호화된 메시지:';

  @override
  String cipherMoveCounter(int ply, int total) {
    return '수 $ply / $total';
  }

  @override
  String get cipherPause => '일시정지';

  @override
  String get cipherPlay => '재생';

  @override
  String get cipherStopReset => '정지 및 초기화';

  @override
  String get cipherSpeedFast => '빠르게';

  @override
  String get cipherSpeedNormal => '보통';

  @override
  String cipherErrorTooLong(int limit) {
    return '시각 암호에 비해 메시지가 너무 길어요(한도: 반수 $limit개). 더 짧은 메시지나 더 짧은 비밀번호를 사용해 주세요.';
  }

  @override
  String get cipherErrorTerminal =>
      '인코딩 도중 암호가 종국 상태(체크메이트/스테일메이트)에 이르렀어요. 메시지나 비밀번호를 바꿔 주세요.';

  @override
  String cipherErrorInvalidMove(String move) {
    return '수순의 이 위치에서 잘못되었거나 불가능한 수예요: \'$move\'.';
  }

  @override
  String get cipherErrorUnknown => '암호를 인코딩하는 중 알 수 없는 오류가 발생했어요.';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return '시각 암호에 비해 수가 너무 많아요(한도: 반수 $limit개).';
  }

  @override
  String get cipherErrorNoHeader => '유효한 암호 수순이 아니에요(헤더가 없거나 잘못됨).';

  @override
  String get cipherErrorCorrupt => '암호 데이터가 손상됐어요(길이가 헤더와 맞지 않음).';

  @override
  String get cipherErrorWrongPassword => '비밀번호가 틀렸거나 데이터가 손상됐어요.';

  @override
  String get connNotConnected => '아직 연결되지 않았어요';

  @override
  String get connDisconnected => '연결이 끊겼어요';

  @override
  String connChatFriend(String text) {
    return '친구:  $text';
  }

  @override
  String connChatMe(String text) {
    return '나:  $text';
  }

  @override
  String get connNotDecryptable => '[복호화할 수 없음]';

  @override
  String get connConnectedE2e => '연결됨 · 종단 간 암호화.';

  @override
  String get connConnectedNoKey => '연결됨(키 없음!).';

  @override
  String get connCreatingInvite => '초대를 만드는 중…';

  @override
  String get connInviteReady => '초대 코드가 준비됐어요. 친구에게 보내 주세요.';

  @override
  String get connConnecting => '연결 중…';

  @override
  String get connKeysExchanged => '키를 교환했어요. 연결 중…';

  @override
  String get connErrorAnswerInvalid => '오류: 응답 코드가 잘못됐어요';

  @override
  String get connCreatingAnswer => '응답을 만드는 중…';

  @override
  String get connAnswerReady => '응답 코드가 준비됐어요. 다시 보내 주세요.';

  @override
  String get connErrorInviteInvalid => '오류: 초대 코드가 잘못됐어요';

  @override
  String get codeCopied => '코드를 복사했어요';

  @override
  String get connAbortedMismatch => '연결을 취소했어요 – 보안 코드가 일치하지 않았어요.';

  @override
  String get connTitle => '온라인 연결(암호화)';

  @override
  String get connStartChess => '체스 시작';

  @override
  String get fingerprintCompareTitle => '보안 코드 비교';

  @override
  String get fingerprintCompareBody =>
      '이 코드를 친구에게 읽어 주세요. 직접 만나거나 초대 코드와 다른 경로로 전해요. 양쪽에 같은 코드가 보일 때만 연결이 중간자 공격으로부터 안전해요.';

  @override
  String get fingerprintNoMatch => '일치하지 않음';

  @override
  String get fingerprintMatch => '일치함';

  @override
  String get connRoleIntro =>
      '한 사람이 초대하고 다른 사람이 참여해요. 키는 코드에 담겨 전달돼요. 핸드셰이크부터 모든 것이 종단 간 암호화돼요.';

  @override
  String get connInviteButton => '초대하기(코드 만들기)';

  @override
  String get connJoinButton => '참여하기(코드 입력)';

  @override
  String get copyCode => '코드 복사';

  @override
  String get connCodeNetworkInfo =>
      '이 코드에는 키뿐 아니라 네트워크 정보(기기의 로컬 IP 주소 포함)도 들어 있으며, 연결을 설정할 때 공개 Google STUN 서버(stun.l.google.com)를 사용해요. 정말 함께 두고 싶은 사람과만 공유하세요.';

  @override
  String get connHostStep1 => '1. 이 초대 코드를 친구에게 보내세요:';

  @override
  String get connHostStep2 => '2. 친구의 응답 코드를 여기에 붙여 넣으세요:';

  @override
  String get connPasteAnswerHint => '응답 코드 붙여넣기…';

  @override
  String get connConnectButton => '연결';

  @override
  String get connGuestStep1 => '1. 친구의 초대 코드를 붙여 넣으세요:';

  @override
  String get connPasteInviteHint => '초대 코드 붙여넣기…';

  @override
  String get connCreateAnswerButton => '응답 만들기';

  @override
  String get connGuestStep2 => '2. 이 응답 코드를 친구에게 다시 보내세요:';

  @override
  String get connTestChat => '암호화된 테스트 채팅:';

  @override
  String get messageHint => '메시지…';

  @override
  String get send => '보내기';

  @override
  String get connWireCiphertext => '실제로 회선을 통해 전송된 내용이에요(암호문):';

  @override
  String onlineDisconnectedReason(String reason) {
    return '연결이 끊겼어요: $reason.';
  }

  @override
  String get onlineOpponentResigned => '상대가 기권했어요 – 승리예요!';

  @override
  String get onlineConnectionLost => '상대와의 연결이 끊겼어요.';

  @override
  String get onlineResignQuestion => '기권할까요?';

  @override
  String get onlineResignConfirm => '정말 이 대국을 기권할까요?';

  @override
  String get cancel => '취소';

  @override
  String get onlineResign => '기권';

  @override
  String get onlineYouResigned => '기권했어요.';

  @override
  String get back => '뒤로';

  @override
  String get onlineCheckmateWin => '체크메이트 – 승리예요!';

  @override
  String get onlineCheckmateLose => '체크메이트 – 패배예요.';

  @override
  String get onlineDrawResult => '무승부예요.';

  @override
  String get onlineStatusConnectionLost => '연결이 끊김';

  @override
  String get onlineYourTurn => '내 차례';

  @override
  String get onlineOpponentsTurn => '상대 차례';

  @override
  String get onlineYourTurnCheck => '내 차례  –  체크!';

  @override
  String get onlineOpponentsTurnCheck => '상대 차례  –  체크!';

  @override
  String onlineTitle(String side) {
    return '온라인 체스($side)';
  }

  @override
  String get onlineRoomTooltip => '비공개 방(메시지 및 파일)';

  @override
  String get onlineFooter => '암호화된 대국 – 모든 수가 종단 간 암호화되어 전송돼요.';

  @override
  String get lineErrorFlood => '상대가 한꺼번에 너무 많이 보내고 있어요';

  @override
  String get lineErrorUndecryptable => '메시지를 복호화할 수 없었어요';

  @override
  String get lineErrorSendFailed => '전송에 실패했어요';

  @override
  String get roomErrorEvicted => '메모리에서 제거됨(파일이 너무 많음)';

  @override
  String roomErrorMaxChars(int max) {
    return '최대 $max자까지예요.';
  }

  @override
  String get roomErrorNotSent => '전송 안 됨';

  @override
  String get roomErrorMaxFileSize => '파일당 최대 100 MB예요.';

  @override
  String get roomErrorTooManyTransfers =>
      '지금 전송 중인 파일이 너무 많아요. 도착할 때까지 기다려 주세요.';

  @override
  String get roomErrorTransferAborted => '전송이 중단됨';

  @override
  String get roomErrorCancelled => '취소됨';

  @override
  String get roomErrorCancelledBySender => '보낸 사람이 취소함';

  @override
  String get roomErrorWrongOrder => '조각 순서가 잘못됨';

  @override
  String get roomErrorCorrupt => '데이터 손상';

  @override
  String get roomErrorWrongLength => '조각 길이가 잘못됨';

  @override
  String get roomErrorTornOff => '전송이 끊김';

  @override
  String get roomErrorIncomplete => '파일이 불완전함';

  @override
  String get roomErrorChecksum => '체크섬 오류 – 파일을 버렸어요';

  @override
  String voiceFileName(String time) {
    return '음성메시지-$time';
  }

  @override
  String get roomFriend => '친구';

  @override
  String get roomYou => '나';

  @override
  String get roomRecordingDiscarded => '녹음을 버렸어요.';

  @override
  String get roomRecordingDiscardedOffline => '연결이 끊겼어요 – 녹음을 버렸어요.';

  @override
  String get roomNoMicrophone => '마이크 없음: 마이크 접근을 허용해 주세요(브라우저: 주소 옆 자물쇠 아이콘).';

  @override
  String get roomRecordingTooShort => '녹음이 너무 짧거나 읽을 수 없어요 – 아무것도 보내지 않았어요.';

  @override
  String get roomVoiceNotSent => '음성 메시지를 보내지 못했어요.';

  @override
  String roomFileTooBig(String name) {
    return '$name: 100 MB를 넘어요 – 보내지 않았어요.';
  }

  @override
  String get roomFileNotSent => '파일을 보내지 못했어요.';

  @override
  String get roomFileUnreadable => '파일을 읽을 수 없었어요.';

  @override
  String get roomTitle => '비공개 방';

  @override
  String get roomSubtitle => '종단 간 암호화 · 서버 없음';

  @override
  String get roomSaveFailed => '저장할 수 없어요.';

  @override
  String get roomEmptyTitle => '단둘만의 공간';

  @override
  String get roomEmptyBody =>
      '메시지, 이미지, 음성 녹음, PDF, 동영상이 기기에서 기기로 바로 전달돼요. 암호화되고, 서버도 계정도 없어요. 어디에도 저장되지 않아요. 방을 닫으면 기록은 사라져요.';

  @override
  String get roomSendFileTooltip => '파일 보내기(이미지, PDF, 오디오, 동영상…)';

  @override
  String get roomMessageHint => '메시지';

  @override
  String get roomRecordVoiceTooltip => '음성 메시지 녹음';

  @override
  String get roomDiscardRecordingTooltip => '녹음 버리기';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return '녹음 중, $minutes분 $seconds초';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return '$seconds초 남음';
  }

  @override
  String get roomRecordingRunning => '녹음 중…';

  @override
  String get roomSendVoiceTooltip => '음성 메시지 보내기';

  @override
  String roomFileSemantics(String name, String size) {
    return '파일 $name, $size';
  }

  @override
  String get roomDelivered => '전달됨';

  @override
  String get roomSent => '보냄';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender, $time: $content';
  }

  @override
  String get save => '저장';

  @override
  String get roomNoPreview => '미리보기 없음(이미지가 너무 크거나 알 수 없는 형식) – 저장해서 확인하세요.';

  @override
  String get roomImageCannotShow => '여기에서는 이미지를 표시할 수 없어요';

  @override
  String get shareMessage =>
      'Honey Badger Chess – 컴퓨터와 대국, 한 기기에서 둘이서, 또는 온라인으로 기기에서 기기로 바로. 계정 없이:';

  @override
  String get shareOpenFailed => '열 수 없었어요 – 링크 복사는 가능해요.';

  @override
  String get shareMenuUnavailable => '공유 메뉴를 사용할 수 없어요 – 링크 복사는 가능해요.';

  @override
  String get linkCopied => '링크를 복사했어요';

  @override
  String get shareTitle => 'Honey Badger Chess 공유';

  @override
  String get shareIntro => '친구에게 앱을 보내거나 QR 코드를 스캔하게 해 보세요. 선택한 앱은 탭해야만 열려요.';

  @override
  String get shareMoreApps => '다른 앱(공유 메뉴)';

  @override
  String get shareNoLinkApps =>
      'Instagram, TikTok, Telegram은 자체 공유 링크가 없어요. 기기에 설치되어 있을 때만 공유 메뉴에 나타나요.';

  @override
  String get copyLink => '링크 복사';

  @override
  String get shareQrHint => '휴대폰 카메라로 스캔하면 앱이 열려요.\nQR 코드는 내 기기에서 만들어져요.';

  @override
  String qrCodeSemantics(String data) {
    return 'QR 코드: $data';
  }

  @override
  String get getOnPhoneTitle => '휴대폰에서 사용';

  @override
  String get getOnPhoneHint => 'Android 앱 또는 iPhone의 앱으로';

  @override
  String get androidDownload => 'Android 앱 다운로드';

  @override
  String get androidInstallHelp =>
      '파일을 열고 \'설치\'를 탭하세요. Android가 브라우저의 앱 설치를 허용할지 한 번 물어봐요. Play 스토어 밖의 앱에서는 흔한 일이에요. 계정도 광고도 없어요.';

  @override
  String get androidOld32bit => '오래된 휴대폰(32비트)인가요? 이 버전을 사용하세요';

  @override
  String get allVersionsChecksums => '모든 버전 + 체크섬(SHA-256)';

  @override
  String get iosHeading => 'iPhone 및 iPad';

  @override
  String get iosInstallHelp =>
      'Safari에서 이 페이지 열기 → 공유 아이콘(화살표가 있는 사각형) → \'홈 화면에 추가\'. 그러면 앱이 주소 표시줄 없이 일반 앱처럼 실행돼요.';

  @override
  String get noDownloadHeading => '다운로드 없이(모든 휴대폰)';

  @override
  String get noDownloadHelp =>
      'Android/Chrome: 메뉴 ⋮ → \'앱 설치\' 또는 \'홈 화면에 추가\'.';

  @override
  String get laptopToPhoneHeading => '노트북에서 휴대폰으로';

  @override
  String get scanWithCamera => '휴대폰 카메라로 스캔하세요:';

  @override
  String qrToAppAddress(String url) {
    return '앱 주소 $url의 QR 코드';
  }

  @override
  String get legalTitle => '법적 고지';

  @override
  String get legalPrivacy => '개인정보처리방침';

  @override
  String get legalImprint => '사업자 정보(Impressum)';

  @override
  String get legalLicenses => '오픈소스 라이선스';

  @override
  String get legalGermanBinding => '이 텍스트는 독일어로만 제공돼요. 법적 효력은 독일어판에 있어요.';

  @override
  String get languageTitle => '언어';

  @override
  String get languageDevice => '기기 언어';

  @override
  String get languageSearchHint => '언어 검색…';

  @override
  String get languageNoMatch => '언어를 찾을 수 없어요';

  @override
  String get supportTitle => 'Honey Badger Chess 후원';

  @override
  String get supportBody =>
      '이 앱은 무료이고 광고가 없어요. 온라인 대국은 기기 사이에서 직접 진행돼요. 그래도 마음을 남기고 싶다면 PayPal로 자발적으로 후원할 수 있어요:';

  @override
  String get copyFailedSelectLink => '복사할 수 없어요 – 링크를 선택해 주세요';

  @override
  String get startVsBadger => '오소리와 대국';

  @override
  String get startVsBadgerHint => '컴퓨터와 대국 · 3단계';

  @override
  String get startTwoPlayers => '2인 대국';

  @override
  String get startTwoPlayersHint => '한 기기로 번갈아 두기';

  @override
  String get startOnline => '온라인 – 직접';

  @override
  String get startOnlineHint => '서버·계정 없음, 종단 간 암호화';

  @override
  String get startCipherHint => '텍스트를 체스 대국에 숨기기';

  @override
  String get startShare => '공유';

  @override
  String get startSupport => '후원';

  @override
  String get themeDark => '어둡게';

  @override
  String get themeLight => '밝게';

  @override
  String get soundOn => '소리 켬';

  @override
  String get soundOff => '소리 끔';

  @override
  String get startTagline => '한 입 무는 체스. 기기에서 기기로 바로.';

  @override
  String get logoSemantics => '로고: 체스 나이트 앞의 벌꿀오소리';

  @override
  String updateTitel(String version) {
    return '새 버전 사용 가능: $version';
  }

  @override
  String get updateText => '브라우저가 파일을 내려받아요. 그다음 파일을 열고 \'설치\'를 탭하세요.';

  @override
  String get updateJetzt => '지금 업데이트';

  @override
  String get updateSpaeter => '나중에';

  @override
  String get onlineWaitingPeer => '상대 앱을 기다리는 중…';

  @override
  String get onlineStatusUpdateBoth => '두 사람 모두 앱을 업데이트해 주세요';

  @override
  String get onlineUpdateBothTitle => '앱 버전이 달라요';

  @override
  String get onlineUpdateBothBody =>
      '상대 앱의 버전이 더 낮거나 높아요. 잘못된 수가 생기지 않도록 대국을 진행하지 않아요. 두 사람 모두 앱을 업데이트하고 다시 연결해 주세요.';

  @override
  String get onlineDesync => '두 보드가 더 이상 일치하지 않아요. 잘못된 수가 생기지 않도록 대국을 종료했어요.';

  @override
  String get onlineMoreActions => '기타 작업';

  @override
  String get onlineOfferDraw => '무승부 제안';

  @override
  String get onlineDrawOfferPending => '무승부를 제안했어요 – 응답 기다리는 중…';

  @override
  String get onlineDrawOfferTitle => '무승부 제안이 왔어요';

  @override
  String get onlineDrawOfferBody => '상대가 무승부를 제안했어요. 수락할까요?';

  @override
  String get onlineAccept => '수락';

  @override
  String get onlineDecline => '거절';

  @override
  String get onlineDrawAgreed => '합의 무승부예요.';

  @override
  String get onlineDrawDeclined => '무승부 제안이 거절됐어요.';

  @override
  String get onlineRequestUndo => '무르기 요청';

  @override
  String get onlineUndoPending => '무르기를 요청했어요 – 응답 기다리는 중…';

  @override
  String get onlineUndoRequestTitle => '무르기 요청이 왔어요';

  @override
  String get onlineUndoRequestBody => '상대가 마지막 수를 무르고 싶어 해요. 동의할까요?';

  @override
  String get onlineUndoDone => '수를 물렀어요.';

  @override
  String get onlineUndoDeclined => '무르기 요청이 거절됐어요.';

  @override
  String get onlineOfferExpired => '이 제안은 더 이상 유효하지 않아요.';

  @override
  String get promotionTitle => '프로모션 기물 선택…';

  @override
  String get aiColorChoice => '색 선택';

  @override
  String get aiColorWhite => '백으로 두기';

  @override
  String get aiColorBlack => '흑으로 두기';

  @override
  String get aiColorRandom => '무작위 색';

  @override
  String gameYouPlayBlack(String level) {
    return '나는 흑(아래) · 난이도: $level';
  }

  @override
  String get shareCode => '코드 공유';

  @override
  String announceMove(String piece, String square) {
    return '$piece 이동: $square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece 잡기: $square';
  }

  @override
  String announceCastleShort(String side) {
    return '$side: 킹사이드 캐슬링';
  }

  @override
  String announceCastleLong(String side) {
    return '$side: 퀸사이드 캐슬링';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move, 프로모션: $piece';
  }

  @override
  String announceCheck(String move) {
    return '$move. 체크!';
  }

  @override
  String announceCheckmate(String move) {
    return '$move. 체크메이트.';
  }

  @override
  String announceStalemate(String move) {
    return '$move. 스테일메이트 – 무승부.';
  }

  @override
  String get connHelpTitle => '연결하는 방법';

  @override
  String get connHelpStep1 => '1. 한 사람이 초대하고 공유나 복사 등으로 초대 코드를 상대에게 보내요.';

  @override
  String get connHelpStep2 => '2. 다른 사람이 참여해서 코드를 붙여넣고 응답 코드를 다시 보내요.';

  @override
  String get connHelpStep3 => '3. 초대한 사람이 응답 코드를 붙여넣고 연결해요.';

  @override
  String get connHelpStep4 =>
      '4. 두 사람이 보안 코드를 비교해요. 전화나 직접 만나서 하는 게 가장 좋아요. 코드가 같을 때만 승인해 주세요.';

  @override
  String get connHelpNetwork =>
      '알아 두세요: 연결을 만들 때 앱은 Google의 STUN 서비스를 사용해요. 이 서비스는 두 사람의 IP 주소를 볼 수 있지만 수나 메시지는 볼 수 없어요. 일부 네트워크(예: 회사나 모바일 네트워크)에서는 연결이 안 될 수 있어요. 그럴 때는 모바일 데이터 대신 Wi-Fi처럼 다른 네트워크를 쓰면 도움이 되는 경우가 많아요.';

  @override
  String get close => '닫기';
}
