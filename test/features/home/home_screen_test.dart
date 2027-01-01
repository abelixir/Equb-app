import 'package:drift/native.dart';
import 'package:equb_app/app/app.dart';
import 'package:equb_app/app/router.dart';
import 'package:equb_app/core/database/app_database.dart';
import 'package:equb_app/features/groups/group_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/sqlite_test_setup.dart';

void main() {
  late AppDatabase database;

  setUpAll(configureSqliteForTests);

  setUp(() async {
    database = AppDatabase(NativeDatabase.memory());
    await database.customSelect('SELECT 1').get();
    router.go('/');
  });

  tearDown(() async {
    await database.close();
  });

  testWidgets('empty Home offers a shortcut to create a group', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const EqubApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Start your first Equb'), findsOneWidget);
    await tester.tap(find.text('Create group'));
    await tester.pumpAndSettle();
    expect(find.text('Create group'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });
}
