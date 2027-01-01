import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/database/app_database.dart';
import '../../core/money.dart';
import '../contributions/contribution_providers.dart';
import '../members/member_providers.dart';
import 'group_providers.dart';

class GroupDetailScreen extends ConsumerWidget {
  const GroupDetailScreen({required this.groupId, super.key});

  final String groupId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final group = ref.watch(groupByIdProvider(groupId));
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Group details'),
      ),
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
    final activeMemberCount = members.when(
      data: (items) =>
          items.where((member) => member.status == 'active').length,
      loading: () => null,
      error: (error, stackTrace) => null,
    );
    final suspendedMemberCount = members.when(
      data: (items) =>
          items.where((member) => member.status == 'suspended').length,
      loading: () => null,
      error: (error, stackTrace) => null,
    );
    final canActivate =
        group.status == 'draft' &&
        activeMemberCount != null &&
        activeMemberCount >= 2 &&
        suspendedMemberCount == 0;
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
        if (group.status == 'draft') ...[
          const SizedBox(height: 8),
          FilledButton(
            onPressed: canActivate ? () => _activateGroup(context, ref) : null,
            child: const Text('Activate group'),
          ),
          if (!canActivate)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                activeMemberCount == null
                    ? 'Member eligibility could not be checked.'
                    : activeMemberCount < 2
                    ? 'Add at least two active members to activate this group.'
                    : suspendedMemberCount != 0
                    ? 'Reactivate or remove suspended members before activation.'
                    : 'This group is not ready to activate.',
              ),
            ),
        ],
      ],
    );
  }

  Future<void> _activateGroup(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Activate group?'),
        content: const Text(
          'Activation creates all contribution periods and member obligations. '
          'Members, schedule, and contribution amount cannot be changed afterward.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Activate'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    try {
      await ref.read(contributionRepositoryProvider).activateGroup(group.id);
      ref.invalidate(groupByIdProvider(group.id));
      ref.invalidate(groupListProvider);
      ref.invalidate(membersByGroupProvider(group.id));
    } on Exception catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not activate group: $error')),
        );
      }
    }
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
