import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/game_mode.dart';
import '../models/game_result.dart';
import '../models/game_state.dart';
import '../models/player.dart';

final gameProvider =
StateNotifierProvider<
    GameNotifier,
    GameState
>(
      (ref) => GameNotifier(),
);

class GameNotifier
    extends StateNotifier<GameState> {
  GameNotifier()
      : super(
    GameState.initial(),
  );

  void startGame(
      GameMode mode,
      ) {
    state =
        GameState.initial(
          mode: mode,
        );
  }

  void makeMove(
      int index,
      ) {
    if (state.result !=
        GameResult.playing) {
      return;
    }

    if (state.board[index] !=
        null) {
      return;
    }

    final board =
    List<Player?>.from(
      state.board,
    );

    board[index] =
        state.currentPlayer;

    final result =
    _checkWinner(
      board,
    );

    state = state.copyWith(
      board: board,
      currentPlayer:
      state.currentPlayer ==
          Player.x
          ? Player.o
          : Player.x,
      result: result,
    );

    if (state.mode ==
        GameMode.ai &&
        state.result ==
            GameResult.playing &&
        state.currentPlayer ==
            Player.o) {
      _makeAiMove();
    }
  }

  void _makeAiMove() {
    final board =
    List<Player?>.from(
      state.board,
    );

    final emptyCells =
    <int>[];

    for (int i = 0;
    i < board.length;
    i++) {
      if (board[i] == null) {
        emptyCells.add(i);
      }
    }

    if (emptyCells.isEmpty) {
      return;
    }

    final random =
    Random();

    final move =
    emptyCells[
    random.nextInt(
      emptyCells.length,
    )];

    board[move] = Player.o;

    final result =
    _checkWinner(
      board,
    );

    state = state.copyWith(
      board: board,
      currentPlayer:
      Player.x,
      result: result,
    );
  }

  void resetGame() {
    state =
        GameState.initial(
          mode: state.mode,
        );
  }

  GameResult _checkWinner(
      List<Player?> board,
      ) {
    const wins = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],

      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],

      [0, 4, 8],
      [2, 4, 6],
    ];

    for (final win
    in wins) {
      final a =
      board[win[0]];
      final b =
      board[win[1]];
      final c =
      board[win[2]];

      if (a != null &&
          a == b &&
          b == c) {
        return a ==
            Player.x
            ? GameResult.xWon
            : GameResult.oWon;
      }
    }

    if (!board.contains(
      null,
    )) {
      return GameResult.draw;
    }

    return GameResult.playing;
  }
}