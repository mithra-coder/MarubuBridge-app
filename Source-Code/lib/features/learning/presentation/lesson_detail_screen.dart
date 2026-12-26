import 'package:flutter/material.dart';
import '../domain/learning_models.dart';

class LessonDetailScreen extends StatefulWidget {
  const LessonDetailScreen({
    super.key,
    required this.lesson,
    required this.isCompleted,
    required this.onToggleComplete,
    this.isBookmarked = false,
    this.onToggleBookmark,
  });

  final CraftLesson lesson;
  final bool isCompleted;
  final VoidCallback onToggleComplete;
  final bool isBookmarked;
  final VoidCallback? onToggleBookmark;

  @override
  State<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends State<LessonDetailScreen> {
  late bool _isCompleted;
  late bool _isBookmarked;
  final Set<int> _checkedSteps = {};

  @override
  void initState() {
    super.initState();
    _isCompleted = widget.isCompleted;
    _isBookmarked = widget.isBookmarked;
    if (_isCompleted) {
      for (var i = 0; i < widget.lesson.steps.length; i++) {
        _checkedSteps.add(i);
      }
    }
  }

  void _handleBookmark() {
    if (widget.onToggleBookmark == null) return;
    setState(() => _isBookmarked = !_isBookmarked);
    widget.onToggleBookmark!();
  }

  void _toggleComplete() {
    setState(() {
      _isCompleted = !_isCompleted;
      if (_isCompleted) {
        for (var i = 0; i < widget.lesson.steps.length; i++) {
          _checkedSteps.add(i);
        }
      }
    });
    widget.onToggleComplete();
  }

  void _toggleStep(int index, bool? checked) {
    setState(() {
      if (checked == true) {
        _checkedSteps.add(index);
      } else {
        _checkedSteps.remove(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lesson = widget.lesson;
    final totalSteps = lesson.steps.length;
    final doneSteps = _checkedSteps.length;
    final stepProgress = totalSteps == 0 ? 0.0 : doneSteps / totalSteps;

    return Scaffold(
      appBar: AppBar(
        title: Text(lesson.category),
        actions: [
          if (widget.onToggleBookmark != null)
            IconButton(
              onPressed: _handleBookmark,
              tooltip: _isBookmarked ? 'Remove bookmark' : 'Bookmark lesson',
              icon: Icon(
                _isBookmarked
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
                color: _isBookmarked ? lesson.accentColor : null,
              ),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          // Header Banner
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              color: lesson.accentColor,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  children: [
                    _BannerPill(label: lesson.skillLevel),
                    _BannerPill(label: lesson.durationLabel),
                    if (_isCompleted) const _BannerPill(label: 'Completed'),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  lesson.title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Guided by ${lesson.mentorName}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white.withValues(alpha: 0.92),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Completion Tracking Card
          Card(
            elevation: 0,
            color:
                theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.55),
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
                        'Completion Tracking',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '$doneSteps / $totalSteps steps',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: lesson.accentColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: stepProgress,
                      minHeight: 8,
                      backgroundColor:
                          theme.colorScheme.outline.withValues(alpha: 0.2),
                      valueColor:
                          AlwaysStoppedAnimation<Color>(lesson.accentColor),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Instructions
          _LessonSectionCard(
            title: 'Instructions',
            icon: Icons.menu_book_rounded,
            accentColor: lesson.accentColor,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(lesson.summary, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 10),
                Text(
                  lesson.instructions,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Learning Objectives
          _LessonSectionCard(
            title: 'Learning Objectives',
            icon: Icons.flag_outlined,
            accentColor: lesson.accentColor,
            child: Column(
              children: lesson.learningObjectives
                  .map(
                    (obj) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.check_circle_outline_rounded,
                            size: 18,
                            color: lesson.accentColor,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(obj, style: theme.textTheme.bodyMedium),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 14),

          // Materials
          _LessonSectionCard(
            title: 'Materials & Tools',
            icon: Icons.inventory_2_outlined,
            accentColor: lesson.accentColor,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: lesson.materials
                  .map(
                    (m) => Chip(
                      label: Text(m),
                      backgroundColor:
                          lesson.accentColor.withValues(alpha: 0.12),
                      side: BorderSide.none,
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 18),

          // Steps
          Text(
            'Step-by-Step Practice',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          ...List.generate(lesson.steps.length, (index) {
            final step = lesson.steps[index];
            final checked = _checkedSteps.contains(index);
            return Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 10),
              color: theme.colorScheme.surfaceContainerHighest
                  .withValues(alpha: 0.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: checked
                      ? lesson.accentColor.withValues(alpha: 0.45)
                      : theme.colorScheme.outline.withValues(alpha: 0.2),
                ),
              ),
              child: CheckboxListTile(
                value: checked,
                activeColor: lesson.accentColor,
                onChanged: (value) => _toggleStep(index, value),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        '${index + 1}. ${step.title}',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Text(
                      step.durationNote,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: lesson.accentColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    step.instruction,
                    style: theme.textTheme.bodySmall?.copyWith(height: 1.45),
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _toggleComplete,
              style: FilledButton.styleFrom(
                backgroundColor: _isCompleted
                    ? theme.colorScheme.secondary
                    : lesson.accentColor,
                foregroundColor: Colors.white,
              ),
              icon: Icon(
                _isCompleted
                    ? Icons.check_circle_rounded
                    : Icons.task_alt_rounded,
              ),
              label: Text(
                _isCompleted ? 'Lesson Completed' : 'Mark Lesson Complete',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LessonSectionCard extends StatelessWidget {
  const _LessonSectionCard({
    required this.title,
    required this.icon,
    required this.accentColor,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Color accentColor;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: theme.colorScheme.outline.withValues(alpha: 0.22),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 19, color: accentColor),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            child,
          ],
        ),
      ),
    );
  }
}

class _BannerPill extends StatelessWidget {
  const _BannerPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
