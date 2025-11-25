import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const String _progressKey = 'sharpening_progress';

  Future<void> saveProgress(double progress) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_progressKey, progress);
    print(
      'Service: İlerleme kaydedildi: ${(progress * 100).toStringAsFixed(0)}%',
    );
  }

  Future<double> loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final progress = prefs.getDouble(_progressKey) ?? 0.0;
    print(
      'Service: Kaydedilen ilerleme yüklendi: ${(progress * 100).toStringAsFixed(0)}%',
    );
    return progress;
  }
}
