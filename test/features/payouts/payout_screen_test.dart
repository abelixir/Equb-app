import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:equb_app/app/app.dart';
import 'package:equb_app/app/router.dart';
import 'package:equb_app/core/database/app_database.dart';
import 'package:equb_app/features/contributions/contribution_repository.dart';
import 'package:equb_app/features/groups/group_providers.dart';
import 'package:equb_app/features/groups/group_repository.dart';
import 'package:equb_app/features/members/member_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/sqlite_test_setup.dart';

void main() {
  late AppDatabase database;

  setUpAll(configureSqliteForTests);

  setUp(() async {
    database = AppDatabase(NativeDatabase.memory());
    await database.customSelect('SELECT 1').get();
    router.go('/');
  });

  tearDown(() async {
    await database.close();
  });

  testWidgets('confirms the rotation and records a payout from the section', (
    tester,
  ) async {
    final group = await GroupRepository(database).createGroup(
      CreateGroupInput(
        name: 'Payout UI Group',
        contributionAmountMinor: 12550,
        contributionFrequency: 'monthly',
        customIntervalDays: null,
        rotationMethod: 'manual',
        memberLimit: 5,
        startDate: currentDateInTimeZone('Africa/Addis_Ababa'),
        firstDueDate: currentDateInTimeZone('Africa/Addis_Ababa'),
      ),
    );
    final memberRepository = MemberRepository(database);
    for (var index = 0; index < 2; index++) {
      await memberRepository.createMember(
        group.id,
        SaveMemberInput(
          fullName: 'Payout UI Member $index',
          phone: '091234570$index',
          joinedDate: DateTime.now(),
        ),
      );
    }
    final contributions = ContributionRepository(database);
    await contributions.activateGroup(group.id);
    final firstPeriod = (await contributions.getPeriods(group.id)).first;
    final obligations =
        await (database.select(database.obligations)..where(
              (item) =>
                  item.groupId.equals(group.id) &
                  item.periodId.equals(firstPeriod.id),
            ))
            .get();
    for (final obligation in obligations) {
      await contributions.recordPayment(
        group.id,
        obligation.id,
        RecordPaymentInput(
          amountMinor: obligation.expectedAmountMinor,
          paymentDate: currentDateInTimeZone('Africa/Addis_Ababa'),
          method: 'cash',
          operationId: 'payout-ui-payment-${obligation.id}',
        ),
      );
    }

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const EqubApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('navigation-menu-button')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Payouts').last);
    await tester.pumpAndSettle();

    expect(find.text('Payout UI Group'), findsOneWidget);
    await tester.tap(find.text('Arrange payout order'));
    await tester.pumpAndSettle();
    expect(
      find.text('Drag members to set their payout order.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Confirm payout order'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm order'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Ready to record'), findsOneWidget);
    await tester.tap(find.text('Record payout'));
    await tester.pumpAndSettle();
    expect(find.text('Recipient: Payout UI Member 0'), findsOneWidget);
    expect(find.textContaining('Payout amount: ETB'), findsOneWidget);

    await tester.tap(find.text('Review payout'));
    await tester.pumpAndSettle();
    expect(find.text('Confirm payout'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Record payout'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Paid out'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });
}
