import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/navigation_menu.dart';
import '../../core/money.dart';
import '../../core/database/app_database.dart';
import 'group_providers.dart';

class GroupListScreen extends ConsumerWidget {
  const GroupListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final groups = ref.watch(groupListProvider);
    return Scaffold(
      appBar: AppBar(
        leading: const NavigationMenuButton(),
        title: const Text('Groups'),
      ),
      body: groups.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Could not load groups: $error'),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () => ref.invalidate(groupListProvider),
                  child: const Text('Try again'),
                ),
              ],
            ),
          ),
        ),
        data: (items) => items.isEmpty
            ? const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.groups_outlined, size: 48),
                    SizedBox(height: 12),
                    Text('No groups yet'),
                    SizedBox(height: 4),
                    Text('Create a group to get started.'),
                  ],
                ),
              )
            : ListView.separated(
                padding: const EdgeInsets.only(bottom: 88),
                itemCount: items.length,
                separatorBuilder: (context, index) =>
                    const Divider(height: 1, indent: 72),
                itemBuilder: (context, index) => _GroupListTile(
                  group: items[index],
                  onTap: () => context.push('/groups/${items[index].id}'),
                ),
              ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/groups/new'),
        icon: const Icon(Icons.add),
        label: const Text('Create group'),
      ),
    );
  }
}

class _GroupListTile extends StatelessWidget {
  const _GroupListTile({required this.group, required this.onTap});

  final EqubGroup group;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final frequency = switch (group.contributionFrequency) {
      'weekly' => 'Weekly',
      'biweekly' => 'Every two weeks',
      'monthly' => 'Monthly',
      'custom' => 'Every ${group.customIntervalDays} days',
      _ => group.contributionFrequency,
    };
    final status =
        '${group.status[0].toUpperCase()}${group.status.substring(1)}';

    return ListTile(
      leading: const CircleAvatar(child: Icon(Icons.groups_outlined)),
      title: Text(group.name),
      subtitle: Text(
        '${group.currencyCode} ${formatMoney(group.contributionAmountMinor)}'
        ' · $frequency · $status',
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
