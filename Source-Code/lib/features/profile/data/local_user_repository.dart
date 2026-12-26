import '../../../core/persistence/local_key_value_store.dart';
import '../domain/user_profile.dart';

abstract class UserRepository {
  Future<UserProfile> loadProfile();
  Future<void> saveProfile(UserProfile profile);
}

class LocalUserRepository implements UserRepository {
  LocalUserRepository(this._store);

  static const String _storageKey = 'marabubridge_user_profile_v1';
  final LocalKeyValueStore _store;

  @override
  Future<UserProfile> loadProfile() async {
    final json = _store.getJsonMap(_storageKey);
    if (json != null) {
      return UserProfile.fromJson(json);
    }
    final defaults = UserProfile.fromJson(const {});
    await saveProfile(defaults);
    return defaults;
  }

  @override
  Future<void> saveProfile(UserProfile profile) =>
      _store.setJsonMap(_storageKey, profile.toJson());
}
