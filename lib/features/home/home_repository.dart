import 'dart:convert';

import 'package:drift/drift.dart';

import '../../core/database/app_database.dart';
import '../../core/money.dart';
import '../contributions/contribution_repository.dart';
import '../payouts/payout_repository.dart';

class HomeDashboard {
  const HomeDashboard({
    required this.hasGroups,
    required this.activeGroupCount,
    required this.dueAmountsByCurrency,
    required this.overdueObligations,
    required this.nextPayouts,
    required this.recentActivity,
  });

  final bool hasGroups;
  final int activeGroupCount;
  final Map<String, int> dueAmountsByCurrency;
  final List<HomeOverdueObligation> overdueObligations;
  final List<HomeNextPayout> nextPayouts;
  final List<HomeActivity> recentActivity;
}

class HomeOverdueObligation {
  const HomeOverdueObligation({
    required this.group,
    required this.periodId,
    required this.obligationId,
    required this.periodSequenceNumber,
    required this.dueDate,
    required this.memberName,
    required this.remainingAmountMinor,
  });

  final EqubGroup group;
  final String periodId;
  final String obligationId;
  final int periodSequenceNumber;
  final String dueDate;
  final String memberName;
  final int remainingAmountMinor;
}

class HomeNextPayout {
  const HomeNextPayout({
    required this.group,
    required this.entry,
    required this.rotationIsSet,
  });

  final EqubGroup group;
  final PayoutRotationEntry? entry;
  final bool rotationIsSet;
}

class HomeActivity {
  const HomeActivity({
    required this.groupName,
    required this.description,
    required this.createdAt,
  });

  final String groupName;
  final String description;
  final DateTime createdAt;
}

class HomeRepository {
  HomeRepository(this._database) : _payouts = PayoutRepository(_database);

  final AppDatabase _database;
  final PayoutRepository _payouts;

  Stream<HomeDashboard> watchDashboard() {
    return _database
        .customSelect(
          'SELECT COUNT(*) AS event_count FROM audit_events',
          readsFrom: {_database.auditEvents},
        )
        .watch()
        .asyncMap((_) => getDashboard());
  }

  Future<HomeDashboard> getDashboard() async {
    final groups = await (_database.select(
      _database.equbGroups,
    )..orderBy([(group) => OrderingTerm.desc(group.createdAt)])).get();
    final activeGroups = groups
        .where((group) => group.status == 'active')
        .toList();
    final dueAmounts = <String, int>{};
    final overdue = <HomeOverdueObligation>[];
    final nextPayouts = <HomeNextPayout>[];

    for (final group in activeGroups) {
      final today = _dateOnly(currentDateInTimeZone(group.timeZone));
      final dueRows = await _database
          .customSelect(
            '''
            SELECT
              period.id AS period_id,
              period.sequence_number AS period_sequence_number,
              period.due_date AS due_date,
              obligation.id AS obligation_id,
              obligation.expected_amount_minor AS expected_amount_minor,
              member.full_name AS member_name,
              COALESCE(paid.total_paid, 0) AS paid_amount_minor
            FROM contribution_periods AS period
            INNER JOIN obligations AS obligation
              ON obligation.period_id = period.id
              AND obligation.group_id = period.group_id
            INNER JOIN memberships AS member
              ON member.id = obligation.member_id
            LEFT JOIN (
              SELECT group_id, obligation_id, paid_amount_minor AS total_paid
              FROM effective_payment_totals
            ) AS paid
              ON paid.group_id = obligation.group_id
              AND paid.obligation_id = obligation.id
            WHERE period.group_id = ? AND period.due_date <= ?
            ORDER BY period.sequence_number, member.full_name
            ''',
            variables: [
              Variable.withString(group.id),
              Variable.withString(today),
            ],
          )
          .get();
      for (final row in dueRows) {
        final remaining =
            row.read<int>('expected_amount_minor') -
            row.read<int>('paid_amount_minor');
        if (remaining <= 0) continue;
        dueAmounts.update(
          group.currencyCode,
          (amount) => amount + remaining,
          ifAbsent: () => remaining,
        );
        final dueDate = row.read<String>('due_date');
        if (dueDate.compareTo(today) < 0) {
          overdue.add(
            HomeOverdueObligation(
              group: group,
              periodId: row.read<String>('period_id'),
              obligationId: row.read<String>('obligation_id'),
              periodSequenceNumber: row.read<int>('period_sequence_number'),
              dueDate: dueDate,
              memberName: row.read<String>('member_name'),
              remainingAmountMinor: remaining,
            ),
          );
        }
      }

      final rotation = await _payouts.getRotationSnapshot(group.id);
      PayoutRotationEntry? next;
      for (final entry in rotation.entries) {
        if (entry.payout == null) {
          next = entry;
          break;
        }
      }
      nextPayouts.add(
        HomeNextPayout(
          group: group,
          entry: next,
          rotationIsSet: rotation.hasSavedRotation,
        ),
      );
    }

    final activityRows =
        await (_database.select(_database.auditEvents).join([
                innerJoin(
                  _database.equbGroups,
                  _database.equbGroups.id.equalsExp(
                    _database.auditEvents.groupId,
                  ),
                ),
              ])
              ..orderBy([OrderingTerm.desc(_database.auditEvents.createdAt)])
              ..limit(10))
            .get();
    final activity = activityRows.map((row) {
      final event = row.readTable(_database.auditEvents);
      final group = row.readTable(_database.equbGroups);
      return HomeActivity(
        groupName: group.name,
        description: _describeActivity(event, group),
        createdAt: event.createdAt,
      );
    }).toList();

    overdue.sort((a, b) {
      final byDate = a.dueDate.compareTo(b.dueDate);
      if (byDate != 0) return byDate;
      return a.group.name.compareTo(b.group.name);
    });
    return HomeDashboard(
      hasGroups: groups.isNotEmpty,
      activeGroupCount: activeGroups.length,
      dueAmountsByCurrency: dueAmounts,
      overdueObligations: overdue,
      nextPayouts: nextPayouts,
      recentActivity: activity,
    );
  }

  String _describeActivity(AuditEvent event, EqubGroup group) {
    final payload = _decodePayload(event.payload);
    final member = payload['new'] is Map
        ? (payload['new'] as Map)['fullName']?.toString()
        : null;
    final name = member == null || member.isEmpty ? 'Member' : member;
    final amount = payload['amountMinor'];
    final amountLabel = amount is num
        ? '${group.currencyCode} ${formatMoney(amount.toInt())}'
        : null;
    return switch (event.actionType) {
      'group_created' => 'Created the group',
      'group_activated' =>
        'Activated the group with ${payload['activeMemberCount'] ?? 'all'} members',
      'group_completed' => 'Completed the group',
      'member_added' => 'Added $name',
      'member_edited' => 'Updated $name',
      'member_removed' => 'Removed $name',
      'member_suspended' => 'Suspended $name',
      'member_reactivated' => 'Reactivated $name',
      'contribution_payment_recorded' =>
        amountLabel == null
            ? 'Recorded a contribution payment'
            : 'Recorded a contribution payment · $amountLabel',
      'contribution_payment_reversed' =>
        'Reversed a contribution payment'
            '${payload['reason'] == null ? '' : ' · ${payload['reason']}'}',
      'payout_rotation_confirmed' => 'Confirmed the payout order',
      'payout_recorded' =>
        amountLabel == null
            ? 'Recorded a payout'
            : 'Recorded a payout · $amountLabel',
      _ => _readableAction(event.actionType),
    };
  }

  Map<String, dynamic> _decodePayload(String payload) {
    try {
      final value = jsonDecode(payload);
      return value is Map<String, dynamic> ? value : const {};
    } on FormatException {
      return const {};
    }
  }

  String _readableAction(String action) {
    final words = action.replaceAll('_', ' ').trim();
    if (words.isEmpty) return 'Activity recorded';
    return '${words[0].toUpperCase()}${words.substring(1)}';
  }

  String _dateOnly(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';
}
