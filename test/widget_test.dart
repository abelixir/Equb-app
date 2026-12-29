import 'package:equb_app/app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('switches between tabs', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: EqubApp()));
    await tester.pumpAndSettle();
    expect(find.text('Home coming soon'), findsOneWidget);

    await tester.tap(find.text('Groups'));
    await tester.pumpAndSettle();
    expect(find.text('Groups coming soon'), findsOneWidget);
  });
}