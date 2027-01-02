// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get onboardingSkip => '跳过';

  @override
  String get onboardingNext => '下一步';

  @override
  String get onboardingStart => '开始吧';

  @override
  String get onboarding1Title => '有咬劲的国际象棋';

  @override
  String get onboarding1Body => '与獾（电脑）对弈，或两人在同一台设备上对战——可从上方平视，也可切换为桌面视角。';

  @override
  String get onboarding2Title => '设备之间直接连接';

  @override
  String get onboarding2Body =>
      '在线对局和私密房间直接在两台设备之间运行（WebRTC，端到端加密）——无服务器，无需账号。你们交换一个代码，并确认一个简短的安全码。之后，着法、消息、图片、PDF、音频和视频只在你们两人之间传递。';

  @override
  String get onboarding3Title => '藏在棋局里的秘密消息';

  @override
  String get onboarding3Body =>
      '用一个密码，就能把一条消息变成一局完全普通的国际象棋对局——着法就是消息。这也不是聊天软件：着法序列需要你自己转交给对方。';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => '白方';

  @override
  String get sideBlack => '黑方';

  @override
  String get newGame => '新对局';

  @override
  String get backToMenu => '返回菜单';

  @override
  String get gameOverTitle => '对局结束';

  @override
  String checkmateWins(String winner) {
    return '将死！$winner获胜。';
  }

  @override
  String get resultStalemate => '逼和——和棋。';

  @override
  String get resultThreefold => '三次重复局面，和棋。';

  @override
  String get resultInsufficientMaterial => '和棋——子力不足。';

  @override
  String get resultDraw => '和棋。';

  @override
  String get statusCheckmate => '将死';

  @override
  String get statusDraw => '和棋';

  @override
  String get statusComputerThinking => '电脑正在思考…';

  @override
  String statusToMove(String side) {
    return '轮到$side走棋';
  }

  @override
  String statusToMoveCheck(String side) {
    return '轮到$side走棋  –  将军！';
  }

  @override
  String get boardViewTop => '俯视图';

  @override
  String get boardViewTable => '桌面视角';

  @override
  String get undoMove => '悔棋';

  @override
  String get difficulty => '难度';

  @override
  String get difficultyEasy => '简单';

  @override
  String get difficultyMedium => '中等';

  @override
  String get difficultyHard => '困难';

  @override
  String gameYouPlayWhite(String level) {
    return '你执白（下方）· 难度：$level';
  }

  @override
  String get gameLocalTwoPlayer => '本地双人对局';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': '白王',
      'queen': '白后',
      'rook': '白车',
      'bishop': '白象',
      'knight': '白马',
      'pawn': '白兵',
      'other': '白方棋子',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': '黑王',
      'queen': '黑后',
      'rook': '黑车',
      'bishop': '黑象',
      'knight': '黑马',
      'pawn': '黑兵',
      'other': '黑方棋子',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => '空';

  @override
  String get squareSelected => '已选中';

  @override
  String get squareMovePossible => '可走';

  @override
  String get squareCapturePossible => '可吃子';

  @override
  String get squareLastMove => '上一步';

  @override
  String get listSeparator => '、';

  @override
  String get boardRotateLeft => '向左旋转棋盘';

  @override
  String get boardRotateReset => '摆正棋盘';

  @override
  String get boardRotateRight => '向右旋转棋盘';

  @override
  String get cipherTitle => '秘密消息';

  @override
  String get cipherHelpTooltip => '这是什么？';

  @override
  String get cipherTabEncode => '加密';

  @override
  String get cipherTabDecode => '解密';

  @override
  String get cipherHelpTitle => '着法就是消息';

  @override
  String get cipherHelpBody1 =>
      '这不是聊天软件。没有服务器，没有投递，没有联系人——只有一串着法，由你自己复制，并通过任何方式交给对方（聊天、电子邮件、纸条，随你们喜欢）。不知道密码的人看到这些着法，只会看到一局普通的国际象棋对局。';

  @override
  String get cipherHelpBody2 =>
      '短消息（大约 200 个字符以内）最可靠——消息较长时，棋盘上的随机路径可能提前以将死/逼和结束，此时会自动重试。';

  @override
  String get cipherHelpWarning => '密码丢失 = 消息永久丢失。无法恢复，也没有“忘记密码”选项。';

  @override
  String cipherPasswordTooShort(int min) {
    return '密码太短（至少 $min 个字符）。';
  }

  @override
  String get cipherMovesCopied => '着法已复制';

  @override
  String get cipherEncodeIntro =>
      '用密码加密文本——结果看起来就像一局普通的国际象棋对局。短消息（大约 200 个字符以内）最可靠：消息较长时，棋盘上的随机路径可能提前以将死/逼和结束。';

  @override
  String get cipherMessageLabel => '消息';

  @override
  String get passwordLabel => '密码';

  @override
  String get cipherEncodeButton => '加密并显示为棋局';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个半回合',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => '复制着法';

  @override
  String get cipherPlayback => '回放：';

  @override
  String cipherLengthOk(int length) {
    return '$length 个字符——在可靠范围内。';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length 个字符——可能成功，重试的可能性更大。';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length 个字符——远超建议范围。';
  }

  @override
  String get cipherNoValidMoves => '输入中未找到有效着法。';

  @override
  String get cipherDecodeIntro => '粘贴着法（来自“加密”标签页）和密码，即可取回消息。';

  @override
  String get cipherPasteMovesLabel => '粘贴着法';

  @override
  String get cipherDecodeButton => '解密消息';

  @override
  String get cipherDecodedMessage => '解密后的消息：';

  @override
  String cipherMoveCounter(int ply, int total) {
    return '第 $ply / $total 步';
  }

  @override
  String get cipherPause => '暂停';

  @override
  String get cipherPlay => '播放';

  @override
  String get cipherStopReset => '停止并重置';

  @override
  String get cipherSpeedFast => '快速';

  @override
  String get cipherSpeedNormal => '正常';

  @override
  String cipherErrorTooLong(int limit) {
    return '消息太长，无法用于可视化密码（上限：$limit 个半回合）。请使用更短的消息或更短的密码。';
  }

  @override
  String get cipherErrorTerminal => '密码在编码过程中进入了终局局面（将死/逼和）。请修改消息或密码。';

  @override
  String cipherErrorInvalidMove(String move) {
    return '着法序列中此处的着法无效或不可能：“$move”。';
  }

  @override
  String get cipherErrorUnknown => '编码密码时发生未知错误。';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return '着法过多，无法用于可视化密码（上限：$limit 个半回合）。';
  }

  @override
  String get cipherErrorNoHeader => '不是有效的密码着法序列（头信息缺失或错误）。';

  @override
  String get cipherErrorCorrupt => '密码数据已损坏（长度与头信息不符）。';

  @override
  String get cipherErrorWrongPassword => '密码错误或数据已损坏。';

  @override
  String get connNotConnected => '尚未连接';

  @override
  String get connDisconnected => '连接已断开';

  @override
  String connChatFriend(String text) {
    return '好友：  $text';
  }

  @override
  String connChatMe(String text) {
    return '我：  $text';
  }

  @override
  String get connNotDecryptable => '[无法解密]';

  @override
  String get connConnectedE2e => '已连接，端到端加密。';

  @override
  String get connConnectedNoKey => '已连接（无密钥！）。';

  @override
  String get connCreatingInvite => '正在创建邀请…';

  @override
  String get connInviteReady => '邀请码已就绪。请发送给你的好友。';

  @override
  String get connConnecting => '正在连接…';

  @override
  String get connKeysExchanged => '密钥已交换，正在连接…';

  @override
  String get connErrorAnswerInvalid => '错误：回复码无效';

  @override
  String get connCreatingAnswer => '正在创建回复…';

  @override
  String get connAnswerReady => '回复码已就绪。请发回去。';

  @override
  String get connErrorInviteInvalid => '错误：邀请码无效';

  @override
  String get codeCopied => '代码已复制';

  @override
  String get connAbortedMismatch => '连接已取消——安全码不一致。';

  @override
  String get connTitle => '在线连接（加密）';

  @override
  String get connStartChess => '开始下棋';

  @override
  String get fingerprintCompareTitle => '核对安全码';

  @override
  String get fingerprintCompareBody =>
      '把这个代码读给你的好友听——当面或通过与邀请码不同的渠道。只有双方看到的代码相同，连接才能防范中间人攻击。';

  @override
  String get fingerprintNoMatch => '不一致';

  @override
  String get fingerprintMatch => '一致';

  @override
  String get connRoleIntro => '一人邀请，另一人加入。密钥随代码一起传递——从握手开始，一切都是端到端加密的。';

  @override
  String get connInviteButton => '邀请（创建代码）';

  @override
  String get connJoinButton => '加入（输入代码）';

  @override
  String get copyCode => '复制代码';

  @override
  String get connCodeNetworkInfo =>
      '这个代码不只包含密钥，还包含网络信息（包括你设备的本地 IP 地址），并使用公共的 Google STUN 服务器（stun.l.google.com）建立连接。请只分享给你真正想一起下棋的人。';

  @override
  String get connHostStep1 => '1. 把这个邀请码发送给你的好友：';

  @override
  String get connHostStep2 => '2. 在此粘贴好友的回复码：';

  @override
  String get connPasteAnswerHint => '粘贴回复码…';

  @override
  String get connConnectButton => '连接';

  @override
  String get connGuestStep1 => '1. 粘贴好友的邀请码：';

  @override
  String get connPasteInviteHint => '粘贴邀请码…';

  @override
  String get connCreateAnswerButton => '创建回复';

  @override
  String get connGuestStep2 => '2. 把这个回复码发回给你的好友：';

  @override
  String get connTestChat => '加密测试聊天：';

  @override
  String get messageHint => '消息…';

  @override
  String get send => '发送';

  @override
  String get connWireCiphertext => '这才是真正通过线路传输的内容（密文）：';

  @override
  String onlineDisconnectedReason(String reason) {
    return '连接已断开：$reason。';
  }

  @override
  String get onlineOpponentResigned => '对手已认输——你赢了！';

  @override
  String get onlineConnectionLost => '与对手的连接已断开。';

  @override
  String get onlineResignQuestion => '认输？';

  @override
  String get onlineResignConfirm => '你确定要认输吗？';

  @override
  String get cancel => '取消';

  @override
  String get onlineResign => '认输';

  @override
  String get onlineYouResigned => '你已认输。';

  @override
  String get back => '返回';

  @override
  String get onlineCheckmateWin => '将死——你赢了！';

  @override
  String get onlineCheckmateLose => '被将死——你输了。';

  @override
  String get onlineDrawResult => '和棋。';

  @override
  String get onlineStatusConnectionLost => '连接已断开';

  @override
  String get onlineYourTurn => '轮到你走棋';

  @override
  String get onlineOpponentsTurn => '轮到对手走棋';

  @override
  String get onlineYourTurnCheck => '轮到你走棋  –  将军！';

  @override
  String get onlineOpponentsTurnCheck => '轮到对手走棋  –  将军！';

  @override
  String onlineTitle(String side) {
    return '在线国际象棋（$side）';
  }

  @override
  String get onlineRoomTooltip => '私密房间（消息和文件）';

  @override
  String get onlineFooter => '加密对局——每一步着法都经端到端加密传输。';

  @override
  String get lineErrorFlood => '对方一次发送的内容过多';

  @override
  String get lineErrorUndecryptable => '有一条消息无法解密';

  @override
  String get lineErrorSendFailed => '发送失败';

  @override
  String get roomErrorEvicted => '已从内存中移除（文件过多）';

  @override
  String roomErrorMaxChars(int max) {
    return '最多 $max 个字符。';
  }

  @override
  String get roomErrorNotSent => '未发送';

  @override
  String get roomErrorMaxFileSize => '每个文件最大 100 MB。';

  @override
  String get roomErrorTooManyTransfers => '当前正在传输的文件过多——请等待它们传输完成。';

  @override
  String get roomErrorTransferAborted => '传输已中止';

  @override
  String get roomErrorCancelled => '已取消';

  @override
  String get roomErrorCancelledBySender => '已被发送者取消';

  @override
  String get roomErrorWrongOrder => '分段顺序错误';

  @override
  String get roomErrorCorrupt => '数据已损坏';

  @override
  String get roomErrorWrongLength => '分段长度错误';

  @override
  String get roomErrorTornOff => '传输中断';

  @override
  String get roomErrorIncomplete => '文件不完整';

  @override
  String get roomErrorChecksum => '校验和错误——文件已丢弃';

  @override
  String voiceFileName(String time) {
    return '语音消息-$time';
  }

  @override
  String get roomFriend => '好友';

  @override
  String get roomYou => '你';

  @override
  String get roomRecordingDiscarded => '录音已丢弃。';

  @override
  String get roomRecordingDiscardedOffline => '连接已断开——录音已丢弃。';

  @override
  String get roomNoMicrophone => '没有麦克风：请允许访问麦克风（浏览器：地址旁的锁形图标）。';

  @override
  String get roomRecordingTooShort => '录音太短或无法读取——未发送任何内容。';

  @override
  String get roomVoiceNotSent => '语音消息未发送。';

  @override
  String roomFileTooBig(String name) {
    return '$name：大于 100 MB——未发送。';
  }

  @override
  String get roomFileNotSent => '文件未发送。';

  @override
  String get roomFileUnreadable => '无法读取该文件。';

  @override
  String get roomTitle => '私密房间';

  @override
  String get roomSubtitle => '端到端加密 · 无服务器';

  @override
  String get roomSaveFailed => '无法保存。';

  @override
  String get roomEmptyTitle => '只有你们两人';

  @override
  String get roomEmptyBody =>
      '消息、图片、录音、PDF 和视频直接从设备传到设备——加密、无服务器、无需账号。任何内容都不会被存储：关闭房间后，记录就会消失。';

  @override
  String get roomSendFileTooltip => '发送文件（图片、PDF、音频、视频…）';

  @override
  String get roomMessageHint => '消息';

  @override
  String get roomRecordVoiceTooltip => '录制语音消息';

  @override
  String get roomDiscardRecordingTooltip => '丢弃录音';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return '正在录音，$minutes 分 $seconds 秒';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return '剩余 $seconds 秒';
  }

  @override
  String get roomRecordingRunning => '正在录音…';

  @override
  String get roomSendVoiceTooltip => '发送语音消息';

  @override
  String roomFileSemantics(String name, String size) {
    return '文件 $name，$size';
  }

  @override
  String get roomDelivered => '已送达';

  @override
  String get roomSent => '已发送';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender，$time：$content';
  }

  @override
  String get save => '保存';

  @override
  String get roomNoPreview => '无预览（图片太大或格式未知）——请保存后查看。';

  @override
  String get roomImageCannotShow => '此处无法显示该图片';

  @override
  String get shareMessage =>
      'Honey Badger Chess——与电脑对弈、两人在同一台设备上对战，或在线从设备直连设备，无需账号：';

  @override
  String get shareOpenFailed => '无法打开——可以复制链接。';

  @override
  String get shareMenuUnavailable => '分享菜单不可用——可以复制链接。';

  @override
  String get linkCopied => '链接已复制';

  @override
  String get shareTitle => '分享 Honey Badger Chess';

  @override
  String get shareIntro => '把这款应用发给朋友——或让他们扫描二维码。只有你点按后，所选应用才会打开。';

  @override
  String get shareMoreApps => '更多应用（分享菜单）';

  @override
  String get shareNoLinkApps =>
      'Instagram、TikTok 和 Telegram 没有自己的分享链接。只有在设备上安装了它们，才会出现在分享菜单中。';

  @override
  String get copyLink => '复制链接';

  @override
  String get shareQrHint => '用手机相机扫描即可打开应用。\n二维码在你的设备上生成。';

  @override
  String qrCodeSemantics(String data) {
    return '二维码：$data';
  }

  @override
  String get getOnPhoneTitle => '在手机上使用';

  @override
  String get getOnPhoneHint => 'Android 应用，或作为 iPhone 上的应用';

  @override
  String get androidDownload => '下载 Android 应用';

  @override
  String get androidInstallHelp =>
      '打开文件，然后点按“安装”。Android 会询问一次是否允许浏览器安装应用——对于 Play 商店以外的应用，这是正常的。无需账号，没有广告。';

  @override
  String get androidOld32bit => '旧手机（32 位）？请使用此版本';

  @override
  String get allVersionsChecksums => '所有版本 + 校验和（SHA-256）';

  @override
  String get iosHeading => 'iPhone 和 iPad';

  @override
  String get iosInstallHelp =>
      '在 Safari 中打开此页面 → 分享图标（带箭头的方框）→“添加到主屏幕”。之后应用会像普通应用一样启动，没有地址栏。';

  @override
  String get noDownloadHeading => '无需下载（任何手机）';

  @override
  String get noDownloadHelp => 'Android/Chrome：菜单 ⋮ →“安装应用”或“添加到主屏幕”。';

  @override
  String get laptopToPhoneHeading => '从电脑到手机';

  @override
  String get scanWithCamera => '用手机相机扫描：';

  @override
  String qrToAppAddress(String url) {
    return '应用地址 $url 的二维码';
  }

  @override
  String get legalTitle => '法律信息';

  @override
  String get legalPrivacy => '隐私政策';

  @override
  String get legalImprint => '法律声明（Impressum）';

  @override
  String get legalLicenses => '开源许可';

  @override
  String get legalGermanBinding => '此文本仅提供德语版本。德语版本具有法律约束力。';

  @override
  String get languageTitle => '语言';

  @override
  String get languageDevice => '设备语言';

  @override
  String get languageSearchHint => '搜索语言…';

  @override
  String get languageNoMatch => '未找到语言';

  @override
  String get supportTitle => '支持 Honey Badger Chess';

  @override
  String get supportBody =>
      '这款应用免费且无广告。在线对局直接在设备之间进行。如果你仍想留下些心意，可以通过 PayPal 自愿捐赠：';

  @override
  String get copyFailedSelectLink => '无法复制——请选中链接';

  @override
  String get startVsBadger => '挑战獾';

  @override
  String get startVsBadgerHint => '对战电脑 · 3 个难度';

  @override
  String get startTwoPlayers => '双人对战';

  @override
  String get startTwoPlayersHint => '一台设备，轮流走棋';

  @override
  String get startOnline => '在线——直连';

  @override
  String get startOnlineHint => '无服务器、无需账号，端到端加密';

  @override
  String get startCipherHint => '把文本藏进棋局';

  @override
  String get startShare => '分享';

  @override
  String get startSupport => '支持';

  @override
  String get themeDark => '深色';

  @override
  String get themeLight => '浅色';

  @override
  String get soundOn => '声音开';

  @override
  String get soundOff => '声音关';

  @override
  String get startTagline => '有咬劲的国际象棋。设备之间直接连接。';

  @override
  String get logoSemantics => '标志：国际象棋马前的蜜獾';

  @override
  String updateTitel(String version) {
    return '新版本 $version 已推出';
  }

  @override
  String get updateText => '浏览器会下载该文件。然后打开文件并点按“安装”。';

  @override
  String get updateJetzt => '立即更新';

  @override
  String get updateSpaeter => '稍后';

  @override
  String get onlineWaitingPeer => '正在等待对方的应用…';

  @override
  String get onlineStatusUpdateBoth => '请双方都更新应用';

  @override
  String get onlineUpdateBothTitle => '应用版本不一致';

  @override
  String get onlineUpdateBothBody =>
      '对方应用的版本较旧或较新。为避免出现错误的走法，对局不会开始。请双方都更新应用后重新连接。';

  @override
  String get onlineDesync => '双方棋盘已不一致。为避免出现错误的走法，对局已结束。';

  @override
  String get onlineMoreActions => '更多操作';

  @override
  String get onlineOfferDraw => '提和';

  @override
  String get onlineDrawOfferPending => '已提和——等待回复…';

  @override
  String get onlineDrawOfferTitle => '和棋提议';

  @override
  String get onlineDrawOfferBody => '对方提议和棋。接受吗？';

  @override
  String get onlineAccept => '接受';

  @override
  String get onlineDecline => '拒绝';

  @override
  String get onlineDrawAgreed => '双方同意和棋。';

  @override
  String get onlineDrawDeclined => '你的和棋提议被拒绝了。';

  @override
  String get onlineRequestUndo => '请求悔棋';

  @override
  String get onlineUndoPending => '已请求悔棋——等待回复…';

  @override
  String get onlineUndoRequestTitle => '悔棋请求';

  @override
  String get onlineUndoRequestBody => '对方想撤回上一步棋。同意吗？';

  @override
  String get onlineUndoDone => '已悔棋。';

  @override
  String get onlineUndoDeclined => '你的悔棋请求被拒绝了。';

  @override
  String get onlineOfferExpired => '该提议已失效。';

  @override
  String get promotionTitle => '升变为…';

  @override
  String get aiColorChoice => '选择颜色';

  @override
  String get aiColorWhite => '执白';

  @override
  String get aiColorBlack => '执黑';

  @override
  String get aiColorRandom => '随机颜色';

  @override
  String gameYouPlayBlack(String level) {
    return '你执黑（下方）· 难度：$level';
  }

  @override
  String get shareCode => '分享代码';

  @override
  String announceMove(String piece, String square) {
    return '$piece走到$square';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$piece在$square吃子';
  }

  @override
  String announceCastleShort(String side) {
    return '$side：短易位';
  }

  @override
  String announceCastleLong(String side) {
    return '$side：长易位';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move，升变为$piece';
  }

  @override
  String announceCheck(String move) {
    return '$move。将军！';
  }

  @override
  String announceCheckmate(String move) {
    return '$move。将死。';
  }

  @override
  String announceStalemate(String move) {
    return '$move。逼和——和棋。';
  }

  @override
  String get connHelpTitle => '如何连接';

  @override
  String get connHelpStep1 => '1. 一方发起邀请，并把邀请码发给另一方，例如通过分享或复制。';

  @override
  String get connHelpStep2 => '2. 另一方加入，粘贴代码，并把回复码发回。';

  @override
  String get connHelpStep3 => '3. 邀请方粘贴回复码并连接。';

  @override
  String get connHelpStep4 => '4. 双方核对安全码，最好通过电话或当面进行。只有一致时才确认。';

  @override
  String get connHelpNetwork =>
      '须知：应用使用 Google 的 STUN 服务来建立连接。该服务会看到你们的 IP 地址，但看不到走法或消息。在某些网络（例如公司网络或移动网络）中无法建立连接；这时换一个网络往往有帮助，例如用 Wi-Fi 代替移动数据。';

  @override
  String get close => '关闭';
}
