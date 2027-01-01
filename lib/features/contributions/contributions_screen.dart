import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/navigation_menu.dart';
import '../../core/money.dart';
import '../groups/group_providers.dart';
import 'contribution_providers.dart';
import 'contribution_repository.dart';

class ContributionsScreen extends ConsumerStatefulWidget {
  const ContributionsScreen({super.key});

  @override
  ConsumerState<ContributionsScreen> createState() =>
      _ContributionsScreenState();
}

class _ContributionsScreenState extends ConsumerState<ContributionsScreen> {
  String? _selectedGroupId;
  String? _selectedPeriodId;

  @override
  Widget build(BuildContext context) {
    final groups = ref.watch(groupListProvider);
    return Scaffold(
      appBar: AppBar(
        leading: const NavigationMenuButton(),
        title: const Text('Contributions'),
      ),
      body: groups.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            Center(child: Text('Could not load groups: $error')),
        data: (allGroups) {
          final activeGroups = allGroups
              .where((group) => group.status == 'active')
              .toList();
          if (activeGroups.isEmpty) {
            return const Center(
              child: Text('Activate a group to view contributions.'),
            );
          }
          final selectedGroup =
              activeGroups.any((group) => group.id == _selectedGroupId)
              ? _selectedGroupId!
              : activeGroups.first.id;
          final group = activeGroups.singleWhere(
            (item) => item.id == selectedGroup,
          );
          final periods = ref.watch(periodsByGroupProvider(selectedGroup));
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: DropdownButtonFormField<String>(
                  initialValue: selectedGroup,
                  decoration: const InputDecoration(labelText: 'Group'),
                  items: [
                    for (final item in activeGroups)
                      DropdownMenuItem(value: item.id, child: Text(item.name)),
                  ],
                  onChanged: (value) => setState(() {
                    _selectedGroupId = value;
                    _selectedPeriodId = null;
                  }),
                ),
              ),
              Expanded(
                child: periods.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (error, stackTrace) =>
                      Center(child: Text('Could not load periods: $error')),
                  data: (items) {
                    if (items.isEmpty) {
                      return const Center(
                        child: Text('This group has no contribution periods.'),
                      );
                    }
                    final periodId =
                        items.any((period) => period.id == _selectedPeriodId)
                        ? _selectedPeriodId!
                        : items.first.id;
                    final period = items.singleWhere(
                      (item) => item.id == periodId,
                    );
                    final obligations = ref.watch(
                      obligationsByPeriodProvider((selectedGroup, periodId)),
                    );
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                          child: DropdownButtonFormField<String>(
                            initialValue: periodId,
                            decoration: const InputDecoration(
                              labelText: 'Contribution period',
                            ),
                            items: [
                              for (final item in items)
                                DropdownMenuItem(
                                  value: item.id,
                                  child: Text(
                                    'Period ${item.sequenceNumber} · ${item.dueDate}',
                                  ),
                                ),
                            ],
                            onChanged: (value) =>
                                setState(() => _selectedPeriodId = value),
                          ),
                        ),
                        Expanded(
                          child: obligations.when(
                            loading: () => const Center(
                              child: CircularProgressIndicator(),
                            ),
                            error: (error, stackTrace) => Center(
                              child: Text('Could not load obligations: $error'),
                            ),
                            data: (rows) => _PeriodObligations(
                              groupId: selectedGroup,
                              periodId: periodId,
                              groupName: group.name,
                              currencyCode: group.currencyCode,
                              periodNumber: period.sequenceNumber,
                              dueDate: period.dueDate,
                              obligations: rows,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _PeriodObligations extends StatelessWidget {
  const _PeriodObligations({
    required this.groupId,
    required this.periodId,
    required this.groupName,
    required this.currencyCode,
    required this.periodNumber,
    required this.dueDate,
    required this.obligations,
  });

  final String groupId;
  final String periodId;
  final String groupName;
  final String currencyCode;
  final int periodNumber;
  final String dueDate;
  final List<ObligationSummary> obligations;

  @override
  Widget build(BuildContext context) {
    final expected = obligations.fold<int>(
      0,
      (total, item) => total + item.obligation.expectedAmountMinor,
    );
    final paid = obligations.fold<int>(
      0,
      (total, item) => total + item.paidAmountMinor,
    );
    final remaining = expected - paid;
    return ListView(
      padding: const EdgeInsets.only(bottom: 16),
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$groupName · Period $periodNumber',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              Text('Due $dueDate'),
              const SizedBox(height: 12),
              _TotalRow('Expected', expected, currencyCode),
              _TotalRow('Paid', paid, currencyCode),
              _TotalRow('Remaining', remaining, currencyCode),
            ],
          ),
        ),
        const Divider(height: 1),
        if (obligations.isEmpty)
          const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: Text('No obligations for this period.')),
          )
        else
          for (final item in obligations)
            ListTile(
              title: Text(item.member.fullName),
              subtitle: Text(
                '${_statusLabel(item.status)}'
                '${item.isOverdue ? ' · Overdue' : ''}'
                ' · Paid $currencyCode ${formatMoney(item.paidAmountMinor)}'
                ' · Remaining $currencyCode ${formatMoney(item.remainingAmountMinor)}',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push(
                '/groups/$groupId/contributions/$periodId/'
                'obligations/${item.obligation.id}',
              ),
            ),
      ],
    );
  }
}

class _TotalRow extends StatelessWidget {
  const _TotalRow(this.label, this.amountMinor, this.currencyCode);

  final String label;
  final int amountMinor;
  final String currencyCode;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label),
        Text('$currencyCode ${formatMoney(amountMinor)}'),
      ],
    ),
  );
}

String _statusLabel(String status) => switch (status) {
  'pending' => 'Pending',
  'partially paid' => 'Partially paid',
  'paid' => 'Paid',
  _ => status,
};
