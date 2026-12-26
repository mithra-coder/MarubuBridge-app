import '../../../core/persistence/local_key_value_store.dart';
import '../domain/learning_progress.dart';

abstract class ProgressRepository {
  Future<LearningProgress> loadProgress();
  Future<void> saveProgress(LearningProgress progress);
}

class LocalProgressRepository implements ProgressRepository {
  LocalProgressRepository(this._store);

  static const String _storageKey = 'marabubridge_learning_progress_v1';
  final LocalKeyValueStore _store;

  @override
  Future<LearningProgress> loadProgress() async {
    final json = _store.getJsonMap(_storageKey);
    if (json != null) {
      return LearningProgress.fromJson(json);
    }
    await saveProgress(LearningProgress.initial);
    return LearningProgress.initial;
  }

  @override
  Future<void> saveProgress(LearningProgress progress) =>
      _store.setJsonMap(_storageKey, progress.toJson());
}
