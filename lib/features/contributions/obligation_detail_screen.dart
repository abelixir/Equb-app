import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../core/money.dart';
import '../groups/group_providers.dart';
import 'contribution_providers.dart';
import 'contribution_repository.dart';

class ObligationDetailScreen extends ConsumerWidget {
  const ObligationDetailScreen({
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
        title: const Text('Obligation details'),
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
              return _ObligationDetails(
                summary: summary,
                currencyCode: groupValue.currencyCode,
                canRecordPayment:
                    groupValue.status == 'active' &&
                    summary.remainingAmountMinor > 0,
                onReversePayment: (entry, reason) async {
                  await ref
                      .read(contributionRepositoryProvider)
                      .reversePayment(
                        groupId,
                        entry.payment.id,
                        ReversePaymentInput(
                          reason: reason,
                          operationId: const Uuid().v4(),
                        ),
                      );
                  ref.invalidate(
                    obligationDetailsProvider((
                      groupId,
                      periodId,
                      obligationId,
                    )),
                  );
                  ref.invalidate(
                    obligationsByPeriodProvider((groupId, periodId)),
                  );
                },
                onRecordPayment: () => context.push(
                  '/groups/$groupId/contributions/$periodId/'
                  'obligations/$obligationId/payment',
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _ObligationDetails extends StatelessWidget {
  const _ObligationDetails({
    required this.summary,
    required this.currencyCode,
    required this.canRecordPayment,
    required this.onReversePayment,
    required this.onRecordPayment,
  });

  final ObligationSummary summary;
  final String currencyCode;
  final bool canRecordPayment;
  final Future<void> Function(PaymentHistoryEntry entry, String reason)
  onReversePayment;
  final VoidCallback onRecordPayment;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                summary.member.fullName,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              _AmountRow(
                label: 'Expected',
                currencyCode: currencyCode,
                amount: summary.obligation.expectedAmountMinor,
              ),
              _AmountRow(
                label: 'Paid',
                currencyCode: currencyCode,
                amount: summary.paidAmountMinor,
              ),
              _AmountRow(
                label: 'Remaining',
                currencyCode: currencyCode,
                amount: summary.remainingAmountMinor,
              ),
              const SizedBox(height: 8),
              Text('Status: ${_statusLabel(summary.status)}'),
              if (summary.isOverdue) const Text('Overdue'),
              const SizedBox(height: 24),
              Text(
                'Payment history',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              if (summary.paymentHistory.isEmpty)
                const Text('No payments recorded.')
              else
                for (final entry in summary.paymentHistory)
                  _PaymentHistoryCard(
                    entry: entry,
                    currencyCode: currencyCode,
                    canReverse: summary.canReversePayments,
                    onReverse: onReversePayment,
                  ),
            ],
          ),
        ),
        if (canRecordPayment)
          SafeArea(
            minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: onRecordPayment,
                icon: const Icon(Icons.add),
                label: const Text('Record payment'),
              ),
            ),
          ),
      ],
    );
  }
}

class _PaymentHistoryCard extends StatelessWidget {
  const _PaymentHistoryCard({
    required this.entry,
    required this.currencyCode,
    required this.canReverse,
    required this.onReverse,
  });

  final PaymentHistoryEntry entry;
  final String currencyCode;
  final bool canReverse;
  final Future<void> Function(PaymentHistoryEntry entry, String reason)
  onReverse;

  @override
  Widget build(BuildContext context) {
    final payment = entry.payment;
    final reversal = entry.reversal;
    return Card(
      child: ListTile(
        title: Text('$currencyCode ${formatMoney(payment.amountMinor)}'),
        subtitle: Text(
          '${payment.paymentDate} · ${_methodLabel(payment.method)}'
          '${payment.reference == null ? '' : ' · ${payment.reference}'}'
          '${payment.note == null ? '' : '\n${payment.note}'}'
          '${reversal == null ? '' : '\nReversed · ${reversal.reason}'}',
        ),
        trailing: canReverse && reversal == null
            ? TextButton(
                onPressed: () => _confirmReverse(context),
                child: const Text('Reverse'),
              )
            : null,
      ),
    );
  }

  Future<void> _confirmReverse(BuildContext context) async {
    final reasonController = TextEditingController();
    String? validationError;
    final reason = await showDialog<String>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Reverse payment?'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'This keeps the payment in history but removes it from paid totals.',
              ),
              const SizedBox(height: 12),
              TextField(
                controller: reasonController,
                autofocus: true,
                decoration: InputDecoration(
                  labelText: 'Reason',
                  errorText: validationError,
                ),
                onChanged: (_) {
                  if (validationError != null) {
                    setState(() => validationError = null);
                  }
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final value = reasonController.text.trim();
                if (value.isEmpty) {
                  setState(() => validationError = 'A reason is required.');
                  return;
                }
                Navigator.pop(context, value);
              },
              child: const Text('Reverse payment'),
            ),
          ],
        ),
      ),
    );
    reasonController.dispose();
    if (reason == null || !context.mounted) return;
    try {
      await onReverse(entry, reason);
    } on Exception catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not reverse payment: $error')),
        );
      }
    }
  }
}

class _AmountRow extends StatelessWidget {
  const _AmountRow({
    required this.label,
    required this.currencyCode,
    required this.amount,
  });

  final String label;
  final String currencyCode;
  final int amount;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [Text(label), Text('$currencyCode ${formatMoney(amount)}')],
    ),
  );
}

String _statusLabel(String status) => switch (status) {
  'pending' => 'Pending',
  'partially paid' => 'Partially paid',
  'paid' => 'Paid',
  _ => status,
};

String _methodLabel(String method) => switch (method) {
  'cash' => 'Cash',
  'bank_transfer' => 'Bank transfer',
  'mobile_money' => 'Mobile money',
  'other' => 'Other',
  _ => method,
};
