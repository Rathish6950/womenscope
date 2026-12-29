import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LearningProgressState {
  const LearningProgressState({
    this.completedLessonIds = const {},
    this.lastLessonId,
  });

  final Set<String> completedLessonIds;
  final String? lastLessonId;

  LearningProgressState copyWith({
    Set<String>? completedLessonIds,
    String? lastLessonId,
  }) {
    return LearningProgressState(
      completedLessonIds: completedLessonIds ?? this.completedLessonIds,
      lastLessonId: lastLessonId ?? this.lastLessonId,
    );
  }
}

class LearningProgressNotifier extends StateNotifier<LearningProgressState> {
  LearningProgressNotifier() : super(const LearningProgressState()) {
    _load();
  }

  static const String _completedKey = 'ws_completed_lessons';
  static const String _lastLessonKey = 'ws_last_lesson_id';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final completed = prefs.getStringList(_completedKey) ?? [];
    final last = prefs.getString(_lastLessonKey);
    state = LearningProgressState(
      completedLessonIds: completed.toSet(),
      lastLessonId: last,
    );
  }

  Future<void> setLastLesson(String lessonId) async {
    state = state.copyWith(lastLessonId: lessonId);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastLessonKey, lessonId);
  }

  Future<void> markCompleted(String lessonId) async {
    final updated = {...state.completedLessonIds, lessonId};
    state = state.copyWith(
      completedLessonIds: updated,
      lastLessonId: lessonId,
    );
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_completedKey, updated.toList());
    await prefs.setString(_lastLessonKey, lessonId);
  }
}

final learningProgressProvider =
    StateNotifierProvider<LearningProgressNotifier, LearningProgressState>(
  (ref) => LearningProgressNotifier(),
);
