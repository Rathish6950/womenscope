import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/widgets/womenscope_logo.dart';
import '../core/widgets/ws_adaptive_scaffold.dart';
import 'router.dart';

/// Shared adaptive shell hosting the 5 primary WomenScope sections
/// while preserving each tab's state via [StatefulNavigationShell].
class MainNavigationShell extends StatelessWidget {
  const MainNavigationShell({
    super.key,
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  static const List<WsNavDestination> _destinations = [
    WsNavDestination(
      label: 'Home',
      icon: Icons.home_outlined,
      selectedIcon: Icons.home_rounded,
      semanticLabel: 'Home dashboard',
    ),
    WsNavDestination(
      label: 'Explore',
      icon: Icons.explore_outlined,
      selectedIcon: Icons.explore_rounded,
      semanticLabel: 'Explore legal topics',
    ),
    WsNavDestination(
      label: 'Learn',
      icon: Icons.menu_book_outlined,
      selectedIcon: Icons.menu_book_rounded,
      semanticLabel: 'Learn with guided modules',
    ),
    WsNavDestination(
      label: 'Saved',
      icon: Icons.bookmark_border_rounded,
      selectedIcon: Icons.bookmark_rounded,
      semanticLabel: 'Saved bookmarks and resources',
    ),
    WsNavDestination(
      label: 'Profile',
      icon: Icons.person_outline_rounded,
      selectedIcon: Icons.person_rounded,
      semanticLabel: 'Profile and settings',
    ),
  ];

  void _onDestinationSelected(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isOnHome = navigationShell.currentIndex == 0;

    return PopScope(
      canPop: isOnHome,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && !isOnHome) {
          navigationShell.goBranch(0);
        }
      },
      child: WsAdaptiveScaffold(
        appBar: AppBar(
          title: const WomenScopeLogo(size: 34),
          actions: [
            IconButton(
              tooltip: 'Search',
              icon: const Icon(Icons.search_rounded),
              onPressed: () => context.push(AppRoutes.search),
            ),
            IconButton(
              tooltip: 'Settings',
              icon: const Icon(Icons.settings_outlined),
              onPressed: () => context.push(AppRoutes.settings),
            ),
          ],
        ),
        destinations: _destinations,
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: _onDestinationSelected,
        body: navigationShell,
      ),
    );
  }
}
