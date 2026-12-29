import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';
import '../../data/legal_articles_data.dart';

class LegalArticleDetailScreen extends StatefulWidget {
  const LegalArticleDetailScreen({
    super.key,
    required this.article,
  });

  final LegalArticle article;

  @override
  State<LegalArticleDetailScreen> createState() =>
      _LegalArticleDetailScreenState();
}

class _LegalArticleDetailScreenState extends State<LegalArticleDetailScreen> {
  bool _isSaved = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final article = widget.article;

    return Scaffold(
      appBar: AppBar(
        title: Text(article.category),
        actions: [
          IconButton(
            tooltip: _isSaved ? 'Remove bookmark' : 'Save article',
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
                    _isSaved ? 'Article saved.' : 'Removed from Saved.',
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${article.category} • ${article.readTime}',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: AppColors.lavenderSoft,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        article.title,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),

                _SectionHeading('Who It Applies To'),
                WsCard(
                  child: Text(article.appliesTo, style: theme.textTheme.bodyLarge),
                ),
                const SizedBox(height: AppSpacing.md),

                _SectionHeading('What It Means in Daily Life'),
                WsCard(
                  child: Text(
                    article.dailyLifeMeaning,
                    style: theme.textTheme.bodyLarge,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),

                _SectionHeading('Everyday Examples'),
                ...article.examples.map(
                  (e) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                    child: WsCard(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.lightbulb_outline_rounded,
                            color: theme.colorScheme.primary,
                            size: AppSpacing.iconMd,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(e, style: theme.textTheme.bodyLarge),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),

                _SectionHeading('Key Points'),
                ...article.keyPoints.map(
                  (k) => Padding(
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
                            child: Text(k, style: theme.textTheme.bodyLarge),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),

                _SectionHeading('Related Legal Provisions'),
                WsCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: article.relatedProvisions
                        .map(
                          (p) => Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSpacing.xxs,
                            ),
                            child: Text(
                              '• $p',
                              style: theme.textTheme.bodyLarge,
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),

                _SectionHeading('Frequently Asked Questions'),
                ...article.faqs.map(
                  (faq) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                    child: WsCard(
                      padding: EdgeInsets.zero,
                      child: ExpansionTile(
                        title: Text(
                          faq.question,
                          style: theme.textTheme.titleMedium,
                        ),
                        childrenPadding: const EdgeInsets.fromLTRB(
                          AppSpacing.md,
                          0,
                          AppSpacing.md,
                          AppSpacing.md,
                        ),
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              faq.answer,
                              style: theme.textTheme.bodyMedium,
                            ),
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
                        icon: Icons.link_rounded,
                        size: 38,
                        iconSize: 20,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Authoritative Source',
                              style: theme.textTheme.labelLarge,
                            ),
                            Text(
                              '${article.sourceLabel}\n${article.sourceUrl}',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'This article is for awareness only and does not constitute formal legal advice.',
                  style: theme.textTheme.labelSmall,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleLarge,
      ),
    );
  }
}
