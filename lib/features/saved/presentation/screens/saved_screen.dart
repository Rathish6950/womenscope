import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_buttons.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';
import '../providers/bookmarks_provider.dart';

class SavedScreen extends ConsumerWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookmarks = ref.watch(bookmarksProvider);
    final theme = Theme.of(context);

    return SingleChildScrollView(
      child: WsResponsiveContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Saved & Offline Access', style: theme.textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.xxs),
            Text(
              'Read bookmarked guides offline anytime.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.md),
            WsCard(
              gradient: AppColors.softLavenderGradient,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const WsIconBadge(
                    icon: Icons.offline_pin_outlined,
                    size: 40,
                    iconSize: 20,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      'Saved content is stored locally on your device. Last checked: Dec 2026. An internet connection is only needed to check for law updates or open official external websites.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            if (bookmarks.isEmpty)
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
                      'Tap the bookmark icon on any legal right, law, or article to save it here for offline reading.',
                      style: theme.textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    WsPrimaryButton(
                      label: 'Explore Legal Rights',
                      icon: Icons.explore_outlined,
                      onPressed: () => context.go(AppRoutes.explore),
                    ),
                  ],
                ),
              )
            else
              ...bookmarks.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                  child: WsCard(
                    child: Row(
                      children: [
                        const WsIconBadge(icon: Icons.bookmark_rounded),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                style: theme.textTheme.titleMedium,
                              ),
                              Text(
                                '${item.type} • ${item.subtitle}',
                                style: theme.textTheme.bodyMedium,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                'Saved locally • ${item.savedAt}',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: 'Remove bookmark',
                          icon: const Icon(Icons.delete_outline_rounded),
                          onPressed: () => ref
                              .read(bookmarksProvider.notifier)
                              .remove(item.id),
                        ),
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
