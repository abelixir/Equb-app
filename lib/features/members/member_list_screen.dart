import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/database/app_database.dart';
import '../groups/group_providers.dart';
import 'member_providers.dart';

class MemberListScreen extends ConsumerWidget {
  const MemberListScreen({required this.groupId, super.key});

  final String groupId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final group = ref.watch(groupByIdProvider(groupId));
    final members = ref.watch(membersByGroupProvider(groupId));
    return Scaffold(
      appBar: AppBar(leading: const BackButton(), title: const Text('Members')),
      body: group.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            Center(child: Text('Could not load group: $error')),
        data: (groupValue) {
          if (groupValue == null) {
            return const Center(child: Text('Group not found'));
          }
          return members.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stackTrace) =>
                Center(child: Text('Could not load members: $error')),
            data: (items) => _MemberList(
              group: groupValue,
              members: items,
              groupId: groupId,
            ),
          );
        },
      ),
    );
  }
}

class _MemberList extends StatelessWidget {
  const _MemberList({
    required this.group,
    required this.members,
    required this.groupId,
  });

  final EqubGroup group;
  final List<Membership> members;
  final String groupId;

  @override
  Widget build(BuildContext context) {
    final activeCount = members
        .where((member) => member.status != 'removed')
        .length;
    final isReadOnly = group.status == 'completed';
    final canChangeRoster = group.status == 'draft';
    final isFull = activeCount >= group.memberLimit;
    return Column(
      children: [
        if (isReadOnly)
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text('Completed groups are read-only.'),
          ),
        Expanded(
          child: members.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.people_outline, size: 48),
                      SizedBox(height: 12),
                      Text('No members yet'),
                      SizedBox(height: 4),
                      Text('Add members to this group.'),
                    ],
                  ),
                )
              : ListView.separated(
                  itemCount: members.length,
                  separatorBuilder: (context, index) =>
                      const Divider(height: 1, indent: 72),
                  itemBuilder: (context, index) {
                    final member = members[index];
                    return ListTile(
                      leading: const CircleAvatar(
                        child: Icon(Icons.person_outline),
                      ),
                      title: Text(member.fullName),
                      subtitle: Text(
                        '${member.phone} · ${_statusLabel(member.status)}',
                      ),
                      trailing: isReadOnly || member.status == 'removed'
                          ? null
                          : PopupMenuButton<String>(
                              tooltip: 'Member actions',
                              onSelected: (action) =>
                                  _handleAction(context, action, member),
                              itemBuilder: (context) => [
                                PopupMenuItem(
                                  value: 'edit',
                                  child: const Text('Edit'),
                                ),
                                PopupMenuItem(
                                  value: member.status == 'active'
                                      ? 'suspend'
                                      : 'reactivate',
                                  child: Text(
                                    member.status == 'active'
                                        ? 'Suspend'
                                        : 'Reactivate',
                                  ),
                                ),
                                if (canChangeRoster)
                                  const PopupMenuItem(
                                    value: 'remove',
                                    child: Text('Remove'),
                                  ),
                              ],
                            ),
                      onTap: member.status == 'removed' || isReadOnly
                          ? null
                          : () => context.push(
                              '/groups/$groupId/members/${member.id}/edit',
                            ),
                    );
                  },
                ),
        ),
        SafeArea(
          minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (!canChangeRoster && !isReadOnly)
                const Padding(
                  padding: EdgeInsets.only(bottom: 8),
                  child: Text(
                    'Members cannot be added after group activation.',
                    textAlign: TextAlign.center,
                  ),
                ),
              if (isFull && canChangeRoster)
                const Padding(
                  padding: EdgeInsets.only(bottom: 8),
                  child: Text(
                    'The group is full. Remove a member before adding another.',
                    textAlign: TextAlign.center,
                  ),
                ),
              FilledButton.icon(
                onPressed: isFull || isReadOnly || !canChangeRoster
                    ? null
                    : () => context.push('/groups/$groupId/members/new'),
                icon: const Icon(Icons.person_add_alt_1),
                label: const Text('Add member'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _handleAction(
    BuildContext context,
    String action,
    Membership member,
  ) async {
    if (action == 'edit') {
      context.push('/groups/$groupId/members/${member.id}/edit');
      return;
    }

    final container = ProviderScope.containerOf(context);
    try {
      if (action == 'suspend') {
        await container
            .read(memberRepositoryProvider)
            .suspendMember(groupId, member.id);
      } else if (action == 'reactivate') {
        await container
            .read(memberRepositoryProvider)
            .reactivateMember(groupId, member.id);
      } else if (action == 'remove') {
        final reason = await _confirmRemoval(context);
        if (reason == null || !context.mounted) return;
        await container
            .read(memberRepositoryProvider)
            .removeMember(groupId, member.id, reason);
      }
      if (context.mounted) {
        container.invalidate(membersByGroupProvider(groupId));
      }
    } on Exception catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not update member: $error')),
        );
      }
    }
  }

  Future<String?> _confirmRemoval(BuildContext context) async {
    final controller = TextEditingController();
    try {
      return await showDialog<String>(
        context: context,
        builder: (dialogContext) => StatefulBuilder(
          builder: (context, setDialogState) => AlertDialog(
            title: const Text('Remove member?'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: controller,
                  autofocus: true,
                  maxLines: 2,
                  onChanged: (_) => setDialogState(() {}),
                  decoration: const InputDecoration(
                    labelText: 'Reason for removal',
                  ),
                ),
                if (controller.text.trim().isEmpty)
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.only(top: 8),
                      child: Text('A reason is required.'),
                    ),
                  ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: controller.text.trim().isEmpty
                    ? null
                    : () =>
                          Navigator.pop(dialogContext, controller.text.trim()),
                child: const Text('Confirm removal'),
              ),
            ],
          ),
        ),
      );
    } finally {
      controller.dispose();
    }
  }
}

String _statusLabel(String status) =>
    '${status[0].toUpperCase()}${status.substring(1)}';
