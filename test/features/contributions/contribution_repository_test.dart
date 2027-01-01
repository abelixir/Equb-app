import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:equb_app/core/database/app_database.dart';
import 'package:equb_app/features/contributions/contribution_repository.dart';
import 'package:equb_app/features/groups/group_repository.dart';
import 'package:equb_app/features/members/member_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/sqlite_test_setup.dart';

void main() {
  late AppDatabase database;
  late GroupRepository groupRepository;
  late MemberRepository memberRepository;
  late ContributionRepository repository;

  setUpAll(configureSqliteForTests);

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    groupRepository = GroupRepository(database);
    memberRepository = MemberRepository(database);
    repository = ContributionRepository(database);
    _database = database;
    _groupRepository = groupRepository;
    _memberRepository = memberRepository;
    _contributionRepository = repository;
  });

  tearDown(() async {
    await database.close();
  });

  test(
    'generates period dates with calendar arithmetic and month-end clamps',
    () {
      expect(
        generateContributionDueDates(
          firstDueDate: '2024-01-31',
          frequency: 'monthly',
          customIntervalDays: null,
          periodCount: 4,
        ),
        ['2024-01-31', '2024-02-29', '2024-03-31', '2024-04-30'],
      );
      expect(
        generateContributionDueDates(
          firstDueDate: '2023-01-31',
          frequency: 'monthly',
          customIntervalDays: null,
          periodCount: 3,
        ),
        ['2023-01-31', '2023-02-28', '2023-03-31'],
      );
      expect(
        generateContributionDueDates(
          firstDueDate: '2026-01-01',
          frequency: 'weekly',
          customIntervalDays: null,
          periodCount: 3,
        ),
        ['2026-01-01', '2026-01-08', '2026-01-15'],
      );
    },
  );

  test(
    'activates only eligible drafts and creates a full cycle atomically',
    () async {
      final group = await _createGroup(groupRepository, dueDate: _today());
      final first = await _createMember(memberRepository, group.id, 1);
      await _createMember(memberRepository, group.id, 2);

      await repository.activateGroup(group.id);

      final updatedGroup = await groupRepository.getGroup(group.id);
      final periods = await repository.getPeriods(group.id);
      final obligations = await database.select(database.obligations).get();
      final audits = await (database.select(
        database.auditEvents,
      )..where((event) => event.actionType.equals('group_activated'))).get();
      expect(updatedGroup!.status, 'active');
      expect(updatedGroup.version, group.version + 1);
      expect(periods, hasLength(2));
      expect(obligations, hasLength(4));
      expect(obligations.map((item) => item.memberId), contains(first.id));
      expect(audits, hasLength(1));
      expect(
        (jsonDecode(audits.single.payload)
            as Map<String, dynamic>)['periodCount'],
        2,
      );

      await expectLater(
        repository.activateGroup(group.id),
        throwsA(isA<ContributionValidationException>()),
      );
      expect(await repository.getPeriods(group.id), hasLength(2));
    },
  );

  test(
    'activation rejects fewer than two active or any suspended members',
    () async {
      final oneMemberGroup = await _createGroup(groupRepository);
      await _createMember(memberRepository, oneMemberGroup.id, 1);
      await expectLater(
        repository.activateGroup(oneMemberGroup.id),
        throwsA(isA<ContributionValidationException>()),
      );

      final suspendedGroup = await _createGroup(groupRepository);
      await _createMember(memberRepository, suspendedGroup.id, 2);
      final suspended = await _createMember(
        memberRepository,
        suspendedGroup.id,
        3,
      );
      await _createMember(memberRepository, suspendedGroup.id, 4);
      await memberRepository.suspendMember(suspendedGroup.id, suspended.id);
      await expectLater(
        repository.activateGroup(suspendedGroup.id),
        throwsA(isA<ContributionValidationException>()),
      );
      expect(await repository.getPeriods(suspendedGroup.id), isEmpty);
    },
  );

  test(
    'activation rolls back group, periods and obligations if audit fails',
    () async {
      final group = await _createGroup(groupRepository);
      await _createMember(memberRepository, group.id, 5);
      await _createMember(memberRepository, group.id, 6);
      await database.customStatement('''
      CREATE TRIGGER reject_group_activation_audit
      BEFORE INSERT ON audit_events
      WHEN NEW.action_type = 'group_activated'
      BEGIN
        SELECT RAISE(ABORT, 'activation audit rejected');
      END
    ''');

      await expectLater(
        repository.activateGroup(group.id),
        throwsA(isA<Exception>()),
      );
      expect((await groupRepository.getGroup(group.id))!.status, 'draft');
      expect(await repository.getPeriods(group.id), isEmpty);
      expect(await database.select(database.obligations).get(), isEmpty);
    },
  );

  test(
    'records partial and full payments and rejects overpayment and duplicate operation ids',
    () async {
      final setup = await _activeObligation();
      final first = await repository.recordPayment(
        setup.group.id,
        setup.obligation.id,
        _payment(amountMinor: 50000, operationId: 'partial-payment'),
      );
      var summary = await repository.getObligation(
        setup.group.id,
        setup.period.id,
        setup.obligation.id,
      );
      expect(first.amountMinor, 50000);
      expect(summary!.status, 'partially paid');
      expect(summary.paidAmountMinor, 50000);
      expect(summary.remainingAmountMinor, 50050);

      await expectLater(
        repository.recordPayment(
          setup.group.id,
          setup.obligation.id,
          _payment(amountMinor: 50051, operationId: 'too-large'),
        ),
        throwsA(isA<ContributionValidationException>()),
      );
      await expectLater(
        repository.recordPayment(
          setup.group.id,
          setup.obligation.id,
          _payment(amountMinor: 1, operationId: 'partial-payment'),
        ),
        throwsA(isA<Exception>()),
      );

      await repository.recordPayment(
        setup.group.id,
        setup.obligation.id,
        _payment(amountMinor: 50050, operationId: 'final-payment'),
      );
      summary = await repository.getObligation(
        setup.group.id,
        setup.period.id,
        setup.obligation.id,
      );
      expect(summary!.status, 'paid');
      expect(summary.remainingAmountMinor, 0);
      expect(summary.payments, hasLength(2));
      final paymentAudits =
          await (database.select(database.auditEvents)..where(
                (event) =>
                    event.actionType.equals('contribution_payment_recorded'),
              ))
              .get();
      expect(paymentAudits, hasLength(2));
    },
  );

  test('active groups reject adding and removing members', () async {
    final setup = await _activeObligation();
    await expectLater(
      memberRepository.createMember(
        setup.group.id,
        SaveMemberInput(
          fullName: 'New Member',
          phone: '0912345699',
          joinedDate: DateTime.now(),
        ),
      ),
      throwsA(isA<MemberValidationException>()),
    );
    await expectLater(
      memberRepository.removeMember(
        setup.group.id,
        setup.obligation.memberId,
        'Test removal',
      ),
      throwsA(isA<MemberValidationException>()),
    );
  });

  test('payment date cannot be in the future', () async {
    final setup = await _activeObligation();
    await expectLater(
      repository.recordPayment(
        setup.group.id,
        setup.obligation.id,
        RecordPaymentInput(
          amountMinor: 1,
          paymentDate: DateTime.now().add(const Duration(days: 3)),
          method: 'cash',
          operationId: 'future-payment',
        ),
      ),
      throwsA(isA<ContributionValidationException>()),
    );
  });

  test('overdue uses group-local calendar date and remaining balance', () {
    final now = DateTime.utc(2026, 12, 31, 0);
    final addisDate = currentDateInTimeZone('Africa/Addis_Ababa', now: now);
    expect(
      '${addisDate.year}-${addisDate.month}-${addisDate.day}',
      '2026-12-31',
    );
    expect(
      isObligationOverdue(
        dueDate: '2026-12-30',
        expectedAmountMinor: 100,
        paidAmountMinor: 0,
        timeZone: 'Africa/Addis_Ababa',
        now: now,
      ),
      isTrue,
    );
    expect(
      isObligationOverdue(
        dueDate: '2026-12-31',
        expectedAmountMinor: 100,
        paidAmountMinor: 0,
        timeZone: 'Africa/Addis_Ababa',
        now: now,
      ),
      isFalse,
    );
    expect(
      isObligationOverdue(
        dueDate: '2026-12-30',
        expectedAmountMinor: 100,
        paidAmountMinor: 100,
        timeZone: 'Africa/Addis_Ababa',
        now: now,
      ),
      isFalse,
    );
  });

  test('payment entries reject updates and deletes', () async {
    final setup = await _activeObligation();
    final payment = await repository.recordPayment(
      setup.group.id,
      setup.obligation.id,
      _payment(amountMinor: 100, operationId: 'immutable-payment'),
    );
    await expectLater(
      database.update(database.paymentEntries).replace(payment),
      throwsA(isA<Exception>()),
    );
    await expectLater(
      database.delete(database.paymentEntries).go(),
      throwsA(isA<Exception>()),
    );
    expect(await database.select(database.paymentEntries).get(), hasLength(1));
  });

  test('payment and audit insert roll back together', () async {
    final setup = await _activeObligation();
    await database.customStatement('''
      CREATE TRIGGER reject_payment_audit
      BEFORE INSERT ON audit_events
      WHEN NEW.action_type = 'contribution_payment_recorded'
      BEGIN
        SELECT RAISE(ABORT, 'payment audit rejected');
      END
    ''');

    await expectLater(
      repository.recordPayment(
        setup.group.id,
        setup.obligation.id,
        _payment(amountMinor: 100, operationId: 'rejected-payment'),
      ),
      throwsA(isA<Exception>()),
    );
    expect(await database.select(database.paymentEntries).get(), isEmpty);
    final summary = await repository.getObligation(
      setup.group.id,
      setup.period.id,
      setup.obligation.id,
    );
    expect(summary!.paidAmountMinor, 0);
  });

  test(
    'reversal removes a payment from totals and keeps it in history',
    () async {
      final setup = await _activeObligation();
      final payment = await repository.recordPayment(
        setup.group.id,
        setup.obligation.id,
        _payment(amountMinor: 50000, operationId: 'payment-to-reverse'),
      );

      final reversal = await repository.reversePayment(
        setup.group.id,
        payment.id,
        const ReversePaymentInput(
          reason: 'Wrong amount',
          operationId: 'reverse-payment',
        ),
      );
      final summary = (await repository.getObligation(
        setup.group.id,
        setup.period.id,
        setup.obligation.id,
      ))!;

      expect(reversal.reason, 'Wrong amount');
      expect(summary.paidAmountMinor, 0);
      expect(
        summary.remainingAmountMinor,
        setup.obligation.expectedAmountMinor,
      );
      expect(summary.status, 'pending');
      expect(summary.paymentHistory, hasLength(1));
      expect(summary.paymentHistory.single.payment.id, payment.id);
      expect(summary.paymentHistory.single.reversal!.reason, 'Wrong amount');
      final events =
          await (database.select(database.auditEvents)..where(
                (event) =>
                    event.actionType.equals('contribution_payment_reversed'),
              ))
              .get();
      expect(events, hasLength(1));
      expect(
        (jsonDecode(events.single.payload) as Map<String, dynamic>)['reason'],
        'Wrong amount',
      );

      await repository.recordPayment(
        setup.group.id,
        setup.obligation.id,
        _payment(
          amountMinor: setup.obligation.expectedAmountMinor,
          operationId: 'replacement-payment',
        ),
      );
      final correctedSummary = await repository.getObligation(
        setup.group.id,
        setup.period.id,
        setup.obligation.id,
      );
      expect(
        correctedSummary!.paidAmountMinor,
        setup.obligation.expectedAmountMinor,
      );
      expect(correctedSummary.paymentHistory, hasLength(2));
    },
  );

  test('reversals require a reason and cannot be repeated', () async {
    final setup = await _activeObligation();
    final payment = await repository.recordPayment(
      setup.group.id,
      setup.obligation.id,
      _payment(amountMinor: 50000, operationId: 'single-reversal-payment'),
    );
    await expectLater(
      repository.reversePayment(
        setup.group.id,
        payment.id,
        const ReversePaymentInput(reason: '  ', operationId: 'missing-reason'),
      ),
      throwsA(isA<ContributionValidationException>()),
    );
    await repository.reversePayment(
      setup.group.id,
      payment.id,
      const ReversePaymentInput(
        reason: 'Duplicate entry',
        operationId: 'single-reversal',
      ),
    );
    await expectLater(
      repository.reversePayment(
        setup.group.id,
        payment.id,
        const ReversePaymentInput(
          reason: 'Duplicate entry',
          operationId: 'second-reversal',
        ),
      ),
      throwsA(isA<ContributionValidationException>()),
    );
  });

  test('payment reversals reject updates and deletes', () async {
    final setup = await _activeObligation();
    final payment = await repository.recordPayment(
      setup.group.id,
      setup.obligation.id,
      _payment(amountMinor: 100, operationId: 'immutable-reversal-payment'),
    );
    final reversal = await repository.reversePayment(
      setup.group.id,
      payment.id,
      const ReversePaymentInput(
        reason: 'Correction',
        operationId: 'immutable-reversal',
      ),
    );
    await expectLater(
      database.update(database.paymentReversals).replace(reversal),
      throwsA(isA<Exception>()),
    );
    await expectLater(
      database.delete(database.paymentReversals).go(),
      throwsA(isA<Exception>()),
    );
    expect(
      await database.select(database.paymentReversals).get(),
      hasLength(1),
    );
  });

  test('reversal payment and operation IDs are unique', () async {
    final setup = await _activeObligation();
    final firstPayment = await repository.recordPayment(
      setup.group.id,
      setup.obligation.id,
      _payment(amountMinor: 100, operationId: 'unique-first-payment'),
    );
    final secondPayment = await repository.recordPayment(
      setup.group.id,
      setup.obligation.id,
      _payment(amountMinor: 100, operationId: 'unique-second-payment'),
    );
    await repository.reversePayment(
      setup.group.id,
      firstPayment.id,
      const ReversePaymentInput(
        reason: 'Duplicate',
        operationId: 'unique-reversal-operation',
      ),
    );

    await expectLater(
      database
          .into(database.paymentReversals)
          .insert(
            PaymentReversalsCompanion.insert(
              id: 'duplicate-operation',
              groupId: setup.group.id,
              paymentEntryId: secondPayment.id,
              reason: 'Duplicate operation',
              operationId: 'unique-reversal-operation',
              recordedAt: DateTime.now(),
            ),
          ),
      throwsA(isA<Exception>()),
    );
    await expectLater(
      database
          .into(database.paymentReversals)
          .insert(
            PaymentReversalsCompanion.insert(
              id: 'duplicate-payment',
              groupId: setup.group.id,
              paymentEntryId: firstPayment.id,
              reason: 'Duplicate payment',
              operationId: 'another-reversal-operation',
              recordedAt: DateTime.now(),
            ),
          ),
      throwsA(isA<Exception>()),
    );
  });

  test('reversal and audit insert roll back together', () async {
    final setup = await _activeObligation();
    final payment = await repository.recordPayment(
      setup.group.id,
      setup.obligation.id,
      _payment(amountMinor: 100, operationId: 'atomic-reversal-payment'),
    );
    await database.customStatement('''
      CREATE TRIGGER reject_payment_reversal_audit
      BEFORE INSERT ON audit_events
      WHEN NEW.action_type = 'contribution_payment_reversed'
      BEGIN
        SELECT RAISE(ABORT, 'reversal audit rejected');
      END
    ''');

    await expectLater(
      repository.reversePayment(
        setup.group.id,
        payment.id,
        const ReversePaymentInput(
          reason: 'Audit failure',
          operationId: 'atomic-reversal',
        ),
      ),
      throwsA(isA<Exception>()),
    );
    expect(await database.select(database.paymentReversals).get(), isEmpty);
    final summary = await repository.getObligation(
      setup.group.id,
      setup.period.id,
      setup.obligation.id,
    );
    expect(summary!.paidAmountMinor, 100);
  });

  test(
    'version 4 migration preserves existing payments and creates totals view',
    () async {
      await database.close();
      database = AppDatabase(
        NativeDatabase.memory(
          setup: (db) {
            db.execute('CREATE TABLE groups (id TEXT NOT NULL PRIMARY KEY)');
            db.execute('''
            CREATE TABLE payment_entries (
              id TEXT NOT NULL PRIMARY KEY,
              group_id TEXT NOT NULL,
              obligation_id TEXT NOT NULL,
              amount_minor INTEGER NOT NULL
            )
          ''');
            db.execute("INSERT INTO groups (id) VALUES ('v4-group')");
            db.execute('''
            INSERT INTO payment_entries
              (id, group_id, obligation_id, amount_minor)
            VALUES ('v4-payment', 'v4-group', 'v4-obligation', 1234)
          ''');
            db.execute('PRAGMA user_version = 4');
          },
        ),
      );

      expect(database.schemaVersion, 5);
      final existingPayment = await database
          .customSelect(
            'SELECT amount_minor FROM payment_entries WHERE id = ?',
            variables: [Variable.withString('v4-payment')],
          )
          .getSingle();
      expect(existingPayment.read<int>('amount_minor'), 1234);
      expect(await database.select(database.paymentReversals).get(), isEmpty);
      final total = await database
          .customSelect(
            '''
          SELECT paid_amount_minor FROM effective_payment_totals
          WHERE group_id = ? AND obligation_id = ?
        ''',
            variables: [
              Variable.withString('v4-group'),
              Variable.withString('v4-obligation'),
            ],
          )
          .getSingle();
      expect(total.read<int>('paid_amount_minor'), 1234);
    },
  );

  test(
    'version 2 migration preserves existing group, members and audits',
    () async {
      await database.close();
      database = AppDatabase(
        NativeDatabase.memory(
          setup: (db) {
            db.execute('''
            CREATE TABLE groups (
              id TEXT NOT NULL PRIMARY KEY, name TEXT NOT NULL,
              description TEXT, rules TEXT, currency_code TEXT NOT NULL DEFAULT 'ETB',
              contribution_amount_minor INTEGER NOT NULL,
              contribution_frequency TEXT NOT NULL, custom_interval_days INTEGER,
              payout_frequency TEXT NOT NULL, rotation_method TEXT NOT NULL,
              member_limit INTEGER NOT NULL, start_date TEXT NOT NULL,
              first_due_date TEXT NOT NULL,
              time_zone TEXT NOT NULL DEFAULT 'Africa/Addis_Ababa',
              status TEXT NOT NULL DEFAULT 'draft', created_by TEXT,
              created_at INTEGER NOT NULL, updated_at INTEGER NOT NULL,
              version INTEGER NOT NULL DEFAULT 1
            )
          ''');
            db.execute('''
            CREATE TABLE audit_events (
              id TEXT NOT NULL PRIMARY KEY,
              group_id TEXT NOT NULL REFERENCES groups(id) ON DELETE RESTRICT,
              action_type TEXT NOT NULL, entity_type TEXT NOT NULL,
              entity_id TEXT NOT NULL, payload TEXT NOT NULL,
              operation_id TEXT NOT NULL, created_at INTEGER NOT NULL
            )
          ''');
            db.execute('''
            CREATE TABLE memberships (
              id TEXT NOT NULL PRIMARY KEY,
              group_id TEXT NOT NULL REFERENCES groups(id) ON DELETE RESTRICT,
              user_id TEXT, full_name TEXT NOT NULL, phone TEXT NOT NULL,
              email TEXT, joined_date TEXT NOT NULL,
              status TEXT NOT NULL DEFAULT 'active', ended_at INTEGER,
              created_at INTEGER NOT NULL, updated_at INTEGER NOT NULL,
              version INTEGER NOT NULL DEFAULT 1
            )
          ''');
            db.execute('''
            CREATE UNIQUE INDEX memberships_group_phone_active_unique
            ON memberships(group_id, phone) WHERE status <> 'removed'
          ''');
            db.execute('''
            INSERT INTO groups (
              id, name, contribution_amount_minor, contribution_frequency,
              payout_frequency, rotation_method, member_limit, start_date,
              first_due_date, created_at, updated_at
            ) VALUES (
              'migration-group', 'Migration Group', 100, 'monthly', 'monthly',
              'manual', 5, '2026-01-01', '2026-01-01', 1, 1
            )
          ''');
            db.execute('''
            INSERT INTO memberships (
              id, group_id, full_name, phone, joined_date, created_at, updated_at
            ) VALUES (
              'migration-member', 'migration-group', 'Legacy Member',
              '+251912345678', '2026-01-01', 1, 1
            )
          ''');
            db.execute('''
            INSERT INTO audit_events (
              id, group_id, action_type, entity_type, entity_id, payload,
              operation_id, created_at
            ) VALUES (
              'migration-audit', 'migration-group', 'group_created',
              'group', 'migration-group', '{}', 'migration-op', 1
            )
          ''');
            db.execute('PRAGMA user_version = 2');
          },
        ),
      );

      expect(database.schemaVersion, 5);
      expect(await database.select(database.equbGroups).get(), hasLength(1));
      expect(await database.select(database.memberships).get(), hasLength(1));
      expect(await database.select(database.auditEvents).get(), hasLength(1));
      expect(
        await database.select(database.contributionPeriods).get(),
        isEmpty,
      );
      expect(await database.select(database.obligations).get(), isEmpty);
      expect(await database.select(database.paymentEntries).get(), isEmpty);
      expect(await database.select(database.payoutAssignments).get(), isEmpty);
      expect(await database.select(database.payouts).get(), isEmpty);
      expect(await database.select(database.paymentReversals).get(), isEmpty);
    },
  );
}

Future<_ActiveObligation> _activeObligation() async {
  final group = await _createGroup(_groupRepository, dueDate: _today());
  final first = await _createMember(_memberRepository, group.id, 7);
  await _createMember(_memberRepository, group.id, 8);
  await _contributionRepository.activateGroup(group.id);
  final period = (await _contributionRepository.getPeriods(group.id)).first;
  final obligations = await _database.select(_database.obligations).get();
  return _ActiveObligation(
    group: group,
    period: period,
    obligation: obligations.firstWhere((item) => item.memberId == first.id),
  );
}

late AppDatabase _database;
late GroupRepository _groupRepository;
late MemberRepository _memberRepository;
late ContributionRepository _contributionRepository;

Future<EqubGroup> _createGroup(
  GroupRepository repository, {
  String dueDate = '2026-01-31',
}) {
  final date = DateTime.parse(dueDate);
  return repository.createGroup(
    CreateGroupInput(
      name: 'Contribution Equb',
      contributionAmountMinor: 100050,
      contributionFrequency: 'monthly',
      customIntervalDays: null,
      rotationMethod: 'manual',
      memberLimit: 10,
      startDate: date,
      firstDueDate: date,
    ),
  );
}

Future<Membership> _createMember(
  MemberRepository repository,
  String groupId,
  int index,
) {
  return repository.createMember(
    groupId,
    SaveMemberInput(
      fullName: 'Member $index',
      phone: '09123456${index.toString().padLeft(2, '0')}',
      joinedDate: DateTime.now(),
    ),
  );
}

RecordPaymentInput _payment({
  required int amountMinor,
  required String operationId,
}) {
  return RecordPaymentInput(
    amountMinor: amountMinor,
    paymentDate: DateTime.now(),
    method: 'cash',
    operationId: operationId,
  );
}

String _today() {
  final date = DateTime.now();
  return '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';
}

class _ActiveObligation {
  const _ActiveObligation({
    required this.group,
    required this.period,
    required this.obligation,
  });

  final EqubGroup group;
  final ContributionPeriod period;
  final Obligation obligation;
}
