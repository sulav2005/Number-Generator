import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'utils/app_theme.dart';

void main() {
  runApp(const NumberGeneratorApp());
}

class NumberGeneratorApp extends StatelessWidget {
  const NumberGeneratorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Number Generator',
      theme: AppTheme.dark,
      home: const HomeScreen(),
    );
  }
}