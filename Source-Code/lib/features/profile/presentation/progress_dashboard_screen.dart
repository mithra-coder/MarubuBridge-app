import 'package:flutter/material.dart';
import '../../../app/theme/app_theme.dart';
import '../../learning/domain/craft_quiz.dart';
import '../../learning/domain/learning_models.dart';
import '../../learning/presentation/lesson_detail_screen.dart';

class _Achievement {
  const _Achievement({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.unlocked,
    required this.progressText,
  });

  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final bool unlocked;
  final String progressText;
}

class ProgressDashboardScreen extends StatelessWidget {
  const ProgressDashboardScreen({
    super.key,
    required this.completedLessonIds,
    required this.bestQuizScores,
    required this.bookmarkCount,
    required this.onToggleLessonComplete,
  });

  final Set<String> completedLessonIds;
  final Map<String, int> bestQuizScores;
  final int bookmarkCount;
  final ValueChanged<String> onToggleLessonComplete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final completedLessons =
        kCraftLessons.where((l) => completedLessonIds.contains(l.id)).toList();
    final totalLessons = kCraftLessons.length;
    final completionRatio =
        totalLessons == 0 ? 0.0 : completedLessons.length / totalLessons;

    final quizzesAttempted = bestQuizScores.length;
    final totalQuizCorrect =
        bestQuizScores.values.fold<int>(0, (sum, s) => sum + s);
    final totalQuizQuestions = kCraftQuizzes
        .where((q) => bestQuizScores.containsKey(q.id))
        .fold<int>(0, (sum, q) => sum + q.questions.length);
    final avgQuizPercent = totalQuizQuestions == 0
        ? 0
        : ((totalQuizCorrect / totalQuizQuestions) * 100).round();

    final estimatedMinutes = completedLessons.length * 40 + quizzesAttempted * 10;

    final achievements = [
      _Achievement(
        title: 'First Craft Step',
        description: 'Complete your first traditional artisan lesson.',
        icon: Icons.auto_awesome_rounded,
        color: AppTheme.terracotta,
        unlocked: completedLessons.isNotEmpty,
        progressText: '${completedLessons.length}/1 lesson',
      ),
      _Achievement(
        title: 'Quiz Apprentice',
        description: 'Complete at least 2 interactive craft quizzes.',
        icon: Icons.emoji_events_rounded,
        color: AppTheme.turmericGold,
        unlocked: quizzesAttempted >= 2,
        progressText: '$quizzesAttempted/2 quizzes',
      ),
      _Achievement(
        title: 'Heritage Collector',
        description: 'Bookmark 4 or more artisans, crafts, stories, or lessons.',
        icon: Icons.bookmarks_rounded,
        color: AppTheme.indigoDye,
        unlocked: bookmarkCount >= 4,
        progressText: '$bookmarkCount/4 saved',
      ),
      _Achievement(
        title: 'Multi-Craft Explorer',
        description: 'Complete 3 or more craft lessons across disciplines.',
        icon: Icons.workspace_premium_rounded,
        color: AppTheme.leafGreen,
        unlocked: completedLessons.length >= 3,
        progressText: '${completedLessons.length}/3 lessons',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Learning Progress'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          // Learning Statistics Grid
          Text(
            'Learning Statistics',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.45,
            children: [
              _StatCard(
                label: 'Lessons Completed',
                value: '${completedLessons.length}/$totalLessons',
                icon: Icons.task_alt_rounded,
                color: AppTheme.terracotta,
              ),
              _StatCard(
                label: 'Avg Quiz Score',
                value: quizzesAttempted == 0 ? '--' : '$avgQuizPercent%',
                icon: Icons.quiz_rounded,
                color: AppTheme.indigoDye,
              ),
              _StatCard(
                label: 'Practice Time',
                value: '$estimatedMinutes min',
                icon: Icons.schedule_rounded,
                color: AppTheme.leafGreen,
              ),
              _StatCard(
                label: 'Saved Items',
                value: '$bookmarkCount',
                icon: Icons.bookmark_rounded,
                color: AppTheme.turmericGold,
              ),
            ],
          ),
          const SizedBox(height: 22),

          // Completed Lessons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Completed Lessons',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                '${(completionRatio * 100).round()}% overall',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: AppTheme.terracotta,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: completionRatio,
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 12),
          if (completedLessons.isEmpty)
            Card(
              elevation: 0,
              color: theme.colorScheme.surfaceContainerHighest
                  .withValues(alpha: 0.45),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Text('No completed lessons yet. Start one in the Learn tab!'),
              ),
            )
          else
            ...completedLessons.map(
              (lesson) => Card(
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 10),
                color: theme.colorScheme.surfaceContainerHighest
                    .withValues(alpha: 0.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => LessonDetailScreen(
                          lesson: lesson,
                          isCompleted: true,
                          onToggleComplete: () =>
                              onToggleLessonComplete(lesson.id),
                        ),
                      ),
                    );
                  },
                  leading: CircleAvatar(
                    backgroundColor: lesson.accentColor,
                    child: const Icon(Icons.check_rounded, color: Colors.white),
                  ),
                  title: Text(
                    lesson.title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(
                    '${lesson.category} • ${lesson.mentorName}',
                    style: theme.textTheme.bodySmall,
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                ),
              ),
            ),
          const SizedBox(height: 20),

          // Quiz Scores
          Text(
            'Quiz Scores',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          ...kCraftQuizzes.map((quiz) {
            final best = bestQuizScores[quiz.id];
            final totalQ = quiz.questions.length;
            final ratio = best == null ? 0.0 : best / totalQ;

            return Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 10),
              color: theme.colorScheme.surfaceContainerHighest
                  .withValues(alpha: 0.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            quiz.title,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Text(
                          best != null ? '$best/$totalQ' : 'Not taken',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: quiz.accentColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: ratio,
                        minHeight: 7,
                        valueColor:
                            AlwaysStoppedAnimation<Color>(quiz.accentColor),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 20),

          // Achievements
          Text(
            'Achievements',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          ...achievements.map(
            (ach) => Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 10),
              color: ach.unlocked
                  ? ach.color.withValues(alpha: 0.12)
                  : theme.colorScheme.surfaceContainerHighest
                      .withValues(alpha: 0.4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: ach.unlocked
                      ? ach.color.withValues(alpha: 0.35)
                      : theme.colorScheme.outline.withValues(alpha: 0.2),
                ),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: ach.unlocked
                      ? ach.color
                      : theme.colorScheme.outline.withValues(alpha: 0.25),
                  child: Icon(
                    ach.icon,
                    color: ach.unlocked
                        ? Colors.white
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                title: Text(
                  ach.title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                subtitle: Text(
                  '${ach.description} (${ach.progressText})',
                  style: theme.textTheme.bodySmall,
                ),
                trailing: Icon(
                  ach.unlocked
                      ? Icons.verified_rounded
                      : Icons.lock_outline_rounded,
                  color: ach.unlocked
                      ? ach.color
                      : theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      color: color.withValues(alpha: 0.10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: color.withValues(alpha: 0.25)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 22),
            const Spacer(),
            Text(
              value,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
