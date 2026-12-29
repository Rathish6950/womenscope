import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_buttons.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_responsive_container.dart';
import '../../data/learning_paths_data.dart';
import '../providers/learning_progress_provider.dart';

class LessonDetailScreen extends ConsumerStatefulWidget {
  const LessonDetailScreen({
    super.key,
    required this.lesson,
  });

  final Lesson lesson;

  @override
  ConsumerState<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends ConsumerState<LessonDetailScreen> {
  int? _selectedOption;

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref
          .read(learningProgressProvider.notifier)
          .setLastLesson(widget.lesson.id),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lesson = widget.lesson;
    final progress = ref.watch(learningProgressProvider);
    final isCompleted = progress.completedLessonIds.contains(lesson.id);
    final isCorrect = _selectedOption == lesson.check.correctIndex;

    return Scaffold(
      appBar: AppBar(
        title: Text(LearningPathsData.levelLabel(lesson.level)),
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
                        '${LearningPathsData.levelLabel(lesson.level)} • ${lesson.duration}',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: AppColors.lavenderSoft,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        lesson.title,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text('Key Takeaway', style: theme.textTheme.titleLarge),
                const SizedBox(height: AppSpacing.xs),
                WsCard(
                  child: Text(lesson.summary, style: theme.textTheme.bodyLarge),
                ),
                const SizedBox(height: AppSpacing.md),
                Text('Example', style: theme.textTheme.titleLarge),
                const SizedBox(height: AppSpacing.xs),
                WsCard(
                  gradient: AppColors.softLavenderGradient,
                  child: Text(lesson.example, style: theme.textTheme.bodyLarge),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text('Quick Knowledge Check', style: theme.textTheme.titleLarge),
                const SizedBox(height: AppSpacing.xs),
                WsCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        lesson.check.question,
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      ...List.generate(lesson.check.options.length, (i) {
                        return RadioListTile<int>(
                          value: i,
                          groupValue: _selectedOption,
                          contentPadding: EdgeInsets.zero,
                          title: Text(lesson.check.options[i]),
                          onChanged: (v) => setState(() => _selectedOption = v),
                        );
                      }),
                      if (_selectedOption != null) ...[
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          isCorrect
                              ? 'Correct! ${lesson.check.explanation}'
                              : 'Not quite. ${lesson.check.explanation}',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: isCorrect
                                ? AppColors.success
                                : AppColors.warning,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                WsPrimaryButton(
                  label: isCompleted
                      ? 'Completed'
                      : 'Mark Lesson Complete',
                  icon: isCompleted
                      ? Icons.check_circle_rounded
                      : Icons.check_rounded,
                  onPressed: isCompleted
                      ? null
                      : () async {
                          await ref
                              .read(learningProgressProvider.notifier)
                              .markCompleted(lesson.id);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Lesson marked as complete!'),
                              ),
                            );
                          }
                        },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
