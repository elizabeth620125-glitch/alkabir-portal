import 'package:flutter_test/flutter_test.dart';
import 'package:alkabir_portal/main.dart';

void main() {
  testWidgets('Al-Kabir Portal renders login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const AlKabirPortalApp());
    expect(find.text('Welcome to Al-Kabir'), findsOneWidget);
    expect(find.text('Sign in to portal'), findsOneWidget);
  });
}
