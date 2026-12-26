import '../../../core/persistence/local_key_value_store.dart';
import '../domain/learning_models.dart';

abstract class LessonRepository {
  Future<List<CraftLesson>> getLessons();
  Future<void> saveLessons(List<CraftLesson> lessons);
}

class LocalLessonRepository implements LessonRepository {
  LocalLessonRepository(this._store);

  static const String _storageKey = 'marabubridge_lessons_v1';
  final LocalKeyValueStore _store;

  @override
  Future<List<CraftLesson>> getLessons() async {
    final raw = _store.getJsonList(_storageKey);
    if (raw != null && raw.isNotEmpty) {
      return raw.map(CraftLesson.fromJson).toList();
    }
    await saveLessons(kCraftLessons);
    return List<CraftLesson>.from(kCraftLessons);
  }

  @override
  Future<void> saveLessons(List<CraftLesson> lessons) =>
      _store.setJsonList(_storageKey, lessons.map((l) => l.toJson()).toList());
}
