import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../groups/group_providers.dart';
import 'contribution_repository.dart';

final contributionRepositoryProvider = Provider<ContributionRepository>(
  (ref) => ContributionRepository(ref.watch(appDatabaseProvider)),
);

final periodsByGroupProvider = FutureProvider.autoDispose
    .family<List<ContributionPeriod>, String>(
      (ref, groupId) =>
          ref.watch(contributionRepositoryProvider).getPeriods(groupId),
    );

final obligationsByPeriodProvider = FutureProvider.autoDispose
    .family<List<ObligationSummary>, (String, String)>((ref, key) {
      return ref
          .watch(contributionRepositoryProvider)
          .getObligations(key.$1, key.$2);
    });

final obligationDetailsProvider = FutureProvider.autoDispose
    .family<ObligationSummary?, (String, String, String)>((ref, key) {
      return ref
          .watch(contributionRepositoryProvider)
          .getObligation(key.$1, key.$2, key.$3);
    });
