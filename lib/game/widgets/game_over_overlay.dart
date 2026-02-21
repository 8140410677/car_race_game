import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:car_race_game/game/car_race.dart';
import 'widgets.dart';

class GameOverOverlay extends StatefulWidget {
  const GameOverOverlay(this.game, {super.key});

  final Game game;

  @override
  State<GameOverOverlay> createState() => _GameOverOverlayState();
}

class _GameOverOverlayState extends State<GameOverOverlay> {
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.background,
      child: Column(
        children: [
          const SizedBox(height: 40),

          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(48.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Game End',
                      style:
                      Theme.of(context).textTheme.displayMedium!,
                    ),
                    const SizedBox(height: 50),

                    GameScoreDisplay(
                      game: widget.game,
                      isLight: true,
                    ),

                    const SizedBox(height: 50),
                    ElevatedButton(
                      onPressed: () {
                        (widget.game as CarRace).resetGame();
                      },
                      style: ButtonStyle(
                        minimumSize: MaterialStateProperty.all(
                          const Size(200, 75),
                        ),
                        textStyle: MaterialStateProperty.all(
                          Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      child: const Text('Try Again'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
