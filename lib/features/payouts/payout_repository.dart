import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../core/database/app_database.dart';
import '../contributions/contribution_repository.dart';

const payoutMethods = ['cash', 'bank_transfer', 'mobile_money', 'other'];

class PayoutValidationException implements Exception {
  const PayoutValidationException(this.message);

  final String message;

  @override
  String toString() => message;
}

class PayoutInput {
  const PayoutInput({
    required this.payoutDate,
    required this.method,
    required this.operationId,
    this.reference,
    this.note,
    this.recordedBy,
  });

  final DateTime payoutDate;
  final String method;
  final String operationId;
  final String? reference;
  final String? note;
  final String? recordedBy;
}

class PayoutRotationEntry {
  const PayoutRotationEntry({
    required this.assignment,
    required this.member,
    required this.period,
    required this.expectedAmountMinor,
    required this.obligationCount,
    required this.fullyPaidCount,
    required this.payout,
    required this.status,
    required this.canRecord,
  });

  final PayoutAssignment assignment;
  final Membership member;
  final ContributionPeriod period;
  final int expectedAmountMinor;
  final int obligationCount;
  final int fullyPaidCount;
  final Payout? payout;
  final String status;
  final bool canRecord;

  bool get contributionsComplete =>
      obligationCount > 0 && obligationCount == fullyPaidCount;
}

class PayoutRotationSnapshot {
  const PayoutRotationSnapshot({
    required this.group,
    required this.hasSavedRotation,
    required this.entries,
  });

  final EqubGroup group;
  final bool hasSavedRotation;
  final List<PayoutRotationEntry> entries;
}

class PayoutRotationProposal {
  PayoutRotationProposal._({
    required this.groupId,
    required this.rotationMethod,
    required List<Membership> members,
  }) : members = List.unmodifiable(members);

  final String groupId;
  final String rotationMethod;
  final List<Membership> members;
}

class PayoutRepository {
  PayoutRepository(this._database, {Uuid? uuid}) : _uuid = uuid ?? const Uuid();

  final AppDatabase _database;
  final Uuid _uuid;

  Future<PayoutRotationProposal> createRotationProposal(String groupId) async {
    final group = await _requireGroup(groupId);
    if (group.status != 'active') {
      throw const PayoutValidationException(
        'Payout order can only be set for an active group.',
      );
    }
    if (await _hasSavedRotation(groupId)) {
      throw const PayoutValidationException(
        'The payout order has already been confirmed.',
      );
    }
    final members = await _activeMembers(groupId);
    if (group.rotationMethod == 'random') {
      members.shuffle(Random.secure());
    }
    return PayoutRotationProposal._(
      groupId: groupId,
      rotationMethod: group.rotationMethod,
      members: members,
    );
  }

  PayoutRotationProposal reorderProposal(
    PayoutRotationProposal proposal,
    int oldIndex,
    int newIndex,
  ) {
    if (proposal.rotationMethod != 'manual') {
      throw const PayoutValidationException(
        'Random payout orders cannot be rearranged.',
      );
    }
    if (oldIndex < 0 ||
        oldIndex >= proposal.members.length ||
        newIndex < 0 ||
        newIndex > proposal.members.length) {
      throw const PayoutValidationException('Choose a valid member position.');
    }
    final members = List<Membership>.of(proposal.members);
    if (newIndex > oldIndex) newIndex--;
    final member = members.removeAt(oldIndex);
    members.insert(newIndex, member);
    return PayoutRotationProposal._(
      groupId: proposal.groupId,
      rotationMethod: proposal.rotationMethod,
      members: members,
    );
  }

  Future<void> saveRotation(PayoutRotationProposal proposal) async {
    final groupId = proposal.groupId;
    final orderedMemberIds = proposal.members
        .map((member) => member.id)
        .toList();
    final now = DateTime.now().toUtc();
    final operationId = _uuid.v4();

    await _database.transaction(() async {
      final group = await _requireGroup(groupId);
      if (group.status != 'active') {
        throw const PayoutValidationException(
          'Payout order can only be set for an active group.',
        );
      }
      if (group.rotationMethod != proposal.rotationMethod) {
        throw const PayoutValidationException(
          'The group rotation method has changed.',
        );
      }
      if (await _hasSavedRotation(groupId)) {
        throw const PayoutValidationException(
          'The payout order has already been confirmed.',
        );
      }
      final members = await _activeMembers(groupId);
      final periods = await _periods(groupId);
      final memberIds = members.map((member) => member.id).toSet();
      if (periods.length != members.length ||
          orderedMemberIds.length != members.length ||
          orderedMemberIds.toSet().length != members.length ||
          !orderedMemberIds.toSet().containsAll(memberIds)) {
        throw const PayoutValidationException(
          'The payout order must assign every active member exactly once.',
        );
      }

      for (var index = 0; index < orderedMemberIds.length; index++) {
        await _database
            .into(_database.payoutAssignments)
            .insert(
              PayoutAssignmentsCompanion.insert(
                groupId: groupId,
                periodId: periods[index].id,
                memberId: orderedMemberIds[index],
                sequenceNumber: index + 1,
                confirmedAt: now,
              ),
            );
      }
      await _writeAudit(
        groupId: groupId,
        actionType: 'payout_rotation_confirmed',
        entityType: 'payout_rotation',
        entityId: groupId,
        operationId: operationId,
        createdAt: now,
        payload: {
          'rotationMethod': group.rotationMethod,
          'assignments': [
            for (var index = 0; index < orderedMemberIds.length; index++)
              {
                'sequenceNumber': index + 1,
                'periodId': periods[index].id,
                'memberId': orderedMemberIds[index],
              },
          ],
        },
      );
    });
  }

  Future<PayoutRotationSnapshot> getRotationSnapshot(String groupId) async {
    final group = await _requireGroup(groupId);
    final periods = await _periods(groupId);
    final assignments =
        await (_database.select(_database.payoutAssignments)
              ..where((item) => item.groupId.equals(groupId))
              ..orderBy([(item) => OrderingTerm.asc(item.sequenceNumber)]))
            .get();
    if (assignments.isEmpty) {
      return PayoutRotationSnapshot(
        group: group,
        hasSavedRotation: false,
        entries: const [],
      );
    }
    if (assignments.length != periods.length) {
      throw StateError('The saved payout order is incomplete.');
    }

    final memberIds = assignments.map((item) => item.memberId).toSet();
    final members = await (_database.select(
      _database.memberships,
    )..where((item) => item.id.isIn(memberIds))).get();
    final memberById = {for (final member in members) member.id: member};
    final periodById = {for (final period in periods) period.id: period};
    final payouts = await (_database.select(
      _database.payouts,
    )..where((item) => item.groupId.equals(groupId))).get();
    final payoutByPeriod = {
      for (final payout in payouts) payout.periodId: payout,
    };
    final totals = await _periodTotals(groupId);

    final entries = <PayoutRotationEntry>[];
    var earlierPeriodsPaidOut = true;
    for (final assignment in assignments) {
      final member = memberById[assignment.memberId];
      final period = periodById[assignment.periodId];
      if (member == null || period == null) {
        throw StateError('The saved payout order references missing data.');
      }
      final total = totals[period.id];
      final expectedAmount = total?.expectedAmountMinor ?? 0;
      final obligationCount = total?.obligationCount ?? 0;
      final fullyPaidCount = total?.fullyPaidCount ?? 0;
      final payout = payoutByPeriod[period.id];
      final contributionsComplete =
          obligationCount > 0 && obligationCount == fullyPaidCount;
      final canRecord =
          group.status == 'active' &&
          payout == null &&
          contributionsComplete &&
          earlierPeriodsPaidOut;
      final status = payout != null
          ? 'Paid out'
          : !contributionsComplete
          ? 'Waiting for contributions'
          : !earlierPeriodsPaidOut
          ? 'Waiting for earlier payouts'
          : group.status != 'active'
          ? 'Group completed'
          : 'Ready to record';
      entries.add(
        PayoutRotationEntry(
          assignment: assignment,
          member: member,
          period: period,
          expectedAmountMinor: expectedAmount,
          obligationCount: obligationCount,
          fullyPaidCount: fullyPaidCount,
          payout: payout,
          status: status,
          canRecord: canRecord,
        ),
      );
      earlierPeriodsPaidOut = earlierPeriodsPaidOut && payout != null;
    }
    return PayoutRotationSnapshot(
      group: group,
      hasSavedRotation: true,
      entries: entries,
    );
  }

  Future<Payout> recordPayout(
    String groupId,
    String periodId,
    PayoutInput input,
  ) async {
    _validateInput(input);
    final id = _uuid.v4();
    final now = DateTime.now().toUtc();

    return _database.transaction(() async {
      final group = await _requireGroup(groupId);
      if (group.status != 'active') {
        throw const PayoutValidationException(
          'Payouts can only be recorded for an active group.',
        );
      }
      final periods = await _periods(groupId);
      final periodIndex = periods.indexWhere((item) => item.id == periodId);
      if (periodIndex < 0) {
        throw const PayoutValidationException('Contribution period not found.');
      }
      final assignment =
          await (_database.select(_database.payoutAssignments)..where(
                (item) =>
                    item.groupId.equals(groupId) &
                    item.periodId.equals(periodId),
              ))
              .getSingleOrNull();
      if (assignment == null) {
        throw const PayoutValidationException(
          'Confirm the payout order before recording a payout.',
        );
      }
      final existing =
          await (_database.select(_database.payouts)..where(
                (item) =>
                    item.groupId.equals(groupId) &
                    item.periodId.equals(periodId),
              ))
              .getSingleOrNull();
      if (existing != null) {
        throw const PayoutValidationException(
          'A payout has already been recorded for this period.',
        );
      }

      final previousPeriods = periods.take(periodIndex).map((item) => item.id);
      if (previousPeriods.isNotEmpty) {
        final previousPayouts =
            await (_database.select(_database.payouts)..where(
                  (item) =>
                      item.groupId.equals(groupId) &
                      item.periodId.isIn(previousPeriods),
                ))
                .get();
        if (previousPayouts.length != periodIndex) {
          throw const PayoutValidationException(
            'Earlier periods must be paid out first.',
          );
        }
      }

      final total = (await _periodTotals(groupId))[periodId];
      if (total == null ||
          total.obligationCount == 0 ||
          total.fullyPaidCount != total.obligationCount) {
        throw const PayoutValidationException(
          'Every contribution in this period must be fully paid first.',
        );
      }
      final payoutDate = _dateOnly(input.payoutDate);
      final today = currentDateInTimeZone(group.timeZone);
      if (payoutDate.compareTo(_dateOnly(today)) > 0) {
        throw const PayoutValidationException(
          'Payout date cannot be in the future.',
        );
      }
      final reference = _optionalText(input.reference);
      final note = _optionalText(input.note);

      await _database
          .into(_database.payouts)
          .insert(
            PayoutsCompanion.insert(
              id: id,
              groupId: groupId,
              periodId: periodId,
              memberId: assignment.memberId,
              amountMinor: total.expectedAmountMinor,
              payoutDate: payoutDate,
              method: input.method,
              reference: Value(reference),
              note: Value(note),
              operationId: input.operationId,
              recordedAt: now,
              recordedBy: Value(_optionalText(input.recordedBy)),
            ),
          );
      final payout = await (_database.select(
        _database.payouts,
      )..where((item) => item.id.equals(id))).getSingle();
      await _writeAudit(
        groupId: groupId,
        actionType: 'payout_recorded',
        entityType: 'payout',
        entityId: id,
        operationId: input.operationId,
        createdAt: now,
        payload: {
          'payoutId': id,
          'periodId': periodId,
          'memberId': assignment.memberId,
          'amountMinor': total.expectedAmountMinor,
          'payoutDate': payoutDate,
          'method': input.method,
          'reference': reference,
          'note': note,
          'operationId': input.operationId,
        },
      );

      if (periodIndex == periods.length - 1) {
        await (_database.update(
          _database.equbGroups,
        )..where((item) => item.id.equals(groupId))).write(
          EqubGroupsCompanion(
            status: const Value('completed'),
            updatedAt: Value(_nextUpdatedAt(group.updatedAt, now)),
            version: Value(group.version + 1),
          ),
        );
        await _writeAudit(
          groupId: groupId,
          actionType: 'group_completed',
          entityType: 'group',
          entityId: groupId,
          operationId: input.operationId,
          createdAt: now,
          payload: {'status': 'completed', 'finalPayoutId': id},
        );
      }
      return payout;
    });
  }

  Future<Map<String, _PeriodTotals>> _periodTotals(String groupId) async {
    final rows = await _database
        .customSelect(
          '''
          SELECT
            period.id AS period_id,
            COUNT(obligation.id) AS obligation_count,
            COALESCE(SUM(obligation.expected_amount_minor), 0)
              AS expected_amount_minor,
            COALESCE(SUM(
              CASE
                WHEN obligation.id IS NOT NULL
                  AND COALESCE(paid.total_paid, 0) >= obligation.expected_amount_minor
                THEN 1 ELSE 0
              END
            ), 0) AS fully_paid_count
          FROM contribution_periods AS period
          LEFT JOIN obligations AS obligation
            ON obligation.period_id = period.id
          LEFT JOIN (
            SELECT obligation_id, SUM(amount_minor) AS total_paid
            FROM payment_entries
            WHERE group_id = ?
            GROUP BY obligation_id
          ) AS paid ON paid.obligation_id = obligation.id
          WHERE period.group_id = ?
          GROUP BY period.id
          ''',
          variables: [
            Variable.withString(groupId),
            Variable.withString(groupId),
          ],
        )
        .get();
    return {
      for (final row in rows)
        row.read<String>('period_id'): _PeriodTotals(
          expectedAmountMinor: row.read<int>('expected_amount_minor'),
          obligationCount: row.read<int>('obligation_count'),
          fullyPaidCount: row.read<int>('fully_paid_count'),
        ),
    };
  }

  Future<List<ContributionPeriod>> _periods(String groupId) {
    return (_database.select(_database.contributionPeriods)
          ..where((item) => item.groupId.equals(groupId))
          ..orderBy([(item) => OrderingTerm.asc(item.sequenceNumber)]))
        .get();
  }

  Future<List<Membership>> _activeMembers(String groupId) {
    return (_database.select(_database.memberships)
          ..where(
            (item) =>
                item.groupId.equals(groupId) & item.status.equals('active'),
          )
          ..orderBy([
            (item) => OrderingTerm.asc(item.createdAt),
            (item) => OrderingTerm.asc(item.fullName),
          ]))
        .get();
  }

  Future<EqubGroup> _requireGroup(String groupId) async {
    final group = await (_database.select(
      _database.equbGroups,
    )..where((item) => item.id.equals(groupId))).getSingleOrNull();
    if (group == null) {
      throw const PayoutValidationException('Group not found.');
    }
    return group;
  }

  Future<bool> _hasSavedRotation(String groupId) async {
    final assignments =
        await (_database.select(_database.payoutAssignments)
              ..where((item) => item.groupId.equals(groupId))
              ..limit(1))
            .get();
    return assignments.isNotEmpty;
  }

  void _validateInput(PayoutInput input) {
    if (!payoutMethods.contains(input.method)) {
      throw const PayoutValidationException('Choose a valid payout method.');
    }
    if (input.operationId.trim().isEmpty) {
      throw const PayoutValidationException('An operation ID is required.');
    }
    if (!_isValidCalendarDate(input.payoutDate)) {
      throw const PayoutValidationException('Choose a valid payout date.');
    }
  }

  Future<void> _writeAudit({
    required String groupId,
    required String actionType,
    required String entityType,
    required String entityId,
    required String operationId,
    required DateTime createdAt,
    required Map<String, Object?> payload,
  }) async {
    await _database
        .into(_database.auditEvents)
        .insert(
          AuditEventsCompanion.insert(
            id: _uuid.v4(),
            groupId: groupId,
            actionType: actionType,
            entityType: entityType,
            entityId: entityId,
            payload: jsonEncode(payload),
            operationId: operationId,
            createdAt: createdAt,
          ),
        );
  }

  bool _isValidCalendarDate(DateTime date) =>
      date.year >= 1 &&
      date.year <= 9999 &&
      date.month >= 1 &&
      date.month <= 12 &&
      date.day >= 1 &&
      date.day <= DateTime(date.year, date.month + 1, 0).day;

  String _dateOnly(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  String? _optionalText(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }

  DateTime _nextUpdatedAt(DateTime previous, DateTime now) =>
      now.isAfter(previous)
      ? now
      : previous.add(const Duration(milliseconds: 1));
}

class _PeriodTotals {
  const _PeriodTotals({
    required this.expectedAmountMinor,
    required this.obligationCount,
    required this.fullyPaidCount,
  });

  final int expectedAmountMinor;
  final int obligationCount;
  final int fullyPaidCount;
}
