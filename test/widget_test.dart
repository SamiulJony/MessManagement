// Basic smoke test for the Mess Management app.
import 'package:flutter_test/flutter_test.dart';
import 'package:mess_management/main.dart';

void main() {
  testWidgets('App builds without throwing', (WidgetTester tester) async {
    await tester.pumpWidget(const MyMessApp());
  });
}
