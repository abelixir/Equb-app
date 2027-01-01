import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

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
    required this.onRecordPayment,
  });

  final ObligationSummary summary;
  final String currencyCode;
  final bool canRecordPayment;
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
              if (summary.payments.isEmpty)
                const Text('No payments recorded.')
              else
                for (final payment in summary.payments)
                  Card(
                    child: ListTile(
                      title: Text(
                        '$currencyCode ${formatMoney(payment.amountMinor)}',
                      ),
                      subtitle: Text(
                        '${payment.paymentDate} · ${_methodLabel(payment.method)}'
                        '${payment.reference == null ? '' : ' · ${payment.reference}'}'
                        '${payment.note == null ? '' : '\n${payment.note}'}',
                      ),
                    ),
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
