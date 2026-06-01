import 'package:wellness_break/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Campus Wellness Hub renders the home dashboard', (tester) async {
    await tester.pumpWidget(const CampusWellnessApp());

    expect(find.text('SLSU Wellness Hub'), findsOneWidget);
    expect(find.text('How are you today?'), findsOneWidget);
    expect(find.byType(Slider), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Appointments'), findsOneWidget);
    expect(find.text('Emergency'), findsOneWidget);
    expect(find.text('Toolkit'), findsOneWidget);
    expect(find.text('Collab'), findsOneWidget);
  });

  testWidgets('stress check-in can be saved', (tester) async {
    await tester.pumpWidget(const CampusWellnessApp());

    await tester.tap(find.text('Save Check-in'));
    await tester.pump();

    expect(find.text('Stress check-in saved at level 3.'), findsOneWidget);
    expect(find.text('Last saved: level 3'), findsOneWidget);
    expect(find.text('1 logged'), findsOneWidget);
  });

  testWidgets('quick action opens appointment booking', (tester) async {
    await tester.pumpWidget(const CampusWellnessApp());

    await tester.tap(find.text('Book clinic visit'));
    await tester.pumpAndSettle();

    expect(find.text('Visit type'), findsOneWidget);
    expect(find.text('Available slots'), findsOneWidget);
    expect(find.text('Request Appointment'), findsOneWidget);
  });

  testWidgets('appointment request records the selected visit and slot', (
    tester,
  ) async {
    await tester.pumpWidget(const CampusWellnessApp());

    await tester.tap(find.text('Appointments'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Stress consultation'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('2:00 PM'));
    await tester.tap(find.text('2:00 PM'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Request Appointment'));
    await tester.tap(find.text('Request Appointment'));
    await tester.pump();

    expect(
      find.text('Stress consultation requested for 2:00 PM.'),
      findsOneWidget,
    );
    expect(find.text('Recent requests'), findsOneWidget);
    expect(find.text('Stress consultation - 2:00 PM'), findsOneWidget);
  });

  testWidgets('appointment request can include notes and be canceled', (
    tester,
  ) async {
    await tester.pumpWidget(const CampusWellnessApp());

    await tester.tap(find.text('Appointments'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Headache after PE class');
    await tester.ensureVisible(find.text('Request Appointment'));
    await tester.tap(find.text('Request Appointment'));
    await tester.pump();

    expect(find.text('Headache after PE class'), findsOneWidget);

    await tester.ensureVisible(find.text('Cancel'));
    await tester.tap(find.text('Cancel'));
    await tester.pump();

    expect(find.text('General checkup request canceled.'), findsOneWidget);
    expect(find.text('No appointment requests yet.'), findsOneWidget);
  });

  testWidgets('emergency contact action shows the selected contact', (
    tester,
  ) async {
    await tester.pumpWidget(const CampusWellnessApp());

    await tester.tap(find.text('Emergency'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Contact').first);
    await tester.pump();

    expect(find.text('Campus Clinic: 0912 345 6789'), findsOneWidget);
  });

  testWidgets('emergency incident can be logged', (tester) async {
    await tester.pumpWidget(const CampusWellnessApp());

    await tester.tap(find.text('Emergency'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Safety concern'));
    await tester.tap(find.text('Safety concern'));
    await tester.pump();
    await tester.ensureVisible(find.text('Log Incident'));
    await tester.tap(find.text('Log Incident'));
    await tester.pump();

    expect(find.text('Safety concern logged with urgency 2.'), findsOneWidget);
    expect(find.text('Recent incident logs'), findsOneWidget);
  });

  testWidgets('toolkit checklist and breathing reset work', (tester) async {
    await tester.pumpWidget(const CampusWellnessApp());

    await tester.tap(find.text('Toolkit'));
    await tester.pumpAndSettle();

    expect(find.text('Daily care checklist'), findsOneWidget);
    expect(find.text('0/4'), findsOneWidget);

    await tester.tap(find.byType(Checkbox).first);
    await tester.pump();

    expect(find.text('1/4'), findsOneWidget);

    await tester.ensureVisible(find.text('Complete'));
    await tester.tap(find.text('Complete'));
    await tester.pump();

    expect(find.text('Breathing reset completed.'), findsOneWidget);
    expect(find.text('1 sessions completed'), findsOneWidget);
  });

  testWidgets('collaboration tab shows Laravel integration controls', (
    tester,
  ) async {
    await tester.pumpWidget(const CampusWellnessApp());

    await tester.tap(find.text('Collab'));
    await tester.pumpAndSettle();

    expect(find.text('Laravel connection'), findsOneWidget);
    expect(find.text('Post to clinic board'), findsOneWidget);
    expect(find.text('Check API'), findsOneWidget);
    expect(find.text('Post to Laravel'), findsOneWidget);
  });
}
