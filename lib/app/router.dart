import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

const _tabs = [
  (path: '/', label: 'Home', icon: Icons.home_outlined),
  (path: '/groups', label: 'Groups', icon: Icons.groups_outlined),
  (path: '/contributions', label: 'Contributions', icon: Icons.payments_outlined),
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
                builder: (context, state) => Scaffold(
                  appBar: AppBar(title: Text(tab.label)),
                  body: Center(child: Text('${tab.label} coming soon')),
                ),
              ),
            ],
          ),
      ],
    ),
  ],
);