import 'package:equb_app/app/app.dart';
import 'package:equb_app/app/locale_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('starts in English and switches between tabs', (tester) async {
    await _pumpApp(tester);

    expect(find.text('Home coming soon'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.groups_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Groups coming soon'), findsOneWidget);
  });

  testWidgets('selecting Amharic changes the labels', (tester) async {
    await _pumpApp(tester);
    await _selectLanguage(tester, 'አማርኛ');

    expect(find.text('ዋና ገጽ'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.groups_outlined));
    await tester.pumpAndSettle();
    expect(find.text('ቡድኖች በቅርቡ ይመጣል'), findsOneWidget);
  });

  testWidgets('Oromo loads without framework localization errors', (
    tester,
  ) async {
    await _pumpApp(tester);
    await _selectLanguage(tester, 'Afaan Oromoo');
    await tester.tap(find.byIcon(Icons.home_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Mana yeroo dhiyootti ni dhufa'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('restores the saved language', (tester) async {
    await _pumpApp(tester);
    await _selectLanguage(tester, 'አማርኛ');
    await tester.pumpWidget(const SizedBox.shrink());

    await _pumpApp(tester);
    expect(find.text('ዋና ገጽ'), findsOneWidget);
  });
}

Future<void> _pumpApp(WidgetTester tester) async {
  final preferences = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        localeProvider.overrideWith(
          () => LocaleNotifier(preferences: preferences),
        ),
      ],
      child: const EqubApp(),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _selectLanguage(WidgetTester tester, String language) async {
  await tester.tap(find.byIcon(Icons.person_outline));
  await tester.pumpAndSettle();
  await tester.tap(find.byType(DropdownButtonFormField<String>));
  await tester.pumpAndSettle();
  await tester.tap(find.text(language).last);
  await tester.pumpAndSettle();
}
