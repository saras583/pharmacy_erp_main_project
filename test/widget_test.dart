import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pharmacy_erp/app/app.dart';

void main() {
  testWidgets('LoginScreen renders the static MedCore login UI', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PharmacyErp());

    expect(find.text('MedCore ERP'), findsOneWidget);
    expect(find.text('Apollo Medico · Mobile'), findsOneWidget);
    expect(find.text('Live Sync'), findsOneWidget);
    expect(find.text('Sign in to your store'), findsOneWidget);
    expect(find.text('Work email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Remember device'), findsOneWidget);
    expect(find.text('Forgot password?'), findsOneWidget);
    expect(find.text('Sign In to Dashboard'), findsOneWidget);
    expect(find.text('Store ID: MH-PUNE-014'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);

    final fields = tester.widgetList<TextFormField>(find.byType(TextFormField));
    expect(fields, hasLength(2));
    expect(fields.first.initialValue, 'arjun.mehta@apollomedico.in');
    expect(fields.last.initialValue, 'MedCore@2026');
    expect(find.byType(ElevatedButton), findsNothing);
    expect(find.byType(FilledButton), findsNothing);
  });

  testWidgets('Sign-in button navigates to the dashboard', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PharmacyErp());

    await tester.ensureVisible(find.text('Sign In to Dashboard'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign In to Dashboard'));
    await tester.pumpAndSettle();

    expect(find.text("Today's Sales"), findsOneWidget);
    expect(find.text('₹24580.75'), findsOneWidget);
  });
}
