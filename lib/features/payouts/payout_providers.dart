import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../groups/group_providers.dart';
import 'payout_repository.dart';

final payoutRepositoryProvider = Provider<PayoutRepository>(
  (ref) => PayoutRepository(ref.watch(appDatabaseProvider)),
);

final payoutRotationProvider = StreamProvider.autoDispose
    .family<PayoutRotationSnapshot, String>((ref, groupId) {
      final database = ref.watch(appDatabaseProvider);
      final repository = ref.watch(payoutRepositoryProvider);

      // Every change writes an audit event, so this reloads after each one.
      return database
          .customSelect(
            'SELECT COUNT(*) FROM audit_events',
            readsFrom: {database.auditEvents},
          )
          .watch()
          .asyncMap((_) => repository.getRotationSnapshot(groupId));
    });