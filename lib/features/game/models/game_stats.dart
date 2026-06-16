
class GameStats {
final int xWins;
final int oWins;
final int draws;

const GameStats({
required this.xWins,
required this.oWins,
required this.draws,
});

factory GameStats.initial() {
return const GameStats(
xWins: 0,
oWins: 0,
draws: 0,
);
}

int get totalGames =>
xWins +
oWins +
draws;

GameStats copyWith({
int? xWins,
int? oWins,
int? draws,
}) {
return GameStats(
xWins: xWins ?? this.xWins,
oWins: oWins ?? this.oWins,
draws: draws ?? this.draws,
);
}
}

