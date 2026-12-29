import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  static const List<(IconData, String, String)> _sections = [
    (
      Icons.person_off_outlined,
      'No Account Required',
      'You can browse all public legal rights, laws, guides, and helplines in Guest Mode without sharing your name, phone number, or email.',
    ),
    (
      Icons.shield_outlined,
      'No Unnecessary Incident Data',
      'WomenScope does not ask for or store personal incident descriptions, photos, or sensitive case details on remote servers.',
    ),
    (
      Icons.lock_outline_rounded,
      'Safe Local Storage & Security',
      'Preferences, bookmarks, and learning progress are stored locally on your device. Account session tokens use encrypted secure storage.',
    ),
    (
      Icons.https_outlined,
      'Secure Connections Only',
      'External links point only to official HTTPS government and legal-aid portals.',
    ),
    (
      Icons.tune_rounded,
      'Minimum Permissions',
      'Only basic network permissions are declared for optional updates. Notifications and camera remain optional and require your permission.',
    ),
    (
      Icons.delete_outline_rounded,
      'You Control Your Data',
      'You can clear all saved bookmarks, progress, and session data anytime from Profile → Manage / Delete My Data.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Privacy Policy & Security')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: WsResponsiveContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                WsCard(
                  gradient: AppColors.brandGradient,
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Your Privacy Comes First',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xxs),
                      Text(
                        'Effective Date: December 2026',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: AppColors.lavenderSoft,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                ..._sections.map(
                  (s) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: WsCard(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          WsIconBadge(icon: s.$1),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(s.$2, style: theme.textTheme.titleMedium),
                                const SizedBox(height: AppSpacing.xxs),
                                Text(s.$3, style: theme.textTheme.bodyMedium),
                              ],
                            ),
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
