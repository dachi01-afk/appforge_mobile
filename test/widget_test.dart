import 'package:flutter_test/flutter_test.dart';

import 'package:appforge_mobile/main.dart';

void main() {
  testWidgets('AppForge app loads splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const AppForgeApp());
    await tester.pump();

    expect(find.text('AppForge'), findsOneWidget);
  });
}
