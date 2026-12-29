import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../core/localization/app_locale.dart';
import '../../../../core/preferences/app_preferences_provider.dart';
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
    final prefs = ref.watch(appPreferencesProvider);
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
                // Language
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
                                Text(
                                  strings.languageSubtitle,
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xs),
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
                const SizedBox(height: AppSpacing.md),

                // Theme
                WsCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const WsIconBadge(icon: Icons.palette_outlined),
                          const SizedBox(width: AppSpacing.md),
                          Text('Appearance', style: theme.textTheme.titleMedium),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SegmentedButton<ThemeMode>(
                        segments: const [
                          ButtonSegment(
                            value: ThemeMode.system,
                            label: Text('System'),
                          ),
                          ButtonSegment(
                            value: ThemeMode.light,
                            label: Text('Light'),
                          ),
                          ButtonSegment(
                            value: ThemeMode.dark,
                            label: Text('Dark'),
                          ),
                        ],
                        selected: {prefs.themeMode},
                        onSelectionChanged: (modes) => ref
                            .read(appPreferencesProvider.notifier)
                            .setThemeMode(modes.first),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),

                // Text Size
                WsCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const WsIconBadge(icon: Icons.text_fields_rounded),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Text(
                              'Text Size (${(prefs.textScale * 100).round()}%)',
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                        ],
                      ),
                      Slider(
                        value: prefs.textScale,
                        min: 0.9,
                        max: 1.3,
                        divisions: 4,
                        label: '${(prefs.textScale * 100).round()}%',
                        onChanged: (value) => ref
                            .read(appPreferencesProvider.notifier)
                            .setTextScale(value),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),

                // Notifications
                WsCard(
                  child: SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    secondary:
                        const WsIconBadge(icon: Icons.notifications_outlined),
                    title: const Text('Helpful Reminders'),
                    subtitle: const Text(
                      'Receive occasional learning tips and official law update alerts.',
                    ),
                    value: prefs.notificationsEnabled,
                    onChanged: (enabled) => ref
                        .read(appPreferencesProvider.notifier)
                        .setNotificationsEnabled(enabled),
                  ),
                ),
                // Privacy Policy
                WsCard(
                  onTap: () => context.push(AppRoutes.privacy),
                  child: Row(
                    children: [
                      const WsIconBadge(icon: Icons.privacy_tip_outlined),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Privacy Policy & Security',
                              style: theme.textTheme.titleMedium,
                            ),
                            Text(
                              'How we protect your privacy and keep data minimal.',
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),

                if (authState.isAuthenticated)
                  WsSecondaryButton(
                    label: 'Sign Out',
                    icon: Icons.logout_rounded,
                    onPressed: () async {
                      await ref.read(authProvider.notifier).signOut();
                      if (context.mounted) context.go(AppRoutes.login);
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
        ),
      ),
    );
  }
}
