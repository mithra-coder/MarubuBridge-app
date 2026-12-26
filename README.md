# MarabuBridge

> Traditional Indian Artisan Skill-Transfer & Heritage Learning Platform

---

## 1. Project Metadata

| Field | Value |
| --- | --- |
| **Application Name** | MarabuBridge |
| **Application / Package ID** | `com.example.marabubridge` |
| **Version** | `1.0.0+1` |
| **Target Platforms** | Android & Responsive Web |
| **Framework & SDK** | Flutter `3.50.4` (`stable`) • Dart `3.14.4` |
| **Repository** | https://github.com/mithra-coder/MarubuBridge-app |
| **Release APK Artifact** | `apk/marabubridge-1.0.0.apk` (generated via `flutter build apk --release`) |

---

## 2. Overview

**MarabuBridge** is an offline-first Flutter mobile and web application designed to bridge traditional Indian master artisans and modern learners. It preserves craft lineages, oral heritage histories, and hands-on techniques across weaving, pottery, folk art, metalwork, block printing, and woodwork in a structured, accessible digital workspace.

---

## 3. Objectives

- Preserve endangered traditional Indian craft knowledge, tools, materials, and oral histories in an offline-ready format.
- Connect learners with regional master artisans through structured discovery, detailed artisan profiles, and mentorship request workflows.
- Deliver guided, step-by-step craft lessons, beginner guides, and interactive quizzes with instant feedback and progress tracking.
- Support both Android devices and responsive desktop/tablet web browsers from a single maintainable Flutter codebase.

---

## 4. End Users & Capabilities

| End User | Capabilities in MarabuBridge |
| --- | --- |
| **Craft Apprentices & Learners** | Browse crafts and artisans, follow step-by-step lessons with checklists, take interactive quizzes with instant feedback, bookmark items offline, track learning progress, and prepare mentorship requests. |
| **Master Artisans & Mentors** | Showcase biography, craft lineage, skill proficiencies, traditional tools/materials, and mentorship availability/cadence. |
| **Design Students & Cultural Researchers** | Search regional crafts and heritage stories, review traditional takeaways, customize reading accessibility (large text, high contrast), and switch preferred languages. |

---

## 5. Implemented Features

- **Cultural Onboarding & Custom Logo:** 4-screen onboarding flow (`OnboardingScreen`) with a custom-painted `MarabuBridgeLogo`, cultural motifs (`OnboardingIllustration`), parallax scroll effects, and fade-slide transition.
- **Home Dashboard:** Personalized welcome banner, live cross-section search, **Featured Artisans** carousel, **Popular Crafts** responsive grid, **Learning Activities** progress cards, and **Heritage Highlights**.
- **Artisan Discovery & Profiles:** Searchable directory with craft category chips and state dropdown filters (`ArtisanDiscoveryScreen`), plus detailed `ArtisanProfileScreen` displaying biography, lineage, core expertise, skill bars, tools/materials, and mentorship info.
- **Craft Categories & Craft Details:** Traditional Indian craft catalog (`CraftCategoriesScreen`) with custom-painted `CraftArtworkBanner` artwork, difficulty filters, and full `CraftDetailsScreen` (cultural history, materials, tools, core techniques, and learning opportunities).
- **Heritage Stories & Reader:** Filterable stories across *Traditional Knowledge*, *Artisan Experience*, and *Cultural History* (`HeritageStoriesScreen`) with a dedicated `HeritageStoryReaderScreen` and key takeaways.
- **Learning Hub, Lesson Details & Interactive Quizzes:** Beginner guides, category/skill-level filters, `LessonDetailScreen` with objectives, materials, instructions, and step checkboxes, plus `CraftQuizScreen` with live scoring, instant feedback, and answer review.
- **Mentorship:** `MentorshipScreen` with mentor exploration, focus-area request composer, offline queuing option, and status tracking (`Queued Offline`, `Pending Review`, `Accepted`, `Session Scheduled`).
- **Persistent Bookmarks, Progress & Editable Profile:** Unified `BookmarksScreen` with category filters, `ProgressDashboardScreen` (stats, completed lessons, quiz scores, achievements), and editable `UserProfileScreen` (personal details, craft interests, selected skills).
- **Settings:** Persistent `SettingsScreen` for theme selection (`System`, `Light`, `Dark`), notification toggles, language selection, accessibility (`Larger Text Scale`, `High-Contrast Borders`, `Reduce Motion`), and app information.

---

## 6. Technical Stack

- **UI & Framework:** Flutter `3.50.4` (Material 3, `CustomPainter`, adaptive `NavigationBar` / `NavigationRail`)
- **Language:** Dart `3.14.4` (null-safe, immutable models)
- **State & Reactivity:** `ChangeNotifier` stores + `ListenableBuilder`
- **Local Persistence:** `shared_preferences: ^2.3.2` wrapped by `LocalKeyValueStore` and domain repositories
- **Testing & Linting:** `flutter_test`, `flutter_lints: ^4.0.0`
- **Build Tooling:** Android Gradle (`assembleRelease`), Flutter Web (`flutter build web --release`)

---

## 7. Architecture & Workflow Diagram

MarabuBridge follows a **feature-first Clean Architecture** layout under `Source-Code/lib/`:
- `app/theme/` — Material 3 light & dark themes (`AppTheme`)
- `core/persistence/` — `LocalKeyValueStore` & `AppRepositories`
- `core/storage/` — `BookmarkStore`
- `core/widgets/` — Reusable `MarabuBridgeLogo`, `SectionHeader`, `ResponsiveCenter`
- `features/` — `onboarding`, `dashboard`, `artisans`, `crafts`, `heritage_stories`, `learning`, `mentorship`, `bookmarks`, `profile`, `settings`

```mermaid
flowchart TD
    A["main.dart: App Startup"] --> B["AppRepositories.create()"]
    B --> C["LocalKeyValueStore (SharedPreferences)"]
    B --> D["Hydrate Reactive Stores\n(Bookmark, UserProfile, LearningProgress, AppSettings)"]
    D --> E["MarabuBridgeApp\n(ThemeMode & Accessibility Wrapper)"]
    E --> F["OnboardingScreen (4 Cultural Slides)"]
    F -->|"Hero Logo + Fade/Slide"| G["DashboardScreen\n(NavigationBar < 900px / NavigationRail >= 900px)"]
    G --> H1["Home Feed & Search"]
    G --> H2["ArtisanDiscoveryScreen -> ArtisanProfileScreen"]
    G --> H3["LearningHubScreen -> LessonDetailScreen / CraftQuizScreen"]
    G --> H4["MentorshipScreen (Request Composer & Status)"]
    G --> H5["BookmarksScreen (Saved Items)"]
    G --> H6["CraftCategoriesScreen / HeritageStoriesScreen / ProgressDashboardScreen / UserProfileScreen / SettingsScreen"]
```

---

## 8. Database & Storage Schemas

All structured data is persisted locally using JSON serialization (`toJson` / `fromJson`) inside `SharedPreferences` via `LocalKeyValueStore`:

| Storage Key | Repository / Store | Schema / Stored Structure |
| --- | --- | --- |
| `marabubridge_user_profile_v1` | `LocalUserRepository` / `UserProfileStore` | JSON Object: `{ "name": String, "role": String, "location": String, "bio": String, "interests": List<String>, "selectedSkills": List<String> }` |
| `marabubridge_artisans_v1` | `LocalArtisanRepository` | JSON Array of `Artisan`: `{ id, name, craft, craftCategory, city, state, yearsExperience, lineage, bio, specialties[], skills[{ name, levelLabel, proficiency }], experienceHighlights[], toolsAndMaterials[], mentorship{ isAvailable, format, cadence, languages[], focusAreas[], activeMentees }, initials, accentColor }` |
| `marabubridge_crafts_v1` | `LocalCraftRepository` | JSON Array of `CraftCategory`: `{ id, name, tagline, region, difficulty, description, culturalHistory, techniques[], materials[], tools[], learningOpportunities[{ title, format, duration, level, mentorName }], artisanCount, estimatedHours, artworkStyle, primaryColor, secondaryColor, iconCodePoint }` |
| `marabubridge_lessons_v1` | `LocalLessonRepository` | JSON Array of `CraftLesson`: `{ id, title, category, skillLevel, mentorName, durationLabel, summary, instructions, learningObjectives[], materials[], steps[{ title, instruction, durationNote }], accentColor }` |
| `marabubridge_bookmarks_v1` | `LocalBookmarkRepository` / `BookmarkStore` | `List<String>` of bookmarked IDs (e.g., `["art_1", "craft_1", "story_1", "learn_1"]`) |
| `marabubridge_learning_progress_v1` | `LocalProgressRepository` / `LearningProgressStore` | JSON Object: `{ "completedLessonIds": List<String>, "bestQuizScores": Map<String, int> }` |
| `marabubridge_app_settings_v1` | `AppSettingsStore` | JSON Object: `{ "themeMode": String, "lessonReminders": bool, "mentorshipAlerts": bool, "language": String, "largeText": bool, "highContrast": bool, "reduceMotion": bool }` |

---

## 9. Collection & Rules Summary

- **First-Launch Seeding Rule:** On initial startup, each local repository checks if its storage key exists. If absent, it seeds curated offline data (`kArtisans`, `kCraftCategoriesList`, `kCraftLessons`, `LearningProgress.initial`, default bookmarks, and default `UserProfile`) so the app is immediately usable offline.
- **Safe Deserialization Rule:** JSON decoders catch malformed payloads and fall back gracefully to typed defaults without crashing startup.
- **Single Source of Truth Rule:** UI screens read from reactive `ChangeNotifier` stores (`BookmarkStore`, `UserProfileStore`, `LearningProgressStore`, `AppSettingsStore`) and persist mutations asynchronously through their repositories.
- **Version-Controlled Exclusion Rules (`.gitignore`):** Build outputs (`.dart_tool/`, `build/`), IDE metadata (`.idea/`, `*.iml`), `android/local.properties`, `.log` files, and large release binaries (`*.apk` / `*.aab` unless explicitly requested) are excluded from Git commits.

---

## 10. Installation & Setup Steps

### Prerequisites
- Flutter SDK (`>= 3.3.0` Dart SDK; tested on Flutter `3.50.4` / Dart `3.14.4`)
- Android SDK (for Android builds) and/or Google Chrome (for Web)
- Git

### Setup Commands
```powershell
git clone https://github.com/mithra-coder/MarubuBridge-app.git
cd MarubuBridge\Source-Code
flutter pub get
flutter analyze
flutter test
```

### Run Locally
```powershell
# Run on Chrome (Responsive Web)
flutter run -d chrome --web-port=8080

# Run on a connected Android device or emulator
flutter run
```

---

## 11. Building & Installing the APK

### Build Release APK
```powershell
cd Source-Code
flutter build apk --release
```
- **Generated APK Path:** `Source-Code\build\app\outputs\flutter-apk\app-release.apk`
- **Copied Distribution Path:** `apk\marabubridge-1.0.0.apk`

### Build Release App Bundle (AAB) & Web
```powershell
flutter build appbundle --release
flutter build web --release
```

### Install APK on Android Device
```powershell
adb devices
adb install -r ..\apk\marabubridge-1.0.0.apk
```

---

## 12. Security Practices Implemented

- **No Hardcoded Secrets or Credentials:** Zero API keys, tokens, or private credentials are stored in source code.
- **Sensitive Local Config Excluded:** `android/local.properties`, `.env*`, keylogger binaries, and session logs are excluded via `.gitignore`.
- **Offline-First Local Isolation:** User profile, bookmarks, learning progress, and settings are stored locally on-device via `SharedPreferences` without transmitting personal data externally.
- **Defensive Input & JSON Handling:** Profile and mentorship forms trim/validate inputs, and storage readers handle corrupt or missing JSON safely with typed defaults.

---

## 13. Future Enhancements

- **Remote Sync & Outbox Queue:** Add a connectivity-aware `SyncService` to synchronize queued mentorship requests, bookmarks, and progress with a backend API.
- **SQLite / Drift Migration:** Upgrade local JSON storage to Drift (SQLite) for relational queries across large artisan and craft catalogs.
- **Audio & Video Oral Histories:** Embed offline-cacheable audio/video recordings of master artisans demonstrating techniques.
- **Live Mentorship Messaging:** Real-time feedback threads and scheduled check-in reminders between mentors and apprentices.

---

## 14. Contributions

1. Fork or branch from `main` using a descriptive branch name (e.g., `feat/offline-audio-stories`).
2. Keep features modular under `Source-Code/lib/features/<feature>/` following `domain/`, `data/`, and `presentation/` separation.
3. Verify code quality before committing:
   ```powershell
   cd Source-Code
   flutter analyze
   flutter test
   ```
4. Follow Conventional Commits (`feat(...)`, `fix(...)`, `docs(...)`) and update `CHANGELOG.md` for milestone progressions.
