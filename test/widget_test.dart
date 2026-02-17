// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:myapp/main.dart';

void main() {
  testWidgets('Dashboard displays correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const FinanTrackApp());

    // Verify that the dashboard title is displayed.
    expect(find.text('Resumen mensual'), findsOneWidget);

    // Verify that the total card is displayed.
    expect(find.byType(TotalCardWidget), findsOneWidget);

    // Verify that the menu buttons are displayed.
    expect(find.widgetWithText(MenuButtonWidget, 'Agregar gasto'), findsOneWidget);
    expect(find.widgetWithText(MenuButtonWidget, 'Ver gastos'), findsOneWidget);
    expect(find.widgetWithText(MenuButtonWidget, 'Presupuestos'), findsOneWidget);
  });
}
