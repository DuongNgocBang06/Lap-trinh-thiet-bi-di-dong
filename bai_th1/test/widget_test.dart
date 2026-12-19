import 'package:flutter_test/flutter_test.dart';
import 'package:baith1/main.dart';
void main() {
  testWidgets('ProfileCardPage renders', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(ProfileCardPage), findsOneWidget);
  });
}