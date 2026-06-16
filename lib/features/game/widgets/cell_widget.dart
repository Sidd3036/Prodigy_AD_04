import 'package:flutter/material.dart';

import '../models/player.dart';
import 'animated_xo.dart';

class CellWidget extends StatelessWidget {
  final Player? value;
  final VoidCallback onTap;

  const CellWidget({
    super.key,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(
      BuildContext context,
      ) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration:
        const Duration(
          milliseconds: 250,
        ),
        decoration:
        BoxDecoration(
          color: const Color(
            0xFF17171A,
          ),
          borderRadius:
          BorderRadius.circular(
            24,
          ),
          border: Border.all(
            color:
            const Color(
              0xFF2C2C2E,
            ),
          ),
        ),
        child: Center(
          child: AnimatedSwitcher(
            duration:
            const Duration(
              milliseconds: 250,
            ),
            child:
            value == null
                ? const SizedBox()
                : value ==
                Player.x
                ? const AnimatedXO(
              key: ValueKey(
                "x",
              ),
              value:
              "X",
              color:
              Color(
                0xFF0A84FF,
              ),
            )
                : const AnimatedXO(
              key: ValueKey(
                "o",
              ),
              value:
              "O",
              color:
              Color(
                0xFFBF5AF2,
              ),
            ),
          ),
        ),
      ),
    );
  }
}