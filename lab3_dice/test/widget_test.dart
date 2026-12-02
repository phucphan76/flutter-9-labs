import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab3_dice/main.dart';

void main() {
  testWidgets('Dice app renders two dice and roll button', (tester) async {
    await tester.pumpWidget(const DiceApp());

    expect(find.text('Dice'), findsOneWidget);
    expect(find.byType(Image), findsNWidgets(2));
    expect(find.text('Roll Dice'), findsOneWidget);

    await tester.tap(find.text('Roll Dice'));
    await tester.pump();

    expect(find.byType(Image), findsNWidgets(2));
  });
}
