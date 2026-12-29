import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';
import '../../data/indian_laws_data.dart';

class IndianLawsScreen extends StatelessWidget {
  const IndianLawsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Indian Laws & Provisions'),
      ),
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
                      const WsIconBadge(icon: Icons.verified_outlined),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Text(
                          'Covers the Constitution, PWDVA 2005, POSH Act 2013, BNS 2023 (replacing IPC), and BNSS 2023 (replacing CrPC). For legal awareness only.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                ...IndianLawsData.laws.map(
                  (law) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: WsCard(
                      padding: EdgeInsets.zero,
                      child: ExpansionTile(
                        tilePadding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.xs,
                        ),
                        childrenPadding: const EdgeInsets.fromLTRB(
                          AppSpacing.md,
                          0,
                          AppSpacing.md,
                          AppSpacing.md,
                        ),
                        leading: const WsIconBadge(
                          icon: Icons.gavel_rounded,
                          size: 40,
                          iconSize: 20,
                        ),
                        title: Text(
                          law.shortName,
                          style: theme.textTheme.titleMedium,
                        ),
                        subtitle: Text(
                          law.yearAndStatus,
                          style: theme.textTheme.bodyMedium,
                        ),
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              law.name,
                              style: theme.textTheme.labelLarge,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xxs),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              law.overview,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          ...law.provisions.map(
                            (p) => Padding(
                              padding: const EdgeInsets.only(
                                bottom: AppSpacing.xs,
                              ),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(AppSpacing.sm),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.secondaryContainer
                                      .withValues(alpha: 0.55),
                                  borderRadius: BorderRadius.circular(
                                    AppSpacing.radiusMd,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${p.section} — ${p.title}',
                                      style: theme.textTheme.labelLarge,
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      p.summary,
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xxs),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Official Source: ${law.sourceLabel} (${law.sourceUrl})',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.primary,
                              ),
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
