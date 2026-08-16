// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:campus_connect/main.dart';

void main() {
  testWidgets('portfolio home screen renders', (WidgetTester tester) async {
    // Build the app and verify the home content appears.
    await tester.pumpWidget(const CampusConnectApp());
    expect(find.text('SYED GULSHAN'), findsOneWidget);
    expect(find.text('View Skills'), findsOneWidget);
  });
}
