import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'navigation_menu.dart';
import '../features/groups/create_group_screen.dart';
import '../features/groups/group_detail_screen.dart';
import '../features/groups/group_list_screen.dart';
import '../features/home/home_screen.dart';
import '../features/contributions/contributions_screen.dart';
import '../features/contributions/obligation_detail_screen.dart';
import '../features/contributions/record_payment_screen.dart';
import '../features/members/member_form_screen.dart';
import '../features/members/member_list_screen.dart';
import '../features/payouts/payouts_screen.dart';
import '../features/payouts/record_payout_screen.dart';
import '../features/profile/profile_screen.dart';

const _tabs = [
  (path: '/', label: 'Home', icon: Icons.home_outlined),
  (path: '/groups', label: 'Groups', icon: Icons.groups_outlined),
  (
    path: '/contributions',
    label: 'Contributions',
    icon: Icons.payments_outlined,
  ),
  (path: '/payouts', label: 'Payouts', icon: Icons.autorenew),
  (path: '/profile', label: 'Profile', icon: Icons.person_outline),
];

final router = GoRouter(
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) {
        final isWide = MediaQuery.sizeOf(context).width >= 840;
        return PopScope(
          canPop: shell.currentIndex == 0,
          onPopInvokedWithResult: (didPop, result) {
            if (!didPop && shell.currentIndex != 0) {
              shell.goBranch(0, initialLocation: true);
            }
          },
          child: Scaffold(
            key: navigationScaffoldKey,
            drawer: isWide
                ? null
                : Drawer(
                    child: _NavigationItems(
                      selectedIndex: shell.currentIndex,
                      onSelected: (index) {
                        navigationScaffoldKey.currentState?.closeDrawer();
                        shell.goBranch(
                          index,
                          initialLocation: index == shell.currentIndex,
                        );
                      },
                    ),
                  ),
            body: isWide
                ? Row(
                    children: [
                      SizedBox(
                        width: 256,
                        child: _NavigationItems(
                          selectedIndex: shell.currentIndex,
                          onSelected: (index) => shell.goBranch(
                            index,
                            initialLocation: index == shell.currentIndex,
                          ),
                        ),
                      ),
                      const VerticalDivider(width: 1),
                      Expanded(child: shell),
                    ],
                  )
                : shell,
          ),
        );
      },
      branches: [
        for (final tab in _tabs)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: tab.path,
                builder: (context, state) => tab.path == '/groups'
                    ? const GroupListScreen()
                    : tab.path == '/contributions'
                    ? const ContributionsScreen()
                    : tab.path == '/payouts'
                    ? const PayoutsScreen()
                    : tab.path == '/'
                    ? const HomeScreen()
                    : tab.path == '/profile'
                    ? const ProfileScreen()
                    : Scaffold(
                        appBar: AppBar(
                          leading: const NavigationMenuButton(),
                          title: Text(tab.label),
                        ),
                        body: Center(child: Text('${tab.label} coming soon')),
                      ),
                routes: tab.path == '/payouts'
                    ? [
                        GoRoute(
                          path: ':groupId/:periodId/record',
                          builder: (context, state) => RecordPayoutScreen(
                            groupId: state.pathParameters['groupId']!,
                            periodId: state.pathParameters['periodId']!,
                          ),
                        ),
                      ]
                    : const [],
              ),
            ],
          ),
      ],
    ),
    GoRoute(
      path:
          '/groups/:id/contributions/:periodId/obligations/:obligationId/payment',
      builder: (context, state) => RecordPaymentScreen(
        groupId: state.pathParameters['id']!,
        periodId: state.pathParameters['periodId']!,
        obligationId: state.pathParameters['obligationId']!,
      ),
    ),
    GoRoute(
      path: '/groups/:id/contributions/:periodId/obligations/:obligationId',
      builder: (context, state) => ObligationDetailScreen(
        groupId: state.pathParameters['id']!,
        periodId: state.pathParameters['periodId']!,
        obligationId: state.pathParameters['obligationId']!,
      ),
    ),
    GoRoute(
      path: '/groups/new',
      builder: (context, state) => const CreateGroupScreen(),
    ),
    GoRoute(
      path: '/groups/:id/members',
      builder: (context, state) =>
          MemberListScreen(groupId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/groups/:id/members/new',
      builder: (context, state) =>
          MemberFormScreen(groupId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/groups/:id/members/:memberId/edit',
      builder: (context, state) => MemberFormScreen(
        groupId: state.pathParameters['id']!,
        memberId: state.pathParameters['memberId']!,
      ),
    ),
    GoRoute(
      path: '/groups/:id',
      builder: (context, state) =>
          GroupDetailScreen(groupId: state.pathParameters['id']!),
    ),
  ],
);

class _NavigationItems extends StatelessWidget {
  const _NavigationItems({
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surface,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 16, 20),
              child: Text('Equb', style: theme.textTheme.headlineSmall),
            ),
            for (var index = 0; index < _tabs.length; index++)
              ListTile(
                leading: Icon(_tabs[index].icon),
                title: Text(_tabs[index].label),
                selected: selectedIndex == index,
                selectedColor: theme.colorScheme.primary,
                selectedTileColor: theme.colorScheme.secondaryContainer,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 24),
                onTap: () => onSelected(index),
              ),
          ],
        ),
      ),
    );
  }
}
