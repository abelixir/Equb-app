import 'dart:convert';

import 'package:drift/native.dart';
import 'package:equb_app/core/database/app_database.dart';
import 'package:equb_app/features/groups/group_repository.dart';
import 'package:equb_app/features/members/member_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/sqlite_test_setup.dart';

void main() {
  late AppDatabase database;
  late MemberRepository repository;
  late GroupRepository groupRepository;

  setUpAll(configureSqliteForTests);

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    repository = MemberRepository(database);
    groupRepository = GroupRepository(database);
  });

  tearDown(() async {
    await database.close();
  });

  test('normalizes Ethiopian mobile formats and rejects invalid numbers', () {
    expect(normalizeEthiopianPhone('0912 345 678'), '+251912345678');
    expect(normalizeEthiopianPhone('07 12 345 678'), '+251712345678');
    expect(normalizeEthiopianPhone('+251 91 234 5678'), '+251912345678');
    expect(normalizeEthiopianPhone('+2517 123 45678'), '+251712345678');
    expect(normalizeEthiopianPhone('091234567'), isNull);
    expect(normalizeEthiopianPhone('+251812345678'), isNull);
  });

  test('rejects duplicate normalized phone numbers in a group', () async {
    final group = await _createGroup(groupRepository);
    await repository.createMember(group.id, _input(phone: '0912345678'));

    await expectLater(
      repository.createMember(group.id, _input(phone: '+251 91 234 5678')),
      throwsA(isA<MemberValidationException>()),
    );
    expect(await database.select(database.memberships).get(), hasLength(1));
  });

  test('active and suspended members both count toward the limit', () async {
    final group = await _createGroup(groupRepository, memberLimit: 2);
    final first = await repository.createMember(
      group.id,
      _input(phone: '0912345678'),
    );
    await repository.createMember(group.id, _input(phone: '0712345678'));
    await repository.suspendMember(group.id, first.id);

    await expectLater(
      repository.createMember(group.id, _input(phone: '0912345679')),
      throwsA(isA<MemberValidationException>()),
    );
  });

  test('writes add, edit, suspend, reactivate and removal audits', () async {
    final group = await _createGroup(groupRepository);
    final member = await repository.createMember(
      group.id,
      _input(fullName: 'First Member'),
    );
    final edited = await repository.editMember(
      group.id,
      member.id,
      _input(fullName: 'Edited Member', phone: '0712345678'),
    );
    final suspended = await repository.suspendMember(group.id, edited.id);
    final reactivated = await repository.reactivateMember(
      group.id,
      suspended.id,
    );
    final removed = await repository.removeMember(
      group.id,
      reactivated.id,
      'Moved away',
    );

    final events = await (database.select(
      database.auditEvents,
    )..where((event) => event.entityType.equals('membership'))).get();
    expect(
      events.map((event) => event.actionType),
      unorderedEquals([
        'member_added',
        'member_edited',
        'member_suspended',
        'member_reactivated',
        'member_removed',
      ]),
    );
    final editEvent = events.singleWhere(
      (event) => event.actionType == 'member_edited',
    );
    final editPayload = jsonDecode(editEvent.payload) as Map<String, dynamic>;
    expect(editPayload['old']['fullName'], 'First Member');
    expect(editPayload['new']['fullName'], 'Edited Member');
    final removalEvent = events.singleWhere(
      (event) => event.actionType == 'member_removed',
    );
    final removalPayload =
        jsonDecode(removalEvent.payload) as Map<String, dynamic>;
    expect(removalPayload['reason'], 'Moved away');
    expect(removalPayload['old']['status'], 'active');
    expect(removalPayload['new']['status'], 'removed');
    expect(removed.version, member.version + 4);
    expect(removed.updatedAt.isAfter(member.updatedAt), isTrue);
    expect(removed.endedAt, isNotNull);
    expect(removed.endedAt!.isUtc, isTrue);
  });

  test(
    'rolls back member insertion when its audit event cannot be written',
    () async {
      final group = await _createGroup(groupRepository);
      await database.customStatement('''
      CREATE TRIGGER reject_membership_audit
      BEFORE INSERT ON audit_events
      WHEN NEW.entity_type = 'membership'
      BEGIN
        SELECT RAISE(ABORT, 'audit write rejected');
      END
    ''');

      await expectLater(
        repository.createMember(group.id, _input()),
        throwsA(isA<Exception>()),
      );
      expect(await database.select(database.memberships).get(), isEmpty);
      expect(
        await (database.select(
          database.auditEvents,
        )..where((event) => event.entityType.equals('membership'))).get(),
        isEmpty,
      );
    },
  );

  test('removal retains the record and permits reusing its phone', () async {
    final group = await _createGroup(groupRepository);
    final first = await repository.createMember(group.id, _input());
    await repository.removeMember(
      group.id,
      first.id,
      'No longer participating',
    );
    final replacement = await repository.createMember(group.id, _input());

    expect(replacement.id, isNot(first.id));
    final stored = await database.select(database.memberships).get();
    expect(stored, hasLength(2));
    expect(
      stored.map((member) => member.status),
      containsAll(['removed', 'active']),
    );
  });

  test('version 1 migration preserves groups and audit events', () async {
    await database.close();
    database = AppDatabase(
      NativeDatabase.memory(
        setup: (database) {
          database.execute('''
            CREATE TABLE groups (
              id TEXT NOT NULL PRIMARY KEY,
              name TEXT NOT NULL,
              description TEXT,
              rules TEXT,
              currency_code TEXT NOT NULL DEFAULT 'ETB',
              contribution_amount_minor INTEGER NOT NULL,
              contribution_frequency TEXT NOT NULL,
              custom_interval_days INTEGER,
              payout_frequency TEXT NOT NULL,
              rotation_method TEXT NOT NULL,
              member_limit INTEGER NOT NULL,
              start_date TEXT NOT NULL,
              first_due_date TEXT NOT NULL,
              time_zone TEXT NOT NULL DEFAULT 'Africa/Addis_Ababa',
              status TEXT NOT NULL DEFAULT 'draft',
              created_by TEXT,
              created_at INTEGER NOT NULL,
              updated_at INTEGER NOT NULL,
              version INTEGER NOT NULL DEFAULT 1
            )
          ''');
          database.execute('''
            CREATE TABLE audit_events (
              id TEXT NOT NULL PRIMARY KEY,
              group_id TEXT NOT NULL REFERENCES groups(id) ON DELETE RESTRICT,
              action_type TEXT NOT NULL,
              entity_type TEXT NOT NULL,
              entity_id TEXT NOT NULL,
              payload TEXT NOT NULL,
              operation_id TEXT NOT NULL,
              created_at INTEGER NOT NULL
            )
          ''');
          database.execute('''
            INSERT INTO groups (
              id, name, contribution_amount_minor, contribution_frequency,
              payout_frequency, rotation_method, member_limit, start_date,
              first_due_date, created_at, updated_at
            ) VALUES (
              'legacy-group', 'Legacy Group', 100, 'monthly', 'monthly',
              'manual', 5, '2026-01-01', '2026-01-01', 1, 1
            )
          ''');
          database.execute('''
            INSERT INTO audit_events (
              id, group_id, action_type, entity_type, entity_id, payload,
              operation_id, created_at
            ) VALUES (
              'legacy-event', 'legacy-group', 'group_created', 'group',
              'legacy-group', '{}', 'legacy-operation', 1
            )
          ''');
          database.execute('PRAGMA user_version = 1');
        },
      ),
    );

    expect(database.schemaVersion, 3);
    expect(await database.select(database.equbGroups).get(), hasLength(1));
    expect(await database.select(database.auditEvents).get(), hasLength(1));
    expect(await database.select(database.memberships).get(), isEmpty);
  });
}

Future<EqubGroup> _createGroup(
  GroupRepository repository, {
  int memberLimit = 10,
}) {
  return repository.createGroup(
    CreateGroupInput(
      name: 'Test Equb',
      contributionAmountMinor: 10000,
      contributionFrequency: 'monthly',
      customIntervalDays: null,
      rotationMethod: 'manual',
      memberLimit: memberLimit,
      startDate: DateTime.utc(2026, 1, 1),
      firstDueDate: DateTime.utc(2026, 1, 1),
    ),
  );
}

SaveMemberInput _input({
  String fullName = 'Test Member',
  String phone = '0912345678',
}) {
  return SaveMemberInput(
    fullName: fullName,
    phone: phone,
    joinedDate: DateTime.utc(2026, 1, 1),
  );
}
