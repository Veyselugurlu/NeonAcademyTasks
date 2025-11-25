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

  Future<void> setPlaceName(String name) async {
    final prefs = await getInstance();
    await prefs.setString(CacheKeys.placeName.name, name);
  }

  Future<void> setVisitCount(String count) async {
    final prefs = await getInstance();
    await prefs.setString(CacheKeys.visitCount.name, count);
  }

  Future<void> setVisited(bool visited) async {
    final prefs = await getInstance();
    await prefs.setBool(CacheKeys.visited.name, visited);
  }

  Future<String?> getPlaceName() async {
    final prefs = await getInstance();
    return prefs.getString(CacheKeys.placeName.name);
  }

  Future<String?> getVisitCount() async {
    final prefs = await getInstance();
    return prefs.getString(CacheKeys.visitCount.name);
  }

  Future<bool?> getVisited() async {
    final prefs = await getInstance();
    return prefs.getBool(CacheKeys.visited.name);
  }
}

enum CacheKeys { placeName, visitCount, visited }
