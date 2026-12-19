import 'package:flutter_test/flutter_test.dart';
import 'package:baith1/main.dart';

void main() {
  testWidgets('Profile card renders', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Hồ sơ cá nhân'), findsOneWidget);
  });
}