import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:equb_app/core/database/app_database.dart';
import 'package:equb_app/features/contributions/contribution_repository.dart';
import 'package:equb_app/features/groups/group_repository.dart';
import 'package:equb_app/features/members/member_repository.dart';
import 'package:equb_app/features/payouts/payout_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/sqlite_test_setup.dart';

void main() {
  late AppDatabase database;
  late GroupRepository groupRepository;
  late MemberRepository memberRepository;
  late ContributionRepository contributionRepository;
  late PayoutRepository payoutRepository;

  setUpAll(configureSqliteForTests);

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    groupRepository = GroupRepository(database);
    memberRepository = MemberRepository(database);
    contributionRepository = ContributionRepository(database);
    payoutRepository = PayoutRepository(database);
  });

  tearDown(() async {
    await database.close();
  });

  test(
    'manual rotation maps every member once and locks after confirmation',
    () async {
      final setup = await _createActiveGroup(
        groupRepository,
        memberRepository,
        contributionRepository,
      );
      var proposal = await payoutRepository.createRotationProposal(
        setup.group.id,
      );
      proposal = payoutRepository.reorderProposal(
        proposal,
        0,
        proposal.members.length,
      );
      proposal = payoutRepository.reorderProposal(
        proposal,
        0,
        proposal.members.length - 1,
      );
      final order = proposal.members.map((member) => member.id).toList();

      expect(
        () => payoutRepository.reorderProposal(
          proposal,
          0,
          proposal.members.length + 1,
        ),
        throwsA(isA<PayoutValidationException>()),
      );
      await database.customStatement('''
        CREATE TRIGGER reject_rotation_audit
        BEFORE INSERT ON audit_events
        WHEN NEW.action_type = 'payout_rotation_confirmed'
        BEGIN
          SELECT RAISE(ABORT, 'rotation audit rejected');
        END
      ''');
      await expectLater(
        payoutRepository.saveRotation(proposal),
        throwsA(isA<Exception>()),
      );
      expect(await database.select(database.payoutAssignments).get(), isEmpty);
      await database.customStatement('DROP TRIGGER reject_rotation_audit');

      await payoutRepository.saveRotation(proposal);
      final saved = await payoutRepository.getRotationSnapshot(setup.group.id);

      expect(saved.hasSavedRotation, isTrue);
      expect(saved.entries, hasLength(setup.members.length));
      expect(saved.entries.map((entry) => entry.member.id), order);
      expect(
        saved.entries.map((entry) => entry.period.id).toSet(),
        setup.periods.map((period) => period.id).toSet(),
      );
      expect(
        await (database.select(database.auditEvents)..where(
              (event) => event.actionType.equals('payout_rotation_confirmed'),
            ))
            .get(),
        hasLength(1),
      );

      await expectLater(
        payoutRepository.saveRotation(proposal),
        throwsA(isA<PayoutValidationException>()),
      );
      await expectLater(
        database
            .update(database.payoutAssignments)
            .write(const PayoutAssignmentsCompanion(sequenceNumber: Value(20))),
        throwsA(isA<Exception>()),
      );
      await expectLater(
        database.delete(database.payoutAssignments).go(),
        throwsA(isA<Exception>()),
      );
      expect(
        await database.select(database.payoutAssignments).get(),
        hasLength(setup.members.length),
      );
    },
  );

  test(
    'random rotation proposal contains each active member exactly once',
    () async {
      final setup = await _createActiveGroup(
        groupRepository,
        memberRepository,
        contributionRepository,
        rotationMethod: 'random',
      );

      final proposal = await payoutRepository.createRotationProposal(
        setup.group.id,
      );

      expect(
        () => payoutRepository.reorderProposal(proposal, 0, 1),
        throwsA(isA<PayoutValidationException>()),
      );
      expect(proposal.members.map((member) => member.id).toSet(), {
        for (final member in setup.members) member.id,
      });
      expect(proposal.members, hasLength(setup.members.length));
    },
  );

  test('payout waits for full contributions and earlier periods', () async {
    final setup = await _createActiveGroup(
      groupRepository,
      memberRepository,
      contributionRepository,
    );
    final proposal = await payoutRepository.createRotationProposal(
      setup.group.id,
    );
    final order = proposal.members.map((member) => member.id).toList();
    await payoutRepository.saveRotation(proposal);

    await expectLater(
      payoutRepository.recordPayout(
        setup.group.id,
        setup.periods.first.id,
        _payout('unpaid-period'),
      ),
      throwsA(isA<PayoutValidationException>()),
    );

    for (final period in setup.periods) {
      await _payAllObligations(
        database,
        contributionRepository,
        setup.group.id,
        period.id,
      );
    }

    await expectLater(
      payoutRepository.recordPayout(
        setup.group.id,
        setup.periods[1].id,
        _payout('out-of-order'),
      ),
      throwsA(isA<PayoutValidationException>()),
    );

    final firstPayout = await payoutRepository.recordPayout(
      setup.group.id,
      setup.periods.first.id,
      _payout('first-period'),
    );
    expect(firstPayout.amountMinor, 300150);
    expect(firstPayout.memberId, order.first);
    await expectLater(
      payoutRepository.recordPayout(
        setup.group.id,
        setup.periods.first.id,
        _payout('duplicate-period'),
      ),
      throwsA(isA<PayoutValidationException>()),
    );
    await expectLater(
      payoutRepository.recordPayout(
        setup.group.id,
        setup.periods.last.id,
        _payout('skip-period'),
      ),
      throwsA(isA<PayoutValidationException>()),
    );

    await payoutRepository.recordPayout(
      setup.group.id,
      setup.periods[1].id,
      _payout('second-period'),
    );
    final finalPayout = await payoutRepository.recordPayout(
      setup.group.id,
      setup.periods[2].id,
      _payout('third-period'),
    );
    final group = await groupRepository.getGroup(setup.group.id);
    final snapshot = await payoutRepository.getRotationSnapshot(setup.group.id);
    final payoutAudits = await (database.select(
      database.auditEvents,
    )..where((event) => event.actionType.equals('payout_recorded'))).get();
    final completionAudits = await (database.select(
      database.auditEvents,
    )..where((event) => event.actionType.equals('group_completed'))).get();

    expect(finalPayout.amountMinor, 300150);
    expect(group!.status, 'completed');
    expect(group.version, setup.group.version + 2);
    expect(
      snapshot.entries.every((entry) => entry.status == 'Paid out'),
      isTrue,
    );
    expect(payoutAudits, hasLength(3));
    expect(
      (jsonDecode(payoutAudits.first.payload) as Map<String, dynamic>)
          .containsKey('amountMinor'),
      isTrue,
    );
    expect(completionAudits, hasLength(1));
  });

  test(
    'payout and audit append atomically and payout records are immutable',
    () async {
      final setup = await _createActiveGroup(
        groupRepository,
        memberRepository,
        contributionRepository,
        memberCount: 2,
      );
      final proposal = await payoutRepository.createRotationProposal(
        setup.group.id,
      );
      await payoutRepository.saveRotation(proposal);
      await _payAllObligations(
        database,
        contributionRepository,
        setup.group.id,
        setup.periods.first.id,
      );
      await database.customStatement('''
      CREATE TRIGGER reject_payout_audit
      BEFORE INSERT ON audit_events
      WHEN NEW.action_type = 'payout_recorded'
      BEGIN
        SELECT RAISE(ABORT, 'payout audit rejected');
      END
    ''');

      await expectLater(
        payoutRepository.recordPayout(
          setup.group.id,
          setup.periods.first.id,
          _payout('rejected-payout'),
        ),
        throwsA(isA<Exception>()),
      );
      expect(await database.select(database.payouts).get(), isEmpty);

      await database.customStatement('DROP TRIGGER reject_payout_audit');
      final payout = await payoutRepository.recordPayout(
        setup.group.id,
        setup.periods.first.id,
        _payout('accepted-payout'),
      );
      await expectLater(
        database.update(database.payouts).replace(payout),
        throwsA(isA<Exception>()),
      );
      await expectLater(
        database.delete(database.payouts).go(),
        throwsA(isA<Exception>()),
      );
      expect(await database.select(database.payouts).get(), hasLength(1));
      expect(
        await (database.select(
          database.auditEvents,
        )..where((event) => event.actionType.equals('payout_recorded'))).get(),
        hasLength(1),
      );
    },
  );

  test('reversed contribution makes a period ineligible for payout', () async {
    final setup = await _createActiveGroup(
      groupRepository,
      memberRepository,
      contributionRepository,
    );
    final proposal = await payoutRepository.createRotationProposal(
      setup.group.id,
    );
    await payoutRepository.saveRotation(proposal);
    await _payAllObligations(
      database,
      contributionRepository,
      setup.group.id,
      setup.periods.first.id,
    );
    final firstPeriodObligation =
        (await (database.select(database.obligations)..where(
                  (item) =>
                      item.groupId.equals(setup.group.id) &
                      item.periodId.equals(setup.periods.first.id),
                ))
                .get())
            .first;
    final payment =
        (await (database.select(database.paymentEntries)..where(
                  (item) => item.obligationId.equals(firstPeriodObligation.id),
                ))
                .get())
            .single;
    await contributionRepository.reversePayment(
      setup.group.id,
      payment.id,
      const ReversePaymentInput(
        reason: 'Wrong payment',
        operationId: 'payout-block-reversal',
      ),
    );

    final snapshot = await payoutRepository.getRotationSnapshot(setup.group.id);
    expect(snapshot.entries.first.fullyPaidCount, 2);
    expect(snapshot.entries.first.canRecord, isFalse);
    await expectLater(
      payoutRepository.recordPayout(
        setup.group.id,
        setup.periods.first.id,
        _payout('reversed-contribution-payout'),
      ),
      throwsA(isA<PayoutValidationException>()),
    );
  });

  test(
    'payments cannot be reversed after payout or group completion',
    () async {
      final setup = await _createActiveGroup(
        groupRepository,
        memberRepository,
        contributionRepository,
        memberCount: 2,
      );
      final proposal = await payoutRepository.createRotationProposal(
        setup.group.id,
      );
      await payoutRepository.saveRotation(proposal);
      for (final period in setup.periods) {
        await _payAllObligations(
          database,
          contributionRepository,
          setup.group.id,
          period.id,
        );
      }
      final firstPeriodObligation =
          (await (database.select(database.obligations)..where(
                    (item) =>
                        item.groupId.equals(setup.group.id) &
                        item.periodId.equals(setup.periods.first.id),
                  ))
                  .get())
              .first;
      final firstPeriodPayment =
          (await (database.select(database.paymentEntries)..where(
                    (item) =>
                        item.obligationId.equals(firstPeriodObligation.id),
                  ))
                  .get())
              .single;
      await payoutRepository.recordPayout(
        setup.group.id,
        setup.periods.first.id,
        _payout('guard-period-payout'),
      );
      await expectLater(
        contributionRepository.reversePayment(
          setup.group.id,
          firstPeriodPayment.id,
          const ReversePaymentInput(
            reason: 'After payout',
            operationId: 'after-payout-reversal',
          ),
        ),
        throwsA(isA<ContributionValidationException>()),
      );

      await payoutRepository.recordPayout(
        setup.group.id,
        setup.periods.last.id,
        _payout('guard-final-payout'),
      );
      final finalPeriodObligation =
          (await (database.select(database.obligations)..where(
                    (item) =>
                        item.groupId.equals(setup.group.id) &
                        item.periodId.equals(setup.periods.last.id),
                  ))
                  .get())
              .first;
      final finalPeriodPayment =
          (await (database.select(database.paymentEntries)..where(
                    (item) =>
                        item.obligationId.equals(finalPeriodObligation.id),
                  ))
                  .get())
              .single;
      await expectLater(
        contributionRepository.reversePayment(
          setup.group.id,
          finalPeriodPayment.id,
          const ReversePaymentInput(
            reason: 'After completion',
            operationId: 'after-completion-reversal',
          ),
        ),
        throwsA(isA<ContributionValidationException>()),
      );
    },
  );
}

Future<_PayoutSetup> _createActiveGroup(
  GroupRepository groups,
  MemberRepository members,
  ContributionRepository contributions, {
  String rotationMethod = 'manual',
  int memberCount = 3,
}) async {
  final today = _today();
  final group = await groups.createGroup(
    CreateGroupInput(
      name: 'Payout Test Group',
      contributionAmountMinor: 100050,
      contributionFrequency: 'monthly',
      customIntervalDays: null,
      rotationMethod: rotationMethod,
      memberLimit: 10,
      startDate: DateTime.parse(today),
      firstDueDate: DateTime.parse(today),
    ),
  );
  final createdMembers = <Membership>[];
  for (var index = 0; index < memberCount; index++) {
    createdMembers.add(
      await members.createMember(
        group.id,
        SaveMemberInput(
          fullName: 'Payout Member $index',
          phone: '0912345${index.toString().padLeft(3, '0')}',
          joinedDate: DateTime.now(),
        ),
      ),
    );
  }
  await contributions.activateGroup(group.id);
  return _PayoutSetup(
    group: group,
    members: createdMembers,
    periods: await contributions.getPeriods(group.id),
  );
}

Future<void> _payAllObligations(
  AppDatabase database,
  ContributionRepository contributions,
  String groupId,
  String periodId,
) async {
  final obligations =
      await (database.select(database.obligations)..where(
            (item) =>
                item.groupId.equals(groupId) & item.periodId.equals(periodId),
          ))
          .get();
  for (final obligation in obligations) {
    await contributions.recordPayment(
      groupId,
      obligation.id,
      RecordPaymentInput(
        amountMinor: obligation.expectedAmountMinor,
        paymentDate: currentDateInTimeZone('Africa/Addis_Ababa'),
        method: 'cash',
        operationId: 'paid-${obligation.id}',
      ),
    );
  }
}

PayoutInput _payout(String operationId) => PayoutInput(
  payoutDate: currentDateInTimeZone('Africa/Addis_Ababa'),
  method: 'bank_transfer',
  operationId: operationId,
);

String _today() {
  final date = currentDateInTimeZone('Africa/Addis_Ababa');
  return '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';
}

class _PayoutSetup {
  const _PayoutSetup({
    required this.group,
    required this.members,
    required this.periods,
  });

  final EqubGroup group;
  final List<Membership> members;
  final List<ContributionPeriod> periods;
}
