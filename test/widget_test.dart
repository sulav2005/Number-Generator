// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:number_generator/main.dart';

void main() {
  testWidgets('Number generator screen loads', (WidgetTester tester) async {
    await tester.pumpWidget(const NumberGeneratorApp());

    expect(find.text('Number Generator'), findsOneWidget);
    expect(find.text('Higher Number Game'), findsOneWidget);
    expect(find.text('OR'), findsOneWidget);
    expect(find.text('Play Again'), findsNothing);
  });
}
