import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/navigation_menu.dart';
import '../../core/database/app_database.dart';
import '../../core/money.dart';
import '../groups/group_providers.dart';
import 'payout_providers.dart';
import 'payout_repository.dart';

class PayoutsScreen extends ConsumerStatefulWidget {
  const PayoutsScreen({super.key});

  @override
  ConsumerState<PayoutsScreen> createState() => _PayoutsScreenState();
}

class _PayoutsScreenState extends ConsumerState<PayoutsScreen> {
  String? _selectedGroupId;
  PayoutRotationProposal? _proposal;
  bool _isPreparing = false;
  bool _isSaving = false;
  String? _error;

  @override
  Widget build(BuildContext context) {
    final groups = ref.watch(groupListProvider);
    return Scaffold(
      appBar: AppBar(
        leading: const NavigationMenuButton(),
        title: const Text('Payouts'),
      ),
      body: groups.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            Center(child: Text('Could not load groups: $error')),
        data: (allGroups) {
          final eligibleGroups = allGroups
              .where(
                (group) =>
                    group.status == 'active' || group.status == 'completed',
              )
              .toList();
          if (eligibleGroups.isEmpty) {
            return const Center(
              child: Text('No active groups have payouts yet.'),
            );
          }
          final selectedGroupId =
              eligibleGroups.any((group) => group.id == _selectedGroupId)
              ? _selectedGroupId!
              : eligibleGroups.first.id;
          final snapshot = ref.watch(payoutRotationProvider(selectedGroupId));
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: DropdownButtonFormField<String>(
                  initialValue: selectedGroupId,
                  decoration: const InputDecoration(labelText: 'Group'),
                  items: [
                    for (final group in eligibleGroups)
                      DropdownMenuItem(
                        value: group.id,
                        child: Text(group.name),
                      ),
                  ],
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() {
                      _selectedGroupId = value;
                      _proposal = null;
                      _error = null;
                    });
                  },
                ),
              ),
              Expanded(
                child: snapshot.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (error, stackTrace) => Center(
                    child: Text('Could not load payout order: $error'),
                  ),
                  data: (value) => _buildRotation(context, value),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildRotation(BuildContext context, PayoutRotationSnapshot snapshot) {
    if (!snapshot.hasSavedRotation) {
      if (snapshot.group.status != 'active') {
        return const Center(child: Text('No payout order was saved.'));
      }
      final proposal = _proposal?.groupId == snapshot.group.id
          ? _proposal
          : null;
      if (proposal == null) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Choose the payout order before recording any payouts.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: _isPreparing
                      ? null
                      : () => _prepareRotation(snapshot.group.id),
                  child: Text(
                    snapshot.group.rotationMethod == 'random'
                        ? 'Generate random order'
                        : 'Arrange payout order',
                  ),
                ),
                if (_error != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      }
      return _buildProposal(snapshot, proposal);
    }

    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text('Confirmed payout order'),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: snapshot.entries.length,
            itemBuilder: (context, index) {
              final entry = snapshot.entries[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                child: Column(
                  children: [
                    ListTile(
                      leading: CircleAvatar(
                        child: Text('${entry.assignment.sequenceNumber}'),
                      ),
                      title: Text(entry.member.fullName),
                      subtitle: Text(
                        'Period ${entry.period.sequenceNumber} · ${entry.status}',
                      ),
                      trailing: entry.payout == null
                          ? null
                          : Text(
                              '${snapshot.group.currencyCode} '
                              '${formatMoney(entry.payout!.amountMinor)}',
                            ),
                    ),
                    if (entry.canRecord)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: FilledButton.tonal(
                            onPressed: () => context.push(
                              '/payouts/${snapshot.group.id}/'
                              '${entry.period.id}/record',
                            ),
                            child: const Text('Record payout'),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: Text(
            'Payout records do not transfer money.',
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _buildProposal(
    PayoutRotationSnapshot snapshot,
    PayoutRotationProposal proposal,
  ) {
    final isManual = snapshot.group.rotationMethod == 'manual';
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            isManual
                ? 'Drag members to set their payout order.'
                : 'Review the secure random order before confirming.',
          ),
        ),
        Expanded(
          child: isManual
              ? ReorderableListView.builder(
                  itemCount: proposal.members.length,
                  onReorder: _reorderMembers,
                  itemBuilder: (context, index) => _proposalTile(
                    proposal.members[index],
                    index,
                    showDragHandle: true,
                  ),
                )
              : ListView.builder(
                  itemCount: proposal.members.length,
                  itemBuilder: (context, index) => _proposalTile(
                    proposal.members[index],
                    index,
                    showDragHandle: false,
                  ),
                ),
        ),
        if (_error != null)
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        SafeArea(
          minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: FilledButton(
            onPressed: _isSaving
                ? null
                : () => _confirmRotation(snapshot.group.id),
            child: _isSaving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Confirm payout order'),
          ),
        ),
      ],
    );
  }

  Widget _proposalTile(
    Membership member,
    int index, {
    required bool showDragHandle,
  }) {
    return ListTile(
      key: ValueKey(member.id),
      leading: CircleAvatar(child: Text('${index + 1}')),
      title: Text(member.fullName),
      subtitle: Text('Payout period ${index + 1}'),
      trailing: showDragHandle ? const Icon(Icons.drag_handle) : null,
    );
  }

  Future<void> _prepareRotation(String groupId) async {
    setState(() {
      _isPreparing = true;
      _error = null;
    });
    try {
      final proposal = await ref
          .read(payoutRepositoryProvider)
          .createRotationProposal(groupId);
      if (!mounted) return;
      setState(() {
        _proposal = proposal;
        _isPreparing = false;
      });
    } on PayoutValidationException catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.message;
        _isPreparing = false;
      });
    }
  }

  void _reorderMembers(int oldIndex, int newIndex) {
    setState(() {
      _proposal = ref
          .read(payoutRepositoryProvider)
          .reorderProposal(_proposal!, oldIndex, newIndex);
    });
  }

  Future<void> _confirmRotation(String groupId) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm payout order'),
        content: const Text(
          'This assigns each member one period. The saved order cannot be changed.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Confirm order'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() {
      _isSaving = true;
      _error = null;
    });
    try {
      await ref.read(payoutRepositoryProvider).saveRotation(_proposal!);
      ref.invalidate(payoutRotationProvider(groupId));
      if (!mounted) return;
      setState(() {
        _proposal = null;
        _isSaving = false;
      });
    } on PayoutValidationException catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.message;
        _isSaving = false;
      });
    }
  }
}
