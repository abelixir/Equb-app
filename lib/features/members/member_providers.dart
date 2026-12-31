import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../groups/group_providers.dart';
import 'member_repository.dart';

final memberRepositoryProvider = Provider<MemberRepository>(
  (ref) => MemberRepository(ref.watch(appDatabaseProvider)),
);

final membersByGroupProvider = StreamProvider.autoDispose
    .family<List<Membership>, String>(
      (ref, groupId) =>
          ref.watch(memberRepositoryProvider).watchMembers(groupId),
    );

final memberByIdProvider = FutureProvider.autoDispose
    .family<Membership?, (String, String)>(
      (ref, key) =>
          ref.watch(memberRepositoryProvider).getMember(key.$1, key.$2),
    );
