import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:study_planner/main.dart';

void main() {
  testWidgets('My Study Planner static screen smoke test',
      (WidgetTester tester) async {
    // Build the app and trigger a frame.
    await tester.pumpWidget(const MyStudyPlannerApp());

    // Verify the AppBar title and section heading are displayed.
    expect(find.text('My Study Planner'), findsOneWidget);
    expect(find.text('Study Goals'), findsOneWidget);

    // Verify the hard-coded goal cards are displayed.
    expect(find.text('Mobile App Development'), findsOneWidget);
    expect(find.text('Database Systems'), findsOneWidget);
    expect(find.text('Data Mining'), findsOneWidget);

    // Verify the FloatingActionButton icon is present.
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}