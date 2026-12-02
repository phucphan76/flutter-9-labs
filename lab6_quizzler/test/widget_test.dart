import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab6_quizzler/main.dart';

void main() {
  testWidgets('Quizzler shows first question and updates scoreKeeper', (tester) async {
    await tester.pumpWidget(const QuizzlerApp());

    expect(find.text('Việt Nam có đường biên giới với Campuchia.'), findsOneWidget);
    expect(find.text('Đúng'), findsOneWidget);
    expect(find.text('Sai'), findsOneWidget);

    await tester.tap(find.text('Đúng'));
    await tester.pump();

    expect(find.byIcon(Icons.check), findsOneWidget);
    expect(find.text('Thủ đô của Việt Nam là Thành phố Hồ Chí Minh.'), findsOneWidget);
  });
}
