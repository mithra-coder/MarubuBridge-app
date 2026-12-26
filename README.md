# MarabuBridge

## 1. Application Name
**MarabuBridge** — Traditional Indian Artisan Skill-Transfer & Heritage Learning Platform

## 2. Application ID
- **Package / Application ID:** `com.example.marabubridge`
- **Project Name:** `marabubridge`
- **Target Platforms:** Android & Responsive Web

## 3. Application Features
- **Cultural Onboarding:** 4-screen onboarding flow with a custom-painted `MarabuBridgeLogo`, cultural motifs, and smooth parallax/fade-slide transitions.
- **Home Dashboard:** Personalized overview featuring Featured Artisans, Popular Crafts, Learning Activities, Heritage Highlights, and live search.
- **Artisan Discovery & Profiles:** Searchable artisan directory with craft and state filters, plus detailed profiles covering biography, lineage, core expertise, skill proficiency bars, tools/materials, and mentorship availability.
- **Craft Categories & Craft Details:** Traditional Indian craft catalog with custom cultural artwork banners, difficulty filters, cultural history, materials, tools, core techniques, and learning opportunities.
- **Heritage Stories:** Filterable oral histories, traditional knowledge, and artisan experiences with a dedicated reader and key takeaways.
- **Learning Hub, Lesson Details & Interactive Quizzes:** Beginner guides, category and skill-level filters, step-by-step lesson checklists, completion tracking, and interactive craft quizzes with live scoring, instant feedback, and answer review.
- **Mentorship:** Mentor explorer, focus-area request composer with offline queuing, and request status tracking (`Queued Offline`, `Pending Review`, `Accepted`, `Session Scheduled`).
- **Persistent Bookmarks, Progress & Editable Profile:** Offline-first saving/removal of artisans, crafts, stories, and lessons; Learning Progress Dashboard with statistics and achievements; editable learner profile (personal details, interests, selected skills).
- **Settings:** Persistent theme selection (`System`, `Light`, `Dark`), notification toggles, language preferences, accessibility controls (larger text scale, high contrast, reduce motion), and app info.

## 4. End Users
- **Craft Apprentices & Learners:** Individuals seeking structured, step-by-step guidance in traditional Indian crafts such as handloom weaving, terracotta pottery, Madhubani folk art, lost-wax bronze casting, indigo block printing, and rosewood inlay.
- **Master Artisans & Mentors:** Traditional craftspeople sharing their craft lineage, techniques, oral histories, and mentorship availability.
- **Design Students, Educators & Cultural Enthusiasts:** Users exploring regional heritage stories, traditional materials, and authentic craft knowledge offline.

## 5. Technical Flow
1. **App Initialization (`lib/main.dart`):**
   - Initializes `AppRepositories.create()` backed by `LocalKeyValueStore` (`SharedPreferences`).
   - Hydrates reactive stores (`BookmarkStore`, `UserProfileStore`, `LearningProgressStore`, `AppSettingsStore`) before rendering.
   - Wraps `MaterialApp` in a `ListenableBuilder` listening to `AppSettingsStore` to apply `ThemeMode`, `TextScaler`, `highContrast`, and `reduceMotion` live across the app.
2. **Navigation & Responsive Shell:**
   - Launches into `OnboardingScreen` and transitions via `PageRouteBuilder` (with `Hero` logo handoff) to `DashboardScreen`.
   - `DashboardScreen` adapts between a mobile `NavigationBar` (`< 900px`) and a desktop/web `NavigationRail` + `ResponsiveCenter` (`>= 900px`) across five tabs: **Home**, **Artisans**, **Learn**, **Mentors**, and **Saved**.
3. **Model & Repository Persistence Flow:**
   - **Domain Models** (`UserProfile`, `Artisan`, `CraftCategory`, `CraftLesson`, `LearningProgress`, `AppSettings`) implement `toJson()` / `fromJson()`.
   - **Local Repositories** (`LocalUserRepository`, `LocalArtisanRepository`, `LocalCraftRepository`, `LocalLessonRepository`, `LocalBookmarkRepository`, `LocalProgressRepository`) seed initial offline data on first launch and persist all user edits, bookmarks, lesson completions, and quiz scores locally.
