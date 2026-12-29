import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      child: WsResponsiveContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Saved', style: theme.textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.xxs),
            Text(
              'Your bookmarked guides and resources appear here.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.xl),
            WsCard(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                children: [
                  const WsIconBadge(
                    icon: Icons.bookmark_border_rounded,
                    size: 64,
                    iconSize: 32,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'No saved items yet',
                    style: theme.textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Tap the bookmark icon on any guide to save it for quick offline access.',
                    style: theme.textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
