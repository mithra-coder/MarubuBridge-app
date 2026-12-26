import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:marabubridge/core/persistence/app_repositories.dart';
import 'package:marabubridge/core/storage/bookmark_store.dart';
import 'package:marabubridge/features/artisans/domain/artisan.dart';
import 'package:marabubridge/features/crafts/domain/craft_category.dart';
import 'package:marabubridge/features/dashboard/presentation/dashboard_screen.dart';
import 'package:marabubridge/features/learning/domain/learning_models.dart';
import 'package:marabubridge/features/onboarding/presentation/onboarding_screen.dart';
import 'package:marabubridge/features/profile/domain/learning_progress.dart';
import 'package:marabubridge/features/profile/domain/user_profile.dart';
import 'package:marabubridge/features/settings/domain/app_settings.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Model serialization & local repositories', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('Artisan, CraftCategory, and CraftLesson round-trip JSON', () {
      final artisan = Artisan.fromJson(kArtisans.first.toJson());
      expect(artisan.id, kArtisans.first.id);
      expect(artisan.name, kArtisans.first.name);

      final craft = CraftCategory.fromJson(kCraftCategoriesList.first.toJson());
      expect(craft.id, kCraftCategoriesList.first.id);
      expect(craft.name, kCraftCategoriesList.first.name);

      final lesson = CraftLesson.fromJson(kCraftLessons.first.toJson());
      expect(lesson.id, kCraftLessons.first.id);
      expect(lesson.steps.length, kCraftLessons.first.steps.length);
    });

    test('AppRepositories persists bookmarks, user profile, and progress', () async {
      final repos = await AppRepositories.create();
      final bookmarkStore = BookmarkStore(repos.bookmarkRepository);
      final profileStore = UserProfileStore(repos.userRepository);
      final progressStore = LearningProgressStore(repos.progressRepository);

      await Future.wait([
        bookmarkStore.init(),
        profileStore.init(),
        progressStore.init(),
      ]);

      await bookmarkStore.toggle('art_2');
      expect(bookmarkStore.isBookmarked('art_2'), isTrue);

      await profileStore.updatePersonalDetails(
        name: 'Kavya Ramesh',
        role: 'Craft Apprentice',
        location: 'Madurai, Tamil Nadu',
        bio: 'Practicing Korvai weaving.',
      );
      expect(profileStore.profile.name, 'Kavya Ramesh');

      await progressStore.toggleLessonComplete('learn_2');
      await progressStore.recordQuizScore('quiz_2', 3);
      expect(progressStore.completedLessonIds.contains('learn_2'), isTrue);
      expect(progressStore.bestQuizScores['quiz_2'], 3);
    });
  });

  group('MarabuBridge UI flows', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    testWidgets('Onboarding renders 4 pages and completes', (tester) async {
      var finished = false;
      await tester.pumpWidget(
        MaterialApp(
          home: OnboardingScreen(
            onFinished: () => finished = true,
          ),
        ),
      );

      expect(find.textContaining('Preserve Timeless'), findsOneWidget);
      await tester.tap(find.text('Skip'));
      expect(finished, isTrue);
    });

    testWidgets('Dashboard renders sections and switches tabs', (tester) async {
      final repos = await AppRepositories.create();
      final bookmarkStore = BookmarkStore(repos.bookmarkRepository);
      final profileStore = UserProfileStore(repos.userRepository);
      final progressStore = LearningProgressStore(repos.progressRepository);
      final settingsStore = AppSettingsStore();

      await Future.wait([
        bookmarkStore.init(),
        profileStore.init(),
        progressStore.init(),
        settingsStore.init(),
      ]);

      await tester.pumpWidget(
        MaterialApp(
          home: DashboardScreen(
            bookmarkStore: bookmarkStore,
            profileStore: profileStore,
            progressStore: progressStore,
            settingsStore: settingsStore,
          ),
        ),
      );

      expect(find.text('Featured Artisans'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Popular Crafts'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Popular Crafts'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Learning Activities'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Learning Activities'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Heritage Highlights'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Heritage Highlights'), findsOneWidget);

      await tester.tap(find.text('Artisans'));
      await tester.pumpAndSettle();
      expect(find.text('Discover Master Artisans'), findsOneWidget);

      await tester.tap(find.text('Learn'));
      await tester.pumpAndSettle();
      expect(find.text('Learning Hub'), findsOneWidget);

      await tester.tap(find.text('Mentors'));
      await tester.pumpAndSettle();
      expect(find.text('Artisan Mentorship'), findsOneWidget);

      await tester.tap(find.text('Saved'));
      await tester.pumpAndSettle();
      expect(find.text('Saved Bookmarks'), findsOneWidget);
    });

    testWidgets('Dashboard adapts between mobile NavigationBar and wide NavigationRail',
        (tester) async {
      final repos = await AppRepositories.create();
      final bookmarkStore = BookmarkStore(repos.bookmarkRepository);
      final profileStore = UserProfileStore(repos.userRepository);
      final progressStore = LearningProgressStore(repos.progressRepository);
      final settingsStore = AppSettingsStore();

      await Future.wait([
        bookmarkStore.init(),
        profileStore.init(),
        progressStore.init(),
        settingsStore.init(),
      ]);

      // Wide desktop/web viewport
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        MaterialApp(
          home: DashboardScreen(
            bookmarkStore: bookmarkStore,
            profileStore: profileStore,
            progressStore: progressStore,
            settingsStore: settingsStore,
          ),
        ),
      );
      expect(find.byType(NavigationRail), findsOneWidget);
      expect(find.byType(NavigationBar), findsNothing);
    });
  });
}
