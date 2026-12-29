import 'package:flutter_test/flutter_test.dart';
import 'package:my_love_public/main.dart';

void main() {
  testWidgets('shows the welcome screen', (tester) async {
    await tester.pumpWidget(const BirthdayApp());
    expect(find.text('Welcome bro.'), findsOneWidget);
    expect(find.text('Enter the experience'), findsOneWidget);
  });

  testWidgets('opens the demo access screen', (tester) async {
    await tester.pumpWidget(const BirthdayApp());
    await tester.tap(find.text('Enter the experience'));
    await tester.pumpAndSettle();
    expect(find.text('A little world, made for you.'), findsOneWidget);
    expect(find.text('Username'), findsOneWidget);
  });
}
