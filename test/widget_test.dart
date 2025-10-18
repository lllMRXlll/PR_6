// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pr5auto/main.dart';

void main() {
  testWidgets('Opens form from dashboard', (tester) async {
    await tester.pumpWidget(const CarCatalogApp());

    expect(find.text('Картотека автомобилей'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle(const Duration(seconds: 1));

    expect(find.text('Новая карточка'), findsOneWidget);
    expect(find.text('Марка'), findsOneWidget);
  });
}
