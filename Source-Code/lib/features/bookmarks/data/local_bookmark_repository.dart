import '../../../core/persistence/local_key_value_store.dart';

abstract class BookmarkRepository {
  Future<Set<String>> loadBookmarkIds();
  Future<void> saveBookmarkIds(Set<String> ids);
}

class LocalBookmarkRepository implements BookmarkRepository {
  LocalBookmarkRepository(this._store);

  static const String _storageKey = 'marabubridge_bookmarks_v1';
  static const Set<String> _defaultIds = {'art_1', 'craft_1', 'story_1', 'learn_1'};
  final LocalKeyValueStore _store;

  @override
  Future<Set<String>> loadBookmarkIds() async {
    if (_store.containsKey(_storageKey)) {
      return (_store.getStringList(_storageKey) ?? const <String>[]).toSet();
    }
    await saveBookmarkIds(_defaultIds);
    return Set<String>.from(_defaultIds);
  }

  @override
  Future<void> saveBookmarkIds(Set<String> ids) =>
      _store.setStringList(_storageKey, ids.toList());
}
