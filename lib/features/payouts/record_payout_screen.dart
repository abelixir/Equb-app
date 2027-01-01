import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../core/money.dart';
import '../contributions/contribution_repository.dart';
import '../groups/group_providers.dart';
import 'payout_providers.dart';
import 'payout_repository.dart';

class RecordPayoutScreen extends ConsumerWidget {
  const RecordPayoutScreen({
    required this.groupId,
    required this.periodId,
    super.key,
  });

  final String groupId;
  final String periodId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final snapshot = ref.watch(payoutRotationProvider(groupId));
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Record payout'),
      ),
      body: snapshot.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            Center(child: Text('Could not load payout: $error')),
        data: (value) {
          PayoutRotationEntry? entry;
          for (final item in value.entries) {
            if (item.period.id == periodId) {
              entry = item;
              break;
            }
          }
          if (entry == null) {
            return const Center(child: Text('Payout assignment not found.'));
          }
          if (!entry.canRecord) {
            return Center(
              child: Text(
                'This payout cannot be recorded yet: ${entry.status}.',
              ),
            );
          }
          return _PayoutForm(
            groupId: groupId,
            entry: entry,
            timeZone: value.group.timeZone,
            currencyCode: value.group.currencyCode,
          );
        },
      ),
    );
  }
}

class _PayoutForm extends ConsumerStatefulWidget {
  const _PayoutForm({
    required this.groupId,
    required this.entry,
    required this.timeZone,
    required this.currencyCode,
  });

  final String groupId;
  final PayoutRotationEntry entry;
  final String timeZone;
  final String currencyCode;

  @override
  ConsumerState<_PayoutForm> createState() => _PayoutFormState();
}

class _PayoutFormState extends ConsumerState<_PayoutForm> {
  final _formKey = GlobalKey<FormState>();
  final _referenceController = TextEditingController();
  final _noteController = TextEditingController();
  late DateTime _payoutDate;
  String _method = 'cash';
  bool _isSaving = false;
  String? _saveError;

  @override
  void initState() {
    super.initState();
    _payoutDate = currentDateInTimeZone(widget.timeZone);
  }

  @override
  void dispose() {
    _referenceController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                Text(
                  'Recipient: ${widget.entry.member.fullName}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text('Period ${widget.entry.period.sequenceNumber}'),
                const SizedBox(height: 4),
                Text(
                  'Payout amount: ${widget.currencyCode} '
                  '${formatMoney(widget.entry.expectedAmountMinor)}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                const Text(
                  'This records the payout only. It does not transfer money.',
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: _method,
                  decoration: const InputDecoration(labelText: 'Method'),
                  items: const [
                    DropdownMenuItem(value: 'cash', child: Text('Cash')),
                    DropdownMenuItem(
                      value: 'bank_transfer',
                      child: Text('Bank transfer'),
                    ),
                    DropdownMenuItem(
                      value: 'mobile_money',
                      child: Text('Mobile money'),
                    ),
                    DropdownMenuItem(value: 'other', child: Text('Other')),
                  ],
                  onChanged: _isSaving
                      ? null
                      : (value) {
                          if (value != null) setState(() => _method = value);
                        },
                ),
                const SizedBox(height: 12),
                InputDecorator(
                  decoration: const InputDecoration(labelText: 'Payout date'),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: _isSaving ? null : _selectPayoutDate,
                      icon: const Icon(Icons.calendar_today_outlined),
                      label: Text(_dateOnly(_payoutDate)),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _referenceController,
                  enabled: !_isSaving,
                  decoration: const InputDecoration(
                    labelText: 'Reference (optional)',
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _noteController,
                  enabled: !_isSaving,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Note (optional)',
                  ),
                ),
              ],
            ),
          ),
        ),
        SafeArea(
          minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_saveError != null) ...[
                Text(
                  _saveError!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
                const SizedBox(height: 12),
              ],
              FilledButton(
                onPressed: _isSaving ? null : _reviewPayout,
                child: _isSaving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Review payout'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _selectPayoutDate() async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: _payoutDate,
      firstDate: DateTime(1900),
      lastDate: currentDateInTimeZone(widget.timeZone),
    );
    if (selectedDate != null && mounted) {
      setState(() => _payoutDate = selectedDate);
    }
  }

  Future<void> _reviewPayout() async {
    if (!_formKey.currentState!.validate()) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm payout'),
        content: Text(
          'Record ${widget.currencyCode} '
          '${formatMoney(widget.entry.expectedAmountMinor)} for '
          '${widget.entry.member.fullName}? This only records the payout; '
          'it does not transfer money.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Record payout'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() {
      _isSaving = true;
      _saveError = null;
    });
    try {
      await ref
          .read(payoutRepositoryProvider)
          .recordPayout(
            widget.groupId,
            widget.entry.period.id,
            PayoutInput(
              payoutDate: _payoutDate,
              method: _method,
              reference: _referenceController.text,
              note: _noteController.text,
              operationId: const Uuid().v4(),
            ),
          );
      ref.invalidate(payoutRotationProvider(widget.groupId));
      ref.invalidate(groupListProvider);
      if (mounted) context.pop();
    } on PayoutValidationException catch (error) {
      if (!mounted) return;
      setState(() {
        _saveError = error.message;
        _isSaving = false;
      });
    }
  }

  String _dateOnly(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';
}
