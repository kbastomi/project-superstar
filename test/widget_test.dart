import 'package:flutter_test/flutter_test.dart';
import 'package:project_superstar/main.dart';

void main() {
  testWidgets('Project Superstar shows Daily, Weekly, and Special tabs',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SuperstarApp());

    expect(find.text('Daily'), findsOneWidget);
    expect(find.text('Weekly'), findsOneWidget);
    expect(find.text('Special'), findsOneWidget);
    expect(find.text('Finish math homework'), findsOneWidget);

    await tester.tap(find.text('Weekly'));
    await tester.pumpAndSettle();
    expect(find.text('Tidy up my desk'), findsOneWidget);

    await tester.tap(find.text('Special'));
    await tester.pumpAndSettle();
    expect(find.text('Help make dinner with family'), findsOneWidget);
  });
}
