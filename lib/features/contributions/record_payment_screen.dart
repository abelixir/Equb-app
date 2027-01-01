import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../core/money.dart';
import '../groups/group_providers.dart';
import 'contribution_providers.dart';
import 'contribution_repository.dart';

class RecordPaymentScreen extends ConsumerWidget {
  const RecordPaymentScreen({
    required this.groupId,
    required this.periodId,
    required this.obligationId,
    super.key,
  });

  final String groupId;
  final String periodId;
  final String obligationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final details = ref.watch(
      obligationDetailsProvider((groupId, periodId, obligationId)),
    );
    final group = ref.watch(groupByIdProvider(groupId));
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Record payment'),
      ),
      body: details.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            Center(child: Text('Could not load obligation: $error')),
        data: (summary) {
          if (summary == null) {
            return const Center(child: Text('Obligation not found'));
          }
          return group.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stackTrace) =>
                Center(child: Text('Could not load group: $error')),
            data: (groupValue) {
              if (groupValue == null) {
                return const Center(child: Text('Group not found'));
              }
              if (groupValue.status != 'active') {
                return const Center(
                  child: Text('Payments require an active group.'),
                );
              }
              if (summary.remainingAmountMinor <= 0) {
                return const Center(
                  child: Text('This obligation is fully paid.'),
                );
              }
              return _PaymentForm(
                groupId: groupId,
                periodId: periodId,
                obligationId: obligationId,
                remainingAmountMinor: summary.remainingAmountMinor,
                timeZone: groupValue.timeZone,
              );
            },
          );
        },
      ),
    );
  }
}

class _PaymentForm extends ConsumerStatefulWidget {
  const _PaymentForm({
    required this.groupId,
    required this.periodId,
    required this.obligationId,
    required this.remainingAmountMinor,
    required this.timeZone,
  });

  final String groupId;
  final String periodId;
  final String obligationId;
  final int remainingAmountMinor;
  final String timeZone;

  @override
  ConsumerState<_PaymentForm> createState() => _PaymentFormState();
}

class _PaymentFormState extends ConsumerState<_PaymentForm> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _referenceController = TextEditingController();
  final _noteController = TextEditingController();
  late DateTime _paymentDate;
  String _method = 'cash';
  bool _isSaving = false;
  String? _saveError;

  @override
  void initState() {
    super.initState();
    _paymentDate = currentDateInTimeZone(widget.timeZone);
  }

  @override
  void dispose() {
    _amountController.dispose();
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
                  'Remaining: ${formatMoney(widget.remainingAmountMinor)}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _amountController,
                  enabled: !_isSaving,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Payment amount',
                    hintText: '100.00',
                  ),
                  validator: (value) {
                    final amount = parseMoney(value ?? '');
                    if (amount == null || amount <= 0) {
                      return 'Enter an amount greater than zero with up to 2 decimal places.';
                    }
                    if (amount > widget.remainingAmountMinor) {
                      return 'Payment cannot exceed the remaining amount.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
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
                  decoration: const InputDecoration(labelText: 'Payment date'),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: _isSaving ? null : _selectPaymentDate,
                      icon: const Icon(Icons.calendar_today_outlined),
                      label: Text(_dateOnly(_paymentDate)),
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
                onPressed: _isSaving ? null : _save,
                child: _isSaving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Save payment'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _selectPaymentDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _paymentDate,
      firstDate: DateTime(1900),
      lastDate: currentDateInTimeZone(widget.timeZone),
    );
    if (selected != null) {
      setState(() => _paymentDate = selected);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final amount = parseMoney(_amountController.text)!;
    setState(() {
      _isSaving = true;
      _saveError = null;
    });
    try {
      await ref
          .read(contributionRepositoryProvider)
          .recordPayment(
            widget.groupId,
            widget.obligationId,
            RecordPaymentInput(
              amountMinor: amount,
              paymentDate: _paymentDate,
              method: _method,
              operationId: const Uuid().v4(),
              reference: _referenceController.text,
              note: _noteController.text,
            ),
          );
      if (mounted) {
        ref.invalidate(
          obligationDetailsProvider((
            widget.groupId,
            widget.periodId,
            widget.obligationId,
          )),
        );
        ref.invalidate(
          obligationsByPeriodProvider((widget.groupId, widget.periodId)),
        );
        context.pop();
      }
    } on Exception catch (error) {
      if (mounted) {
        setState(() => _saveError = 'Could not save payment: $error');
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }
}

String _dateOnly(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';
