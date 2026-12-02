import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab4_magic_8_ball/main.dart';

void main() {
  testWidgets('Magic 8 Ball changes image on tap', (tester) async {
    await tester.pumpWidget(const Magic8BallApp());

    expect(find.text('Ask Me Anything'), findsOneWidget);
    expect(find.byKey(const ValueKey('magic_ball_1')), findsOneWidget);

    await tester.tap(find.text('Ask the 8 Ball'));
    await tester.pump();

    expect(find.byKey(const ValueKey('magic_ball_1')), findsNothing);
    expect(find.byType(Image), findsOneWidget);
  });
}
