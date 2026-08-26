import 'package:flutter_test/flutter_test.dart';
import 'package:task_4_flutter/main.dart';

void main() {
  testWidgets('GroceryApp smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const GroceryApp());
  });
}