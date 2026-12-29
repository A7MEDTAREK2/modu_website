import 'package:flutter_test/flutter_test.dart';
import 'package:modu_website/main.dart';

void main() {
  testWidgets('MODU official site renders brand header',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ModuOfficialApp());
    await tester.pump(const Duration(milliseconds: 800));
    expect(find.text('MODU'), findsWidgets);
  });
}
