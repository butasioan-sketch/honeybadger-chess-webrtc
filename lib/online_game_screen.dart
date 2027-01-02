import 'dart:async';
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
import 'online_protokoll.dart';
import 'raum/raum_dienst.dart';
import 'raum/raum_screen.dart';
import 'raum/sichere_leitung.dart';
import 'ui/hbc_theme.dart';
import 'widgets/board_surface.dart';
import 'widgets/umwandlung_dialog.dart';
import 'zugansage.dart';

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
  /// Protokoll-Zustand (Version, Nummern, Angebote) samt Brett.
  late final OnlinePartie _partie;
  ch.Chess get _game => _partie.game;
  Timer? _halloWecker;
  DateTime _halloStart = DateTime.now();
  bool _veraltetGezeigt = false;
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
    _partie = OnlinePartie(amWhite: widget.amWhite);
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
    _halloSenden();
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

  /// Schickt `hallo` und wiederholt es alle 2 s, bis die Gegenseite
  /// geantwortet hat; nach [halloFrist] gilt sie als alte App-Version.
  void _halloSenden() {
    _halloStart = DateTime.now();
    _sendeSicher(_partie.hallo());
    _halloWecker = Timer.periodic(const Duration(seconds: 2), (t) {
      if (!mounted || _partie.status != PeerStatus.unbekannt) {
        t.cancel();
        return;
      }
      if (DateTime.now().difference(_halloStart) >= halloFrist) {
        t.cancel();
        _partie.fristAbgelaufen();
        _zeigeVeraltet();
        return;
      }
      _sendeSicher(_partie.hallo());
    });
  }

  Future<void> _sendeSicher(Map<String, dynamic>? m) async {
    if (m == null || !_peerConnected) return;
    try {
      await _leitung.sende(m);
    } catch (_) {
      _handleDisconnect();
    }
  }

  void _zeigeVeraltet() {
    if (!mounted) return;
    setState(() {});
    if (_veraltetGezeigt || _gameEnded) return;
    _veraltetGezeigt = true;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l10n.onlineUpdateBothTitle),
        content: Text(ctx.l10n.onlineUpdateBothBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(ctx.l10n.close),
          ),
        ],
      ),
    );
  }

  void _meldung(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  void _spielNachricht(Map<String, dynamic> m) {
    if (_gameEnded) return;
    final e = _partie.empfange(m);
    _sendeSicher(e.antwort);
    switch (e.ereignis) {
      case Ereignis.nichts:
        return;
      case Ereignis.peerBereit:
        _halloWecker?.cancel();
        if (mounted) setState(() {});
      case Ereignis.peerVeraltet:
        _zeigeVeraltet();
      case Ereignis.abweichung:
        _endGame(tr.onlineDesync);
      case Ereignis.zugAngewendet:
        _remoteZugAngewendet(e.zug!);
      case Ereignis.gegnerAufgegeben:
        _endGame(tr.onlineOpponentResigned);
      case Ereignis.remisAngeboten:
        setState(() {});
        _frageGegenueber(
          titel: tr.onlineDrawOfferTitle,
          text: tr.onlineDrawOfferBody,
          antworten: (ja) {
            final antwort = _partie.remisAntworten(ja);
            if (antwort == null) return _meldung(tr.onlineOfferExpired);
            _sendeSicher(antwort);
            if (ja) _endGame(tr.onlineDrawAgreed);
          },
        );
      case Ereignis.remisAngenommen:
        _endGame(tr.onlineDrawAgreed);
      case Ereignis.remisAbgelehnt:
        setState(() {});
        _meldung(tr.onlineDrawDeclined);
      case Ereignis.ruecknahmeErbeten:
        setState(() {});
        _frageGegenueber(
          titel: tr.onlineUndoRequestTitle,
          text: tr.onlineUndoRequestBody,
          antworten: (ja) {
            final antwort = _partie.ruecknahmeAntworten(ja);
            if (antwort == null) return _meldung(tr.onlineOfferExpired);
            _sendeSicher(antwort);
            if (ja) _nachRuecknahme();
          },
        );
      case Ereignis.ruecknahmeAngenommen:
        _nachRuecknahme();
      case Ereignis.ruecknahmeAbgelehnt:
        setState(() {});
        _meldung(tr.onlineUndoDeclined);
    }
  }

  /// Frage des Gegenübers (Remis, Rücknahme): nur per Knopf zu beantworten,
  /// damit keine Bitte unbeantwortet hängen bleibt.
  void _frageGegenueber({
    required String titel,
    required String text,
    required void Function(bool ja) antworten,
  }) {
    if (!mounted) return;
    showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: Text(titel),
        content: Text(text),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(ctx.l10n.onlineDecline),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(ctx.l10n.onlineAccept),
          ),
        ],
      ),
    ).then((ja) {
      if (!mounted || _gameEnded) return;
      antworten(ja == true);
      if (mounted) setState(() {});
    });
  }

  void _nachRuecknahme() {
    if (!mounted) return;
    final verlauf = _game.history;
    setState(() {
      _selected = null;
      _targets = {};
      _lastFrom = verlauf.isEmpty ? null : verlauf.last.move.fromAlgebraic;
      _lastTo = verlauf.isEmpty ? null : verlauf.last.move.toAlgebraic;
    });
    _meldung(tr.onlineUndoDone);
  }

  void _remisAnbieten() {
    final m = _partie.remisAnbieten();
    if (m == null) return;
    _sendeSicher(m);
    if (_partie.beendet) {
      // Gegner hatte schon angeboten: das war die Annahme.
      _endGame(tr.onlineDrawAgreed);
    } else {
      setState(() {});
    }
  }

  void _ruecknahmeBitten() {
    final m = _partie.ruecknahmeBitten();
    if (m == null) return;
    _sendeSicher(m);
    setState(() {
      _selected = null;
      _targets = {};
    });
  }

  void _raumOeffnen() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => RaumScreen(raum: _raum)));
  }

  @override
  void dispose() {
    _halloWecker?.cancel();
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
    final m = _partie.aufgeben();
    if (m != null && _peerConnected) {
      try {
        await _leitung.sende(m);
      } catch (_) {
        // Wenn das Senden fehlschlaegt, trotzdem lokal beenden.
      }
    }
    _endGame(tr.onlineYouResigned);
  }

  void _endGame(String msg) {
    if (!mounted || _gameEnded) return;
    _gameEnded = true;
    _partie.beendet = true;
    _halloWecker?.cancel();
    HbcFeedback.gameEnd();
    setState(() {});
    showDialog<void>(
      context: context,
      // Nur über „Zurück“ schließen: sonst bliebe ein gesperrtes Brett mit
      // normaler Zuganzeige stehen.
      barrierDismissible: false,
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

  bool get _myTurn => _partie.amZug;

  void _onSquareTap(String square) {
    if (!_partie.darfZiehen || _gameEnded) return;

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
    String? promo;
    if (istUmwandlung(_game, from, to)) {
      promo = await zeigeUmwandlungsDialog(context, weiss: widget.amWhite);
      if (!mounted) return;
      if (promo == null) {
        setState(() {
          _selected = null;
          _targets = {};
        });
        return;
      }
    }
    final r = _partie.zug(from, to, promo: promo);
    if (r == null) return;
    final chosen = r.zug;
    chosen.captured != null ? HbcFeedback.capture() : HbcFeedback.move();
    if (_game.in_check) HbcFeedback.check();
    setState(() {
      _lastFrom = from;
      _lastTo = to;
      _selected = null;
      _targets = {};
    });
    sageZugAn(context, chosen, _game);
    // Zug verschluesselt an den Gegner schicken.
    try {
      await _leitung.sende(r.nachricht);
    } catch (_) {
      _handleDisconnect();
      return;
    }
    _checkEnd();
  }

  void _remoteZugAngewendet(ch.Move zug) {
    zug.captured != null ? HbcFeedback.capture() : HbcFeedback.move();
    if (_game.in_check) HbcFeedback.check();
    if (!mounted) return;
    setState(() {
      _lastFrom = zug.fromAlgebraic;
      _lastTo = zug.toAlgebraic;
      _selected = null;
      _targets = {};
    });
    sageZugAn(context, zug, _game);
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
    if (_partie.status == PeerStatus.veraltet) return l.onlineStatusUpdateBoth;
    if (_partie.status == PeerStatus.unbekannt) return l.onlineWaitingPeer;
    if (!_gameEnded && _partie.eigenesRemisAngebot != null) {
      return l.onlineDrawOfferPending;
    }
    if (!_gameEnded && _partie.eigeneRuecknahmeBitte != null) {
      return l.onlineUndoPending;
    }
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
          PopupMenuButton<String>(
            key: const ValueKey('online_aktionen'),
            tooltip: l.onlineMoreActions,
            enabled: !_gameEnded && _partie.laeuft,
            onSelected: (w) =>
                w == 'remis' ? _remisAnbieten() : _ruecknahmeBitten(),
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'remis',
                enabled: _partie.kannRemisAnbieten(),
                child: Text(l.onlineOfferDraw),
              ),
              PopupMenuItem(
                value: 'ruecknahme',
                enabled: _partie.kannRuecknahmeBitten(),
                child: Text(l.onlineRequestUndo),
              ),
            ],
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
