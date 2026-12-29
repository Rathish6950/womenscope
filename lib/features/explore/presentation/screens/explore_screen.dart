import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const categories = [
      (Icons.gavel_rounded, 'Legal Rights', 'Workplace, family, and constitutional protections.'),
      (Icons.security_rounded, 'Safety Laws', 'Emergency rights and protective measures.'),
      (Icons.support_agent_rounded, 'Support Centers', 'Helplines and trusted legal aid resources.'),
    ];

    return SingleChildScrollView(
      child: WsResponsiveContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Explore', style: theme.textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.xxs),
            Text(
              'Browse legal topics and trusted support resources.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.lg),
            ...categories.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: WsCard(
                  onTap: () {},
                  child: Row(
                    children: [
                      WsIconBadge(icon: item.$1),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.$2, style: theme.textTheme.titleMedium),
                            const SizedBox(height: AppSpacing.xxs),
                            Text(item.$3, style: theme.textTheme.bodyMedium),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
