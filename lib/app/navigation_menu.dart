import 'package:flutter/material.dart';

final navigationScaffoldKey = GlobalKey<ScaffoldState>();

class NavigationMenuButton extends StatelessWidget {
  const NavigationMenuButton({super.key});

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.sizeOf(context).width >= 840) {
      return const SizedBox.shrink();
    }

    return IconButton(
      key: const ValueKey('navigation-menu-button'),
      tooltip: 'Open navigation menu',
      onPressed: () => navigationScaffoldKey.currentState?.openDrawer(),
      icon: const Icon(Icons.menu),
    );
  }
}
