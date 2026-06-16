
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/game_result.dart';
import '../models/player.dart';
import '../providers/game_provider.dart';
import '../providers/stats_provider.dart';

import '../widgets/dynamic_island_header.dart';
import '../widgets/game_board.dart';
import '../widgets/glass_board.dart';
import '../widgets/mesh_gradient_background.dart';
import '../widgets/stats_card.dart';

class GameScreen extends ConsumerStatefulWidget {
const GameScreen({
super.key,
});

@override
ConsumerState<GameScreen> createState() =>
_GameScreenState();
}

class _GameScreenState
extends ConsumerState<GameScreen> {
bool dialogVisible = false;

@override
Widget build(BuildContext context) {
final state =
ref.watch(gameProvider);

final stats =
ref.watch(statsProvider);

if (!dialogVisible &&
state.result !=
GameResult.playing) {
dialogVisible = true;

WidgetsBinding.instance
    .addPostFrameCallback(
(_) {
_showWinnerDialog(
state.result,
);
},
);
}

String status;

switch (state.result) {
case GameResult.xWon:
status = "Player X Wins";
break;

case GameResult.oWon:
status = "Player O Wins";
break;

case GameResult.draw:
status = "Draw Match";
break;

case GameResult.playing:
status =
state.currentPlayer ==
Player.x
? "Player X Turn"
    : "Player O Turn";
break;
}

return Scaffold(
body: Stack(
children: [
const MeshGradientBackground(),

SafeArea(
child: Padding(
padding:
const EdgeInsets.all(
24,
),
child: Column(
children: [
const SizedBox(
height: 12,
),

DynamicIslandHeader(
title: status,
),

const SizedBox(
height: 24,
),

const Text(
"XO Infinity",
style: TextStyle(
color:
Colors.white,
fontSize: 40,
fontWeight:
FontWeight.w900,
),
),

const SizedBox(
height: 6,
),

const Text(
"Apple Arcade Edition",
style: TextStyle(
color:
Colors.white54,
fontSize: 15,
),
),

const SizedBox(
height: 24,
),

Row(
children: [
StatsCard(
title:
"X Wins",
value: stats
    .xWins
    .toString(),
),

const SizedBox(
width: 12,
),

StatsCard(
title:
"O Wins",
value: stats
    .oWins
    .toString(),
),

const SizedBox(
width: 12,
),

StatsCard(
title:
"Draws",
value: stats
    .draws
    .toString(),
),
],
),

const Spacer(),

SizedBox(
width: 360,
height: 360,
child: GlassBoard(
child:
const Padding(
padding:
EdgeInsets.all(
18,
),
child:
GameBoard(),
),
),
),

const Spacer(),

SizedBox(
width:
double.infinity,
height: 60,
child:
ElevatedButton(
style:
ElevatedButton.styleFrom(
backgroundColor:
const Color(
0xFF0A84FF,
),
shape:
RoundedRectangleBorder(
borderRadius:
BorderRadius.circular(
20,
),
),
),
onPressed: () {
ref
    .read(
gameProvider
    .notifier,
)
    .resetGame();
},
child:
const Text(
"Restart Match",
style:
TextStyle(
fontSize: 18,
fontWeight:
FontWeight
    .w600,
),
),
),
),

const SizedBox(
height: 20,
),
],
),
),
),
],
),
);
}

void _showWinnerDialog(
GameResult result,
) {
switch (result) {
case GameResult.xWon:
ref
    .read(
statsProvider
    .notifier,
)
    .addXWin();
break;

case GameResult.oWon:
ref
    .read(
statsProvider
    .notifier,
)
    .addOWin();
break;

case GameResult.draw:
ref
    .read(
statsProvider
    .notifier,
)
    .addDraw();
break;

default:
break;
}

String title;

switch (result) {
case GameResult.xWon:
title =
"🏆 Player X Wins";
break;

case GameResult.oWon:
title =
"🏆 Player O Wins";
break;

case GameResult.draw:
title =
"🤝 Draw Match";
break;

default:
title = "";
}

showDialog(
context: context,
barrierDismissible:
false,
builder: (_) {
return AlertDialog(
backgroundColor:
const Color(
0xFF17171A,
),
shape:
RoundedRectangleBorder(
borderRadius:
BorderRadius.circular(
24,
),
),
title: Text(
title,
textAlign:
TextAlign.center,
style:
const TextStyle(
color:
Colors.white,
fontWeight:
FontWeight.bold,
),
),
content:
const Text(
"Starting a new match...",
textAlign:
TextAlign.center,
style:
TextStyle(
color:
Colors.white70,
),
),
);
},
);

Future.delayed(
const Duration(
seconds: 2,
),
() {
if (!mounted) return;

Navigator.of(
context,
).pop();

ref
    .read(
gameProvider
    .notifier,
)
    .resetGame();

dialogVisible = false;
},
);
}
}

