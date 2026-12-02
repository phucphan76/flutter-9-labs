import 'package:flutter/material.dart';
import 'constants.dart';
import 'screens/input_page.dart';

void main() {
  runApp(const BMICalculator());
}

class BMICalculator extends StatelessWidget {
  const BMICalculator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true).copyWith(
        primaryColor: kScaffoldBackgroundColour,
        scaffoldBackgroundColor: kScaffoldBackgroundColour,
      ),
      home: const InputPage(),
    );
  }
}
