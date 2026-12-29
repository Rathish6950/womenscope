import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';
import '../../data/scenarios_data.dart';

class ScenariosScreen extends StatelessWidget {
  const ScenariosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Real-Life Situations'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: WsResponsiveContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                WsCard(
                  gradient: AppColors.softLavenderGradient,
                  child: Text(
                    'Every situation is different, and you deserve respectful, judgment-free information. Explore these examples to understand your rights and safe next steps.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                ...ScenariosData.scenarios.map(
                  (scenario) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: WsCard(
                      padding: EdgeInsets.zero,
                      child: ExpansionTile(
                        leading: WsIconBadge(
                          icon: scenario.icon,
                          size: 40,
                          iconSize: 20,
                        ),
                        title: Text(
                          scenario.title,
                          style: theme.textTheme.titleMedium,
                        ),
                        subtitle: Text(
                          scenario.category,
                          style: theme.textTheme.bodyMedium,
                        ),
                        childrenPadding: const EdgeInsets.fromLTRB(
                          AppSpacing.md,
                          0,
                          AppSpacing.md,
                          AppSpacing.md,
                        ),
                        children: [
                          _ScenarioSection(
                            label: 'The Situation',
                            child: Text(
                              scenario.situation,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onSurface,
                              ),
                            ),
                          ),
                          _ScenarioBulletList(
                            label: 'Relevant Rights',
                            items: scenario.relevantRights,
                          ),
                          _ScenarioBulletList(
                            label: 'Safe Next Steps',
                            items: scenario.safeNextSteps,
                          ),
                          _ScenarioBulletList(
                            label: 'Support Channels',
                            items: scenario.supportChannels,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ScenarioSection extends StatelessWidget {
  const _ScenarioSection({
    required this.label,
    required this.child,
  });

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            label,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.xxs),
          child,
        ],
      ),
    );
  }
}

class _ScenarioBulletList extends StatelessWidget {
  const _ScenarioBulletList({
    required this.label,
    required this.items,
  });

  final String label;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return _ScenarioSection(
      label: label,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items
            .map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  '• $item',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
