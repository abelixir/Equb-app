import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/groups/create_group_screen.dart';
import '../features/groups/group_detail_screen.dart';
import '../features/groups/group_list_screen.dart';
import '../features/contributions/contributions_screen.dart';
import '../features/contributions/obligation_detail_screen.dart';
import '../features/contributions/record_payment_screen.dart';
import '../features/members/member_form_screen.dart';
import '../features/members/member_list_screen.dart';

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
      builder: (context, state, shell) => Scaffold(
        body: shell,
        bottomNavigationBar: NavigationBar(
          selectedIndex: shell.currentIndex,
          onDestinationSelected: (index) => shell.goBranch(
            index,
            initialLocation: index == shell.currentIndex,
          ),
          destinations: [
            for (final tab in _tabs)
              NavigationDestination(icon: Icon(tab.icon), label: tab.label),
          ],
        ),
      ),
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
                    : Scaffold(
                        appBar: AppBar(title: Text(tab.label)),
                        body: Center(child: Text('${tab.label} coming soon')),
                      ),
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
