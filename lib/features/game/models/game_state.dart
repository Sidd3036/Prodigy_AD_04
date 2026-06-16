import 'game_mode.dart';
import 'game_result.dart';
import 'player.dart';

class GameState {
  final List<Player?> board;

  final Player currentPlayer;

  final GameResult result;

  final GameMode mode;

  const GameState({
    required this.board,
    required this.currentPlayer,
    required this.result,
    required this.mode,
  });

  factory GameState.initial({
    GameMode mode =
        GameMode.friend,
  }) {
    return GameState(
      board: List.generate(
        9,
            (_) => null,
      ),
      currentPlayer: Player.x,
      result: GameResult.playing,
      mode: mode,
    );
  }

  GameState copyWith({
    List<Player?>? board,
    Player? currentPlayer,
    GameResult? result,
    GameMode? mode,
  }) {
    return GameState(
      board: board ?? this.board,
      currentPlayer:
      currentPlayer ??
          this.currentPlayer,
      result:
      result ?? this.result,
      mode: mode ?? this.mode,
    );
  }
}