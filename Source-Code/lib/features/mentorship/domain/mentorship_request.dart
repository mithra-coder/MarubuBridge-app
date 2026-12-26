import 'package:flutter/material.dart';
import '../../../app/theme/app_theme.dart';

enum MentorshipRequestStatus {
  queuedOffline,
  pendingReview,
  accepted,
  scheduled,
}

extension MentorshipRequestStatusX on MentorshipRequestStatus {
  String get label => switch (this) {
        MentorshipRequestStatus.queuedOffline => 'Queued Offline',
        MentorshipRequestStatus.pendingReview => 'Pending Review',
        MentorshipRequestStatus.accepted => 'Accepted',
        MentorshipRequestStatus.scheduled => 'Session Scheduled',
      };

  String get feedbackMessage => switch (this) {
        MentorshipRequestStatus.queuedOffline =>
          'Saved locally. Will sync automatically when online.',
        MentorshipRequestStatus.pendingReview =>
          'Shared with the master artisan for review.',
        MentorshipRequestStatus.accepted =>
          'Artisan accepted your request. Pick a check-in slot.',
        MentorshipRequestStatus.scheduled =>
          'Upcoming mentorship session confirmed.',
      };

  Color get color => switch (this) {
        MentorshipRequestStatus.queuedOffline => AppTheme.turmericGold,
        MentorshipRequestStatus.pendingReview => AppTheme.indigoDye,
        MentorshipRequestStatus.accepted => AppTheme.leafGreen,
        MentorshipRequestStatus.scheduled => AppTheme.terracotta,
      };

  IconData get icon => switch (this) {
        MentorshipRequestStatus.queuedOffline => Icons.cloud_off_rounded,
        MentorshipRequestStatus.pendingReview => Icons.hourglass_top_rounded,
        MentorshipRequestStatus.accepted => Icons.check_circle_outline_rounded,
        MentorshipRequestStatus.scheduled => Icons.event_available_rounded,
      };
}

class MentorshipRequest {
  const MentorshipRequest({
    required this.id,
    required this.artisanId,
    required this.artisanName,
    required this.craft,
    required this.focusArea,
    required this.goalNote,
    required this.preferredCadence,
    required this.status,
    required this.submittedLabel,
  });

  final String id;
  final String artisanId;
  final String artisanName;
  final String craft;
  final String focusArea;
  final String goalNote;
  final String preferredCadence;
  final MentorshipRequestStatus status;
  final String submittedLabel;
}

const List<MentorshipRequest> kInitialMentorshipRequests = [
  MentorshipRequest(
    id: 'req_1',
    artisanId: 'art_1',
    artisanName: 'Meenakshi Ammal',
    craft: 'Kanjeevaram Silk Weaving',
    focusArea: 'Border Motif Drafting',
    goalNote: 'Looking to practice three-shuttle korvai selvedge joins.',
    preferredCadence: '2 sessions / month',
    status: MentorshipRequestStatus.accepted,
    submittedLabel: 'Sent 2 days ago',
  ),
  MentorshipRequest(
    id: 'req_2',
    artisanId: 'art_2',
    artisanName: 'Raghavan Nair',
    craft: 'Terracotta Pottery',
    focusArea: 'Symmetrical Lamps',
    goalNote: 'Need feedback on centering 400g riverbed clay on a kick wheel.',
    preferredCadence: 'Weekly async review',
    status: MentorshipRequestStatus.pendingReview,
    submittedLabel: 'Sent today',
  ),
];
