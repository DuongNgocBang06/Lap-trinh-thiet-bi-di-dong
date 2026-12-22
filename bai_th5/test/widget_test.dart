import 'package:flutter_test/flutter_test.dart';
import 'package:baith5/main.dart';

void main() {
  testWidgets('Lab5App hien thi man hinh SQLite Users CRUD',
          (WidgetTester tester) async {
        await tester.pumpWidget(const Lab5App());

        expect(find.text('SQLite Users CRUD'), findsOneWidget);
      });
}