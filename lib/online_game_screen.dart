import 'dart:async';
import 'dart:convert';
// Flutter 3.50 markiert flutter/material als veraltet (Nachfolger: Paket
// material_ui). Umstieg erst als eigener PR, weil Plugins (flutter_webrtc,
// qr_flutter) noch flutter/material nutzen.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:chess/chess.dart' as ch;
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'board_mode_prefs.dart';
import 'crypto_service.dart';
import 'hbc_feedback.dart';
import 'l10n/l10n.dart';
import 'move_codec.dart';
import 'raum/raum_dienst.dart';
import 'raum/raum_screen.dart';
import 'raum/sichere_leitung.dart';
import 'ui/hbc_theme.dart';
import 'widgets/board_surface.dart';

/// Schach ueber die bereits verbundene, verschluesselte WebRTC-Leitung.
/// Der Host spielt Weiss, der Gast Schwarz. Jeder Zug wird verschluesselt
/// uebertragen.
/// Routenname der Online-Partie – damit „Zurück“ am Spielende auch aus dem
/// geöffneten Raum heraus genau bis vor die Partie springt.
const String onlinePartieRoute = '/online-partie';

class OnlineGameScreen extends StatefulWidget {
  final RTCDataChannel channel;
  final CryptoService crypto;
  final bool amWhite; // Host = true (Weiss), Gast = false (Schwarz)
  final RTCPeerConnection? peerConnection;

  const OnlineGameScreen({
    super.key,
    required this.channel,
    required this.crypto,
    required this.amWhite,
    this.peerConnection,
  });

  @override
  State<OnlineGameScreen> createState() => _OnlineGameScreenState();
}

class _OnlineGameScreenState extends State<OnlineGameScreen> {
  late ch.Chess _game;
  String? _selected;
  Set<String> _targets = {};
  String? _lastFrom;
  String? _lastTo;
  bool _gameEnded = false;
  bool _peerConnected = true;
  bool _use3D = false;

  @override
  void initState() {
    super.initState();
    _game = ch.Chess();
    _loadBoardMode();
    // Ab hier läuft alles über die gesicherte Leitung (Warteschlange für
    // Ver-/Entschlüsseln): Schachzüge hier, Nachrichten/Dateien im Raum.
    _leitung = SichereLeitung.webrtc(widget.channel, widget.crypto);
    _raum = RaumDienst(eingang: _leitung.nachrichten, sende: _leitung.sende);
    _raum.addListener(_raumGeaendert);
    _spielAbo = _leitung.nachrichten.listen(_spielNachricht);
    _leitung.beiAbbruch = (grund) {
      if (!mounted) return;
      setState(() => _peerConnected = false);
      _raum.trennen();
      _endGame(tr.onlineDisconnectedReason(grund));
    };
    widget.channel.onDataChannelState = (state) {
      if (state == RTCDataChannelState.RTCDataChannelClosed ||
          state == RTCDataChannelState.RTCDataChannelClosing) {
        _handleDisconnect();
      }
    };
    widget.peerConnection?.onConnectionState = (state) {
      if (state == RTCPeerConnectionState.RTCPeerConnectionStateFailed ||
          state == RTCPeerConnectionState.RTCPeerConnectionStateDisconnected ||
          state == RTCPeerConnectionState.RTCPeerConnectionStateClosed) {
        _handleDisconnect();
      }
    };
  }

  late final SichereLeitung _leitung;
  late final RaumDienst _raum;
  StreamSubscription<Map<String, dynamic>>? _spielAbo;

  void _raumGeaendert() {
    if (mounted) setState(() {});
  }

  void _spielNachricht(Map<String, dynamic> m) {
    final clear = jsonEncode(m);
    if (isResignPayload(clear)) {
      // Eine Aufgabe nach Spielende ist kein gueltiges Ereignis mehr
      // (z.B. eine verspaetete/wiederholte Nachricht) - ignorieren.
      if (_gameEnded || _game.game_over) return;
      _endGame(tr.onlineOpponentResigned);
      return;
    }
    final move = decodeMovePayload(clear);
    if (move != null) _applyRemoteMove(move.from, move.to, move.ply);
  }

  void _raumOeffnen() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => RaumScreen(raum: _raum)));
  }

  @override
  void dispose() {
    _spielAbo?.cancel();
    _raum.removeListener(_raumGeaendert);
    _raum.dispose();
    _leitung.schliessen();
    super.dispose();
  }

  Future<void> _loadBoardMode() async {
    final use3D = await loadUse3DBoard();
    if (!mounted) return;
    setState(() => _use3D = use3D);
  }

  void _toggleBoardMode() {
    setState(() => _use3D = !_use3D);
    saveUse3DBoard(_use3D);
  }

  void _handleDisconnect() {
    if (!mounted || _gameEnded) return;
    setState(() => _peerConnected = false);
    _raum.trennen();
    _endGame(tr.onlineConnectionLost);
  }

  Future<void> _resign() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l10n.onlineResignQuestion),
        content: Text(ctx.l10n.onlineResignConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(ctx.l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(ctx.l10n.onlineResign),
          ),
        ],
      ),
    );
    if (confirmed != true || _gameEnded) return;
    if (_peerConnected) {
      try {
        final payload = encodeResignPayload();
        await _leitung.sende(jsonDecode(payload) as Map<String, dynamic>);
      } catch (_) {
        // Wenn das Senden fehlschlaegt, trotzdem lokal beenden.
      }
    }
    _endGame(tr.onlineYouResigned);
  }

  void _endGame(String msg) {
    if (!mounted || _gameEnded) return;
    _gameEnded = true;
    HbcFeedback.gameEnd();
    setState(() {});
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l10n.gameOverTitle),
        content: Text(msg),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              // Auch wenn der Raum gerade offen ist: zurück bis vor die Partie.
              final nav = Navigator.of(context);
              nav.popUntil(
                (r) => r.settings.name == onlinePartieRoute || r.isFirst,
              );
              if (nav.canPop()) nav.pop();
            },
            child: Text(ctx.l10n.back),
          ),
        ],
      ),
    );
  }

  bool get _myTurn => (_game.turn == ch.Chess.WHITE) == widget.amWhite;

  void _onSquareTap(String square) {
    if (_game.game_over || !_myTurn || _gameEnded) return;

    if (_selected != null && _targets.contains(square)) {
      _makeLocalMove(_selected!, square);
      return;
    }

    final piece = _game.get(square);
    // Nur eigene Figuren auswaehlen.
    final myColor = widget.amWhite ? ch.Chess.WHITE : ch.Chess.BLACK;
    if (piece != null && piece.color == myColor && _game.turn == myColor) {
      final moves = _game.generate_moves({'square': square});
      setState(() {
        _selected = square;
        _targets = moves.map((m) => m.toAlgebraic).toSet();
      });
    } else {
      setState(() {
        _selected = null;
        _targets = {};
      });
    }
  }

  Future<void> _makeLocalMove(String from, String to) async {
    final chosen = resolveMove(_game, from, to);
    if (chosen == null) return;
    final captured = chosen.captured != null;
    _game.move(chosen);
    captured ? HbcFeedback.capture() : HbcFeedback.move();
    if (_game.in_check) HbcFeedback.check();
    setState(() {
      _lastFrom = from;
      _lastTo = to;
      _selected = null;
      _targets = {};
    });
    // Zug verschluesselt an den Gegner schicken.
    final payload = encodeMovePayload(from, to, _game.history.length);
    try {
      await _leitung.sende(jsonDecode(payload) as Map<String, dynamic>);
    } catch (_) {
      _handleDisconnect();
      return;
    }
    _checkEnd();
  }

  void _applyRemoteMove(String from, String to, int ply) {
    if (!canAcceptRemoteMove(
      game: _game,
      amWhite: widget.amWhite,
      gameEnded: _gameEnded,
      ply: ply,
    )) {
      return;
    }
    // Zusaetzlich zur Zugrecht-Pruefung oben: die gezogene Figur muss dem
    // Gegner gehoeren (Verteidigung in der Tiefe, falls die Turn-Logik
    // irgendwo anders einmal falsch verdrahtet wird).
    final opponentColor = widget.amWhite ? ch.Chess.BLACK : ch.Chess.WHITE;
    final piece = _game.get(from);
    if (piece == null || piece.color != opponentColor) return;
    final chosen = resolveMove(_game, from, to);
    if (chosen == null) return;
    final captured = chosen.captured != null;
    _game.move(chosen);
    captured ? HbcFeedback.capture() : HbcFeedback.move();
    if (_game.in_check) HbcFeedback.check();
    if (!mounted) return;
    setState(() {
      _lastFrom = from;
      _lastTo = to;
      _selected = null;
      _targets = {};
    });
    _checkEnd();
  }

  void _checkEnd() {
    if (!_game.game_over) return;
    String msg;
    if (_game.in_checkmate) {
      final winnerWhite = _game.turn != ch.Chess.WHITE;
      final iWon = winnerWhite == widget.amWhite;
      msg = iWon ? tr.onlineCheckmateWin : tr.onlineCheckmateLose;
    } else {
      msg = tr.onlineDrawResult;
    }
    _endGame(msg);
  }

  String _status(AppLocalizations l) {
    if (!_peerConnected) return l.onlineStatusConnectionLost;
    if (_game.game_over) {
      if (_game.in_checkmate) return l.statusCheckmate;
      return l.statusDraw;
    }
    if (_game.in_check) {
      return _myTurn ? l.onlineYourTurnCheck : l.onlineOpponentsTurnCheck;
    }
    return _myTurn ? l.onlineYourTurn : l.onlineOpponentsTurn;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.onlineTitle(widget.amWhite ? l.sideWhite : l.sideBlack)),
        actions: [
          IconButton(
            tooltip: l.onlineRoomTooltip,
            onPressed: _raumOeffnen,
            icon: Badge(
              isLabelVisible: _raum.ungelesen > 0,
              label: Text('${_raum.ungelesen}'),
              backgroundColor: const Color(0xFFD4AF37),
              textColor: const Color(0xFF14110D),
              child: const Icon(Icons.forum_outlined),
            ),
          ),
          IconButton(
            tooltip: _use3D ? l.boardViewTop : l.boardViewTable,
            icon: Icon(_use3D ? Icons.grid_on : Icons.view_in_ar),
            onPressed: _toggleBoardMode,
          ),
          IconButton(
            tooltip: l.onlineResign,
            icon: const Icon(Icons.flag),
            onPressed: (_gameEnded || _game.game_over) ? null : _resign,
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: HbcColors.surface,
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Text(
              _status(l),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: (_game.in_check && !_game.game_over)
                    ? HbcColors.danger
                    : HbcColors.ink,
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: BoardSurface(
                    game: _game,
                    use3D: _use3D,
                    selected: _selected,
                    targets: _targets,
                    lastFrom: _lastFrom,
                    lastTo: _lastTo,
                    flipped: !widget.amWhite,
                    onSquareTap: _onSquareTap,
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              l.onlineFooter,
              style: TextStyle(color: HbcColors.inkMuted, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}
