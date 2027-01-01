import 'package:equb_app/features/profile/profile_providers.dart';
import 'package:equb_app/features/profile/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('saves organizer details locally and displays app information', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWith((ref) async => preferences),
          packageInfoProvider.overrideWith(
            (ref) async => PackageInfo(
              appName: 'Equb',
              packageName: 'test.equb',
              version: '2.3.4',
              buildNumber: '5',
            ),
          ),
        ],
        child: const MaterialApp(home: ProfileScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('2.3.4+5'), findsOneWidget);
    expect(find.textContaining('No login yet.'), findsOneWidget);
    expect(
      find.textContaining('Uninstalling the app deletes this local data.'),
      findsOneWidget,
    );
    await tester.enterText(find.byType(TextFormField).at(0), 'Almaz Tadesse');
    await tester.enterText(find.byType(TextFormField).at(1), '+251911234567');
    await tester.tap(find.text('Save profile'));
    await tester.pumpAndSettle();

    expect(preferences.getString('organizer_name'), 'Almaz Tadesse');
    expect(preferences.getString('organizer_phone'), '+251911234567');
    expect(find.text('Profile saved.'), findsOneWidget);
  });
}
