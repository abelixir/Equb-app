import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/database/app_database.dart';
import '../../core/money.dart';
import '../members/member_providers.dart';
import 'group_providers.dart';

class GroupDetailScreen extends ConsumerWidget {
  const GroupDetailScreen({required this.groupId, super.key});

  final String groupId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final group = ref.watch(groupByIdProvider(groupId));
    return Scaffold(
      appBar: AppBar(title: const Text('Group details')),
      body: group.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            Center(child: Text('Could not load group: $error')),
        data: (value) => value == null
            ? const Center(child: Text('Group not found'))
            : _GroupDetails(group: value),
      ),
    );
  }
}

class _GroupDetails extends ConsumerWidget {
  const _GroupDetails({required this.group});

  final EqubGroup group;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final members = ref.watch(membersByGroupProvider(group.id));
    final memberCountLabel = members.when(
      data: (items) =>
          '${items.where((member) => member.status != 'removed').length}'
          ' of ${group.memberLimit}',
      loading: () => 'Loading member count…',
      error: (error, stackTrace) => 'Could not load member count: $error',
    );
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _DetailRow('Name', group.name),
        _DetailRow('Description', group.description ?? '—'),
        _DetailRow('Rules', group.rules ?? '—'),
        _DetailRow('Currency code', group.currencyCode),
        _DetailRow(
          'Contribution amount',
          '${group.currencyCode} ${formatMoney(group.contributionAmountMinor)}',
        ),
        _DetailRow(
          'Contribution frequency',
          _frequencyLabel(
            group.contributionFrequency,
            group.customIntervalDays,
          ),
        ),
        _DetailRow(
          'Custom interval (days)',
          group.customIntervalDays?.toString() ?? '—',
        ),
        _DetailRow(
          'Payout frequency',
          _frequencyLabel(group.payoutFrequency, group.customIntervalDays),
        ),
        _DetailRow('Rotation method', _rotationLabel(group.rotationMethod)),
        _DetailRow('Member limit', group.memberLimit.toString()),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Members'),
          subtitle: Text(memberCountLabel),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push('/groups/${group.id}/members'),
        ),
        _DetailRow('Start date', group.startDate),
        _DetailRow('First due date', group.firstDueDate),
        _DetailRow('Time zone', group.timeZone),
        _DetailRow('Status', _statusLabel(group.status)),
      ],
    );
  }
}

String _frequencyLabel(String frequency, int? customIntervalDays) =>
    switch (frequency) {
      'weekly' => 'Weekly',
      'biweekly' => 'Every two weeks',
      'monthly' => 'Monthly',
      'custom' => 'Every ${customIntervalDays ?? 0} days',
      _ => frequency,
    };

String _rotationLabel(String rotationMethod) => switch (rotationMethod) {
  'manual' => 'Manual',
  'random' => 'Random',
  _ => rotationMethod,
};

String _statusLabel(String status) =>
    '${status[0].toUpperCase()}${status.substring(1)}';

class _DetailRow extends StatelessWidget {
  const _DetailRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 4),
          SelectableText(value),
          const Divider(height: 16),
        ],
      ),
    );
  }
}
