import 'package:flutter/material.dart';
import 'package:strategy_game/ui/game_screen.dart';

void main() => runApp(const StrategyGameApp());

class StrategyGameApp extends StatelessWidget {
  const StrategyGameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jeu de stratégie',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const GameScreen()
    );
  }
}
