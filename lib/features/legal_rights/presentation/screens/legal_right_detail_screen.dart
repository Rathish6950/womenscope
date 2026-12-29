import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';
import '../../data/legal_rights_data.dart';

class LegalRightDetailScreen extends StatefulWidget {
  const LegalRightDetailScreen({
    super.key,
    required this.category,
  });

  final LegalRightCategory category;

  @override
  State<LegalRightDetailScreen> createState() => _LegalRightDetailScreenState();
}

class _LegalRightDetailScreenState extends State<LegalRightDetailScreen> {
  bool _isSaved = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final category = widget.category;

    return Scaffold(
      appBar: AppBar(
        title: Text(category.title),
        actions: [
          IconButton(
            tooltip: _isSaved ? 'Remove bookmark' : 'Save topic',
            icon: Icon(
              _isSaved
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_border_rounded,
            ),
            onPressed: () {
              setState(() => _isSaved = !_isSaved);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    _isSaved ? 'Saved for quick access.' : 'Removed from Saved.',
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: WsResponsiveContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                WsCard(
                  gradient: AppColors.brandGradient,
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Row(
                    children: [
                      WsIconBadge(
                        icon: category.icon,
                        size: 56,
                        iconSize: 28,
                        backgroundColor: AppColors.white.withValues(alpha: 0.2),
                        iconColor: AppColors.white,
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              category.title,
                              style: theme.textTheme.headlineSmall?.copyWith(
                                color: AppColors.white,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xxs),
                            Text(
                              category.tamilTitle,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: AppColors.lavenderSoft,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text('Simple Summary', style: theme.textTheme.titleLarge),
                const SizedBox(height: AppSpacing.xs),
                WsCard(
                  child: Text(
                    category.summary,
                    style: theme.textTheme.bodyLarge,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text('Key Protections', style: theme.textTheme.titleLarge),
                const SizedBox(height: AppSpacing.xs),
                ...category.keyPoints.map(
                  (point) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                    child: WsCard(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.check_circle_outline_rounded,
                            color: theme.colorScheme.primary,
                            size: AppSpacing.iconMd,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(point, style: theme.textTheme.bodyLarge),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                WsCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const WsIconBadge(
                        icon: Icons.info_outline_rounded,
                        size: 36,
                        iconSize: 20,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          'This summary is for legal awareness only and does not replace advice from a qualified lawyer.',
                          style: theme.textTheme.bodyMedium,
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
