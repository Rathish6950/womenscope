import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/localization/app_locale.dart';
import '../core/widgets/womenscope_logo.dart';
import '../core/widgets/ws_adaptive_scaffold.dart';
import 'router.dart';

/// Shared adaptive shell hosting the 5 primary WomenScope sections
/// with localized navigation labels and preserved tab state.
class MainNavigationShell extends ConsumerWidget {
  const MainNavigationShell({
    super.key,
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  void _onDestinationSelected(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final language = ref.watch(appLocaleProvider);
    final strings = AppStrings(language);
    final isOnHome = navigationShell.currentIndex == 0;

    final destinations = [
      WsNavDestination(
        label: strings.navHome,
        icon: Icons.home_outlined,
        selectedIcon: Icons.home_rounded,
        semanticLabel: strings.navHome,
      ),
      WsNavDestination(
        label: strings.navExplore,
        icon: Icons.explore_outlined,
        selectedIcon: Icons.explore_rounded,
        semanticLabel: strings.navExplore,
      ),
      WsNavDestination(
        label: strings.navLearn,
        icon: Icons.menu_book_outlined,
        selectedIcon: Icons.menu_book_rounded,
        semanticLabel: strings.navLearn,
      ),
      WsNavDestination(
        label: strings.navSaved,
        icon: Icons.bookmark_border_rounded,
        selectedIcon: Icons.bookmark_rounded,
        semanticLabel: strings.navSaved,
      ),
      WsNavDestination(
        label: strings.navProfile,
        icon: Icons.person_outline_rounded,
        selectedIcon: Icons.person_rounded,
        semanticLabel: strings.navProfile,
      ),
    ];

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
              tooltip: strings.search,
              icon: const Icon(Icons.search_rounded),
              onPressed: () => context.push(AppRoutes.search),
            ),
            IconButton(
              tooltip: strings.settingsTitle,
              icon: const Icon(Icons.settings_outlined),
              onPressed: () => context.push(AppRoutes.settings),
            ),
          ],
        ),
        destinations: destinations,
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: _onDestinationSelected,
        body: navigationShell,
      ),
    );
  }
}
