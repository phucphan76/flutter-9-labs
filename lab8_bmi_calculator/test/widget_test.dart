import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab8_bmi_calculator/calculator_brain.dart';
import 'package:lab8_bmi_calculator/main.dart';

void main() {
  test('CalculatorBrain computes BMI categories accurately', () {
    final normal = CalculatorBrain(height: 180, weight: 70);
    expect(normal.calculateBMI(), '21.6');
    expect(normal.getResult(), 'NORMAL');

    final under = CalculatorBrain(height: 190, weight: 60);
    expect(under.calculateBMI(), '16.6');
    expect(under.getResult(), 'UNDERWEIGHT');

    final over = CalculatorBrain(height: 170, weight: 85);
    expect(over.getResult(), 'OVERWEIGHT');
  });

  testWidgets('BMI Calculator navigates to ResultsPage and back',
      (tester) async {
    await tester.pumpWidget(const BMICalculator());

    expect(find.text('BMI CALCULATOR'), findsOneWidget);
    expect(find.text('CALCULATE'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('weight_plus')));
    await tester.pump();
    expect(find.text('66'), findsOneWidget);

    await tester.tap(find.text('CALCULATE'));
    await tester.pumpAndSettle();

    expect(find.text('Your Result'), findsOneWidget);
    expect(find.text('RE-CALCULATE'), findsOneWidget);

    await tester.tap(find.text('RE-CALCULATE'));
    await tester.pumpAndSettle();

    expect(find.text('BMI CALCULATOR'), findsOneWidget);
  });
}
