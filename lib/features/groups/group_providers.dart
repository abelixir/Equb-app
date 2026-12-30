import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import 'group_repository.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});

final groupRepositoryProvider = Provider<GroupRepository>(
  (ref) => GroupRepository(ref.watch(appDatabaseProvider)),
);

final groupListProvider = StreamProvider.autoDispose<List<EqubGroup>>(
  (ref) => ref.watch(groupRepositoryProvider).watchGroups(),
);

final groupByIdProvider = FutureProvider.autoDispose.family<EqubGroup?, String>(
  (ref, id) => ref.watch(groupRepositoryProvider).getGroup(id),
);
