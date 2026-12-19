import 'package:flutter_test/flutter_test.dart';
import 'package:baith2/main.dart';
void main() {
  testWidgets('Lab2App renders', (WidgetTester tester) async {
    await tester.pumpWidget(const Lab2App());
    expect(find.byType(Lab2ShellPage), findsOneWidget);
  });
}