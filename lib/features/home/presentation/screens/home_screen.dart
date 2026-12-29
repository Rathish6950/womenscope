import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../core/config/app_config.dart';
import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/womenscope_logo.dart';
import '../../../../core/widgets/ws_adaptive_scaffold.dart';
import '../../../../core/widgets/ws_buttons.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _selectedIndex = 0;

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
      semanticLabel: 'Explore features',
    ),
    WsNavDestination(
      label: 'Profile',
      icon: Icons.person_outline_rounded,
      selectedIcon: Icons.person_rounded,
      semanticLabel: 'Your profile and settings',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final config = ref.watch(appConfigProvider);
    final theme = Theme.of(context);
    final columns = Responsive.gridColumnCount(context);

    final cards = [
      _FeatureSummary(
        icon: Icons.palette_outlined,
        title: 'Lavender & Purple Identity',
        subtitle: 'Clear contrast for light and dark themes.',
      ),
      _FeatureSummary(
        icon: Icons.devices_outlined,
        title: 'Adaptive Layouts',
        subtitle: 'Optimized for phones, tablets, and landscape.',
      ),
      _FeatureSummary(
        icon: Icons.accessibility_new_rounded,
        title: 'Accessible by Design',
        subtitle: 'Large tap targets, clear labels, and font scaling.',
      ),
    ];

    return WsAdaptiveScaffold(
      appBar: AppBar(
        title: const WomenScopeLogo(size: 36),
        actions: [
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push(AppRoutes.settings),
          ),
        ],
      ),
      destinations: _destinations,
      selectedIndex: _selectedIndex,
      onDestinationSelected: (index) => setState(() => _selectedIndex = index),
      body: SingleChildScrollView(
        child: WsResponsiveContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                header: true,
                child: WsCard(
                  gradient: AppColors.brandGradient,
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome to ${config.appName}',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Simple, guided, and easy to read on every Android screen.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppColors.lavenderSoft,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: cards.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: AppSpacing.sm,
                  mainAxisSpacing: AppSpacing.sm,
                  mainAxisExtent: 108,
                ),
                itemBuilder: (context, index) {
                  final item = cards[index];
                  return Semantics(
                    container: true,
                    label: '${item.title}. ${item.subtitle}',
                    child: WsCard(
                      child: Row(
                        children: [
                          WsIconBadge(icon: item.icon),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  style: theme.textTheme.titleMedium,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: AppSpacing.xxs),
                                Text(
                                  item.subtitle,
                                  style: theme.textTheme.bodyMedium,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: AppSpacing.xl),
              WsPrimaryButton(
                label: 'Get Started',
                icon: Icons.arrow_forward_rounded,
                onPressed: () {},
              ),
              const SizedBox(height: AppSpacing.sm),
              WsSecondaryButton(
                label: 'Explore Features',
                icon: Icons.auto_awesome_outlined,
                onPressed: () => setState(() => _selectedIndex = 1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureSummary {
  const _FeatureSummary({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;
}
