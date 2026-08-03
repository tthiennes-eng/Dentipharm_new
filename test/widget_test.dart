import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dentipharm_new/main.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const DentiPharm());

    // Verify that the app starts with a loading indicator or the main content
    // Since it's async, we might see CircularProgressIndicator first
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Wait for the loading to finish
    await tester.pumpAndSettle();

    // Verify that we are on the OnboardingPage (default since mock prefs are empty)
    expect(find.text('Bem-vindo ao DentiPharm'), findsOneWidget);
  });
}
