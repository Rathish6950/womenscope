import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';
import '../../../articles/data/legal_articles_data.dart';
import '../../../articles/presentation/screens/legal_article_detail_screen.dart';
import '../../../indian_laws/data/indian_laws_data.dart';
import '../../../indian_laws/presentation/screens/indian_laws_screen.dart';
import '../../../legal_rights/data/legal_rights_data.dart';
import '../../../legal_rights/presentation/screens/legal_right_detail_screen.dart';
import '../../../scenarios/data/scenarios_data.dart';
import '../../../scenarios/presentation/screens/scenarios_screen.dart';

enum _SearchFilter { all, rights, laws, articles, scenarios }

class _SearchItem {
  const _SearchItem({
    required this.type,
    required this.title,
    required this.subtitle,
    required this.searchableText,
    required this.icon,
    required this.onTap,
  });

  final _SearchFilter type;
  final String title;
  final String subtitle;
  final String searchableText;
  final IconData icon;
  final void Function(BuildContext context) onTap;
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  static const String _recentPrefKey = 'womenscope_recent_searches';
  static const List<String> _suggestions = [
    'POSH',
    'Zero FIR',
    '181',
    'property',
    'cyber',
    'maintenance',
  ];

  final TextEditingController _controller = TextEditingController();
  _SearchFilter _filter = _SearchFilter.all;
  String _query = '';
  List<String> _recentSearches = [];

  late final List<_SearchItem> _allItems;

  @override
  void initState() {
    super.initState();
    _allItems = _buildIndex();
    _loadRecent();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<_SearchItem> _buildIndex() {
    final items = <_SearchItem>[];

    for (final c in LegalRightsData.categories) {
      items.add(
        _SearchItem(
          type: _SearchFilter.rights,
          title: c.title,
          subtitle: 'Legal Right • ${c.summary}',
          searchableText:
              '${c.title} ${c.tamilTitle} ${c.summary} ${c.keyPoints.join(' ')}'
                  .toLowerCase(),
          icon: c.icon,
          onTap: (ctx) => Navigator.of(ctx).push(
            MaterialPageRoute<void>(
              builder: (_) => LegalRightDetailScreen(category: c),
            ),
          ),
        ),
      );
    }

    for (final law in IndianLawsData.laws) {
      final sectionsText =
          law.provisions.map((p) => '${p.section} ${p.title} ${p.summary}').join(' ');
      items.add(
        _SearchItem(
          type: _SearchFilter.laws,
          title: law.shortName,
          subtitle: 'Law • ${law.yearAndStatus}',
          searchableText:
              '${law.name} ${law.shortName} ${law.overview} $sectionsText'
                  .toLowerCase(),
          icon: Icons.gavel_rounded,
          onTap: (ctx) => Navigator.of(ctx).push(
            MaterialPageRoute<void>(builder: (_) => const IndianLawsScreen()),
          ),
        ),
      );
    }

    for (final article in LegalArticlesData.articles) {
      final faqText =
          article.faqs.map((f) => '${f.question} ${f.answer}').join(' ');
      items.add(
        _SearchItem(
          type: _SearchFilter.articles,
          title: article.title,
          subtitle: 'Article • ${article.category} • ${article.readTime}',
          searchableText:
              '${article.title} ${article.category} ${article.appliesTo} ${article.dailyLifeMeaning} ${article.keyPoints.join(' ')} $faqText'
                  .toLowerCase(),
          icon: Icons.menu_book_rounded,
          onTap: (ctx) => Navigator.of(ctx).push(
            MaterialPageRoute<void>(
              builder: (_) => LegalArticleDetailScreen(article: article),
            ),
          ),
        ),
      );
    }

    for (final s in ScenariosData.scenarios) {
      items.add(
        _SearchItem(
          type: _SearchFilter.scenarios,
          title: s.title,
          subtitle: 'Scenario • ${s.category}',
          searchableText:
              '${s.title} ${s.category} ${s.situation} ${s.relevantRights.join(' ')} ${s.safeNextSteps.join(' ')} ${s.supportChannels.join(' ')}'
                  .toLowerCase(),
          icon: s.icon,
          onTap: (ctx) => Navigator.of(ctx).push(
            MaterialPageRoute<void>(builder: (_) => const ScenariosScreen()),
          ),
        ),
      );
    }

    return items;
  }

  Future<void> _loadRecent() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_recentPrefKey) ?? [];
    if (mounted) setState(() => _recentSearches = saved);
  }

  Future<void> _saveRecent(String term) async {
    final cleaned = term.trim();
    if (cleaned.isEmpty) return;
    final updated = [
      cleaned,
      ..._recentSearches.where((e) => e.toLowerCase() != cleaned.toLowerCase()),
    ].take(6).toList();
    setState(() => _recentSearches = updated);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_recentPrefKey, updated);
  }

  void _applyKeyword(String keyword) {
    _controller.text = keyword;
    _controller.selection = TextSelection.fromPosition(
      TextPosition(offset: keyword.length),
    );
    setState(() => _query = keyword);
    _saveRecent(keyword);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final normalized = _query.trim().toLowerCase();

    final results = _allItems.where((item) {
      final matchesFilter =
          _filter == _SearchFilter.all || item.type == _filter;
      final matchesQuery =
          normalized.isEmpty || item.searchableText.contains(normalized);
      return matchesFilter && matchesQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Search WomenScope')),
      body: SafeArea(
        child: WsResponsiveContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SearchBar(
                controller: _controller,
                autoFocus: true,
                hintText: 'Search rights, laws, sections, FAQs...',
                leading: const Icon(Icons.search_rounded),
                trailing: _query.isNotEmpty
                    ? [
                        IconButton(
                          tooltip: 'Clear search',
                          icon: const Icon(Icons.close_rounded),
                          onPressed: () {
                            _controller.clear();
                            setState(() => _query = '');
                          },
                        ),
                      ]
                    : null,
                elevation: const WidgetStatePropertyAll(0),
                onChanged: (value) => setState(() => _query = value),
                onSubmitted: _saveRecent,
              ),
              const SizedBox(height: AppSpacing.sm),
              SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: _SearchFilter.values.map((f) {
                    final label = switch (f) {
                      _SearchFilter.all => 'All',
                      _SearchFilter.rights => 'Rights',
                      _SearchFilter.laws => 'Laws',
                      _SearchFilter.articles => 'Articles',
                      _SearchFilter.scenarios => 'Scenarios',
                    };
                    return Padding(
                      padding: const EdgeInsets.only(right: AppSpacing.xs),
                      child: FilterChip(
                        label: Text(label),
                        selected: _filter == f,
                        onSelected: (_) => setState(() => _filter = f),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              if (normalized.isEmpty) ...[
                Text('Suggested Keywords', style: theme.textTheme.labelLarge),
                const SizedBox(height: AppSpacing.xs),
                Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: _suggestions
                      .map(
                        (s) => ActionChip(
                          label: Text(s),
                          onPressed: () => _applyKeyword(s),
                        ),
                      )
                      .toList(),
                ),
                if (_recentSearches.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.md),
                  Text('Recent Searches', style: theme.textTheme.labelLarge),
                  const SizedBox(height: AppSpacing.xs),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: _recentSearches
                        .map(
                          (r) => ActionChip(
                            avatar: const Icon(Icons.history_rounded, size: 16),
                            label: Text(r),
                            onPressed: () => _applyKeyword(r),
                          ),
                        )
                        .toList(),
                  ),
                ],
                const SizedBox(height: AppSpacing.md),
              ],
              Expanded(
                child: results.isEmpty
                    ? Center(
                        child: WsCard(
                          padding: const EdgeInsets.all(AppSpacing.xl),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const WsIconBadge(
                                icon: Icons.search_off_rounded,
                                size: 56,
                                iconSize: 28,
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Text(
                                'No results for "$_query"',
                                style: theme.textTheme.titleMedium,
                              ),
                              const SizedBox(height: AppSpacing.xxs),
                              Text(
                                'Try a shorter word like "POSH", "cyber", or "181".',
                                style: theme.textTheme.bodyMedium,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView.separated(
                        itemCount: results.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(height: AppSpacing.xs),
                        itemBuilder: (context, index) {
                          final item = results[index];
                          return WsCard(
                            onTap: () {
                              _saveRecent(_query);
                              item.onTap(context);
                            },
                            child: Row(
                              children: [
                                WsIconBadge(icon: item.icon),
                                const SizedBox(width: AppSpacing.md),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.title,
                                        style: theme.textTheme.titleMedium,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      Text(
                                        item.subtitle,
                                        style: theme.textTheme.bodyMedium,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(Icons.chevron_right_rounded),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
