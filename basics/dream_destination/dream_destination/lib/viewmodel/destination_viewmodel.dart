import 'package:dream_destination/cache_manager/cache_manager.dart';
import 'package:flutter/material.dart';

class DreamDestinationViewModel extends ChangeNotifier {
  TextEditingController nameController = TextEditingController();
  TextEditingController visitCountController = TextEditingController();
  bool tempVisited = false; 
  bool? savedVisited; 

  String? savedName;
  String? savedVisitCount;

  void toggleTempVisited(bool? value) {
    tempVisited = value ?? false;
    notifyListeners();
  }

  Future<void> saveAll() async {
    final name = nameController.text;
    final visitCount = visitCountController.text;

    savedName = name;
    savedVisitCount = visitCount;
    savedVisited = tempVisited;

    await CacheManager.instance.setPlaceName(name);
    await CacheManager.instance.setVisitCount(visitCount);
    await CacheManager.instance.setVisited(tempVisited);

    notifyListeners();
  }

  Future<void> loadAll() async {
    savedName = await CacheManager.instance.getPlaceName();
    savedVisitCount = await CacheManager.instance.getVisitCount();
    savedVisited = await CacheManager.instance.getVisited();

    nameController.text = savedName ?? '';
    visitCountController.text = savedVisitCount ?? '0';
    tempVisited = savedVisited ?? false;

    notifyListeners();
  }
}
