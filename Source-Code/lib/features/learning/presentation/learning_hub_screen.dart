import 'package:flutter/material.dart';
import '../domain/craft_quiz.dart';
import '../domain/learning_models.dart';
import 'craft_quiz_screen.dart';
import 'lesson_detail_screen.dart';

class LearningHubScreen extends StatefulWidget {
  const LearningHubScreen({
    super.key,
    this.bookmarkedIds = const {},
    this.onToggleBookmark,
    this.completedLessonIds,
    this.onToggleLessonComplete,
    this.bestQuizScores,
    this.onQuizCompleted,
  });

  final Set<String> bookmarkedIds;
  final ValueChanged<String>? onToggleBookmark;
  final Set<String>? completedLessonIds;
  final ValueChanged<String>? onToggleLessonComplete;
  final Map<String, int>? bestQuizScores;
  final void Function(String quizId, int score)? onQuizCompleted;

  @override
  State<LearningHubScreen> createState() => _LearningHubScreenState();
}

class _LearningHubScreenState extends State<LearningHubScreen> {
  String _selectedCategory = 'All';
  String _selectedLevel = 'All';
  final Set<String> _localCompletedLessonIds = {'learn_1'};
  final Map<String, int> _localBestQuizScores = {};

  Set<String> get _completedLessonIds =>
      widget.completedLessonIds ?? _localCompletedLessonIds;

  Map<String, int> get _bestQuizScores =>
      widget.bestQuizScores ?? _localBestQuizScores;

  List<CraftLesson> get _filteredLessons {
    return kCraftLessons.where((lesson) {
      final matchesCategory =
          _selectedCategory == 'All' || lesson.category == _selectedCategory;
      final matchesLevel =
          _selectedLevel == 'All' || lesson.skillLevel == _selectedLevel;
      return matchesCategory && matchesLevel;
    }).toList();
  }

  void _toggleComplete(String id) {
    if (widget.onToggleLessonComplete != null) {
      widget.onToggleLessonComplete!(id);
      return;
    }
    setState(() {
      if (_localCompletedLessonIds.contains(id)) {
        _localCompletedLessonIds.remove(id);
      } else {
        _localCompletedLessonIds.add(id);
      }
    });
  }

  void _showGuideSheet(BeginnerGuide guide) {
    final theme = Theme.of(context);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(22, 8, 22, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'BEGINNER GUIDE • ${guide.craftCategory.toUpperCase()}',
              style: theme.textTheme.labelSmall?.copyWith(
                color: guide.accentColor,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(guide.title, style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(guide.summary, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 14),
            ...List.generate(
              guide.steps.length,
              (i) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 11,
                      backgroundColor: guide.accentColor.withValues(alpha: 0.15),
                      child: Text(
                        '${i + 1}',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: guide.accentColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(child: Text(guide.steps[i])),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lessons = _filteredLessons;
    final completedCount = _completedLessonIds.length;
    final totalCount = kCraftLessons.length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Text(
          'Learning Hub',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '$completedCount of $totalCount lessons completed • Offline ready',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 14),

        // Progress summary card
        Card(
          elevation: 0,
          color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Overall Craft Progress',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      '${((completedCount / totalCount) * 100).round()}%',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: completedCount / totalCount,
                    minHeight: 8,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),

        // Beginner Guides
        Text(
          'Beginner Guides',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 152,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: kBeginnerGuides.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final guide = kBeginnerGuides[index];
              return SizedBox(
                width: 245,
                child: Card(
                  elevation: 0,
                  color: guide.accentColor.withValues(alpha: 0.12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                    side: BorderSide(
                      color: guide.accentColor.withValues(alpha: 0.25),
                    ),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () => _showGuideSheet(guide),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(guide.icon, color: guide.accentColor),
                              const Spacer(),
                              Text(
                                '${guide.readMinutes} min guide',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: guide.accentColor,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          Text(
                            guide.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            guide.craftCategory,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 22),

        // Learning Categories
        Text(
          'Learning Categories',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 38,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: kLearningCategories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final cat = kLearningCategories[index];
              return FilterChip(
                label: Text(cat),
                selected: cat == _selectedCategory,
                onSelected: (_) => setState(() => _selectedCategory = cat),
              );
            },
          ),
        ),
        const SizedBox(height: 14),

        // Skill Levels
        Text(
          'Skill Level',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: kSkillLevels
              .map(
                (level) => ChoiceChip(
                  label: Text(level),
                  selected: level == _selectedLevel,
                  onSelected: (_) => setState(() => _selectedLevel = level),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 18),

        // Interactive Craft Quizzes & Activities
        Text(
          'Interactive Craft Quizzes',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        ...kCraftQuizzes.map((quiz) {
          final bestScore = _bestQuizScores[quiz.id];
          return Card(
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 12),
            color: quiz.accentColor.withValues(alpha: 0.10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
              side: BorderSide(
                color: quiz.accentColor.withValues(alpha: 0.28),
              ),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => CraftQuizScreen(
                      quiz: quiz,
                      onQuizCompleted: (score) {
                        if (widget.onQuizCompleted != null) {
                          widget.onQuizCompleted!(quiz.id, score);
                          return;
                        }
                        setState(() {
                          final prev = _localBestQuizScores[quiz.id] ?? 0;
                          if (score >= prev) {
                            _localBestQuizScores[quiz.id] = score;
                          }
                        });
                      },
                    ),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: quiz.accentColor,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(quiz.icon, color: Colors.white, size: 22),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            quiz.title,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            bestScore != null
                                ? '${quiz.questions.length} questions • Best: $bestScore/${quiz.questions.length}'
                                : '${quiz.questions.length} questions • ${quiz.skillLevel}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.quiz_outlined,
                      color: quiz.accentColor,
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
        const SizedBox(height: 12),

        // Lessons List
        Text(
          'Lessons (${lessons.length})',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        if (lessons.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Text(
              'No lessons match this category and skill level.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          )
        else
          ...lessons.map((lesson) {
            final isDone = _completedLessonIds.contains(lesson.id);
            final isSaved = widget.bookmarkedIds.contains(lesson.id);
            return Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 12),
              color: theme.colorScheme.surfaceContainerHighest
                  .withValues(alpha: 0.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
                side: BorderSide(
                  color: theme.colorScheme.outline.withValues(alpha: 0.25),
                ),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => LessonDetailScreen(
                        lesson: lesson,
                        isCompleted: isDone,
                        onToggleComplete: () => _toggleComplete(lesson.id),
                        isBookmarked: isSaved,
                        onToggleBookmark: widget.onToggleBookmark != null
                            ? () => widget.onToggleBookmark!(lesson.id)
                            : null,
                      ),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: isDone
                            ? lesson.accentColor
                            : lesson.accentColor.withValues(alpha: 0.14),
                        child: Icon(
                          isDone
                              ? Icons.check_rounded
                              : Icons.play_arrow_rounded,
                          color: isDone ? Colors.white : lesson.accentColor,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              lesson.title,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${lesson.category} • ${lesson.skillLevel} • ${lesson.durationLabel}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (widget.onToggleBookmark != null)
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          onPressed: () => widget.onToggleBookmark!(lesson.id),
                          icon: Icon(
                            isSaved
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_border_rounded,
                            color: isSaved
                                ? lesson.accentColor
                                : theme.colorScheme.onSurfaceVariant,
                          ),
                        )
                      else
                        const Icon(Icons.chevron_right_rounded),
                    ],
                  ),
                ),
              ),
            );
          }),
      ],
    );
  }
}
