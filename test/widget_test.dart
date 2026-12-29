import 'dart:ui' show Size;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:modu_website/main.dart';
import 'package:modu_website/feature/home/pre/section/contact_section.dart';
import 'package:modu_website/feature/home/pre/widget/navbar.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    final fonts = FontLoader('Dubai');
    for (final weight in ['REGULAR', 'MEDIUM', 'BOLD']) {
      fonts.addFont(rootBundle.load('assets/fonts/DUBAI-$weight.TTF'));
    }
    await fonts.load();
  });
  testWidgets('Contact is deferred and reachable directly from the navbar',
      (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1440, 900);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const ModuOfficialApp());
    await tester.pumpAndSettle();
    expect(find.byType(ContactSection), findsNothing);
    tester.widget<Navbar>(find.byType(Navbar)).onItemSelected!(5);
    await tester.pumpAndSettle();
    expect(find.byType(ContactSection), findsOneWidget);
    expect(tester.getTopLeft(find.byType(ContactSection)).dy, lessThan(900));
  });

  testWidgets('MODU official site renders brand header',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ModuOfficialApp());
    await tester.pump(const Duration(milliseconds: 800));
    expect(find.text('MODU'), findsWidgets);
  });
}
