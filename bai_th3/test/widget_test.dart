import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:baith3/controllers/container_dimension_controller.dart';
import 'package:baith3/pages/page1.dart';

void main() {
  testWidgets('Page1 hien thi ban kinh mac dinh va cap nhat duoc',
          (WidgetTester tester) async {
        await tester.pumpWidget(
          ChangeNotifierProvider(
            create: (_) => ContainerDimensionController(),
            child: const MaterialApp(
              home: Page1(),
            ),
          ),
        );

        expect(find.text('Bán kính hiện tại: 50 px'), findsOneWidget);

        await tester.enterText(find.byType(TextField), '120');
        await tester.tap(find.text('Cập nhật'));
        await tester.pump();

        expect(find.text('Bán kính hiện tại: 120 px'), findsOneWidget);
      });
}