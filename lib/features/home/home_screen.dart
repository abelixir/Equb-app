import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/navigation_menu.dart';
import '../../core/money.dart';
import 'home_providers.dart';
import 'home_repository.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboard = ref.watch(homeDashboardProvider);
    return Scaffold(
      appBar: AppBar(
        leading: const NavigationMenuButton(),
        title: const Text('Home'),
      ),
      body: dashboard.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            Center(child: Text('Could not load the dashboard: $error')),
        data: (value) => value.hasGroups
            ? _DashboardContent(dashboard: value)
            : const _EmptyDashboard(),
      ),
    );
  }
}

class _EmptyDashboard extends StatelessWidget {
  const _EmptyDashboard();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.groups_outlined,
              size: 56,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 16),
            Text(
              'Start your first Equb',
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              'Create a group to organize members, contributions, and payouts.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: () => context.push('/groups/new'),
              icon: const Icon(Icons.add),
              label: const Text('Create group'),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardContent extends StatelessWidget {
  const _DashboardContent({required this.dashboard});

  final HomeDashboard dashboard;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _MetricCard(
              label: 'Active groups',
              child: Text(
                '${dashboard.activeGroupCount}',
                style: theme.textTheme.headlineMedium,
              ),
            ),
            _MetricCard(
              label: 'Unpaid for due periods',
              child: dashboard.dueAmountsByCurrency.isEmpty
                  ? const Text('No unpaid amount due')
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final entry
                            in dashboard.dueAmountsByCurrency.entries)
                          Text(
                            '${entry.key} ${formatMoney(entry.value)}',
                            style: theme.textTheme.titleMedium,
                          ),
                      ],
                    ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _SectionHeader(
          title: 'Overdue contributions',
          count: dashboard.overdueObligations.length,
        ),
        if (dashboard.overdueObligations.isEmpty)
          const _EmptySectionMessage('No overdue obligations.')
        else
          for (final item in dashboard.overdueObligations)
            Card(
              child: ListTile(
                leading: const Icon(Icons.warning_amber_outlined),
                title: Text(item.memberName),
                subtitle: Text(
                  '${item.group.name} · Period ${item.periodSequenceNumber}'
                  ' · Due ${item.dueDate}',
                ),
                trailing: Text(
                  '${item.group.currencyCode} '
                  '${formatMoney(item.remainingAmountMinor)}',
                ),
                onTap: () => context.push(
                  '/groups/${item.group.id}/contributions/${item.periodId}/'
                  'obligations/${item.obligationId}',
                ),
              ),
            ),
        const SizedBox(height: 16),
        const _SectionHeader(title: 'Next payouts'),
        if (dashboard.nextPayouts.isEmpty)
          const _EmptySectionMessage('No active groups.')
        else
          for (final item in dashboard.nextPayouts)
            Card(
              child: ListTile(
                leading: const Icon(Icons.autorenew),
                title: Text(item.group.name),
                subtitle: Text(_nextPayoutDescription(item)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/payouts'),
              ),
            ),
        const SizedBox(height: 16),
        const _SectionHeader(title: 'Recent activity'),
        if (dashboard.recentActivity.isEmpty)
          const _EmptySectionMessage('Activity will appear here.')
        else
          for (final activity in dashboard.recentActivity)
            Card(
              child: ListTile(
                leading: const Icon(Icons.history),
                title: Text(activity.description),
                subtitle: Text(
                  '${activity.groupName} · ${_formatTimestamp(activity.createdAt)}',
                ),
              ),
            ),
      ],
    );
  }

  String _nextPayoutDescription(HomeNextPayout payout) {
    if (!payout.rotationIsSet) return 'Payout order not set';
    final entry = payout.entry;
    if (entry == null) return 'All periods paid out';
    return '${entry.member.fullName} · Period ${entry.period.sequenceNumber}'
        ' · ${entry.status}';
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: 8),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.count});

  final String title;
  final int? count;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        count == null ? title : '$title ($count)',
        style: Theme.of(context).textTheme.titleLarge,
      ),
    );
  }
}

class _EmptySectionMessage extends StatelessWidget {
  const _EmptySectionMessage(this.message);

  final String message;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 4, 4, 12),
    child: Text(message),
  );
}

String _formatTimestamp(DateTime dateTime) {
  final local = dateTime.toLocal();
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  final hour = local.hour % 12 == 0 ? 12 : local.hour % 12;
  final minute = local.minute.toString().padLeft(2, '0');
  final meridiem = local.hour < 12 ? 'AM' : 'PM';
  return '${months[local.month - 1]} ${local.day}, '
      '$hour:$minute $meridiem';
}
