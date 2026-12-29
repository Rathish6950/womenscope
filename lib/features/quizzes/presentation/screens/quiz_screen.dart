import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_buttons.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';
import '../../data/quiz_data.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  QuizDifficulty? _selectedDifficulty;
  int _currentIndex = 0;
  final Map<String, int> _answers = {};
  bool _showResults = false;

  List<QuizQuestion> get _activeQuestions {
    if (_selectedDifficulty == null) return QuizData.questions;
    return QuizData.questions
        .where((q) => q.difficulty == _selectedDifficulty)
        .toList();
  }

  void _restart([QuizDifficulty? difficulty]) {
    setState(() {
      _selectedDifficulty = difficulty;
      _currentIndex = 0;
      _answers.clear();
      _showResults = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final questions = _activeQuestions;

    if (_showResults) {
      final score = questions
          .where((q) => _answers[q.id] == q.correctIndex)
          .length;

      return Scaffold(
        appBar: AppBar(title: const Text('Quiz Results')),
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
                      children: [
                        Text(
                          '$score / ${questions.length}',
                          style: theme.textTheme.displaySmall?.copyWith(
                            color: AppColors.white,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(
                          'Great job learning about your rights!',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: AppColors.lavenderSoft,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'For educational awareness only — not a legal assessment.',
                    style: theme.textTheme.labelSmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text('Review Answers', style: theme.textTheme.titleLarge),
                  const SizedBox(height: AppSpacing.xs),
                  ...questions.map((q) {
                    final chosen = _answers[q.id];
                    final correct = chosen == q.correctIndex;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: WsCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                WsIconBadge(
                                  icon: correct
                                      ? Icons.check_circle_rounded
                                      : Icons.info_outline_rounded,
                                  size: 36,
                                  iconSize: 20,
                                  iconColor: correct
                                      ? AppColors.success
                                      : AppColors.warning,
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: Text(
                                    q.question,
                                    style: theme.textTheme.titleMedium,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              'Correct answer: ${q.options[q.correctIndex]}',
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: AppColors.success,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              q.explanation,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: AppSpacing.md),
                  WsPrimaryButton(
                    label: 'Try Again',
                    icon: Icons.refresh_rounded,
                    onPressed: () => _restart(_selectedDifficulty),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final question = questions[_currentIndex];
    final selected = _answers[question.id];
    final isCorrect = selected == question.correctIndex;
    final isLast = _currentIndex == questions.length - 1;

    return Scaffold(
      appBar: AppBar(title: const Text('Quizzes & Knowledge Checks')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: WsResponsiveContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      FilterChip(
                        label: const Text('All'),
                        selected: _selectedDifficulty == null,
                        onSelected: (_) => _restart(null),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      ...QuizDifficulty.values.map(
                        (d) => Padding(
                          padding: const EdgeInsets.only(right: AppSpacing.xs),
                          child: FilterChip(
                            label: Text(QuizData.difficultyLabel(d)),
                            selected: _selectedDifficulty == d,
                            onSelected: (_) => _restart(d),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Question ${_currentIndex + 1} of ${questions.length} • ${QuizData.difficultyLabel(question.difficulty)}',
                  style: theme.textTheme.labelLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                WsCard(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        question.question,
                        style: theme.textTheme.titleLarge,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      ...List.generate(
                        question.options.length,
                        (i) => RadioListTile<int>(
                          value: i,
                          groupValue: selected,
                          contentPadding: EdgeInsets.zero,
                          title: Text(question.options[i]),
                          onChanged: (value) {
                            if (value == null) return;
                            setState(() => _answers[question.id] = value);
                          },
                        ),
                      ),
                      if (selected != null) ...[
                        const SizedBox(height: AppSpacing.sm),
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.sm),
                          decoration: BoxDecoration(
                            color: (isCorrect
                                    ? AppColors.success
                                    : AppColors.warning)
                                .withValues(alpha: 0.1),
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusMd),
                          ),
                          child: Text(
                            isCorrect
                                ? 'Correct! ${question.explanation}'
                                : 'Good try! ${question.explanation}',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: isCorrect
                                  ? AppColors.success
                                  : AppColors.warning,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                WsPrimaryButton(
                  label: isLast ? 'See Score & Review' : 'Next Question',
                  icon: isLast
                      ? Icons.assessment_outlined
                      : Icons.arrow_forward_rounded,
                  onPressed: selected == null
                      ? null
                      : () {
                          if (isLast) {
                            setState(() => _showResults = true);
                          } else {
                            setState(() => _currentIndex++);
                          }
                        },
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Quizzes are for education only, not legal assessment.',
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
