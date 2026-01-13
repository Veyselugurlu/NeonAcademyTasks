import 'package:shared_preferences/shared_preferences.dart';

class CacheManager {
  static CacheManager? _instance;
  static CacheManager get instance {
    _instance ??= CacheManager._init();
    return _instance!;
  }

  CacheManager._init();

  Future<SharedPreferences> getInstance() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs;
  }

  void clearCache() async {
    final prefs = await getInstance();
    await prefs.clear();
  }

  void removeKey(CacheKeys key) async {
    final prefs = await getInstance();
    await prefs.remove(key.name);
  }

  Future<void> setString(CacheKeys key, String value) async {
    final prefs = await getInstance();
    await prefs.setString(key.name, value);
  } 
  Future<String?> getString(CacheKeys key) async {
    final prefs = await getInstance();
    return prefs.getString(key.name);
  }
  Future<void> setInt(CacheKeys key, int value) async {
    final prefs = await getInstance();
    await prefs.setInt(key.name, value);
  }
  Future<int?> getInt(CacheKeys key) async {
    final prefs = await getInstance();
    return prefs.getInt(key.name);
  }
}

enum CacheKeys { placeName, visitCount, visited }

class DestinationService {
  CacheManager get cacheManager => CacheManager.instance;

  void createDestianation(String name, int visitCount) {
    cacheManager.setString(CacheKeys.placeName, name);
    cacheManager.setInt(CacheKeys.visitCount, visitCount);
  }
}