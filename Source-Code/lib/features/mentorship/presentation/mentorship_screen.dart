import 'package:flutter/material.dart';
import '../../artisans/domain/artisan.dart';
import '../../artisans/presentation/artisan_profile_screen.dart';
import '../domain/mentorship_request.dart';

class MentorshipScreen extends StatefulWidget {
  const MentorshipScreen({
    super.key,
    required this.bookmarkedIds,
    required this.onToggleBookmark,
  });

  final Set<String> bookmarkedIds;
  final ValueChanged<String> onToggleBookmark;

  @override
  State<MentorshipScreen> createState() => _MentorshipScreenState();
}

class _MentorshipScreenState extends State<MentorshipScreen> {
  int _segmentIndex = 0;
  bool _onlyAvailable = true;
  final List<MentorshipRequest> _requests =
      List<MentorshipRequest>.from(kInitialMentorshipRequests);

  void _openRequestComposer(Artisan artisan) {
    final noteController = TextEditingController();
    String selectedFocus = artisan.mentorship.focusAreas.isNotEmpty
        ? artisan.mentorship.focusAreas.first
        : artisan.craft;
    bool saveOfflineOnly = false;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setSheetState) {
          final theme = Theme.of(sheetContext);
          return Padding(
            padding: EdgeInsets.fromLTRB(
              22,
              8,
              22,
              MediaQuery.of(sheetContext).viewInsets.bottom + 24,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Prepare Mentorship Request',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${artisan.name} • ${artisan.craft}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: artisan.accentColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Select Focus Area',
                    style: theme.textTheme.labelLarge,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: artisan.mentorship.focusAreas
                        .map(
                          (area) => ChoiceChip(
                            label: Text(area),
                            selected: area == selectedFocus,
                            onSelected: (_) =>
                                setSheetState(() => selectedFocus = area),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: noteController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: 'Your learning goal or question',
                      hintText:
                          'Share your current skill level and what you hope to practice...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    value: saveOfflineOnly,
                    onChanged: (val) =>
                        setSheetState(() => saveOfflineOnly = val),
                    title: const Text('Queue offline & sync later'),
                    subtitle: const Text(
                      'Useful when practicing in low-connectivity areas',
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () {
                        final goal = noteController.text.trim().isEmpty
                            ? 'Interested in guided practice on $selectedFocus.'
                            : noteController.text.trim();
                        final status = saveOfflineOnly
                            ? MentorshipRequestStatus.queuedOffline
                            : MentorshipRequestStatus.pendingReview;

                        setState(() {
                          _requests.insert(
                            0,
                            MentorshipRequest(
                              id: 'req_${DateTime.now().millisecondsSinceEpoch}',
                              artisanId: artisan.id,
                              artisanName: artisan.name,
                              craft: artisan.craft,
                              focusArea: selectedFocus,
                              goalNote: goal,
                              preferredCadence: artisan.mentorship.cadence,
                              status: status,
                              submittedLabel: 'Just now',
                            ),
                          );
                          _segmentIndex = 1;
                        });

                        Navigator.of(sheetContext).pop();
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text(
                                '${status.label}: Request prepared for ${artisan.name}.',
                              ),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: artisan.accentColor,
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.send_rounded),
                      label: const Text('Submit Mentorship Request'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _withdrawRequest(String id) {
    setState(() {
      _requests.removeWhere((r) => r.id == id);
    });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Mentorship request withdrawn.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mentors = kArtisans
        .where((a) => !_onlyAvailable || a.mentorship.isAvailable)
        .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Artisan Mentorship',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Connect with master artisans and track request status.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 14),
              SegmentedButton<int>(
                segments: [
                  const ButtonSegment<int>(
                    value: 0,
                    icon: Icon(Icons.explore_outlined),
                    label: Text('Explore Mentors'),
                  ),
                  ButtonSegment<int>(
                    value: 1,
                    icon: const Icon(Icons.assignment_turned_in_outlined),
                    label: Text('My Requests (${_requests.length})'),
                  ),
                ],
                selected: {_segmentIndex},
                onSelectionChanged: (selection) {
                  setState(() => _segmentIndex = selection.first);
                },
              ),
              if (_segmentIndex == 0) ...[
                const SizedBox(height: 10),
                FilterChip(
                  label: const Text('Accepting mentees only'),
                  selected: _onlyAvailable,
                  onSelected: (val) => setState(() => _onlyAvailable = val),
                ),
              ],
            ],
          ),
        ),
        Expanded(
          child: _segmentIndex == 0
              ? ListView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 6, 20, 24),
                  itemCount: mentors.length,
                  itemBuilder: (context, index) {
                    final artisan = mentors[index];
                    return Card(
                      elevation: 0,
                      margin: const EdgeInsets.only(bottom: 14),
                      color: theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                          color:
                              theme.colorScheme.outline.withValues(alpha: 0.25),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 24,
                                  backgroundColor: artisan.accentColor,
                                  child: Text(
                                    artisan.initials,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        artisan.name,
                                        style: theme.textTheme.titleMedium
                                            ?.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        '${artisan.craft} • ${artisan.locationLabel}',
                                        style: theme.textTheme.bodySmall
                                            ?.copyWith(
                                          color: artisan.accentColor,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              '${artisan.mentorship.format} • ${artisan.mentorship.cadence}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: artisan.mentorship.focusAreas
                                  .map(
                                    (f) => Chip(
                                      label: Text(f),
                                      visualDensity: VisualDensity.compact,
                                    ),
                                  )
                                  .toList(),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                OutlinedButton(
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                        builder: (_) => ArtisanProfileScreen(
                                          artisan: artisan,
                                          isBookmarked: widget.bookmarkedIds
                                              .contains(artisan.id),
                                          onToggleBookmark: () => widget
                                              .onToggleBookmark(artisan.id),
                                        ),
                                      ),
                                    );
                                  },
                                  child: const Text('View Profile'),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: FilledButton(
                                    onPressed: artisan.mentorship.isAvailable
                                        ? () => _openRequestComposer(artisan)
                                        : null,
                                    style: FilledButton.styleFrom(
                                      backgroundColor: artisan.accentColor,
                                      foregroundColor: Colors.white,
                                    ),
                                    child: Text(
                                      artisan.mentorship.isAvailable
                                          ? 'Prepare Request'
                                          : 'Paused',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                )
              : _requests.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          'No mentorship requests yet. Explore mentors to prepare your first request.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(20, 6, 20, 24),
                      itemCount: _requests.length,
                      itemBuilder: (context, index) {
                        final req = _requests[index];
                        final status = req.status;

                        return Card(
                          elevation: 0,
                          margin: const EdgeInsets.only(bottom: 14),
                          color: theme.colorScheme.surfaceContainerHighest
                              .withValues(alpha: 0.55),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(
                              color: status.color.withValues(alpha: 0.35),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        color:
                                            status.color.withValues(alpha: 0.14),
                                        borderRadius:
                                            BorderRadius.circular(999),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            status.icon,
                                            size: 14,
                                            color: status.color,
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            status.label,
                                            style: theme.textTheme.labelSmall
                                                ?.copyWith(
                                              color: status.color,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Spacer(),
                                    Text(
                                      req.submittedLabel,
                                      style: theme.textTheme.labelSmall
                                          ?.copyWith(
                                        color:
                                            theme.colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  '${req.artisanName} • ${req.focusArea}',
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  req.goalNote,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    height: 1.4,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: status.color.withValues(alpha: 0.08),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    status.feedbackMessage,
                                    style: theme.textTheme.labelSmall?.copyWith(
                                      color: status.color,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: TextButton(
                                    onPressed: () => _withdrawRequest(req.id),
                                    child: const Text('Withdraw'),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
        ),
      ],
    );
  }
}
