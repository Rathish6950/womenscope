import 'package:flutter/material.dart';

import '../responsive/responsive.dart';

class WsNavDestination {
  const WsNavDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.semanticLabel,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final String semanticLabel;
}

/// Adaptive Material 3 scaffold:
/// - Bottom [NavigationBar] on compact phones (easy one-handed reach)
/// - Side [NavigationRail] on tablets & wide landscape screens
class WsAdaptiveScaffold extends StatelessWidget {
  const WsAdaptiveScaffold({
    super.key,
    required this.appBar,
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.body,
  });

  final PreferredSizeWidget appBar;
  final List<WsNavDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    final isCompact = Responsive.isCompact(context);
    final isExpanded =
        Responsive.sizeClassOf(context) == WindowSizeClass.expanded;

    if (isCompact) {
      return Scaffold(
        appBar: appBar,
        body: SafeArea(child: body),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selectedIndex,
          onDestinationSelected: onDestinationSelected,
          destinations: destinations
              .map(
                (d) => NavigationDestination(
                  icon: Icon(d.icon, semanticLabel: d.semanticLabel),
                  selectedIcon:
                      Icon(d.selectedIcon, semanticLabel: d.semanticLabel),
                  label: d.label,
                  tooltip: d.semanticLabel,
                ),
              )
              .toList(),
        ),
      );
    }

    return Scaffold(
      appBar: appBar,
      body: SafeArea(
        child: Row(
          children: [
            NavigationRail(
              selectedIndex: selectedIndex,
              onDestinationSelected: onDestinationSelected,
              extended: isExpanded,
              labelType: isExpanded
                  ? NavigationRailLabelType.none
                  : NavigationRailLabelType.all,
              destinations: destinations
                  .map(
                    (d) => NavigationRailDestination(
                      icon: Icon(d.icon, semanticLabel: d.semanticLabel),
                      selectedIcon:
                          Icon(d.selectedIcon, semanticLabel: d.semanticLabel),
                      label: Text(d.label),
                    ),
                  )
                  .toList(),
            ),
            const VerticalDivider(width: 1),
            Expanded(child: body),
          ],
        ),
      ),
    );
  }
}
