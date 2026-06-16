import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/game_stats.dart';

final statsProvider =
StateNotifierProvider<
    StatsNotifier,
    GameStats
>(
      (ref) => StatsNotifier(),
);

class StatsNotifier
    extends StateNotifier<GameStats> {
  StatsNotifier()
      : super(
    GameStats.initial(),
  );

  void addXWin() {
    state = state.copyWith(
      xWins:
      state.xWins + 1,
    );
  }

  void addOWin() {
    state = state.copyWith(
      oWins:
      state.oWins + 1,
    );
  }

  void addDraw() {
    state = state.copyWith(
      draws:
      state.draws + 1,
    );
  }

  void resetStats() {
    state =
        GameStats.initial();
  }
}