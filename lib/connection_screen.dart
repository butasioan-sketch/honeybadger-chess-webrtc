import 'dart:async';
import 'dart:convert';
// Flutter 3.50 markiert flutter/material als veraltet (Nachfolger: Paket
// material_ui). Umstieg erst als eigener PR, weil Plugins (flutter_webrtc,
// qr_flutter) noch flutter/material nutzen.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:share_plus/share_plus.dart';
import 'crypto_service.dart';
import 'hbc_feedback.dart';
import 'l10n/l10n.dart';
import 'online_game_screen.dart';
import 'ui/hbc_theme.dart';
import 'widgets/verbindungs_hilfe.dart';

class ConnectionScreen extends StatefulWidget {
  const ConnectionScreen({super.key});
  @override
  State<ConnectionScreen> createState() => _ConnectionScreenState();
}

enum _Role { none, host, guest }

class _ConnectionScreenState extends State<ConnectionScreen> {
  RTCPeerConnection? _pc;
  RTCDataChannel? _channel;
  final CryptoService _crypto = CryptoService();
  _Role _role = _Role.none;
  bool _connected = false;
  bool _fingerprintConfirmed = false;
  bool _busy = false;
  String _status = tr.connNotConnected;

  // Nur als Host gesetzt: eigener Public Key + eigene Angebots-SDP, damit
  // _hostAcceptAnswer() spaeter das vollstaendige Handschlag-Transkript
  // fuer die MITM-Fingerprint-Ableitung bauen kann (Audit S1).
  List<int>? _myPubBytes;
  String? _mySdp;

  String _localCode = '';
  String _lastCipher = '';
  final TextEditingController _remoteCtrl = TextEditingController();
  final TextEditingController _msgCtrl = TextEditingController();
  final List<String> _log = [];

  final Map<String, dynamic> _config = {
    'iceServers': [
      {'urls': 'stun:stun.l.google.com:19302'},
    ],
  };

  @override
  void dispose() {
    _remoteCtrl.dispose();
    _msgCtrl.dispose();
    _channel?.close();
    _pc?.close();
    super.dispose();
  }

  // Signal-Code = SDP + Typ + oeffentlicher Schluessel, alles in einem Base64-Blob.
  String _encodeSignal(RTCSessionDescription d, List<int> pub) => base64Encode(
    utf8.encode(
      jsonEncode({'sdp': d.sdp, 'type': d.type, 'pub': base64Encode(pub)}),
    ),
  );

  Map<String, dynamic> _decodeSignal(String code) =>
      jsonDecode(utf8.decode(base64Decode(code.trim())));

  Future<RTCSessionDescription> _gatherComplete() async {
    final completer = Completer<void>();
    _pc!.onIceGatheringState = (state) {
      if (state == RTCIceGatheringState.RTCIceGatheringStateComplete) {
        if (!completer.isCompleted) completer.complete();
      }
    };
    await completer.future.timeout(
      const Duration(seconds: 4),
      onTimeout: () {},
    );
    final desc = await _pc!.getLocalDescription();
    return desc!;
  }

  void _setupCommon() {
    _pc!.onConnectionState = (state) {
      if (state == RTCPeerConnectionState.RTCPeerConnectionStateConnected) {
        setState(() => _connected = true);
      } else if (state == RTCPeerConnectionState.RTCPeerConnectionStateFailed ||
          state == RTCPeerConnectionState.RTCPeerConnectionStateDisconnected) {
        setState(() {
          _connected = false;
          _fingerprintConfirmed = false;
          _status = tr.connDisconnected;
        });
      }
    };
  }

  void _bindChannel(RTCDataChannel ch) {
    _channel = ch;
    ch.onMessage = (RTCDataChannelMessage msg) async {
      if (!_crypto.isReady) return;
      try {
        final clear = await _crypto.decrypt(msg.text);
        // Nachrichten des Spielprotokolls (z. B. `hallo` der schon
        // geöffneten Partie) gehören nicht in den Test-Chat.
        if (clear.startsWith('{"t":')) return;
        if (clear == '__START__') {
          // Audit S1: vor der Sicherheitscode-Bestaetigung ist die
          // Verbindung nicht als MITM-frei erwiesen - Spielstart ignorieren.
          if (!_fingerprintConfirmed) return;
          _openBoard(false);
          return;
        }
        if (!mounted) return;
        setState(() => _log.add(tr.connChatFriend(clear)));
      } catch (e) {
        if (!mounted) return;
        setState(() => _log.add(tr.connNotDecryptable));
      }
    };
    ch.onDataChannelState = (state) {
      if (state == RTCDataChannelState.RTCDataChannelOpen) {
        setState(() {
          _connected = true;
          _status = _crypto.isReady
              ? tr.connConnectedE2e
              : tr.connConnectedNoKey;
        });
      }
    };
  }

  Future<void> _startHost() async {
    setState(() {
      _busy = true;
      _role = _Role.host;
      _status = tr.connCreatingInvite;
    });
    _crypto.setRole(isHost: true);
    await _crypto.generateKeyPair();
    final myPub = await _crypto.myPublicKeyBytes();
    _pc = await createPeerConnection(_config);
    _setupCommon();
    final dc = await _pc!.createDataChannel('chess', RTCDataChannelInit());
    _bindChannel(dc);
    final offer = await _pc!.createOffer();
    await _pc!.setLocalDescription(offer);
    final full = await _gatherComplete();
    _myPubBytes = myPub;
    _mySdp = full.sdp;
    setState(() {
      _localCode = _encodeSignal(full, myPub);
      _busy = false;
      _status = tr.connInviteReady;
    });
  }

  Future<void> _hostAcceptAnswer() async {
    if (_remoteCtrl.text.trim().isEmpty) return;
    setState(() {
      _busy = true;
      _status = tr.connConnecting;
    });
    try {
      final data = _decodeSignal(_remoteCtrl.text);
      final guestPub = base64Decode(data['pub'] as String);
      // Audit S1: pub muss ein echter X25519-Public-Key sein (32 Byte) und
      // der Code-Typ muss zur erwarteten Rolle passen - sonst kein
      // manipulierter/vertauschter Code als gueltige Antwort durchgehen.
      if (guestPub.length != 32) {
        throw const FormatException(
          'Öffentlicher Schlüssel hat nicht die erwartete Länge.',
        );
      }
      if (data['type'] != 'answer') {
        throw const FormatException(
          'Das ist keine Antwort auf eine Einladung.',
        );
      }
      final guestSdp = data['sdp'] as String;
      await _crypto.deriveSharedKey(
        remotePublicKeyBytes: guestPub,
        myPublicKeyBytes: _myPubBytes!,
        mySdp: _mySdp!,
        remoteSdp: guestSdp,
      );
      await _pc!.setRemoteDescription(
        RTCSessionDescription(guestSdp, data['type']),
      );
      setState(() {
        _busy = false;
        _status = tr.connKeysExchanged;
      });
    } catch (e) {
      setState(() {
        _busy = false;
        _status = tr.connErrorAnswerInvalid;
      });
    }
  }

  Future<void> _guestCreateAnswer() async {
    if (_remoteCtrl.text.trim().isEmpty) return;
    setState(() {
      _busy = true;
      _role = _Role.guest;
      _status = tr.connCreatingAnswer;
    });
    _crypto.setRole(isHost: false);
    try {
      await _crypto.generateKeyPair();
      final myPub = await _crypto.myPublicKeyBytes();
      final data = _decodeSignal(_remoteCtrl.text);
      final hostPub = base64Decode(data['pub'] as String);
      // Audit S1: siehe _hostAcceptAnswer - dieselbe Pruefung spiegelverkehrt.
      if (hostPub.length != 32) {
        throw const FormatException(
          'Öffentlicher Schlüssel hat nicht die erwartete Länge.',
        );
      }
      if (data['type'] != 'offer') {
        throw const FormatException('Das ist keine Einladung.');
      }
      final hostSdp = data['sdp'] as String;
      _pc = await createPeerConnection(_config);
      _setupCommon();
      _pc!.onDataChannel = (dc) => _bindChannel(dc);
      await _pc!.setRemoteDescription(
        RTCSessionDescription(hostSdp, data['type']),
      );
      final answer = await _pc!.createAnswer();
      await _pc!.setLocalDescription(answer);
      final full = await _gatherComplete();
      // Erst jetzt ist die eigene Antwort-SDP bekannt - das Handschlag-
      // Transkript fuer den Fingerprint braucht alle vier Stuecke.
      await _crypto.deriveSharedKey(
        remotePublicKeyBytes: hostPub,
        myPublicKeyBytes: myPub,
        mySdp: full.sdp!,
        remoteSdp: hostSdp,
      );
      setState(() {
        _localCode = _encodeSignal(full, myPub);
        _remoteCtrl.clear();
        _busy = false;
        _status = tr.connAnswerReady;
      });
    } catch (e) {
      setState(() {
        _busy = false;
        _status = tr.connErrorInviteInvalid;
      });
    }
  }

  Future<void> _send() async {
    final text = _msgCtrl.text.trim();
    if (text.isEmpty ||
        _channel == null ||
        !_crypto.isReady ||
        !_fingerprintConfirmed) {
      return;
    }
    final encrypted = await _crypto.encrypt(text);
    _channel!.send(RTCDataChannelMessage(encrypted));
    if (!mounted) return;
    setState(() {
      _log.add(tr.connChatMe(text));
      _lastCipher = encrypted;
      _msgCtrl.clear();
    });
  }

  void _copy(String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.l10n.codeCopied),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  /// Teilt den Code über das Teilen-Menü des Geräts; klappt das nicht
  /// (z. B. Browser ohne Teilen-Funktion), wird er kopiert.
  Future<void> _share(String code) async {
    try {
      await SharePlus.instance.share(ShareParams(text: code));
    } catch (_) {
      if (mounted) _copy(code);
    }
  }

  Future<void> _startAsHost() async {
    if (!_fingerprintConfirmed) return;
    final enc = await _crypto.encrypt('__START__');
    _channel!.send(RTCDataChannelMessage(enc));
    _openBoard(true);
  }

  void _confirmFingerprint() {
    HbcFeedback.fingerprintConfirmed();
    setState(() => _fingerprintConfirmed = true);
  }

  Future<void> _rejectFingerprint() async {
    HbcFeedback.fingerprintRejected();
    await _channel?.close();
    await _pc?.close();
    if (!mounted) return;
    setState(() {
      _channel = null;
      _pc = null;
      _connected = false;
      _fingerprintConfirmed = false;
      _role = _Role.none;
      _localCode = '';
      _status = tr.connAbortedMismatch;
    });
  }

  void _openBoard(bool amWhite) {
    if (!mounted || _channel == null) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        settings: const RouteSettings(name: onlinePartieRoute),
        builder: (_) => OnlineGameScreen(
          channel: _channel!,
          crypto: _crypto,
          amWhite: amWhite,
          peerConnection: _pc,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.connTitle),
        actions: [
          IconButton(
            tooltip: l.connHelpTitle,
            icon: const Icon(Icons.help_outline),
            onPressed: () => zeigeVerbindungsHilfe(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _connected ? HbcColors.success : HbcColors.surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                _status,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 16),
            if (_connected && _crypto.isReady && !_fingerprintConfirmed)
              ..._fingerprintUi(l),
            if (_connected && _fingerprintConfirmed && _role == _Role.host)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: ElevatedButton.icon(
                  onPressed: _startAsHost,
                  icon: const Icon(Icons.sports_esports),
                  label: Text(l.connStartChess),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            if (_role == _Role.none) ..._roleChooser(l),
            if (_role == _Role.host) ..._hostUi(l),
            if (_role == _Role.guest) ..._guestUi(l),
            if (_connected && _fingerprintConfirmed) ..._chatUi(l),
          ],
        ),
      ),
    );
  }

  List<Widget> _fingerprintUi(AppLocalizations l) => [
    Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: HbcColors.goldDim,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Text(
              l.fingerprintCompareTitle,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              l.fingerprintCompareBody,
              style: TextStyle(color: HbcColors.inkMuted, fontSize: 12),
            ),
            const SizedBox(height: 12),
            Text(
              _crypto.fingerprint ?? '------',
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                letterSpacing: 4,
                fontFamily: 'monospace',
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _rejectFingerprint,
                    child: Text(l.fingerprintNoMatch),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _confirmFingerprint,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: HbcColors.success,
                      foregroundColor: HbcColors.istHell
                          ? Colors.white
                          : HbcColors.obsidian,
                    ),
                    child: Text(l.fingerprintMatch),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  ];

  List<Widget> _roleChooser(AppLocalizations l) => [
    Text(l.connRoleIntro, style: TextStyle(color: HbcColors.inkMuted)),
    const SizedBox(height: 20),
    ElevatedButton(
      onPressed: _busy ? null : _startHost,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
      child: Text(l.connInviteButton),
    ),
    const SizedBox(height: 12),
    OutlinedButton(
      onPressed: _busy ? null : () => setState(() => _role = _Role.guest),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
      child: Text(l.connJoinButton),
    ),
  ];

  List<Widget> _codeBox(AppLocalizations l, String label, String code) => [
    Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
    const SizedBox(height: 6),
    Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: HbcColors.surface,
        borderRadius: BorderRadius.circular(6),
      ),
      child: SelectableText(
        code,
        maxLines: 4,
        style: const TextStyle(fontSize: 11),
      ),
    ),
    const SizedBox(height: 6),
    Wrap(
      spacing: 8,
      runSpacing: 6,
      children: [
        OutlinedButton.icon(
          onPressed: () => _copy(code),
          icon: const Icon(Icons.copy, size: 18),
          label: Text(l.copyCode),
        ),
        OutlinedButton.icon(
          onPressed: () => _share(code),
          icon: const Icon(Icons.share, size: 18),
          label: Text(l.shareCode),
        ),
      ],
    ),
    const SizedBox(height: 6),
    // Audit S4: ehrlich sagen, was tatsaechlich im Code steckt - nicht nur
    // der Schluessel. Der Verbindungsaufbau selbst (STUN, ICE) ist noch
    // nicht verschluesselt.
    Text(
      l.connCodeNetworkInfo,
      style: TextStyle(fontSize: 11, color: HbcColors.inkMuted),
    ),
  ];

  Widget _pasteField(String hint) => TextField(
    controller: _remoteCtrl,
    maxLines: 3,
    decoration: InputDecoration(
      hintText: hint,
      border: const OutlineInputBorder(),
    ),
  );

  List<Widget> _hostUi(AppLocalizations l) => [
    if (_busy && _localCode.isEmpty)
      const Padding(
        padding: EdgeInsets.all(20),
        child: Center(child: CircularProgressIndicator()),
      ),
    if (_localCode.isNotEmpty) ...[
      ..._codeBox(l, l.connHostStep1, _localCode),
      const SizedBox(height: 20),
      Text(
        l.connHostStep2,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 6),
      _pasteField(l.connPasteAnswerHint),
      const SizedBox(height: 8),
      ElevatedButton(
        onPressed: _busy ? null : _hostAcceptAnswer,
        child: Text(l.connConnectButton),
      ),
    ],
  ];

  List<Widget> _guestUi(AppLocalizations l) => [
    Text(l.connGuestStep1, style: const TextStyle(fontWeight: FontWeight.bold)),
    const SizedBox(height: 6),
    _pasteField(l.connPasteInviteHint),
    const SizedBox(height: 8),
    ElevatedButton(
      onPressed: _busy ? null : _guestCreateAnswer,
      child: Text(l.connCreateAnswerButton),
    ),
    if (_localCode.isNotEmpty) ...[
      const SizedBox(height: 20),
      ..._codeBox(l, l.connGuestStep2, _localCode),
    ],
  ];

  List<Widget> _chatUi(AppLocalizations l) => [
    const SizedBox(height: 20),
    const Divider(),
    Text(l.connTestChat, style: const TextStyle(fontWeight: FontWeight.bold)),
    const SizedBox(height: 8),
    Container(
      height: 150,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: HbcColors.surface,
        borderRadius: BorderRadius.circular(6),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: _log.map((z) => Text(z)).toList(),
        ),
      ),
    ),
    const SizedBox(height: 8),
    Row(
      children: [
        Expanded(
          child: TextField(
            controller: _msgCtrl,
            decoration: InputDecoration(
              hintText: l.messageHint,
              border: const OutlineInputBorder(),
            ),
          ),
        ),
        const SizedBox(width: 8),
        ElevatedButton(onPressed: _send, child: Text(l.send)),
      ],
    ),
    if (_lastCipher.isNotEmpty) ...[
      const SizedBox(height: 12),
      Text(
        l.connWireCiphertext,
        style: TextStyle(fontSize: 12, color: HbcColors.inkMuted),
      ),
      const SizedBox(height: 4),
      Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: HbcColors.surface,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          _lastCipher.length > 80
              ? '${_lastCipher.substring(0, 80)} ...'
              : _lastCipher,
          style: hbcMono.copyWith(fontSize: 10, color: HbcColors.gold),
        ),
      ),
    ],
  ];
}
