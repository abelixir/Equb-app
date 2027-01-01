import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:timezone/data/latest.dart' as timezone_data;
import 'package:timezone/timezone.dart' as timezone;
import 'package:uuid/uuid.dart';

import '../../core/database/app_database.dart';

const paymentMethods = ['cash', 'bank_transfer', 'mobile_money', 'other'];

bool _timezoneDataInitialized = false;

class ContributionValidationException implements Exception {
  const ContributionValidationException(this.message);

  final String message;

  @override
  String toString() => message;
}

class RecordPaymentInput {
  const RecordPaymentInput({
    required this.amountMinor,
    required this.paymentDate,
    required this.method,
    required this.operationId,
    this.reference,
    this.note,
    this.recordedBy,
  });

  final int amountMinor;
  final DateTime paymentDate;
  final String method;
  final String operationId;
  final String? reference;
  final String? note;
  final String? recordedBy;
}

class ReversePaymentInput {
  const ReversePaymentInput({
    required this.reason,
    required this.operationId,
    this.recordedBy,
  });

  final String reason;
  final String operationId;
  final String? recordedBy;
}

class PaymentHistoryEntry {
  const PaymentHistoryEntry({required this.payment, this.reversal});

  final PaymentEntry payment;
  final PaymentReversal? reversal;
}

class ObligationSummary {
  const ObligationSummary({
    required this.obligation,
    required this.member,
    required this.paymentHistory,
    required this.paidAmountMinor,
    required this.remainingAmountMinor,
    required this.status,
    required this.isOverdue,
    required this.canReversePayments,
  });

  final Obligation obligation;
  final Membership member;
  final List<PaymentHistoryEntry> paymentHistory;
  final int paidAmountMinor;
  final int remainingAmountMinor;
  final String status;
  final bool isOverdue;
  final bool canReversePayments;

  List<PaymentEntry> get payments =>
      paymentHistory.map((entry) => entry.payment).toList(growable: false);
}

class ContributionRepository {
  ContributionRepository(this._database, {Uuid? uuid})
    : _uuid = uuid ?? const Uuid();

  final AppDatabase _database;
  final Uuid _uuid;

  Future<void> activateGroup(String groupId) async {
    final operationId = _uuid.v4();
    final now = DateTime.now().toUtc();

    await _database.transaction(() async {
      final group = await (_database.select(
        _database.equbGroups,
      )..where((item) => item.id.equals(groupId))).getSingleOrNull();
      if (group == null) {
        throw const ContributionValidationException('Group not found.');
      }
      if (group.status != 'draft') {
        throw const ContributionValidationException(
          'Only draft groups can be activated.',
        );
      }
      final members =
          await (_database.select(_database.memberships)
                ..where(
                  (member) =>
                      member.groupId.equals(groupId) &
                      member.status.equals('active'),
                )
                ..orderBy([
                  (member) => OrderingTerm(expression: member.createdAt),
                ]))
              .get();
      final suspendedCountExpression = _database.memberships.id.count();
      final suspendedCountQuery = _database.selectOnly(_database.memberships)
        ..addColumns([suspendedCountExpression])
        ..where(
          _database.memberships.groupId.equals(groupId) &
              _database.memberships.status.equals('suspended'),
        );
      final suspendedCount =
          (await suspendedCountQuery.getSingle()).read(
            suspendedCountExpression,
          ) ??
          0;

      if (members.length < 2) {
        throw const ContributionValidationException(
          'At least two active members are required.',
        );
      }
      if (suspendedCount > 0) {
        throw const ContributionValidationException(
          'Reactivate or remove suspended members before activation.',
        );
      }

      final dueDates = generateContributionDueDates(
        firstDueDate: group.firstDueDate,
        frequency: group.contributionFrequency,
        customIntervalDays: group.customIntervalDays,
        periodCount: members.length,
      );
      final periodIds = <String>[];
      for (var index = 0; index < dueDates.length; index++) {
        final periodId = _uuid.v4();
        periodIds.add(periodId);
        await _database
            .into(_database.contributionPeriods)
            .insert(
              ContributionPeriodsCompanion.insert(
                id: periodId,
                groupId: groupId,
                sequenceNumber: index + 1,
                dueDate: dueDates[index],
              ),
            );
      }
      for (final periodId in periodIds) {
        for (final member in members) {
          await _database
              .into(_database.obligations)
              .insert(
                ObligationsCompanion.insert(
                  id: _uuid.v4(),
                  groupId: groupId,
                  periodId: periodId,
                  memberId: member.id,
                  expectedAmountMinor: group.contributionAmountMinor,
                  createdAt: now,
                ),
              );
        }
      }
      await (_database.update(
        _database.equbGroups,
      )..where((item) => item.id.equals(groupId))).write(
        EqubGroupsCompanion(
          status: const Value('active'),
          updatedAt: Value(now),
          version: Value(group.version + 1),
        ),
      );
      await _database
          .into(_database.auditEvents)
          .insert(
            AuditEventsCompanion.insert(
              id: _uuid.v4(),
              groupId: groupId,
              actionType: 'group_activated',
              entityType: 'group',
              entityId: groupId,
              payload: jsonEncode({
                'status': 'active',
                'activeMemberCount': members.length,
                'periodCount': dueDates.length,
                'obligationCount': dueDates.length * members.length,
              }),
              operationId: operationId,
              createdAt: now,
            ),
          );
    });
  }

  Future<List<ContributionPeriod>> getPeriods(String groupId) {
    return (_database.select(_database.contributionPeriods)
          ..where((period) => period.groupId.equals(groupId))
          ..orderBy([(period) => OrderingTerm.asc(period.sequenceNumber)]))
        .get();
  }

  Future<List<ObligationSummary>> getObligations(
    String groupId,
    String periodId,
  ) async {
    final joined =
        await (_database.select(_database.obligations).join([
              innerJoin(
                _database.memberships,
                _database.memberships.id.equalsExp(
                  _database.obligations.memberId,
                ),
              ),
            ])..where(
              _database.obligations.groupId.equals(groupId) &
                  _database.obligations.periodId.equals(periodId),
            ))
            .get();
    final period = await (_database.select(
      _database.contributionPeriods,
    )..where((item) => item.id.equals(periodId))).getSingle();
    final group = await (_database.select(
      _database.equbGroups,
    )..where((item) => item.id.equals(groupId))).getSingle();
    final periodHasPayout =
        await (_database.select(_database.payouts)..where(
              (payout) =>
                  payout.groupId.equals(groupId) &
                  payout.periodId.equals(periodId),
            ))
            .getSingleOrNull() !=
        null;
    final summaries = <ObligationSummary>[];
    for (final row in joined) {
      final obligation = row.readTable(_database.obligations);
      final member = row.readTable(_database.memberships);
      final payments =
          await (_database.select(_database.paymentEntries)
                ..where((payment) => payment.obligationId.equals(obligation.id))
                ..orderBy([(payment) => OrderingTerm.asc(payment.recordedAt)]))
              .get();
      final reversals = payments.isEmpty
          ? <PaymentReversal>[]
          : await (_database.select(_database.paymentReversals)..where(
                  (reversal) => reversal.paymentEntryId.isIn(
                    payments.map((payment) => payment.id),
                  ),
                ))
                .get();
      final reversalsByPaymentId = {
        for (final reversal in reversals) reversal.paymentEntryId: reversal,
      };
      final history = [
        for (final payment in payments)
          PaymentHistoryEntry(
            payment: payment,
            reversal: reversalsByPaymentId[payment.id],
          ),
      ];
      final paid = await _effectivePaidAmount(groupId, obligation.id);
      final remaining = obligation.expectedAmountMinor - paid;
      final status = paid == 0
          ? 'pending'
          : remaining == 0
          ? 'paid'
          : 'partially paid';
      summaries.add(
        ObligationSummary(
          obligation: obligation,
          member: member,
          paymentHistory: history,
          paidAmountMinor: paid,
          remainingAmountMinor: remaining,
          status: status,
          isOverdue: isObligationOverdue(
            dueDate: period.dueDate,
            expectedAmountMinor: obligation.expectedAmountMinor,
            paidAmountMinor: paid,
            timeZone: group.timeZone,
          ),
          canReversePayments: group.status != 'completed' && !periodHasPayout,
        ),
      );
    }
    return summaries;
  }

  Future<ObligationSummary?> getObligation(
    String groupId,
    String periodId,
    String obligationId,
  ) async {
    final summaries = await getObligations(groupId, periodId);
    for (final summary in summaries) {
      if (summary.obligation.id == obligationId) return summary;
    }
    return null;
  }

  Future<PaymentEntry> recordPayment(
    String groupId,
    String obligationId,
    RecordPaymentInput input,
  ) async {
    _validatePayment(input);
    final id = _uuid.v4();
    final recordedAt = DateTime.now().toUtc();

    return _database.transaction(() async {
      final group = await (_database.select(
        _database.equbGroups,
      )..where((item) => item.id.equals(groupId))).getSingleOrNull();
      if (group == null) {
        throw const ContributionValidationException('Group not found.');
      }
      if (group.status != 'active') {
        throw const ContributionValidationException(
          'Payments can only be recorded for an active group.',
        );
      }
      final obligation =
          await (_database.select(_database.obligations)..where(
                (item) =>
                    item.groupId.equals(groupId) & item.id.equals(obligationId),
              ))
              .getSingleOrNull();
      if (obligation == null) {
        throw const ContributionValidationException('Obligation not found.');
      }
      final paid = await _effectivePaidAmount(groupId, obligationId);
      final remaining = obligation.expectedAmountMinor - paid;
      if (input.amountMinor > remaining) {
        throw const ContributionValidationException(
          'Payment exceeds the remaining amount.',
        );
      }
      final paymentDate = _dateOnly(input.paymentDate);
      final today = _dateOnlyInZone(DateTime.now().toUtc(), group.timeZone);
      if (paymentDate.compareTo(today) > 0) {
        throw const ContributionValidationException(
          'Payment date cannot be in the future.',
        );
      }
      final reference = _optionalText(input.reference);
      final note = _optionalText(input.note);

      await _database
          .into(_database.paymentEntries)
          .insert(
            PaymentEntriesCompanion.insert(
              id: id,
              groupId: groupId,
              obligationId: obligationId,
              amountMinor: input.amountMinor,
              paymentDate: paymentDate,
              method: input.method,
              reference: Value(reference),
              note: Value(note),
              operationId: input.operationId,
              recordedAt: recordedAt,
              recordedBy: Value(_optionalText(input.recordedBy)),
            ),
          );
      final payment = await (_database.select(
        _database.paymentEntries,
      )..where((item) => item.id.equals(id))).getSingle();
      await _database
          .into(_database.auditEvents)
          .insert(
            AuditEventsCompanion.insert(
              id: _uuid.v4(),
              groupId: groupId,
              actionType: 'contribution_payment_recorded',
              entityType: 'payment_entry',
              entityId: id,
              payload: jsonEncode({
                'paymentId': id,
                'obligationId': obligationId,
                'amountMinor': input.amountMinor,
                'paymentDate': paymentDate,
                'method': input.method,
                'reference': reference,
                'note': note,
                'operationId': input.operationId,
              }),
              operationId: input.operationId,
              createdAt: recordedAt,
            ),
          );
      return payment;
    });
  }

  Future<PaymentReversal> reversePayment(
    String groupId,
    String paymentEntryId,
    ReversePaymentInput input,
  ) async {
    final reason = input.reason.trim();
    if (reason.isEmpty) {
      throw const ContributionValidationException(
        'A reason is required to reverse a payment.',
      );
    }
    if (input.operationId.trim().isEmpty) {
      throw const ContributionValidationException(
        'An operation ID is required.',
      );
    }
    final id = _uuid.v4();
    final now = DateTime.now().toUtc();

    return _database.transaction(() async {
      final group = await (_database.select(
        _database.equbGroups,
      )..where((item) => item.id.equals(groupId))).getSingleOrNull();
      if (group == null) {
        throw const ContributionValidationException('Group not found.');
      }
      if (group.status == 'completed') {
        throw const ContributionValidationException(
          'Payments cannot be reversed in a completed group.',
        );
      }
      final payment =
          await (_database.select(_database.paymentEntries)..where(
                (item) =>
                    item.groupId.equals(groupId) &
                    item.id.equals(paymentEntryId),
              ))
              .getSingleOrNull();
      if (payment == null) {
        throw const ContributionValidationException('Payment not found.');
      }
      final obligation =
          await (_database.select(_database.obligations)..where(
                (item) =>
                    item.groupId.equals(groupId) &
                    item.id.equals(payment.obligationId),
              ))
              .getSingleOrNull();
      if (obligation == null) {
        throw const ContributionValidationException('Obligation not found.');
      }
      final payout =
          await (_database.select(_database.payouts)..where(
                (item) =>
                    item.groupId.equals(groupId) &
                    item.periodId.equals(obligation.periodId),
              ))
              .getSingleOrNull();
      if (payout != null) {
        throw const ContributionValidationException(
          'Payments cannot be reversed after the period has been paid out.',
        );
      }
      final existingReversal =
          await (_database.select(_database.paymentReversals)
                ..where((item) => item.paymentEntryId.equals(paymentEntryId)))
              .getSingleOrNull();
      if (existingReversal != null) {
        throw const ContributionValidationException(
          'This payment has already been reversed.',
        );
      }

      await _database
          .into(_database.paymentReversals)
          .insert(
            PaymentReversalsCompanion.insert(
              id: id,
              groupId: groupId,
              paymentEntryId: paymentEntryId,
              reason: reason,
              operationId: input.operationId,
              recordedAt: now,
              recordedBy: Value(_optionalText(input.recordedBy)),
            ),
          );
      final reversal = await (_database.select(
        _database.paymentReversals,
      )..where((item) => item.id.equals(id))).getSingle();
      await _database
          .into(_database.auditEvents)
          .insert(
            AuditEventsCompanion.insert(
              id: _uuid.v4(),
              groupId: groupId,
              actionType: 'contribution_payment_reversed',
              entityType: 'payment_reversal',
              entityId: id,
              payload: jsonEncode({
                'paymentEntryId': paymentEntryId,
                'obligationId': obligation.id,
                'amountMinor': payment.amountMinor,
                'reason': reason,
                'operationId': input.operationId,
              }),
              operationId: input.operationId,
              createdAt: now,
            ),
          );
      return reversal;
    });
  }

  Future<int> _effectivePaidAmount(String groupId, String obligationId) async {
    final row = await _database
        .customSelect(
          '''
          SELECT COALESCE(
            (
              SELECT paid_amount_minor
              FROM effective_payment_totals
              WHERE group_id = ? AND obligation_id = ?
            ),
            0
          ) AS paid_amount_minor
          ''',
          variables: [
            Variable.withString(groupId),
            Variable.withString(obligationId),
          ],
        )
        .getSingle();
    return row.read<int>('paid_amount_minor');
  }

  void _validatePayment(RecordPaymentInput input) {
    if (input.amountMinor <= 0) {
      throw const ContributionValidationException(
        'Payment amount must be greater than zero.',
      );
    }
    if (!paymentMethods.contains(input.method)) {
      throw const ContributionValidationException('Choose a valid method.');
    }
    if (input.operationId.trim().isEmpty) {
      throw const ContributionValidationException(
        'An operation ID is required.',
      );
    }
    if (!_isValidCalendarDate(input.paymentDate)) {
      throw const ContributionValidationException('Choose a valid date.');
    }
  }

  String? _optionalText(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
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
}

List<String> generateContributionDueDates({
  required String firstDueDate,
  required String frequency,
  required int? customIntervalDays,
  required int periodCount,
}) {
  if (periodCount < 1) return const [];
  final first = DateTime.tryParse(firstDueDate);
  if (first == null || _dateOnlyUtc(first) != firstDueDate) {
    throw const ContributionValidationException('Invalid first due date.');
  }
  if (frequency == 'custom' &&
      (customIntervalDays == null || customIntervalDays <= 0)) {
    throw const ContributionValidationException(
      'A custom interval must be greater than zero days.',
    );
  }

  return List.generate(periodCount, (index) {
    final date = switch (frequency) {
      'weekly' => DateTime.utc(first.year, first.month, first.day + index * 7),
      'biweekly' => DateTime.utc(
        first.year,
        first.month,
        first.day + index * 14,
      ),
      'custom' => DateTime.utc(
        first.year,
        first.month,
        first.day + index * customIntervalDays!,
      ),
      'monthly' => _addMonthsFromFirst(first, index),
      _ => throw const ContributionValidationException(
        'Choose a valid contribution frequency.',
      ),
    };
    return _dateOnlyUtc(date);
  });
}

DateTime _addMonthsFromFirst(DateTime first, int monthOffset) {
  final targetMonth = DateTime.utc(first.year, first.month + monthOffset, 1);
  final lastDay = DateTime.utc(targetMonth.year, targetMonth.month + 1, 0).day;
  return DateTime.utc(
    targetMonth.year,
    targetMonth.month,
    first.day < lastDay ? first.day : lastDay,
  );
}

String _dateOnlyUtc(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';

bool isObligationOverdue({
  required String dueDate,
  required int expectedAmountMinor,
  required int paidAmountMinor,
  required String timeZone,
  DateTime? now,
}) {
  final location = _locationFor(timeZone);
  final groupToday = timezone.TZDateTime.from(now ?? DateTime.now(), location);
  final today =
      '${groupToday.year.toString().padLeft(4, '0')}-'
      '${groupToday.month.toString().padLeft(2, '0')}-'
      '${groupToday.day.toString().padLeft(2, '0')}';
  return paidAmountMinor < expectedAmountMinor && dueDate.compareTo(today) < 0;
}

DateTime currentDateInTimeZone(String timeZone, {DateTime? now}) {
  final date = timezone.TZDateTime.from(
    now ?? DateTime.now().toUtc(),
    _locationFor(timeZone),
  );
  return DateTime(date.year, date.month, date.day);
}

String _dateOnlyInZone(DateTime utcDateTime, String timeZone) {
  final date = timezone.TZDateTime.from(utcDateTime, _locationFor(timeZone));
  return _dateOnlyUtc(date);
}

timezone.Location _locationFor(String timeZone) {
  if (!_timezoneDataInitialized) {
    timezone_data.initializeTimeZones();
    _timezoneDataInitialized = true;
  }
  try {
    return timezone.getLocation(timeZone);
  } on ArgumentError {
    throw ContributionValidationException('Unknown group time zone: $timeZone');
  }
}
