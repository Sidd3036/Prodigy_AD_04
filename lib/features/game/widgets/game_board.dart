import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/game_provider.dart';
import 'cell_widget.dart';

class GameBoard extends ConsumerWidget {
  const GameBoard({
    super.key,
  });

  @override
  Widget build(
      BuildContext context,
      WidgetRef ref,
      ) {
    final gameState =
    ref.watch(gameProvider);

    return GridView.builder(
      physics:
      const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: 9,
      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
      ),
      itemBuilder: (
          context,
          index,
          ) {
        return CellWidget(
          value:
          gameState.board[index],
          onTap: () {
            ref
                .read(
              gameProvider
                  .notifier,
            )
                .makeMove(
              index,
            );
          },
        );
      },
    );
  }
}