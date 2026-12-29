import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  static const List<_TopicCategory> _categories = [
    _TopicCategory(Icons.work_outline_rounded, 'Workplace'),
    _TopicCategory(Icons.family_restroom_rounded, 'Family'),
    _TopicCategory(Icons.shield_outlined, 'Safety'),
    _TopicCategory(Icons.home_work_outlined, 'Property'),
    _TopicCategory(Icons.devices_rounded, 'Digital'),
    _TopicCategory(Icons.local_hospital_outlined, 'Health'),
  ];

  static const List<_FeaturedRight> _featuredRights = [
    _FeaturedRight(
      icon: Icons.balance_rounded,
      title: 'Equal Pay & Workplace Dignity',
      subtitle: 'Protection against discrimination and harassment at work.',
      tag: 'Workplace',
    ),
    _TopicRightItem.safety,
    _FeaturedRight(
      icon: Icons.gavel_rounded,
      title: 'Free Legal Aid Access',
      subtitle: 'Right to free legal representation through Legal Services.',
      tag: 'Support',
    ),
  ];

  static const List<_RecentItem> _recentContent = [
    _RecentItem(
      title: 'How to File a Workplace Complaint',
      meta: '5 min read • Updated recently',
      icon: Icons.article_outlined,
    ),
    _RecentItem(
      title: 'Understanding Cyber Safety Laws',
      meta: '4 min read • Digital Rights',
      icon: Icons.security_rounded,
    ),
    _RecentItem(
      title: 'Emergency Helpline Directory',
      meta: 'Quick Reference • Offline ready',
      icon: Icons.support_agent_rounded,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showEmergencySheet(BuildContext context) {
    final theme = Theme.of(context);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Emergency Support',
                style: theme.textTheme.headlineSmall,
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                'Immediate, confidential helplines available 24/7.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.md),
              const _HelplineTile(
                number: '181',
                label: 'Women Helpline',
                description: '24/7 support, shelter, and legal guidance',
              ),
              const SizedBox(height: AppSpacing.xs),
              const _HelplineTile(
                number: '112',
                label: 'National Emergency',
                description: 'Police, ambulance, and urgent rescue',
              ),
              const SizedBox(height: AppSpacing.xs),
              const _HelplineTile(
                number: '1930',
                label: 'Cyber Crime Helpline',
                description: 'Report online harassment or fraud',
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final theme = Theme.of(context);
    final columns = Responsive.gridColumnCount(context);

    final greetingName = authState.isAuthenticated && authState.user != null
        ? authState.user!.name
        : 'Welcome';

    final normalizedQuery = _query.trim().toLowerCase();
    final filteredRights = normalizedQuery.isEmpty
        ? _featuredRights
        : _featuredRights
            .where(
              (r) =>
                  r.title.toLowerCase().contains(normalizedQuery) ||
                  r.subtitle.toLowerCase().contains(normalizedQuery) ||
                  r.tag.toLowerCase().contains(normalizedQuery),
            )
            .toList();

    return SingleChildScrollView(
      child: WsResponsiveContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Welcome Banner
            Semantics(
              header: true,
              child: WsCard(
                gradient: AppColors.brandGradient,
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      authState.isAuthenticated
                          ? 'Hello, $greetingName'
                          : 'Welcome to WomenScope',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: AppColors.white,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      'Know Your Rights. Understand Your Power.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.lavenderSoft,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // Search Bar
            SearchBar(
              controller: _searchController,
              hintText: 'Search rights, laws, or topics...',
              leading: const Icon(Icons.search_rounded),
              trailing: _query.isNotEmpty
                  ? [
                      IconButton(
                        tooltip: 'Clear search',
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                      ),
                    ]
                  : null,
              elevation: const WidgetStatePropertyAll(0),
              onChanged: (value) => setState(() => _query = value),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Quick Actions
            Text('Quick Access', style: theme.textTheme.titleLarge),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: _QuickActionTile(
                    icon: Icons.emergency_outlined,
                    label: 'Emergency',
                    color: AppColors.error,
                    onTap: () => context.push(AppRoutes.emergency),
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: _QuickActionTile(
                    icon: Icons.bookmark_outline_rounded,
                    label: 'Saved',
                    onTap: () => context.go(AppRoutes.saved),
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: _QuickActionTile(
                    icon: Icons.school_outlined,
                    label: 'Progress',
                    onTap: () => context.go(AppRoutes.learn),
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: _QuickActionTile(
                    icon: Icons.gavel_rounded,
                    label: 'Resources',
                    onTap: () => context.push(AppRoutes.resources),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),

            // Learning Progress
            WsCard(
              onTap: () => context.go(AppRoutes.learn),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const WsIconBadge(icon: Icons.trending_up_rounded),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Learning Progress',
                              style: theme.textTheme.titleMedium,
                            ),
                            Text(
                              '1 of 4 starter modules completed',
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '25%',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                    child: LinearProgressIndicator(
                      value: 0.25,
                      minHeight: 8,
                      backgroundColor: AppColors.lavenderSoft.withValues(alpha: 0.5),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Categories
            Text('Legal Topic Categories', style: theme.textTheme.titleLarge),
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.xs),
                itemBuilder: (context, index) {
                  final category = _categories[index];
                  return ActionChip(
                    avatar: Icon(
                      category.icon,
                      size: AppSpacing.iconSm,
                      color: theme.colorScheme.primary,
                    ),
                    label: Text(category.label),
                    onPressed: () => context.go(AppRoutes.explore),
                  );
                },
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Featured Rights
            Text('Featured Rights', style: theme.textTheme.titleLarge),
            const SizedBox(height: AppSpacing.sm),
            if (filteredRights.isEmpty)
              WsCard(
                child: Text(
                  'No featured rights match "$_query".',
                  style: theme.textTheme.bodyMedium,
                ),
              )
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredRights.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: AppSpacing.sm,
                  mainAxisSpacing: AppSpacing.sm,
                  mainAxisExtent: 112,
                ),
                itemBuilder: (context, index) {
                  final item = filteredRights[index];
                  return WsCard(
                    onTap: () => context.go(AppRoutes.explore),
                    child: Row(
                      children: [
                        WsIconBadge(icon: item.icon),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                style: theme.textTheme.titleMedium,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: AppSpacing.xxs),
                              Text(
                                item.subtitle,
                                style: theme.textTheme.bodyMedium,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            const SizedBox(height: AppSpacing.lg),

            // Recent Content
            Text('Recent Content', style: theme.textTheme.titleLarge),
            const SizedBox(height: AppSpacing.sm),
            ..._recentContent.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                child: WsCard(
                  onTap: () => context.go(AppRoutes.learn),
                  child: Row(
                    children: [
                      WsIconBadge(icon: item.icon),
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
                              item.meta,
                              style: theme.textTheme.bodyMedium,
                            ),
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

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = color ?? theme.colorScheme.primary;

    return WsCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: AppSpacing.sm,
      ),
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, color: accent, size: AppSpacing.iconMd),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _HelplineTile extends StatelessWidget {
  const _HelplineTile({
    required this.number,
    required this.label,
    required this.description,
  });

  final String number;
  final String label;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return WsCard(
      child: Row(
        children: [
          WsIconBadge(
            icon: Icons.phone_in_talk_rounded,
            iconColor: AppColors.error,
            backgroundColor: AppColors.error.withValues(alpha: 0.1),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: theme.textTheme.titleMedium),
                Text(description, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
          Text(
            number,
            style: theme.textTheme.titleLarge?.copyWith(
              color: AppColors.error,
            ),
          ),
        ],
      ),
    );
  }
}

class _TopicCategory {
  const _TopicCategory(this.icon, this.label);
  final IconData icon;
  final String label;
}

class _FeaturedRight {
  const _FeaturedRight({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.tag,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String tag;
}

class _TopicRightItem {
  static const _FeaturedRight safety = _FeaturedRight(
    icon: Icons.shield_outlined,
    title: 'Protection from Domestic Violence',
    subtitle: 'Legal remedies, shelter, and emergency protection orders.',
    tag: 'Safety',
  );
}

class _RecentItem {
  const _RecentItem({
    required this.title,
    required this.meta,
    required this.icon,
  });

  final String title;
  final String meta;
  final IconData icon;
}
