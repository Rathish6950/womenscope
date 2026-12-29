import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const modules = [
      (Icons.menu_book_rounded, 'Rights Basics', '5 min read • Beginner'),
      (Icons.work_outline_rounded, 'Workplace Protections', '6 min read • Essential'),
      (Icons.verified_user_outlined, 'Filing a Complaint Safely', '4 min read • Step-by-step'),
    ];

    return SingleChildScrollView(
      child: WsResponsiveContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Learn', style: theme.textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.xxs),
            Text(
              'Bite-sized guides written in clear, simple language.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.lg),
            ...modules.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: WsCard(
                  onTap: () {},
                  child: Row(
                    children: [
                      WsIconBadge(icon: item.$1),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.$2, style: theme.textTheme.titleMedium),
                            const SizedBox(height: AppSpacing.xxs),
                            Text(item.$3, style: theme.textTheme.bodyMedium),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded),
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
