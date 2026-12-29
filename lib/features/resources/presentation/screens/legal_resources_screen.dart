import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';
import '../../data/legal_resources_data.dart';

class LegalResourcesScreen extends StatelessWidget {
  const LegalResourcesScreen({super.key});

  void _copyUrl(BuildContext context, LegalResource resource) {
    Clipboard.setData(ClipboardData(text: resource.url));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Official link copied: ${resource.url}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Legal Resources & Documents')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: WsResponsiveContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                WsCard(
                  gradient: AppColors.softLavenderGradient,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const WsIconBadge(icon: Icons.verified_user_outlined),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Text(
                          'Every link below points to a trusted official Indian government or legal-aid portal. No unverified third-party downloads are hosted.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                ...LegalResourcesData.resources.map(
                  (resource) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: WsCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const WsIconBadge(icon: Icons.description_outlined),
                              const SizedBox(width: AppSpacing.md),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      resource.title,
                                      style: theme.textTheme.titleMedium,
                                    ),
                                    Text(
                                      '${resource.category} • ${resource.lastVerified}',
                                      style: theme.textTheme.labelSmall?.copyWith(
                                        color: theme.colorScheme.primary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            resource.description,
                            style: theme.textTheme.bodyMedium,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            resource.url,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.primary,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          OutlinedButton.icon(
                            onPressed: () => _copyUrl(context, resource),
                            icon: const Icon(Icons.link_rounded, size: 18),
                            label: const Text('Copy Official Link'),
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
