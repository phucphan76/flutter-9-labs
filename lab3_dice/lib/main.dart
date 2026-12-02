import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const DiceApp());
}

class DiceApp extends StatelessWidget {
  const DiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dice',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
      ),
      home: const DicePage(),
    );
  }
}

class DicePage extends StatefulWidget {
  const DicePage({super.key});

  @override
  State<DicePage> createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {
  final Random _random = Random();
  int _leftDiceNumber = 6;
  int _rightDiceNumber = 6;

  void _rollDice() {
    setState(() {
      _leftDiceNumber = _random.nextInt(6) + 1;
      _rightDiceNumber = _random.nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Dice',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Expanded(
                    child: TextButton(
                      onPressed: _rollDice,
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.all(14.0),
                      ),
                      child: Image.asset(
                        'assets/dice$_leftDiceNumber.png',
                        key: ValueKey('left_dice_$_leftDiceNumber'),
                      ),
                    ),
                  ),
                  Expanded(
                    child: TextButton(
                      onPressed: _rollDice,
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.all(14.0),
                      ),
                      child: Image.asset(
                        'assets/dice$_rightDiceNumber.png',
                        key: ValueKey('right_dice_$_rightDiceNumber'),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 36),
              ElevatedButton.icon(
                onPressed: _rollDice,
                icon: const Icon(Icons.casino),
                label: const Text(
                  'Roll Dice',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF58212),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
