import 'package:flutter_test/flutter_test.dart';
import 'package:baith4/main.dart';



void main() {
  testWidgets('Lab4App hien thi man hinh dang nhap',
          (WidgetTester tester) async {
        await tester.pumpWidget(const Lab4App());

        expect(find.text('Đăng nhập'), findsWidgets);
        expect(find.text('Email'), findsOneWidget);
        expect(find.text('Mật khẩu'), findsOneWidget);
      });
}