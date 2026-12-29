import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_buttons.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';
import '../../data/learning_paths_data.dart';
import '../providers/learning_progress_provider.dart';
import 'lesson_detail_screen.dart';

class LearningCentreScreen extends ConsumerWidget {
  const LearningCentreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(learningProgressProvider);
    final theme = Theme.of(context);
    final total = LearningPathsData.lessons.length;
    final done = progress.completedLessonIds.length;
    final ratio = total == 0 ? 0.0 : done / total;

    final resumeLesson = progress.lastLessonId != null
        ? LearningPathsData.lessons
            .where((l) => l.id == progress.lastLessonId)
            .firstOrNull
        : LearningPathsData.lessons.first;

    return Scaffold(
      appBar: AppBar(title: const Text('Learning Centre')),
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
                        'Your Progress: $done / $total Lessons',
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      ClipRRect(
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusFull),
                        child: LinearProgressIndicator(
                          value: ratio,
                          minHeight: 8,
                          backgroundColor:
                              AppColors.white.withValues(alpha: 0.25),
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            AppColors.white,
                          ),
                        ),
                      ),
                      if (resumeLesson != null) ...[
                        const SizedBox(height: AppSpacing.md),
                        WsSecondaryButton(
                          label: 'Continue: ${resumeLesson.title}',
                          icon: Icons.play_arrow_rounded,
                          onPressed: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) =>
                                  LessonDetailScreen(lesson: resumeLesson),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                ...LearningLevel.values.map((level) {
                  final levelLessons = LearningPathsData.lessons
                      .where((l) => l.level == level)
                      .toList();
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        LearningPathsData.levelLabel(level),
                        style: theme.textTheme.titleLarge,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      ...levelLessons.map((lesson) {
                        final isDone =
                            progress.completedLessonIds.contains(lesson.id);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                          child: WsCard(
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) =>
                                    LessonDetailScreen(lesson: lesson),
                              ),
                            ),
                            child: Row(
                              children: [
                                WsIconBadge(
                                  icon: isDone
                                      ? Icons.check_circle_rounded
                                      : Icons.play_lesson_outlined,
                                  iconColor: isDone
                                      ? AppColors.success
                                      : theme.colorScheme.primary,
                                ),
                                const SizedBox(width: AppSpacing.md),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        lesson.title,
                                        style: theme.textTheme.titleMedium,
                                      ),
                                      Text(
                                        isDone
                                            ? '${lesson.duration} • Completed'
                                            : '${lesson.duration} • Includes quiz',
                                        style: theme.textTheme.bodyMedium,
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(Icons.chevron_right_rounded),
                              ],
                            ),
                          ),
                        );
                      }),
                      const SizedBox(height: AppSpacing.md),
                    ],
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
