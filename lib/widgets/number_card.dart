
import 'package:flutter/material.dart';

class NumberCard extends StatelessWidget {
  final int number;
  final VoidCallback onTap;
  final bool enabled;

  const NumberCard({
    super.key,
    required this.number,
    required this.onTap,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,

      child: Container(
        height: 140,
        width: 125,
        alignment: Alignment.center,

        decoration: BoxDecoration(
          color: Colors.deepPurple,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.deepPurple.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),

        child: Text(
          '$number',
          style: const TextStyle(
            fontSize: 38,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
