import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';
import '../../../articles/data/legal_articles_data.dart';
import '../../../articles/presentation/screens/legal_article_detail_screen.dart';
import '../../../guidance/presentation/screens/practical_guidance_screen.dart';
import '../../../learning_centre/presentation/screens/learning_centre_screen.dart';
import '../../../quizzes/presentation/screens/quiz_screen.dart';
import '../../../scenarios/presentation/screens/scenarios_screen.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      child: WsResponsiveContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Learn', style: theme.textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.xxs),
            Text(
              'Plain-language guides, scenarios, lessons, and quizzes.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.lg),
            _LearnEntryCard(
              icon: Icons.school_rounded,
              title: 'Structured Learning Centre',
              subtitle: 'Beginner, Intermediate & Advanced lessons with progress.',
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const LearningCentreScreen(),
                ),
              ),
            ),
            _LearnEntryCard(
              icon: Icons.quiz_outlined,
              title: 'Quizzes & Knowledge Checks',
              subtitle: 'Multiple-choice questions with instant explanations.',
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const QuizScreen(),
                ),
              ),
            ),
            _LearnEntryCard(
              icon: Icons.checklist_rounded,
              title: 'Practical Legal Guidance',
              subtitle: 'Step-by-step: documenting, reporting, and finding legal aid.',
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const PracticalGuidanceScreen(),
                ),
              ),
            ),
            _LearnEntryCard(
              icon: Icons.people_outline_rounded,
              title: 'Real-Life Situations',
              subtitle: 'Non-judgmental scenarios with rights and safe next steps.',
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const ScenariosScreen(),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text('Plain-Language Articles', style: theme.textTheme.titleLarge),
            const SizedBox(height: AppSpacing.sm),
            ...LegalArticlesData.articles.map(
              (article) => _LearnEntryCard(
                icon: Icons.menu_book_rounded,
                title: article.title,
                subtitle: '${article.category} • ${article.readTime}',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        LegalArticleDetailScreen(article: article),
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

class _LearnEntryCard extends StatelessWidget {
  const _LearnEntryCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: WsCard(
        onTap: onTap,
        child: Row(
          children: [
            WsIconBadge(icon: icon),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: theme.textTheme.titleMedium),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(subtitle, style: theme.textTheme.bodyMedium),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded),
          ],
        ),
      ),
    );
  }
}
