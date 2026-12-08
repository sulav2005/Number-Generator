import 'dart:math';

class GameModel {
  final Random _random = Random();

  int number1 = 0;
  int number2 = 0;
  int attempts = 0;
  int correctAnswers = 0;
  bool gameOver = false;
  String result = 'Choose the greater number.';

  GameModel() {
    generateNumbers();
  }

  void generateNumbers() {
    do {
      number1 = _random.nextInt(100) + 1;
      number2 = _random.nextInt(100) + 1;
    } while (number1 == number2);
  }

  void checkAnswer(int selectedNumber) {
    if (gameOver) return;

    attempts++;
    final greaterNumber = number1 > number2 ? number1 : number2;

    if (selectedNumber == greaterNumber) {
      result = 'Correct!';
      correctAnswers++;
    } else {
      result = 'Incorrect!';
    }

    if (attempts >= 10) {
      gameOver = true;
    } else {
      generateNumbers();
    }
  }

  void restartGame() {
    attempts = 0;
    correctAnswers = 0;
    gameOver = false;
    result = 'Choose the greater number.';
    generateNumbers();
  }
}