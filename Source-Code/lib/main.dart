import 'package:flutter/material.dart';
import 'app/theme/app_theme.dart';
import 'core/persistence/app_repositories.dart';
import 'core/storage/bookmark_store.dart';
import 'features/dashboard/presentation/dashboard_screen.dart';
import 'features/onboarding/presentation/onboarding_screen.dart';
import 'features/profile/domain/learning_progress.dart';
import 'features/profile/domain/user_profile.dart';
import 'features/settings/domain/app_settings.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final repositories = await AppRepositories.create();
  final bookmarkStore = BookmarkStore(repositories.bookmarkRepository);
  final profileStore = UserProfileStore(repositories.userRepository);
  final progressStore = LearningProgressStore(repositories.progressRepository);
  final settingsStore = AppSettingsStore();

  await Future.wait([
    bookmarkStore.init(),
    profileStore.init(),
    progressStore.init(),
    settingsStore.init(),
  ]);

  runApp(
    MarabuBridgeApp(
      bookmarkStore: bookmarkStore,
      profileStore: profileStore,
      progressStore: progressStore,
      settingsStore: settingsStore,
    ),
  );
}

class MarabuBridgeApp extends StatelessWidget {
  const MarabuBridgeApp({
    super.key,
    required this.bookmarkStore,
    required this.profileStore,
    required this.progressStore,
    required this.settingsStore,
  });

  final BookmarkStore bookmarkStore;
  final UserProfileStore profileStore;
  final LearningProgressStore progressStore;
  final AppSettingsStore settingsStore;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: settingsStore,
      builder: (context, _) {
        final settings = settingsStore.settings;
        return MaterialApp(
          title: 'MarabuBridge',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: settings.themeMode,
          builder: (context, child) {
            final media = MediaQuery.of(context);
            return MediaQuery(
              data: media.copyWith(
                textScaler: settings.largeText
                    ? const TextScaler.linear(1.18)
                    : media.textScaler,
                highContrast: settings.highContrast,
                disableAnimations: settings.reduceMotion,
              ),
              child: child ?? const SizedBox.shrink(),
            );
          },
          home: Builder(
            builder: (context) => OnboardingScreen(
              onFinished: () {
                Navigator.of(context).pushReplacement(
                  PageRouteBuilder<void>(
                    transitionDuration: settings.reduceMotion
                        ? Duration.zero
                        : const Duration(milliseconds: 500),
                    pageBuilder: (_, animation, __) => FadeTransition(
                      opacity: animation,
                      child: DashboardScreen(
                        bookmarkStore: bookmarkStore,
                        profileStore: profileStore,
                        progressStore: progressStore,
                        settingsStore: settingsStore,
                      ),
                    ),
                    transitionsBuilder: (_, animation, __, child) {
                      if (settings.reduceMotion) return child;
                      final slide = Tween<Offset>(
                        begin: const Offset(0, 0.04),
                        end: Offset.zero,
                      ).animate(
                        CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeOutCubic,
                        ),
                      );
                      return SlideTransition(position: slide, child: child);
                    },
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
