import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:neuraforgeed/screens/course_screen.dart';
import 'package:neuraforgeed/screens/referral_screen.dart';

void main() {
  testWidgets('CourseScreen renders without throwing', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: CourseScreen(),
      ),
    );
    expect(find.byType(Scaffold), findsOneWidget);
  });

  testWidgets('ReferralScreen renders without throwing', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ReferralScreen(),
      ),
    );
    expect(find.byType(Scaffold), findsOneWidget);
  });
}
