import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../core/localization/app_locale.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_buttons.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedLanguage = ref.watch(appLocaleProvider);
    final authState = ref.watch(authProvider);
    final strings = AppStrings(selectedLanguage);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(strings.settingsTitle),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: WsResponsiveContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                WsCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const WsIconBadge(icon: Icons.person_outline_rounded),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  authState.isAuthenticated
                                      ? (authState.user?.name ?? 'Member')
                                      : 'Guest Mode',
                                  style: theme.textTheme.titleMedium,
                                ),
                                const SizedBox(height: AppSpacing.xxs),
                                Text(
                                  authState.isAuthenticated
                                      ? (authState.user?.email ?? '')
                                      : 'Browsing public legal information privately.',
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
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
                const SizedBox(height: AppSpacing.md),
                WsCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const WsIconBadge(icon: Icons.language_rounded),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  strings.languageLabel,
                                  style: theme.textTheme.titleMedium,
                                ),
                                const SizedBox(height: AppSpacing.xxs),
                                Text(
                                  strings.languageSubtitle,
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      ...AppLanguage.values.map(
                        (language) => RadioListTile<AppLanguage>(
                          value: language,
                          groupValue: selectedLanguage,
                          contentPadding: EdgeInsets.zero,
                          title: Text(language.nativeLabel),
                          subtitle: Text(language.englishLabel),
                          onChanged: (value) {
                            if (value == null) return;
                            ref
                                .read(appLocaleProvider.notifier)
                                .setLanguage(value);
                          },
                        ),
                      ),
                    ],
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
