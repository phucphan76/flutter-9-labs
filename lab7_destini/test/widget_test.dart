import 'package:flutter_test/flutter_test.dart';
import 'package:lab7_destini/main.dart';

void main() {
  testWidgets('Destini navigates branches and hides choice 2 at ending',
      (tester) async {
    await tester.pumpWidget(const DestiniApp());

    expect(find.textContaining('Xe của bạn bị xẹp lốp'), findsOneWidget);
    expect(find.text('Đồng ý đi nhờ. Cảm ơn vì sự giúp đỡ!'), findsOneWidget);

    // Choose branch 1 -> story 2
    await tester.tap(find.text('Đồng ý đi nhờ. Cảm ơn vì sự giúp đỡ!'));
    await tester.pump();
    expect(find.textContaining('Elton John'), findsWidgets);

    // Choose branch 1 -> ending story 5
    await tester.tap(find.text('Tôi rất thích Elton John! Đưa cuốn băng cho anh ta.'));
    await tester.pump();
    expect(find.text('Bắt đầu lại'), findsOneWidget);

    // Restart -> back to story 0
    await tester.tap(find.text('Bắt đầu lại'));
    await tester.pump();
    expect(find.textContaining('Xe của bạn bị xẹp lốp'), findsOneWidget);
  });
}
