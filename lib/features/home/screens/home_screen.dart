import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../game/models/game_mode.dart';
import '../../game/providers/game_provider.dart';
import '../../game/screens/game_screen.dart';

import '../widgets/animated_background.dart';
import '../widgets/animated_logo.dart';
import '../widgets/dynamic_island.dart';
import '../widgets/glass_action_button.dart';

class HomeScreen
    extends ConsumerWidget {
  const HomeScreen({
    super.key,
  });

  @override
  Widget build(
      BuildContext context,
      WidgetRef ref,
      ) {
    return Scaffold(
      body: Stack(
        children: [
          const AnimatedBackground(),

          SafeArea(
            child: Padding(
              padding:
              const EdgeInsets.all(
                24,
              ),
              child: Column(
                children: [
                  const SizedBox(
                    height: 10,
                  ),

                  const DynamicIsland(),

                  const SizedBox(
                    height: 40,
                  ),

                  const AnimatedLogo(),

                  const SizedBox(
                    height: 30,
                  ),

                  const Text(
                    "XO Infinity",
                    style: TextStyle(
                      color:
                      Colors.white,
                      fontSize: 42,
                      fontWeight:
                      FontWeight.w900,
                    ),
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  const Text(
                    "Apple Arcade Edition",
                    style: TextStyle(
                      color:
                      Colors.white54,
                      fontSize: 16,
                    ),
                  ),

                  const Spacer(),

                  GlassActionButton(
                    title:
                    "Play vs Friend",
                    icon:
                    Icons.people,
                    onTap: () {
                      ref
                          .read(
                        gameProvider
                            .notifier,
                      )
                          .startGame(
                        GameMode
                            .friend,
                      );

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (_) =>
                          const GameScreen(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(
                    height: 18,
                  ),

                  GlassActionButton(
                    title:
                    "Play vs AI",
                    icon:
                    Icons.smart_toy,
                    onTap: () {
                      ref
                          .read(
                        gameProvider
                            .notifier,
                      )
                          .startGame(
                        GameMode.ai,
                      );

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (_) =>
                          const GameScreen(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(
                    height: 30,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}