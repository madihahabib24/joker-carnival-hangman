import 'package:flutter_test/flutter_test.dart';
import 'package:hangman_game/main.dart';

void main() {
  testWidgets('App starts successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const ForestFunAcademy());

    expect(find.text('JOKER'), findsOneWidget);
  });
}