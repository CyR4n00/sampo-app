import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_life_ost_app/main.dart';

void main() {
  testWidgets('My Life OST app UI flow and interactions', (WidgetTester tester) async {
    await tester.pumpWidget(const MyLifeOstApp());
    expect(find.text('My Life OST'), findsOneWidget);
    expect(find.text('やあ。今はどんな気分？'), findsOneWidget);

    // Wait for the UI to update, but don't wait for the infinite blinking routine
    await tester.pump(const Duration(milliseconds: 100));
  });
}
