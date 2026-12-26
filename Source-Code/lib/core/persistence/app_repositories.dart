import 'package:shared_preferences/shared_preferences.dart';
import '../../features/artisans/data/local_artisan_repository.dart';
import '../../features/artisans/domain/artisan.dart';
import '../../features/bookmarks/data/local_bookmark_repository.dart';
import '../../features/crafts/data/local_craft_repository.dart';
import '../../features/crafts/domain/craft_category.dart';
import '../../features/learning/data/local_lesson_repository.dart';
import '../../features/learning/domain/learning_models.dart';
import '../../features/profile/data/local_progress_repository.dart';
import '../../features/profile/data/local_user_repository.dart';
import 'local_key_value_store.dart';

/// Central offline-first repository container initialized at app startup.
class AppRepositories {
  AppRepositories._({
    required this.userRepository,
    required this.artisanRepository,
    required this.craftRepository,
    required this.lessonRepository,
    required this.bookmarkRepository,
    required this.progressRepository,
  });

  final UserRepository userRepository;
  final ArtisanRepository artisanRepository;
  final CraftRepository craftRepository;
  final LessonRepository lessonRepository;
  final BookmarkRepository bookmarkRepository;
  final ProgressRepository progressRepository;

  List<Artisan> cachedArtisans = kArtisans;
  List<CraftCategory> cachedCrafts = kCraftCategoriesList;
  List<CraftLesson> cachedLessons = kCraftLessons;

  static Future<AppRepositories> create() async {
    final prefs = await SharedPreferences.getInstance();
    final store = LocalKeyValueStore(prefs);

    final repos = AppRepositories._(
      userRepository: LocalUserRepository(store),
      artisanRepository: LocalArtisanRepository(store),
      craftRepository: LocalCraftRepository(store),
      lessonRepository: LocalLessonRepository(store),
      bookmarkRepository: LocalBookmarkRepository(store),
      progressRepository: LocalProgressRepository(store),
    );

    repos.cachedArtisans = await repos.artisanRepository.getArtisans();
    repos.cachedCrafts = await repos.craftRepository.getCrafts();
    repos.cachedLessons = await repos.lessonRepository.getLessons();
    return repos;
  }
}
