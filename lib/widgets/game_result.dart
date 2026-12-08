
import 'package:flutter/material.dart';

class GameResult extends StatelessWidget {
  final String result;

  const GameResult({
    super.key,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    Color resultColor;

    if (result == 'Correct!') {
      resultColor = Colors.green;
    } else if (result == 'Incorrect!') {
      resultColor = Colors.red;
    } else {
      resultColor = const Color.fromARGB(255, 6, 70, 181);
    }

    return Text(
      result,
      style: TextStyle(
        fontSize: 25,
        fontWeight: FontWeight.bold,
        color: resultColor,
      ),
    );
  }
}
