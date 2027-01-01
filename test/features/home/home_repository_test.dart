import 'dart:async';

import 'package:drift/native.dart';
import 'package:equb_app/core/database/app_database.dart';
import 'package:equb_app/features/contributions/contribution_repository.dart';
import 'package:equb_app/features/groups/group_repository.dart';
import 'package:equb_app/features/home/home_repository.dart';
import 'package:equb_app/features/members/member_repository.dart';
import 'package:equb_app/features/payouts/payout_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/sqlite_test_setup.dart';

void main() {
  late AppDatabase database;
  late GroupRepository groupRepository;
  late MemberRepository memberRepository;
  late ContributionRepository contributionRepository;
  late PayoutRepository payoutRepository;
  late HomeRepository homeRepository;

  setUpAll(configureSqliteForTests);

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    groupRepository = GroupRepository(database);
    memberRepository = MemberRepository(database);
    contributionRepository = ContributionRepository(database);
    payoutRepository = PayoutRepository(database);
    homeRepository = HomeRepository(database);
  });

  tearDown(() async {
    await database.close();
  });

  test(
    'summarizes due balances, overdue items, next payouts, and activity',
    () async {
      final today = currentDateInTimeZone('Africa/Addis_Ababa');
      final firstDueDate = today.subtract(const Duration(days: 2));
      final group = await groupRepository.createGroup(
        CreateGroupInput(
          name: 'Dashboard Group',
          contributionAmountMinor: 12250,
          contributionFrequency: 'monthly',
          customIntervalDays: null,
          rotationMethod: 'manual',
          memberLimit: 5,
          startDate: firstDueDate,
          firstDueDate: firstDueDate,
        ),
      );
      for (var index = 0; index < 2; index++) {
        await memberRepository.createMember(
          group.id,
          SaveMemberInput(
            fullName: 'Dashboard Member $index',
            phone: '091234580$index',
            joinedDate: DateTime.now(),
          ),
        );
      }
      await contributionRepository.activateGroup(group.id);
      final proposal = await payoutRepository.createRotationProposal(group.id);
      await payoutRepository.saveRotation(proposal);

      final dashboard = await homeRepository.getDashboard();

      expect(dashboard.activeGroupCount, 1);
      expect(dashboard.dueAmountsByCurrency, {'ETB': 24500});
      expect(dashboard.overdueObligations, hasLength(2));
      expect(dashboard.overdueObligations.first.group.id, group.id);
      expect(dashboard.nextPayouts, hasLength(1));
      expect(dashboard.nextPayouts.single.rotationIsSet, isTrue);
      expect(
        dashboard.nextPayouts.single.entry!.status,
        'Waiting for contributions',
      );
      expect(
        dashboard.recentActivity.map((item) => item.description),
        contains('Activated the group with 2 members'),
      );
      expect(dashboard.recentActivity.first.groupName, group.name);
    },
  );

  test(
    'dashboard stream refreshes when a new audit event is written',
    () async {
      final initial = Completer<HomeDashboard>();
      final refreshed = Completer<HomeDashboard>();
      var emissionCount = 0;
      final subscription = homeRepository.watchDashboard().listen((dashboard) {
        emissionCount++;
        if (emissionCount == 1) {
          initial.complete(dashboard);
        } else if (!refreshed.isCompleted) {
          refreshed.complete(dashboard);
        }
      });

      expect((await initial.future).hasGroups, isFalse);
      await groupRepository.createGroup(
        CreateGroupInput(
          name: 'Refresh Group',
          contributionAmountMinor: 100,
          contributionFrequency: 'monthly',
          customIntervalDays: null,
          rotationMethod: 'manual',
          memberLimit: 2,
          startDate: DateTime.utc(2027, 1, 1),
          firstDueDate: DateTime.utc(2027, 1, 1),
        ),
      );
      final updated = await refreshed.future.timeout(
        const Duration(seconds: 5),
      );

      expect(updated.hasGroups, isTrue);
      expect(updated.activeGroupCount, 0);
      await subscription.cancel();
    },
  );

  test('reversed payments restore due totals and appear in activity', () async {
    final today = currentDateInTimeZone('Africa/Addis_Ababa');
    final dueDate = today.subtract(const Duration(days: 1));
    final group = await groupRepository.createGroup(
      CreateGroupInput(
        name: 'Reversal Dashboard Group',
        contributionAmountMinor: 12250,
        contributionFrequency: 'monthly',
        customIntervalDays: null,
        rotationMethod: 'manual',
        memberLimit: 2,
        startDate: dueDate,
        firstDueDate: dueDate,
      ),
    );
    for (var index = 0; index < 2; index++) {
      await memberRepository.createMember(
        group.id,
        SaveMemberInput(
          fullName: 'Reversal Member $index',
          phone: '091234581$index',
          joinedDate: DateTime.now(),
        ),
      );
    }
    await contributionRepository.activateGroup(group.id);
    final obligation =
        (await database.select(database.obligations).get()).first;
    final payment = await contributionRepository.recordPayment(
      group.id,
      obligation.id,
      RecordPaymentInput(
        amountMinor: 10000,
        paymentDate: currentDateInTimeZone('Africa/Addis_Ababa'),
        method: 'cash',
        operationId: 'home-reversal-payment',
      ),
    );

    final paidDashboard = await homeRepository.getDashboard();
    expect(paidDashboard.dueAmountsByCurrency, {'ETB': 14500});
    await contributionRepository.reversePayment(
      group.id,
      payment.id,
      const ReversePaymentInput(
        reason: 'Wrong receipt',
        operationId: 'home-reversal',
      ),
    );
    final reversedDashboard = await homeRepository.getDashboard();

    expect(reversedDashboard.dueAmountsByCurrency, {'ETB': 24500});
    expect(
      reversedDashboard.recentActivity.first.description,
      'Reversed a contribution payment · Wrong receipt',
    );
  });
}
