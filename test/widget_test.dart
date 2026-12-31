import 'package:drift/native.dart';
import 'package:equb_app/app/app.dart';
import 'package:equb_app/app/router.dart';
import 'package:equb_app/core/database/app_database.dart';
import 'package:equb_app/features/groups/group_providers.dart';
import 'package:equb_app/features/groups/group_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/sqlite_test_setup.dart';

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

  testWidgets('switches between tabs', (tester) async {
    await _pumpApp(tester, database);

    expect(find.text('Home coming soon'), findsOneWidget);
    await tester.tap(find.text('Groups'));
    await tester.pumpAndSettle();
    expect(find.text('No groups yet'), findsOneWidget);

    await tester.tap(find.text('Contributions'));
    await tester.pumpAndSettle();
    expect(
      find.text('Activate a group to view contributions.'),
      findsOneWidget,
    );
    await _disposeApp(tester);
  });

  testWidgets('shows an empty state and validates the group form', (
    tester,
  ) async {
    await _openGroups(tester, database);

    expect(find.text('No groups yet'), findsOneWidget);
    final createButton = find.byWidgetPredicate(
      (widget) => widget is FloatingActionButton,
    );
    await tester.tap(createButton);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save group'));
    await tester.pumpAndSettle();

    expect(
      find.text('Name must be between 3 and 60 characters.'),
      findsOneWidget,
    );
    await _disposeApp(tester);
  });

  testWidgets('creates a group and shows it in the live list', (tester) async {
    await _openGroups(tester, database);
    final createButton = find.byWidgetPredicate(
      (widget) => widget is FloatingActionButton,
    );
    await tester.tap(createButton);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'Family Equb');
    await tester.enterText(find.byType(TextFormField).at(4), '1000.50');
    await tester.tap(find.text('Save group'));
    await tester.pumpAndSettle();

    expect(find.text('Family Equb'), findsOneWidget);
    expect(find.textContaining('ETB 1000.50'), findsOneWidget);

    await tester.tap(find.text('Family Equb'));
    await tester.pumpAndSettle();
    expect(find.text('Group details'), findsOneWidget);
    expect(find.text('Name'), findsOneWidget);
    await _disposeApp(tester);
  });

  testWidgets('shows not found for an unknown group id', (tester) async {
    await _pumpApp(tester, database);
    router.go('/groups/unknown-id');
    await tester.pumpAndSettle();

    expect(find.text('Group not found'), findsOneWidget);
    await _disposeApp(tester);
  });

  testWidgets('adds a member from the member form', (tester) async {
    final group = await GroupRepository(database).createGroup(
      CreateGroupInput(
        name: 'Member Test Group',
        contributionAmountMinor: 10000,
        contributionFrequency: 'monthly',
        customIntervalDays: null,
        rotationMethod: 'manual',
        memberLimit: 10,
        startDate: DateTime.utc(2026, 1, 1),
        firstDueDate: DateTime.utc(2026, 1, 1),
      ),
    );
    await _pumpApp(tester, database);
    router.go('/groups/${group.id}/members/new');
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'Abebe Kebede');
    await tester.enterText(find.byType(TextFormField).at(1), '0912345678');
    await tester.tap(find.text('Save member'));
    await tester.pumpAndSettle();

    expect(find.text('Members'), findsOneWidget);
    expect(find.text('Abebe Kebede'), findsOneWidget);
    expect(find.textContaining('+251912345678'), findsOneWidget);
    await _disposeApp(tester);
  });
}

Future<void> _openGroups(WidgetTester tester, AppDatabase database) async {
  await _pumpApp(tester, database);
  await tester.tap(find.text('Groups'));
  await tester.pumpAndSettle();
}

Future<void> _pumpApp(WidgetTester tester, AppDatabase database) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [appDatabaseProvider.overrideWithValue(database)],
      child: const EqubApp(),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _disposeApp(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 1));
}
