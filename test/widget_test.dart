// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter_driving_tutorials/main.dart';

void main() {
  testWidgets('shows the Ethiopian driving tutor home screen', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const DrivingTutorApp());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Choose your language'), findsOneWidget);
    expect(find.text('አማርኛ'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);
  });
}
