import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Home shows the student and opens the weekly schedule', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Sara Ahmed'), findsOneWidget);
    expect(find.textContaining('STU-2024-1042'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('Schedule'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Data Structures'), findsOneWidget);
    expect(find.text('Monday'), findsOneWidget);
  });

  testWidgets('More menu opens attendance', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('More'),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Attendance'));
    await tester.pumpAndSettle();

    expect(find.text('Overall attendance this semester'), findsOneWidget);
    expect(find.text('Database Systems'), findsOneWidget);
  });
}
