import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../groups/group_providers.dart';
import 'payout_repository.dart';

final payoutRepositoryProvider = Provider<PayoutRepository>(
  (ref) => PayoutRepository(ref.watch(appDatabaseProvider)),
);

final payoutRotationProvider = FutureProvider.autoDispose
    .family<PayoutRotationSnapshot, String>(
      (ref, groupId) =>
          ref.watch(payoutRepositoryProvider).getRotationSnapshot(groupId),
    );
