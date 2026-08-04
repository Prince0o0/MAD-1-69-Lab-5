// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('MyHomePage renders expected content', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the app bar title is shown.
    expect(find.text('Chapter 3 Lab'), findsOneWidget);

    // Verify that the greeting text is shown.
    expect(find.text('สวัสดี วิดเจ็ต Flutter!'), findsOneWidget);

    // Verify that the placeholder text is shown.
    expect(find.text('Placeholder ชั่วคราว'), findsOneWidget);
  });
}
