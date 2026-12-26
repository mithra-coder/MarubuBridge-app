import 'package:flutter/foundation.dart';
import '../../profile/data/local_progress_repository.dart';

class LearningProgress {
  const LearningProgress({
    required this.completedLessonIds,
    required this.bestQuizScores,
  });

  final Set<String> completedLessonIds;
  final Map<String, int> bestQuizScores;

  static const LearningProgress initial = LearningProgress(
    completedLessonIds: {'learn_1'},
    bestQuizScores: {'quiz_1': 2},
  );

  LearningProgress copyWith({
    Set<String>? completedLessonIds,
    Map<String, int>? bestQuizScores,
  }) {
    return LearningProgress(
      completedLessonIds: completedLessonIds ?? this.completedLessonIds,
      bestQuizScores: bestQuizScores ?? this.bestQuizScores,
    );
  }

  Map<String, dynamic> toJson() => {
        'completedLessonIds': completedLessonIds.toList(),
        'bestQuizScores': bestQuizScores,
      };

  factory LearningProgress.fromJson(Map<String, dynamic> json) {
    final completed = List<String>.from(
      (json['completedLessonIds'] as List?) ?? const ['learn_1'],
    ).toSet();

    final rawScores =
        (json['bestQuizScores'] as Map<String, dynamic>?) ?? const {'quiz_1': 2};
    final scores = rawScores.map(
      (k, v) => MapEntry(k, (v as num).toInt()),
    );

    return LearningProgress(
      completedLessonIds: completed,
      bestQuizScores: scores,
    );
  }
}

/// Reactive store delegating persistence to ProgressRepository.
class LearningProgressStore extends ChangeNotifier {
  LearningProgressStore(this._repository);

  final ProgressRepository _repository;
  LearningProgress _progress = LearningProgress.initial;

  Set<String> get completedLessonIds =>
      Set.unmodifiable(_progress.completedLessonIds);

  Map<String, int> get bestQuizScores =>
      Map.unmodifiable(_progress.bestQuizScores);

  Future<void> init() async {
    _progress = await _repository.loadProgress();
    notifyListeners();
  }

  Future<void> toggleLessonComplete(String lessonId) async {
    final updated = Set<String>.from(_progress.completedLessonIds);
    if (updated.contains(lessonId)) {
      updated.remove(lessonId);
    } else {
      updated.add(lessonId);
    }
    _progress = _progress.copyWith(completedLessonIds: updated);
    notifyListeners();
    await _repository.saveProgress(_progress);
  }

  Future<void> recordQuizScore(String quizId, int score) async {
    final updated = Map<String, int>.from(_progress.bestQuizScores);
    final prev = updated[quizId] ?? 0;
    if (score >= prev) {
      updated[quizId] = score;
      _progress = _progress.copyWith(bestQuizScores: updated);
      notifyListeners();
      await _repository.saveProgress(_progress);
    }
  }
}
