import 'package:flutter_test/flutter_test.dart';
import 'package:adstacks_dashboard/main.dart'; // Make sure this matches your project name

void main() {
  testWidgets('Dashboard smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AdstacksAdminApp());

    // Verify that the Home title appears
    expect(find.text('Home'), findsOneWidget);
  });
}

