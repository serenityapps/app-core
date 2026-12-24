/// Minimal on-device storage the core needs. Apps back it with
/// shared_preferences; tests use [MemoryKeyValueStore].
abstract interface class KeyValueStore {
  int? getInt(String key);
  bool? getBool(String key);
  String? getString(String key);
  Future<void> setInt(String key, int value);
  Future<void> setBool(String key, bool value);
  Future<void> setString(String key, String value);
}

class MemoryKeyValueStore implements KeyValueStore {
  final Map<String, Object> _values = {};

  @override
  int? getInt(String key) => _values[key] as int?;

  @override
  bool? getBool(String key) => _values[key] as bool?;

  @override
  String? getString(String key) => _values[key] as String?;

  @override
  Future<void> setInt(String key, int value) async => _values[key] = value;

  @override
  Future<void> setBool(String key, bool value) async => _values[key] = value;

  @override
  Future<void> setString(String key, String value) async =>
      _values[key] = value;
}
