// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';

import 'package:banking_software_portfolio/main.dart';

void main() {
  testWidgets('App loads and shows portfolio home page', (WidgetTester tester) async {
    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    binding.window.physicalSizeTestValue = const Size(1024, 2048);
    binding.window.devicePixelRatioTestValue = 1.0;
    addTearDown(() {
      binding.window.clearPhysicalSizeTestValue();
      binding.window.clearDevicePixelRatioTestValue();
    });

    // Build our app and trigger a frame.
    await tester.pumpWidget(const BankingPortfolioApp());
    await tester.pumpAndSettle();

    // Verify that the app title is displayed
    expect(find.text('Banking Software Portfolio'), findsOneWidget);
    expect(find.text('Banking Software Development Portfolio'), findsOneWidget);
  });
}
