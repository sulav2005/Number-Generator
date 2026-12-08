
import 'package:flutter/material.dart';

class ScoreDisplay extends StatelessWidget {
  final int attempts;
  final int correctAnswers;

  const ScoreDisplay({
    super.key,
    required this.attempts,
    required this.correctAnswers,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Column(
          children: [
            const Text(
              'Attempts',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              '$attempts / 10',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        Column(
          children: [
            const Text(
              'Correct Answers',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              '$correctAnswers',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
