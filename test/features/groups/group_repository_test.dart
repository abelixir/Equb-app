import 'dart:convert';

import 'package:drift/native.dart';
import 'package:equb_app/core/database/app_database.dart';
import 'package:equb_app/features/groups/group_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/sqlite_test_setup.dart';

void main() {
  late AppDatabase database;
  late GroupRepository repository;

  setUpAll(configureSqliteForTests);

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    repository = GroupRepository(database);
  });

  tearDown(() async {
    await database.close();
  });

  test(
    'saves a group and its creation audit event in one transaction',
    () async {
      final group = await repository.createGroup(_validInput());
      final auditEvents = await database.select(database.auditEvents).get();

      expect(group.id, matches(RegExp(r'^[0-9a-f-]{36}$')));
      expect(group.contributionAmountMinor, 100050);
      expect(group.payoutFrequency, group.contributionFrequency);
      expect(group.status, 'draft');
      expect(group.version, 1);
      expect(group.createdAt.isUtc, isTrue);
      expect(auditEvents, hasLength(1));
      expect(auditEvents.single.actionType, 'group_created');
      expect(auditEvents.single.groupId, group.id);
      expect(auditEvents.single.entityId, group.id);
      expect(
        auditEvents.single.operationId,
        matches(RegExp(r'^[0-9a-f-]{36}$')),
      );
      expect(jsonDecode(auditEvents.single.payload)['name'], 'Family Equb');
      expect(auditEvents.single.createdAt.isUtc, isTrue);
    },
  );

  test('invalid input saves neither a group nor an audit event', () async {
    await expectLater(
      repository.createGroup(
        _validInput(name: 'ab', contributionFrequency: 'custom'),
      ),
      throwsA(isA<GroupValidationException>()),
    );

    expect(await database.select(database.equbGroups).get(), isEmpty);
    expect(await database.select(database.auditEvents).get(), isEmpty);
  });

  test('audit events reject updates and deletes', () async {
    final group = await repository.createGroup(_validInput());
    final audit = (await database.select(database.auditEvents).get()).single;

    await expectLater(
      database.update(database.auditEvents).replace(audit),
      throwsA(isA<Exception>()),
    );
    await expectLater(
      database.delete(database.auditEvents).go(),
      throwsA(isA<Exception>()),
    );
    expect(await repository.getGroup(group.id), isNotNull);
  });
}

CreateGroupInput _validInput({
  String name = 'Family Equb',
  String contributionFrequency = 'monthly',
}) {
  return CreateGroupInput(
    name: name,
    description: 'Monthly savings circle',
    rules: 'Contribute on time.',
    currencyCode: 'ETB',
    contributionAmountMinor: 100050,
    contributionFrequency: contributionFrequency,
    customIntervalDays: null,
    rotationMethod: 'manual',
    memberLimit: 10,
    startDate: DateTime.utc(2026, 1, 1),
    firstDueDate: DateTime.utc(2026, 1, 1),
  );
}
