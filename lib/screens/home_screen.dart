import 'package:flutter/material.dart';

import '../models/game_model.dart';
import '../widgets/game_result.dart';
import '../widgets/number_card.dart';
import '../widgets/score_display.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GameModel game = GameModel();

  void selectNumber(int number) {
    setState(() {
      game.checkAnswer(number);
    });
  }

  void restartGame() {
    setState(() {
      game.restartGame();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Number Generator',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.numbers,
                  size: 65,
                  color: Colors.deepPurple,
                ),
                const SizedBox(height: 15),
                const Text(
                  'Higher Number Game',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Choose the greater number from the two numbers below.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 35),
                ScoreDisplay(
                  attempts: game.attempts,
                  correctAnswers: game.correctAnswers,
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    NumberCard(
                      number: game.number1,
                      enabled: !game.gameOver,
                      onTap: () => selectNumber(game.number1),
                    ),
                    const Text(
                      'OR',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    NumberCard(
                      number: game.number2,
                      enabled: !game.gameOver,
                      onTap: () => selectNumber(game.number2),
                    ),
                  ],
                ),
                const SizedBox(height: 35),
                GameResult(result: game.result),
                const SizedBox(height: 20),
                if (game.gameOver) ...[
                  const Text(
                    'Game Completed!',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 4, 8, 110),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Your final score: ${game.correctAnswers} / 10',
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: restartGame,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Play Again'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 14, 4, 102),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 15,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
