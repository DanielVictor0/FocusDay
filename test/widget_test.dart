
import 'package:flutter_test/flutter_test.dart';
import 'package:focusday/main.dart';

void main() {
  testWidgets('FocusDay inicia corretamente', (WidgetTester tester) async {
    await tester.pumpWidget(const FocusDay());

    expect(find.text('FocusDay'), findsOneWidget);
    expect(find.text('Entre e organize seu dia.'), findsOneWidget);
    expect(find.text('Entrar'), findsOneWidget);
  });
}
