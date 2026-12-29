import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_buttons.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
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
                              : 'Private guest session',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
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
                          'Language, privacy, and account options.',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded),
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
