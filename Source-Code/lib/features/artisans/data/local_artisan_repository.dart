import '../../../core/persistence/local_key_value_store.dart';
import '../domain/artisan.dart';

abstract class ArtisanRepository {
  Future<List<Artisan>> getArtisans();
  Future<void> saveArtisans(List<Artisan> artisans);
}

class LocalArtisanRepository implements ArtisanRepository {
  LocalArtisanRepository(this._store);

  static const String _storageKey = 'marabubridge_artisans_v1';
  final LocalKeyValueStore _store;

  @override
  Future<List<Artisan>> getArtisans() async {
    final raw = _store.getJsonList(_storageKey);
    if (raw != null && raw.isNotEmpty) {
      return raw.map(Artisan.fromJson).toList();
    }
    await saveArtisans(kArtisans);
    return List<Artisan>.from(kArtisans);
  }

  @override
  Future<void> saveArtisans(List<Artisan> artisans) =>
      _store.setJsonList(_storageKey, artisans.map((a) => a.toJson()).toList());
}
