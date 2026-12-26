import 'package:flutter/material.dart';
import '../../../app/theme/app_theme.dart';
import '../domain/craft_quiz.dart';

class CraftQuizScreen extends StatefulWidget {
  const CraftQuizScreen({
    super.key,
    required this.quiz,
    required this.onQuizCompleted,
  });

  final CraftQuizActivity quiz;
  final ValueChanged<int> onQuizCompleted;

  @override
  State<CraftQuizScreen> createState() => _CraftQuizScreenState();
}

class _CraftQuizScreenState extends State<CraftQuizScreen> {
  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;
  bool _showResults = false;
  final List<int?> _answers = [];

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    final question = widget.quiz.questions[_currentIndex];
    final isCorrect = index == question.correctIndex;

    setState(() {
      _selectedOption = index;
      if (isCorrect) _score++;
      _answers.add(index);
    });
  }

  void _nextStep() {
    if (_currentIndex < widget.quiz.questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    } else {
      widget.onQuizCompleted(_score);
      setState(() {
        _showResults = true;
      });
    }
  }

  void _retryQuiz() {
    setState(() {
      _currentIndex = 0;
      _selectedOption = null;
      _score = 0;
      _showResults = false;
      _answers.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final quiz = widget.quiz;
    final total = quiz.questions.length;

    if (_showResults) {
      final percent = ((_score / total) * 100).round();
      final tierTitle = percent >= 80
          ? 'Master Apprentice!'
          : percent >= 50
              ? 'Growing Craftsperson'
              : 'Keep Exploring';

      return Scaffold(
        appBar: AppBar(title: Text('${quiz.title} — Results')),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                color: quiz.accentColor,
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.emoji_events_rounded,
                    size: 48,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    tierTitle,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Score: $_score / $total ($percent%)',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.94),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Answer Review & Feedback',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            ...List.generate(total, (i) {
              final q = quiz.questions[i];
              final picked = i < _answers.length ? _answers[i] : null;
              final correct = picked == q.correctIndex;
              return Card(
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 12),
                color: theme.colorScheme.surfaceContainerHighest
                    .withValues(alpha: 0.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: BorderSide(
                    color: (correct ? AppTheme.leafGreen : theme.colorScheme.error)
                        .withValues(alpha: 0.4),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            correct
                                ? Icons.check_circle_rounded
                                : Icons.cancel_rounded,
                            size: 18,
                            color: correct
                                ? AppTheme.leafGreen
                                : theme.colorScheme.error,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Q${i + 1}: ${q.question}',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Correct answer: ${q.options[q.correctIndex]}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppTheme.leafGreen,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        q.feedback,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _retryQuiz,
                    icon: const Icon(Icons.replay_rounded),
                    label: const Text('Retry'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: FilledButton.styleFrom(
                      backgroundColor: quiz.accentColor,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Done'),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }

    final question = quiz.questions[_currentIndex];
    final hasAnswered = _selectedOption != null;
    final isCorrect = _selectedOption == question.correctIndex;

    return Scaffold(
      appBar: AppBar(
        title: Text(quiz.title),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                'Score: $_score',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: quiz.accentColor,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Question ${_currentIndex + 1} of $total',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: quiz.accentColor,
                ),
              ),
              Text(
                quiz.skillLevel,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: (_currentIndex + 1) / total,
              minHeight: 8,
              valueColor: AlwaysStoppedAnimation<Color>(quiz.accentColor),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            question.question,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 18),
          ...List.generate(question.options.length, (idx) {
            final isPicked = _selectedOption == idx;
            final isAnswer = idx == question.correctIndex;
            Color? borderColor;
            Color? bgColor;

            if (hasAnswered) {
              if (isAnswer) {
                borderColor = AppTheme.leafGreen;
                bgColor = AppTheme.leafGreen.withValues(alpha: 0.12);
              } else if (isPicked) {
                borderColor = theme.colorScheme.error;
                bgColor = theme.colorScheme.error.withValues(alpha: 0.10);
              }
            }

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => _selectOption(idx),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: bgColor ??
                        theme.colorScheme.surfaceContainerHighest
                            .withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: borderColor ??
                          theme.colorScheme.outline.withValues(alpha: 0.28),
                      width: borderColor != null ? 1.8 : 1.0,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          question.options[idx],
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (hasAnswered && isAnswer)
                        const Icon(
                          Icons.check_circle_rounded,
                          color: AppTheme.leafGreen,
                        )
                      else if (hasAnswered && isPicked && !isAnswer)
                        Icon(
                          Icons.cancel_rounded,
                          color: theme.colorScheme.error,
                        ),
                    ],
                  ),
                ),
              ),
            );
          }),
          if (hasAnswered) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: (isCorrect ? AppTheme.leafGreen : theme.colorScheme.error)
                    .withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    isCorrect
                        ? Icons.lightbulb_outline_rounded
                        : Icons.info_outline_rounded,
                    color:
                        isCorrect ? AppTheme.leafGreen : theme.colorScheme.error,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      question.feedback,
                      style: theme.textTheme.bodySmall?.copyWith(height: 1.45),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _nextStep,
                style: FilledButton.styleFrom(
                  backgroundColor: quiz.accentColor,
                  foregroundColor: Colors.white,
                ),
                icon: Icon(
                  _currentIndex == total - 1
                      ? Icons.assessment_rounded
                      : Icons.arrow_forward_rounded,
                ),
                label: Text(
                  _currentIndex == total - 1 ? 'View Results' : 'Next Question',
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
