import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const CivilCalculatorApp());
}

class CivilCalculatorApp extends StatelessWidget {
  const CivilCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Civil Calculator",
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}