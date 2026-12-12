
import 'package:flutter_test/flutter_test.dart';
import 'package:projek_pab1_klp1/main.dart';

void main() {
  testWidgets('Wonderland Bites app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const WonderlandBites());

    expect(find.text('Wonderland Bites'), findsOneWidget);
  });
}
