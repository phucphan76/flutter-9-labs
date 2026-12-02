import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const Magic8BallApp());
}

class Magic8BallApp extends StatelessWidget {
  const Magic8BallApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ask Me Anything',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Magic8BallPage(),
    );
  }
}

class Magic8BallPage extends StatefulWidget {
  const Magic8BallPage({super.key});

  @override
  State<Magic8BallPage> createState() => _Magic8BallPageState();
}

class _Magic8BallPageState extends State<Magic8BallPage> {
  final Random _random = Random();
  int _ballNumber = 1;

  void _askBall() {
    setState(() {
      int nextNumber = _random.nextInt(5) + 1;
      while (nextNumber == _ballNumber) {
        nextNumber = _random.nextInt(5) + 1;
      }
      _ballNumber = nextNumber;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF7FF),
      appBar: AppBar(
        title: const Text(
          'Ask Me Anything',
          style: TextStyle(
            color: Color(0xFF2D1E3E),
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: const Color(0xFFD9C2F0),
        elevation: 1,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              TextButton(
                onPressed: _askBall,
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.all(8.0),
                  shape: const CircleBorder(),
                ),
                child: Image.asset(
                  'assets/ball$_ballNumber.png',
                  key: ValueKey('magic_ball_$_ballNumber'),
                  width: 300,
                  height: 300,
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: _askBall,
                icon: const Icon(Icons.auto_awesome),
                label: const Text(
                  'Ask the 8 Ball',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6A4C93),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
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
