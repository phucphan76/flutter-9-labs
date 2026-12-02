import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab5_xylophone/main.dart';

void main() {
  testWidgets('Xylophone renders 7 color keys', (tester) async {
    await tester.pumpWidget(const XylophoneApp());

    expect(find.byType(TextButton), findsNWidgets(7));
    for (int i = 1; i <= 7; i++) {
      expect(find.byKey(ValueKey('xylophone_key_$i')), findsOneWidget);
    }
  });
}
