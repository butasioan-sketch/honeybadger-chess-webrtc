import 'dart:math';

// Flutter 3.50 markiert flutter/material als veraltet (Nachfolger: Paket
// material_ui). Umstieg erst als eigener PR, weil Plugins (flutter_webrtc,
// qr_flutter) noch flutter/material nutzen.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:chess/chess.dart' as ch;
import 'package:shared_preferences/shared_preferences.dart';
import 'board_mode_prefs.dart';
import 'chess_ai.dart';
import 'hbc_feedback.dart';
import 'l10n/l10n.dart';
import 'move_codec.dart';
import 'ui/hbc_theme.dart';
import 'widgets/board_surface.dart';
import 'widgets/umwandlung_dialog.dart';
import 'zugansage.dart';

const _aiDepthPrefsKey = 'ai_depth';

/// Gespeicherte Farbwahl gegen den Computer: 'w', 'b' oder 'r' (zufällig).
const aiFarbePrefsKey = 'ai_farbe';

class GameScreen extends StatefulWidget {
  final bool vsComputer;

  /// Startstellung als FEN (nur für Tests, z. B. kurz vor einer Umwandlung).
  final String? startFen;
  const GameScreen({super.key, required this.vsComputer, this.startFen});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late ch.Chess _game;
  int _aiDepth = 2; // 1 = leicht, 2 = mittel, 3 = schwer
  String? _selected;
  Set<String> _targets = {};
  bool _aiThinking = false;
  String? _lastFrom;
  String? _lastTo;
  bool _use3D = false;

  /// Farbwahl gegen den Computer ('w', 'b', 'r') und die daraus für diese
  /// Partie gezogene Farbe des Menschen.
  String _farbWahl = 'w';
  bool _menschWeiss = true;

  /// Zählt die Partien hoch, damit ein noch laufender KI-Zug einer alten
  /// Partie nicht in die neue gerät.
  int _partieNr = 0;

  @override
  void initState() {
    super.initState();
    _game = widget.startFen == null
        ? ch.Chess()
        : ch.Chess.fromFEN(widget.startFen!);
    _loadDifficulty();
    _loadBoardMode();
  }

  Future<void> _loadDifficulty() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getInt(_aiDepthPrefsKey);
    final farbe = prefs.getString(aiFarbePrefsKey);
    if (!mounted) return;
    setState(() {
      if (saved != null) _aiDepth = saved;
      if (farbe == 'w' || farbe == 'b' || farbe == 'r') _farbWahl = farbe!;
    });
    if (widget.vsComputer && _game.history.isEmpty && _farbWahl != 'w') {
      _newGame();
    }
  }

  Future<void> _setFarbe(String wahl) async {
    setState(() => _farbWahl = wahl);
    _newGame();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(aiFarbePrefsKey, wahl);
  }

  ch.Color get _menschFarbe => _menschWeiss ? ch.Chess.WHITE : ch.Chess.BLACK;

  Future<void> _loadBoardMode() async {
    final use3D = await loadUse3DBoard();
    if (!mounted) return;
    setState(() => _use3D = use3D);
  }

  void _toggleBoardMode() {
    setState(() => _use3D = !_use3D);
    saveUse3DBoard(_use3D);
  }

  Future<void> _setDifficulty(int depth) async {
    setState(() => _aiDepth = depth);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_aiDepthPrefsKey, depth);
  }

  bool get _isHumanTurn {
    if (!widget.vsComputer) return true;
    return _game.turn == _menschFarbe;
  }

  void _onSquareTap(String square) {
    if (_aiThinking || _game.game_over || !_isHumanTurn) return;

    if (_selected != null && _targets.contains(square)) {
      _applyHumanMove(_selected!, square);
      return;
    }

    final piece = _game.get(square);
    if (piece != null && piece.color == _game.turn) {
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

  Future<void> _applyHumanMove(String from, String to) async {
    String? promo;
    if (istUmwandlung(_game, from, to)) {
      final nr = _partieNr;
      promo = await zeigeUmwandlungsDialog(
        context,
        weiss: _game.turn == ch.Chess.WHITE,
      );
      if (!mounted || nr != _partieNr) return;
      if (promo == null) {
        setState(() {
          _selected = null;
          _targets = {};
        });
        return;
      }
    }
    final chosen = resolveMove(_game, from, to, promotion: promo);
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
    sageZugAn(context, chosen, _game);
    _afterMove();
  }

  void _afterMove() {
    if (_game.game_over) {
      _showResult();
      return;
    }
    if (widget.vsComputer && _game.turn != _menschFarbe) {
      _makeAiMove();
    }
  }

  Future<void> _makeAiMove() async {
    final nr = _partieNr;
    setState(() => _aiThinking = true);
    await Future.delayed(const Duration(milliseconds: 50));
    if (!mounted || nr != _partieNr) return;
    final move = ChessAI(depth: _aiDepth).findBestMove(_game);
    if (move != null) {
      final captured = move.captured != null;
      // Der Zug stammt aus der Zugliste und enthält die Umwandlungsfigur,
      // die die Suche gewählt hat.
      _game.move(move);
      captured ? HbcFeedback.capture() : HbcFeedback.move();
      if (_game.in_check) HbcFeedback.check();
      _lastFrom = move.fromAlgebraic;
      _lastTo = move.toAlgebraic;
    }
    if (!mounted) return;
    setState(() => _aiThinking = false);
    if (move != null) sageZugAn(context, move, _game);
    if (_game.game_over) _showResult();
  }

  void _newGame() {
    setState(() {
      _partieNr++;
      _game = ch.Chess();
      _selected = null;
      _targets = {};
      _aiThinking = false;
      _lastFrom = null;
      _lastTo = null;
      _menschWeiss = switch (_farbWahl) {
        'b' => false,
        'r' => Random().nextBool(),
        _ => true,
      };
    });
    if (widget.vsComputer && !_menschWeiss) _makeAiMove();
  }

  void _undo() {
    if (_aiThinking) return;
    final undone = _game.undo();
    if (undone == null) return;
    if (widget.vsComputer && _game.turn != _menschFarbe) {
      _game.undo();
    }
    setState(() {
      _selected = null;
      _targets = {};
      _lastFrom = null;
      _lastTo = null;
    });
    // Mensch spielt Schwarz und alles wurde zurückgenommen: der Dachs
    // eröffnet neu.
    if (widget.vsComputer && _game.turn != _menschFarbe) _makeAiMove();
  }

  void _showResult() {
    HbcFeedback.gameEnd();
    if (!mounted) return;
    final l = context.l10n;
    String msg;
    if (_game.in_checkmate) {
      final winner = _game.turn == ch.Chess.WHITE ? l.sideBlack : l.sideWhite;
      msg = l.checkmateWins(winner);
    } else if (_game.in_stalemate) {
      msg = l.resultStalemate;
    } else if (_game.in_threefold_repetition) {
      msg = l.resultThreefold;
    } else if (_game.insufficient_material) {
      msg = l.resultInsufficientMaterial;
    } else {
      msg = l.resultDraw;
    }
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.gameOverTitle),
        content: Text(msg),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              _newGame();
            },
            child: Text(l.newGame),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              Navigator.of(context).pop();
            },
            child: Text(l.backToMenu),
          ),
        ],
      ),
    );
  }

  String _status(AppLocalizations l) {
    if (_game.game_over) {
      if (_game.in_checkmate) return l.statusCheckmate;
      return l.statusDraw;
    }
    if (_aiThinking) return l.statusComputerThinking;
    final side = _game.turn == ch.Chess.WHITE ? l.sideWhite : l.sideBlack;
    return _game.in_check ? l.statusToMoveCheck(side) : l.statusToMove(side);
  }

  String _difficultyLabel(AppLocalizations l) {
    if (_aiDepth == 1) return l.difficultyEasy;
    if (_aiDepth == 3) return l.difficultyHard;
    return l.difficultyMedium;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.appTitle),
        actions: [
          IconButton(
            tooltip: _use3D ? l.boardViewTop : l.boardViewTable,
            icon: Icon(_use3D ? Icons.grid_on : Icons.view_in_ar),
            onPressed: _toggleBoardMode,
          ),
          if (widget.vsComputer)
            PopupMenuButton<String>(
              key: const ValueKey('farbwahl'),
              tooltip: l.aiColorChoice,
              initialValue: _farbWahl,
              icon: const Icon(Icons.contrast),
              onSelected: _setFarbe,
              itemBuilder: (_) => [
                PopupMenuItem(
                  key: const ValueKey('farbe_w'),
                  value: 'w',
                  child: Text(l.aiColorWhite),
                ),
                PopupMenuItem(
                  key: const ValueKey('farbe_b'),
                  value: 'b',
                  child: Text(l.aiColorBlack),
                ),
                PopupMenuItem(
                  key: const ValueKey('farbe_r'),
                  value: 'r',
                  child: Text(l.aiColorRandom),
                ),
              ],
            ),
          if (widget.vsComputer)
            PopupMenuButton<int>(
              tooltip: l.difficulty,
              initialValue: _aiDepth,
              icon: const Icon(Icons.tune),
              onSelected: _setDifficulty,
              itemBuilder: (_) => [
                PopupMenuItem(value: 1, child: Text(l.difficultyEasy)),
                PopupMenuItem(value: 2, child: Text(l.difficultyMedium)),
                PopupMenuItem(value: 3, child: Text(l.difficultyHard)),
              ],
            ),
          IconButton(
            tooltip: l.undoMove,
            icon: const Icon(Icons.undo),
            onPressed: _undo,
          ),
          IconButton(
            tooltip: l.newGame,
            icon: const Icon(Icons.refresh),
            onPressed: _newGame,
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
                    flipped: widget.vsComputer && !_menschWeiss,
                    onSquareTap: _onSquareTap,
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              !widget.vsComputer
                  ? l.gameLocalTwoPlayer
                  : _menschWeiss
                  ? l.gameYouPlayWhite(_difficultyLabel(l))
                  : l.gameYouPlayBlack(_difficultyLabel(l)),
              style: TextStyle(color: HbcColors.inkMuted),
            ),
          ),
        ],
      ),
    );
  }
}
