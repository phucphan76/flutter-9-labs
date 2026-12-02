import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab2_mi_card/main.dart';

void main() {
  testWidgets('MiCard displays profile info and contact cards', (tester) async {
    await tester.pumpWidget(const MiCardApp());

    expect(find.text('Thanh Phuc'), findsOneWidget);
    expect(find.text('FLUTTER DEVELOPER'), findsOneWidget);
    expect(find.byType(Card), findsNWidgets(2));
    expect(find.byType(ListTile), findsNWidgets(2));
  });
}
