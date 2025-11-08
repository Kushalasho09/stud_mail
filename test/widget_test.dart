import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stud_mail/main.dart';

void main() {
  testWidgets('Stud Mail loads splash screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const StudMailApp());

    // Verify that splash screen text appears.
    expect(find.text('Stud Mail'), findsOneWidget);
  });
}
