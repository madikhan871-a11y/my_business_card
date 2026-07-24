import 'package:flutter_test/flutter_test.dart';
import 'package:my_busines_card/main.dart';

void main() {
  testWidgets('Cardify app boots to splash', (WidgetTester tester) async {
    await tester.pumpWidget(const CardifyApp());

    expect(find.text('Cardify'), findsOneWidget);
    expect(find.text('Your Digital Business Card'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Alex Rivera'), findsWidgets);
  });
}
