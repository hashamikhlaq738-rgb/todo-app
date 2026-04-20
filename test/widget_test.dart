import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/main.dart';

void main() {
  testWidgets('ToDo app loads', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    // Check if app title appears
    expect(find.text('To-Do List'), findsOneWidget);

    // Check input field
    expect(find.byType(TextField), findsOneWidget);
  });
}