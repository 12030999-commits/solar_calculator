import 'package:flutter_test/flutter_test.dart';

import 'package:solar_calculator/main.dart';

void main() {
  testWidgets('App opens and shows the title', (WidgetTester tester) async {
    await tester.pumpWidget(const SolarCalculatorApp());
    expect(find.text('Solar Calculator'), findsOneWidget);
  });
}
