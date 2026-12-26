import '../../../core/persistence/local_key_value_store.dart';
import '../domain/craft_category.dart';

abstract class CraftRepository {
  Future<List<CraftCategory>> getCrafts();
  Future<void> saveCrafts(List<CraftCategory> crafts);
}

class LocalCraftRepository implements CraftRepository {
  LocalCraftRepository(this._store);

  static const String _storageKey = 'marabubridge_crafts_v1';
  final LocalKeyValueStore _store;

  @override
  Future<List<CraftCategory>> getCrafts() async {
    final raw = _store.getJsonList(_storageKey);
    if (raw != null && raw.isNotEmpty) {
      return raw.map(CraftCategory.fromJson).toList();
    }
    await saveCrafts(kCraftCategoriesList);
    return List<CraftCategory>.from(kCraftCategoriesList);
  }

  @override
  Future<void> saveCrafts(List<CraftCategory> crafts) =>
      _store.setJsonList(_storageKey, crafts.map((c) => c.toJson()).toList());
}
