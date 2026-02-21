import 'package:flutter/material.dart';
import 'package:car_race_game/game/car_race.dart';

class CharacterButton extends StatelessWidget {
  const CharacterButton({
    super.key,
    required this.character,
    required this.onSelectChar,
    required this.characterWidth,
  });

  final Character character;
  final VoidCallback onSelectChar;
  final double characterWidth;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onSelectChar,
      child: Column(
        children: [
          Image.asset(
            'assets/images/game/${character.name}.png',
            height: characterWidth,
            width: characterWidth,
          ),
          const SizedBox(height: 10),
          Text(character.name),
        ],
      ),
    );
  }
}
