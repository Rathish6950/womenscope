import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../app/router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_buttons.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../learning_centre/data/learning_paths_data.dart';
import '../../../learning_centre/presentation/providers/learning_progress_provider.dart';
import '../../../saved/presentation/providers/bookmarks_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  Future<void> _confirmDeleteData(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Local & Account Data?'),
        content: const Text(
          'This will clear your saved bookmarks, learning progress, and session from this device. You can continue using WomenScope in Guest Mode anytime.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: AppColors.white,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete Data'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    await ref.read(authProvider.notifier).signOut();
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Local data cleared.')),
      );
      context.go(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final bookmarks = ref.watch(bookmarksProvider);
    final progress = ref.watch(learningProgressProvider);
    final totalLessons = LearningPathsData.lessons.length;
    final theme = Theme.of(context);

    return SingleChildScrollView(
      child: WsResponsiveContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Profile', style: theme.textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.lg),
            WsCard(
              child: Row(
                children: [
                  const WsIconBadge(
                    icon: Icons.person_outline_rounded,
                    size: 56,
                    iconSize: 28,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          authState.isAuthenticated
                              ? (authState.user?.name ?? 'Member')
                              : 'Guest User',
                          style: theme.textTheme.titleLarge,
                        ),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(
                          authState.isAuthenticated
                              ? (authState.user?.email ?? '')
                              : 'Using core public features privately without a profile.',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: WsCard(
                    onTap: () => context.go(AppRoutes.saved),
                    child: Column(
                      children: [
                        const WsIconBadge(icon: Icons.bookmark_outline_rounded),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          '${bookmarks.length}',
                          style: theme.textTheme.headlineSmall,
                        ),
                        Text('Saved Items', style: theme.textTheme.bodyMedium),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: WsCard(
                    onTap: () => context.go(AppRoutes.learn),
                    child: Column(
                      children: [
                        const WsIconBadge(icon: Icons.school_outlined),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          '${progress.completedLessonIds.length}/$totalLessons',
                          style: theme.textTheme.headlineSmall,
                        ),
                        Text('Lessons Done', style: theme.textTheme.bodyMedium),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            WsCard(
              onTap: () => context.push(AppRoutes.settings),
              child: Row(
                children: [
                  const WsIconBadge(icon: Icons.settings_outlined),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Settings', style: theme.textTheme.titleMedium),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(
                          'Language, theme, text size, and notifications.',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            WsCard(
              onTap: () => _confirmDeleteData(context, ref),
              child: Row(
                children: [
                  WsIconBadge(
                    icon: Icons.delete_outline_rounded,
                    iconColor: AppColors.error,
                    backgroundColor: AppColors.error.withValues(alpha: 0.1),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Manage / Delete My Data',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: AppColors.error,
                          ),
                        ),
                        Text(
                          'Clear saved bookmarks, progress, and session.',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            if (authState.isAuthenticated)
              WsSecondaryButton(
                label: 'Sign Out',
                icon: Icons.logout_rounded,
                onPressed: () async {
                  await ref.read(authProvider.notifier).signOut();
                  if (context.mounted) {
                    context.go(AppRoutes.login);
                  }
                },
              )
            else
              WsPrimaryButton(
                label: 'Sign In / Create Account',
                icon: Icons.login_rounded,
                onPressed: () => context.go(AppRoutes.login),
              ),
          ],
        ),
      ),
    );
  }
}
