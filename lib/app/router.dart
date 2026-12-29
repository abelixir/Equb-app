import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../l10n/app_localizations.dart';
import '../features/profile/profile_screen.dart';

const _tabs = [
  (path: '/', icon: Icons.home_outlined),
  (path: '/groups', icon: Icons.groups_outlined),
  (path: '/contributions', icon: Icons.payments_outlined),
  (path: '/payouts', icon: Icons.autorenew),
  (path: '/profile', icon: Icons.person_outline),
];

String _tabLabel(AppLocalizations localizations, int index) => switch (index) {
  0 => localizations.home,
  1 => localizations.groups,
  2 => localizations.contributions,
  3 => localizations.payouts,
  4 => localizations.profile,
  _ => throw RangeError.index(index, _tabs),
};

final router = GoRouter(
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) {
        final localizations = AppLocalizations.of(context);
        return Scaffold(
          body: shell,
          bottomNavigationBar: NavigationBar(
            selectedIndex: shell.currentIndex,
            onDestinationSelected: (index) => shell.goBranch(
              index,
              initialLocation: index == shell.currentIndex,
            ),
            destinations: [
              for (var index = 0; index < _tabs.length; index++)
                NavigationDestination(
                  icon: Icon(_tabs[index].icon),
                  label: _tabLabel(localizations, index),
                ),
            ],
          ),
        );
      },
      branches: [
        for (var index = 0; index < _tabs.length; index++)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: _tabs[index].path,
                builder: (context, state) => index == 4
                    ? const ProfileScreen()
                    : _ComingSoonScreen(sectionIndex: index),
              ),
            ],
          ),
      ],
    ),
  ],
);

class _ComingSoonScreen extends StatelessWidget {
  const _ComingSoonScreen({required this.sectionIndex});

  final int sectionIndex;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final section = _tabLabel(localizations, sectionIndex);
    return Scaffold(
      appBar: AppBar(title: Text(section)),
      body: Center(child: Text(localizations.comingSoon(section))),
    );
  }
}
