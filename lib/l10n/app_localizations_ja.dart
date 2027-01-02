// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get onboardingSkip => 'スキップ';

  @override
  String get onboardingNext => '次へ';

  @override
  String get onboardingStart => 'はじめる';

  @override
  String get onboarding1Title => '噛みつくチェス';

  @override
  String get onboarding1Body =>
      'アナグマ（コンピューター）と対戦、または1台の端末で2人対戦。上からの平面表示とテーブル表示を選べます。';

  @override
  String get onboarding2Title => '端末から端末へ直接';

  @override
  String get onboarding2Body =>
      'オンライン対局とプライベートルームは2台の端末の間で直接つながります（WebRTC、エンドツーエンド暗号化）。サーバーもアカウントも不要です。コードを交換し、短いセキュリティコードを確認します。その後、指し手、メッセージ、画像、PDF、音声、動画はお二人の間だけでやり取りされます。';

  @override
  String get onboarding3Title => '対局に隠す秘密のメッセージ';

  @override
  String get onboarding3Body =>
      'パスワードを使って、メッセージをごく普通のチェスの対局に変えられます。指し手そのものがメッセージです。これもメッセンジャーではありません。指し手の並びはご自身で相手に渡す必要があります。';

  @override
  String get appTitle => 'Honey Badger Chess';

  @override
  String get sideWhite => '白';

  @override
  String get sideBlack => '黒';

  @override
  String get newGame => '新しい対局';

  @override
  String get backToMenu => 'メニューへ';

  @override
  String get gameOverTitle => '対局終了';

  @override
  String checkmateWins(String winner) {
    return 'チェックメイト！$winnerの勝ちです。';
  }

  @override
  String get resultStalemate => 'ステイルメイト – 引き分けです。';

  @override
  String get resultThreefold => '同一局面の3回繰り返しにより引き分けです。';

  @override
  String get resultInsufficientMaterial => '引き分け – 駒不足です。';

  @override
  String get resultDraw => '引き分けです。';

  @override
  String get statusCheckmate => 'チェックメイト';

  @override
  String get statusDraw => '引き分け';

  @override
  String get statusComputerThinking => 'コンピューターが考えています…';

  @override
  String statusToMove(String side) {
    return '$sideの手番';
  }

  @override
  String statusToMoveCheck(String side) {
    return '$sideの手番  –  チェック！';
  }

  @override
  String get boardViewTop => '上から表示';

  @override
  String get boardViewTable => 'テーブル表示';

  @override
  String get undoMove => '一手戻す';

  @override
  String get difficulty => '難易度';

  @override
  String get difficultyEasy => 'かんたん';

  @override
  String get difficultyMedium => 'ふつう';

  @override
  String get difficultyHard => 'むずかしい';

  @override
  String gameYouPlayWhite(String level) {
    return 'あなたは白（下側）· レベル：$level';
  }

  @override
  String get gameLocalTwoPlayer => '1台で2人対戦';

  @override
  String pieceWhite(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': '白のキング',
      'queen': '白のクイーン',
      'rook': '白のルーク',
      'bishop': '白のビショップ',
      'knight': '白のナイト',
      'pawn': '白のポーン',
      'other': '白の駒',
    });
    return '$_temp0';
  }

  @override
  String pieceBlack(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'king': '黒のキング',
      'queen': '黒のクイーン',
      'rook': '黒のルーク',
      'bishop': '黒のビショップ',
      'knight': '黒のナイト',
      'pawn': '黒のポーン',
      'other': '黒の駒',
    });
    return '$_temp0';
  }

  @override
  String get squareEmpty => '空き';

  @override
  String get squareSelected => '選択中';

  @override
  String get squareMovePossible => '移動可能';

  @override
  String get squareCapturePossible => '取れます';

  @override
  String get squareLastMove => '直前の手';

  @override
  String get listSeparator => '、';

  @override
  String get boardRotateLeft => '盤を左に回転';

  @override
  String get boardRotateReset => '盤をまっすぐに戻す';

  @override
  String get boardRotateRight => '盤を右に回転';

  @override
  String get cipherTitle => '秘密のメッセージ';

  @override
  String get cipherHelpTooltip => 'これは何？';

  @override
  String get cipherTabEncode => '暗号化';

  @override
  String get cipherTabDecode => '復号';

  @override
  String get cipherHelpTitle => '指し手がメッセージです';

  @override
  String get cipherHelpBody1 =>
      'これはメッセンジャーではありません。サーバーも配信も連絡先もありません。あるのは指し手の並びだけで、ご自身でコピーして、何らかの方法で相手に届けます（チャット、メール、メモなど、お好きな方法で）。パスワードを知らずに指し手を見た人には、ごく普通のチェスの対局にしか見えません。';

  @override
  String get cipherHelpBody2 =>
      '短いメッセージ（おおよそ200文字まで）が最も確実です。長いメッセージでは、盤上のランダムな経路が途中でチェックメイト／ステイルメイトで終わることがあり、その場合は自動的にやり直されます。';

  @override
  String get cipherHelpWarning =>
      'パスワードをなくす＝メッセージは永久に失われます。復元方法も「パスワードを忘れた」機能もありません。';

  @override
  String cipherPasswordTooShort(int min) {
    return 'パスワードが短すぎます（$min文字以上）。';
  }

  @override
  String get cipherMovesCopied => '指し手をコピーしました';

  @override
  String get cipherEncodeIntro =>
      'パスワードでテキストを暗号化します。結果はごく普通のチェスの対局に見えます。短いメッセージ（おおよそ200文字まで）が最も確実です。長いメッセージでは、盤上のランダムな経路が途中でチェックメイト／ステイルメイトで終わることがあります。';

  @override
  String get cipherMessageLabel => 'メッセージ';

  @override
  String get passwordLabel => 'パスワード';

  @override
  String get cipherEncodeButton => '暗号化してチェスの対局で表示';

  @override
  String cipherHalfMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count手（片側）',
    );
    return '$_temp0';
  }

  @override
  String get cipherCopyMoves => '指し手をコピー';

  @override
  String get cipherPlayback => '再生：';

  @override
  String cipherLengthOk(int length) {
    return '$length文字 – 確実な範囲内です。';
  }

  @override
  String cipherLengthRisky(int length) {
    return '$length文字 – うまくいく場合もありますが、やり直しが増えやすくなります。';
  }

  @override
  String cipherLengthTooLong(int length) {
    return '$length文字 – 推奨範囲を大きく超えています。';
  }

  @override
  String get cipherNoValidMoves => '入力に有効な指し手が見つかりません。';

  @override
  String get cipherDecodeIntro => '指し手（「暗号化」タブのもの）とパスワードを貼り付けると、メッセージを取り戻せます。';

  @override
  String get cipherPasteMovesLabel => '指し手を貼り付け';

  @override
  String get cipherDecodeButton => 'メッセージを復号';

  @override
  String get cipherDecodedMessage => '復号されたメッセージ：';

  @override
  String cipherMoveCounter(int ply, int total) {
    return '$ply / $total 手';
  }

  @override
  String get cipherPause => '一時停止';

  @override
  String get cipherPlay => '再生';

  @override
  String get cipherStopReset => '停止してリセット';

  @override
  String get cipherSpeedFast => '速い';

  @override
  String get cipherSpeedNormal => '標準';

  @override
  String cipherErrorTooLong(int limit) {
    return 'ビジュアル暗号にはメッセージが長すぎます（上限：$limit手）。短いメッセージか短いパスワードを使ってください。';
  }

  @override
  String get cipherErrorTerminal =>
      '符号化の途中で暗号が終局（チェックメイト／ステイルメイト）に達しました。メッセージかパスワードを変更してください。';

  @override
  String cipherErrorInvalidMove(String move) {
    return '指し手の並びのこの位置で無効または不可能な手です：「$move」';
  }

  @override
  String get cipherErrorUnknown => '暗号の符号化中に不明なエラーが発生しました。';

  @override
  String cipherErrorTooManyMoves(int limit) {
    return 'ビジュアル暗号には指し手が多すぎます（上限：$limit手）。';
  }

  @override
  String get cipherErrorNoHeader => '有効な暗号の指し手の並びではありません（ヘッダーがないか誤っています）。';

  @override
  String get cipherErrorCorrupt => '暗号データが破損しています（長さがヘッダーと一致しません）。';

  @override
  String get cipherErrorWrongPassword => 'パスワードが違うか、データが破損しています。';

  @override
  String get connNotConnected => 'まだ接続されていません';

  @override
  String get connDisconnected => '接続が切れました';

  @override
  String connChatFriend(String text) {
    return '相手：  $text';
  }

  @override
  String connChatMe(String text) {
    return '自分：  $text';
  }

  @override
  String get connNotDecryptable => '[復号できません]';

  @override
  String get connConnectedE2e => '接続済み・エンドツーエンド暗号化。';

  @override
  String get connConnectedNoKey => '接続済み（鍵がありません！）。';

  @override
  String get connCreatingInvite => '招待を作成しています…';

  @override
  String get connInviteReady => '招待コードの準備ができました。相手に送ってください。';

  @override
  String get connConnecting => '接続しています…';

  @override
  String get connKeysExchanged => '鍵を交換しました。接続しています…';

  @override
  String get connErrorAnswerInvalid => 'エラー：返信コードが無効です';

  @override
  String get connCreatingAnswer => '返信を作成しています…';

  @override
  String get connAnswerReady => '返信コードの準備ができました。送り返してください。';

  @override
  String get connErrorInviteInvalid => 'エラー：招待コードが無効です';

  @override
  String get codeCopied => 'コードをコピーしました';

  @override
  String get connAbortedMismatch => '接続を中止しました – セキュリティコードが一致しませんでした。';

  @override
  String get connTitle => 'オンライン接続（暗号化）';

  @override
  String get connStartChess => 'チェス開始';

  @override
  String get fingerprintCompareTitle => 'セキュリティコードを確認';

  @override
  String get fingerprintCompareBody =>
      'このコードを相手に読み上げてください。直接会うか、招待コードとは別の手段で伝えます。双方に同じコードが表示されている場合にのみ、接続は中間者攻撃に対して安全です。';

  @override
  String get fingerprintNoMatch => '一致しない';

  @override
  String get fingerprintMatch => '一致する';

  @override
  String get connRoleIntro =>
      '1人が招待し、もう1人が参加します。鍵はコードに含まれて届きます。ハンドシェイク以降、すべてがエンドツーエンドで暗号化されます。';

  @override
  String get connInviteButton => '招待する（コード作成）';

  @override
  String get connJoinButton => '参加する（コード入力）';

  @override
  String get copyCode => 'コードをコピー';

  @override
  String get connCodeNetworkInfo =>
      'このコードには鍵だけでなく、ネットワーク情報（お使いの端末のローカル IP アドレスを含む）も含まれており、接続の確立には公開の Google STUN サーバー（stun.l.google.com）を使用します。本当に一緒に対局したい相手とだけ共有してください。';

  @override
  String get connHostStep1 => '1. この招待コードを相手に送ってください：';

  @override
  String get connHostStep2 => '2. 相手の返信コードをここに貼り付けてください：';

  @override
  String get connPasteAnswerHint => '返信コードを貼り付け…';

  @override
  String get connConnectButton => '接続';

  @override
  String get connGuestStep1 => '1. 相手の招待コードを貼り付けてください：';

  @override
  String get connPasteInviteHint => '招待コードを貼り付け…';

  @override
  String get connCreateAnswerButton => '返信を作成';

  @override
  String get connGuestStep2 => '2. この返信コードを相手に送り返してください：';

  @override
  String get connTestChat => '暗号化テストチャット：';

  @override
  String get messageHint => 'メッセージ…';

  @override
  String get send => '送信';

  @override
  String get connWireCiphertext => '実際に回線を流れたのはこちらです（暗号文）：';

  @override
  String onlineDisconnectedReason(String reason) {
    return '接続が切れました：$reason。';
  }

  @override
  String get onlineOpponentResigned => '相手が投了しました – あなたの勝ちです！';

  @override
  String get onlineConnectionLost => '相手との接続が切れました。';

  @override
  String get onlineResignQuestion => '投了しますか？';

  @override
  String get onlineResignConfirm => '本当にこの対局を投了しますか？';

  @override
  String get cancel => 'キャンセル';

  @override
  String get onlineResign => '投了';

  @override
  String get onlineYouResigned => '投了しました。';

  @override
  String get back => '戻る';

  @override
  String get onlineCheckmateWin => 'チェックメイト – あなたの勝ちです！';

  @override
  String get onlineCheckmateLose => 'チェックメイト – あなたの負けです。';

  @override
  String get onlineDrawResult => '引き分けです。';

  @override
  String get onlineStatusConnectionLost => '接続が切れました';

  @override
  String get onlineYourTurn => 'あなたの手番';

  @override
  String get onlineOpponentsTurn => '相手の手番';

  @override
  String get onlineYourTurnCheck => 'あなたの手番  –  チェック！';

  @override
  String get onlineOpponentsTurnCheck => '相手の手番  –  チェック！';

  @override
  String onlineTitle(String side) {
    return 'オンラインチェス（$side）';
  }

  @override
  String get onlineRoomTooltip => 'プライベートルーム（メッセージとファイル）';

  @override
  String get onlineFooter => '暗号化された対局 – すべての指し手はエンドツーエンドで暗号化されて送られます。';

  @override
  String get lineErrorFlood => '相手が一度に大量に送信しています';

  @override
  String get lineErrorUndecryptable => 'メッセージを復号できませんでした';

  @override
  String get lineErrorSendFailed => '送信に失敗しました';

  @override
  String get roomErrorEvicted => 'メモリから削除されました（ファイルが多すぎます）';

  @override
  String roomErrorMaxChars(int max) {
    return '$max文字までです。';
  }

  @override
  String get roomErrorNotSent => '未送信';

  @override
  String get roomErrorMaxFileSize => '1ファイルあたり最大 100 MB です。';

  @override
  String get roomErrorTooManyTransfers => '現在転送中のファイルが多すぎます。届くまでお待ちください。';

  @override
  String get roomErrorTransferAborted => '転送が中断されました';

  @override
  String get roomErrorCancelled => 'キャンセルしました';

  @override
  String get roomErrorCancelledBySender => '送信者がキャンセルしました';

  @override
  String get roomErrorWrongOrder => 'パーツの順序が正しくありません';

  @override
  String get roomErrorCorrupt => 'データが破損しています';

  @override
  String get roomErrorWrongLength => 'パーツの長さが正しくありません';

  @override
  String get roomErrorTornOff => '転送が途切れました';

  @override
  String get roomErrorIncomplete => 'ファイルが不完全です';

  @override
  String get roomErrorChecksum => 'チェックサムが不正です – ファイルを破棄しました';

  @override
  String voiceFileName(String time) {
    return 'ボイスメッセージ-$time';
  }

  @override
  String get roomFriend => '相手';

  @override
  String get roomYou => 'あなた';

  @override
  String get roomRecordingDiscarded => '録音を破棄しました。';

  @override
  String get roomRecordingDiscardedOffline => '接続が切れました – 録音を破棄しました。';

  @override
  String get roomNoMicrophone =>
      'マイクがありません：マイクへのアクセスを許可してください（ブラウザー：アドレス横の鍵アイコン）。';

  @override
  String get roomRecordingTooShort => '録音が短すぎるか読み取れません – 何も送信されていません。';

  @override
  String get roomVoiceNotSent => 'ボイスメッセージは送信されませんでした。';

  @override
  String roomFileTooBig(String name) {
    return '$name：100 MB を超えています – 送信されませんでした。';
  }

  @override
  String get roomFileNotSent => 'ファイルは送信されませんでした。';

  @override
  String get roomFileUnreadable => 'ファイルを読み込めませんでした。';

  @override
  String get roomTitle => 'プライベートルーム';

  @override
  String get roomSubtitle => 'エンドツーエンド暗号化 · サーバーなし';

  @override
  String get roomSaveFailed => '保存できません。';

  @override
  String get roomEmptyTitle => 'お二人だけの空間';

  @override
  String get roomEmptyBody =>
      'メッセージ、画像、音声録音、PDF、動画は端末から端末へ直接届きます。暗号化され、サーバーもアカウントも不要です。どこにも保存されません。ルームを閉じると履歴は消えます。';

  @override
  String get roomSendFileTooltip => 'ファイルを送信（画像、PDF、音声、動画…）';

  @override
  String get roomMessageHint => 'メッセージ';

  @override
  String get roomRecordVoiceTooltip => 'ボイスメッセージを録音';

  @override
  String get roomDiscardRecordingTooltip => '録音を破棄';

  @override
  String roomRecordingSemantics(int minutes, String seconds) {
    return '録音中、$minutes分$seconds秒';
  }

  @override
  String roomRecordingRemaining(int seconds) {
    return '残り$seconds秒';
  }

  @override
  String get roomRecordingRunning => '録音中…';

  @override
  String get roomSendVoiceTooltip => 'ボイスメッセージを送信';

  @override
  String roomFileSemantics(String name, String size) {
    return 'ファイル $name、$size';
  }

  @override
  String get roomDelivered => '配信済み';

  @override
  String get roomSent => '送信済み';

  @override
  String roomBubbleSemantics(String sender, String time, String content) {
    return '$sender、$time：$content';
  }

  @override
  String get save => '保存';

  @override
  String get roomNoPreview => 'プレビューなし（画像が大きすぎるか形式が不明です）– 保存して表示してください。';

  @override
  String get roomImageCannotShow => 'ここでは画像を表示できません';

  @override
  String get shareMessage =>
      'Honey Badger Chess – コンピューターと対戦、1台の端末で2人対戦、またはオンラインで端末から端末へ直接。アカウント不要：';

  @override
  String get shareOpenFailed => '開けませんでした – リンクのコピーは使えます。';

  @override
  String get shareMenuUnavailable => '共有メニューを利用できません – リンクのコピーは使えます。';

  @override
  String get linkCopied => 'リンクをコピーしました';

  @override
  String get shareTitle => 'Honey Badger Chess を共有';

  @override
  String get shareIntro =>
      'アプリを友だちに送るか、QRコードを読み取ってもらいましょう。選んだアプリはタップしたときにだけ開きます。';

  @override
  String get shareMoreApps => 'その他のアプリ（共有メニュー）';

  @override
  String get shareNoLinkApps =>
      'Instagram、TikTok、Telegram には専用の共有リンクがありません。端末にインストールされている場合にのみ共有メニューに表示されます。';

  @override
  String get copyLink => 'リンクをコピー';

  @override
  String get shareQrHint => 'スマートフォンのカメラで読み取るとアプリが開きます。\nQRコードはお使いの端末で生成されます。';

  @override
  String qrCodeSemantics(String data) {
    return 'QRコード：$data';
  }

  @override
  String get getOnPhoneTitle => 'スマホで使う';

  @override
  String get getOnPhoneHint => 'Android アプリ、または iPhone のアプリとして';

  @override
  String get androidDownload => 'Android アプリをダウンロード';

  @override
  String get androidInstallHelp =>
      'ファイルを開き、「インストール」をタップします。Android は、ブラウザーにアプリのインストールを許可するかを一度だけ確認します。Play ストア以外のアプリでは通常のことです。アカウント不要、広告なし。';

  @override
  String get androidOld32bit => '古いスマホ（32ビット）ですか？ こちらのバージョンを使ってください';

  @override
  String get allVersionsChecksums => 'すべてのバージョン + チェックサム（SHA-256）';

  @override
  String get iosHeading => 'iPhone と iPad';

  @override
  String get iosInstallHelp =>
      'このページを Safari で開く → 共有アイコン（矢印付きの四角）→「ホーム画面に追加」。その後、アプリはアドレスバーなしで通常のアプリのように起動します。';

  @override
  String get noDownloadHeading => 'ダウンロード不要（どのスマホでも）';

  @override
  String get noDownloadHelp =>
      'Android/Chrome：メニュー ⋮ →「アプリをインストール」または「ホーム画面に追加」。';

  @override
  String get laptopToPhoneHeading => 'パソコンからスマホへ';

  @override
  String get scanWithCamera => 'スマートフォンのカメラで読み取ってください：';

  @override
  String qrToAppAddress(String url) {
    return 'アプリのアドレス $url のQRコード';
  }

  @override
  String get legalTitle => '法的情報';

  @override
  String get legalPrivacy => 'プライバシーポリシー';

  @override
  String get legalImprint => '運営者情報（Impressum）';

  @override
  String get legalLicenses => 'オープンソースライセンス';

  @override
  String get legalGermanBinding => 'このテキストはドイツ語版のみです。法的拘束力を持つのはドイツ語版です。';

  @override
  String get languageTitle => '言語';

  @override
  String get languageDevice => '端末の言語';

  @override
  String get languageSearchHint => '言語を検索…';

  @override
  String get languageNoMatch => '言語が見つかりません';

  @override
  String get supportTitle => 'Honey Badger Chess を応援';

  @override
  String get supportBody =>
      'このアプリは無料で、広告はありません。オンライン対局は端末の間で直接行われます。それでも何か残したい方は、PayPal で任意の寄付ができます：';

  @override
  String get copyFailedSelectLink => 'コピーできません – リンクを選択してください';

  @override
  String get startVsBadger => 'アナグマと対戦';

  @override
  String get startVsBadgerHint => 'コンピューターと対戦 · 3段階';

  @override
  String get startTwoPlayers => '2人で対戦';

  @override
  String get startTwoPlayersHint => '1台の端末で交互に指す';

  @override
  String get startOnline => 'オンライン – 直接';

  @override
  String get startOnlineHint => 'サーバー・アカウント不要、エンドツーエンド暗号化';

  @override
  String get startCipherHint => 'テキストをチェスの対局に隠す';

  @override
  String get startShare => '共有';

  @override
  String get startSupport => '応援';

  @override
  String get themeDark => 'ダーク';

  @override
  String get themeLight => 'ライト';

  @override
  String get soundOn => 'サウンドオン';

  @override
  String get soundOff => 'サウンドオフ';

  @override
  String get startTagline => '噛みつくチェス。端末から端末へ直接。';

  @override
  String get logoSemantics => 'ロゴ：チェスのナイトの前にいるラーテル';

  @override
  String updateTitel(String version) {
    return '新しいバージョン $version があります';
  }

  @override
  String get updateText => 'ブラウザがファイルをダウンロードします。その後ファイルを開いて「インストール」をタップしてください。';

  @override
  String get updateJetzt => '今すぐ更新';

  @override
  String get updateSpaeter => '後で';

  @override
  String get onlineWaitingPeer => '相手のアプリを待っています…';

  @override
  String get onlineStatusUpdateBoth => 'お互いにアプリを更新してください';

  @override
  String get onlineUpdateBothTitle => 'アプリのバージョンが異なります';

  @override
  String get onlineUpdateBothBody =>
      '相手のアプリのバージョンが古いか新しいです。誤った手が生じないよう、対局は行いません。お互いにアプリを更新して、再接続してください。';

  @override
  String get onlineDesync => '両方の盤面が一致しなくなりました。誤った手が生じないよう、対局を終了しました。';

  @override
  String get onlineMoreActions => 'その他の操作';

  @override
  String get onlineOfferDraw => '引き分けを提案';

  @override
  String get onlineDrawOfferPending => '引き分けを提案しました – 返答を待っています…';

  @override
  String get onlineDrawOfferTitle => '引き分けの提案';

  @override
  String get onlineDrawOfferBody => '相手が引き分けを提案しています。受けますか？';

  @override
  String get onlineAccept => '承諾';

  @override
  String get onlineDecline => '拒否';

  @override
  String get onlineDrawAgreed => '合意により引き分けです。';

  @override
  String get onlineDrawDeclined => '引き分けの提案は断られました。';

  @override
  String get onlineRequestUndo => '一手戻しを依頼';

  @override
  String get onlineUndoPending => '一手戻しを依頼しました – 返答を待っています…';

  @override
  String get onlineUndoRequestTitle => '一手戻しの依頼';

  @override
  String get onlineUndoRequestBody => '相手が最後の一手を戻したいと言っています。よろしいですか？';

  @override
  String get onlineUndoDone => '一手戻しました。';

  @override
  String get onlineUndoDeclined => '一手戻しの依頼は断られました。';

  @override
  String get onlineOfferExpired => 'この提案は無効になりました。';

  @override
  String get promotionTitle => '昇格する駒を選択…';

  @override
  String get aiColorChoice => '色を選ぶ';

  @override
  String get aiColorWhite => '白でプレイ';

  @override
  String get aiColorBlack => '黒でプレイ';

  @override
  String get aiColorRandom => 'ランダムな色';

  @override
  String gameYouPlayBlack(String level) {
    return 'あなたは黒（下側）· レベル：$level';
  }

  @override
  String get shareCode => 'コードを共有';

  @override
  String announceMove(String piece, String square) {
    return '$pieceが$squareへ';
  }

  @override
  String announceCapture(String piece, String square) {
    return '$pieceが$squareで取る';
  }

  @override
  String announceCastleShort(String side) {
    return '$side：キングサイドキャスリング';
  }

  @override
  String announceCastleLong(String side) {
    return '$side：クイーンサイドキャスリング';
  }

  @override
  String announcePromotion(String move, String piece) {
    return '$move、$pieceにプロモーション';
  }

  @override
  String announceCheck(String move) {
    return '$move。チェック！';
  }

  @override
  String announceCheckmate(String move) {
    return '$move。チェックメイト。';
  }

  @override
  String announceStalemate(String move) {
    return '$move。ステイルメイト – 引き分け。';
  }

  @override
  String get connHelpTitle => '接続のしかた';

  @override
  String get connHelpStep1 => '1. 一人が招待し、共有やコピーなどで招待コードを相手に送ります。';

  @override
  String get connHelpStep2 => '2. もう一人が参加し、コードを貼り付けて返信コードを送り返します。';

  @override
  String get connHelpStep3 => '3. 招待した人が返信コードを貼り付けて接続します。';

  @override
  String get connHelpStep4 =>
      '4. 二人でセキュリティコードを確認します。電話か直接会って確認するのがおすすめです。同じ場合にのみ承認してください。';

  @override
  String get connHelpNetwork =>
      '知っておくと便利：接続を確立するため、アプリはGoogleのSTUNサービスを使います。このサービスにはお互いのIPアドレスが見えますが、指し手やメッセージは見えません。一部のネットワーク（会社のネットワークやモバイル回線など）では接続できないことがあります。その場合は、モバイル回線の代わりにWi-Fiなど、別のネットワークを使うとうまくいくことがよくあります。';

  @override
  String get close => '閉じる';
}
