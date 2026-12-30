import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../../core/money.dart';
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

class _GroupDetails extends StatelessWidget {
  const _GroupDetails({required this.group});

  final EqubGroup group;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _DetailRow('ID', group.id),
        _DetailRow('Name', group.name),
        _DetailRow('Description', group.description ?? '—'),
        _DetailRow('Rules', group.rules ?? '—'),
        _DetailRow('Currency code', group.currencyCode),
        _DetailRow(
          'Contribution amount',
          '${group.currencyCode} ${formatMoney(group.contributionAmountMinor)}',
        ),
        _DetailRow('Contribution frequency', group.contributionFrequency),
        _DetailRow(
          'Custom interval (days)',
          group.customIntervalDays?.toString() ?? '—',
        ),
        _DetailRow('Payout frequency', group.payoutFrequency),
        _DetailRow('Rotation method', group.rotationMethod),
        _DetailRow('Member limit', group.memberLimit.toString()),
        _DetailRow('Start date', group.startDate),
        _DetailRow('First due date', group.firstDueDate),
        _DetailRow('Time zone', group.timeZone),
        _DetailRow('Status', group.status),
        _DetailRow('Created by', group.createdBy ?? 'Not set'),
        _DetailRow(
          'Created at (UTC)',
          group.createdAt.toUtc().toIso8601String(),
        ),
        _DetailRow(
          'Updated at (UTC)',
          group.updatedAt.toUtc().toIso8601String(),
        ),
        _DetailRow('Version', group.version.toString()),
      ],
    );
  }
}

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
