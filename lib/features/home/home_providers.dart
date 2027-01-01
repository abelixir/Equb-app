import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../groups/group_providers.dart';
import 'home_repository.dart';

final homeRepositoryProvider = Provider<HomeRepository>(
  (ref) => HomeRepository(ref.watch(appDatabaseProvider)),
);

final homeDashboardProvider = StreamProvider.autoDispose<HomeDashboard>(
  (ref) => ref.watch(homeRepositoryProvider).watchDashboard(),
);
