import 'package:flutter/foundation.dart';
import '../../features/bookmarks/data/local_bookmark_repository.dart';

/// Reactive bookmark store backed by BookmarkRepository.
class BookmarkStore extends ChangeNotifier {
  BookmarkStore(this._repository);

  final BookmarkRepository _repository;
  Set<String> _ids = {'art_1', 'craft_1', 'story_1', 'learn_1'};

  Set<String> get ids => Set.unmodifiable(_ids);

  bool isBookmarked(String id) => _ids.contains(id);

  Future<void> init() async {
    _ids = await _repository.loadBookmarkIds();
    notifyListeners();
  }

  Future<void> toggle(String id) async {
    if (_ids.contains(id)) {
      _ids.remove(id);
    } else {
      _ids.add(id);
    }
    notifyListeners();
    await _repository.saveBookmarkIds(_ids);
  }

  Future<void> remove(String id) async {
    if (_ids.remove(id)) {
      notifyListeners();
      await _repository.saveBookmarkIds(_ids);
    }
  }

  Future<void> clearAll() async {
    if (_ids.isEmpty) return;
    _ids.clear();
    notifyListeners();
    await _repository.saveBookmarkIds(_ids);
  }
}
