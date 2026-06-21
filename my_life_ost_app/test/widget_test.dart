import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_life_ost_app/main.dart';

void main() {
  testWidgets('My Life OST app UI flow and interactions', (WidgetTester tester) async {
    await tester.pumpWidget(const MyLifeOstApp());
    await tester.pump();

    // Verify initial state
    expect(find.text('やあ。今はどんな気分？'), findsOneWidget);
    expect(find.text('☀️ 爽やか'), findsOneWidget);
    expect(find.text('😔 疲れた'), findsOneWidget);
    expect(find.text('今日を締めくくる（OST生成）'), findsOneWidget);

    // Verify empty state is displayed initially
    expect(find.textContaining('まずは今の気分を'), findsOneWidget);

    // Initial check for disabled "generate OST" button
    final generateOstButton = find.widgetWithText(ElevatedButton, '今日を締めくくる（OST生成）');
    expect(tester.widget<ElevatedButton>(generateOstButton).enabled, isFalse);

    // Tap a mood button using the InkWell parent
    final buttonFinder = find.ancestor(
      of: find.text('☀️ 爽やか'),
      matching: find.byType(InkWell),
    );
    await tester.ensureVisible(buttonFinder);
    await tester.tap(buttonFinder);

    // Wait for state to be updated and animation/timer
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));

    // Verify the mood is added to the list
    expect(find.text('☀️ 爽やか'), findsNWidgets(2)); // One in the button list, one in the recorded list

    // Check if "generate OST" button is enabled
    expect(tester.widget<ElevatedButton>(generateOstButton).enabled, isTrue);
  });
}
