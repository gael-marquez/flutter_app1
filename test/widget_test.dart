import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_app1/main.dart';

void main() {
  testWidgets('Home screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp()); // Quité el 'const'

    // Verify that our app loads with the correct title
    expect(find.text('Bienvenido a UI Elements Flutter'), findsOneWidget);
    expect(find.text('Presiona aquí'), findsOneWidget);

    // Tap the custom button and trigger a frame.
    await tester.tap(find.text('Presiona aquí'));
    await tester.pump();

    // Verify that snackbar appears (optional, puede ser complejo de testear)
  });
}