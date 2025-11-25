import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:libraries/lottie_rive/shared_pref/local_storage_service.dart';
import 'package:lottie/lottie.dart';

enum SharpeningState { initial, running, paused, completed }

class SharpeningViewModel extends ChangeNotifier {
  final LocalStorageService _storageService = LocalStorageService();

  LottieComposition? _composition;
  LottieComposition? get composition => _composition;

  SharpeningState _state = SharpeningState.initial;
  SharpeningState get state => _state;

  double _currentProgress = 0.0;
  double get currentProgress => _currentProgress;

  Timer? _timer;

  static const double _progressIncrement = 0.01;
  static const Duration _tickDuration = Duration(milliseconds: 500);

  void setComposition(LottieComposition? composition) {
    _composition = composition;
    notifyListeners();
  }

  Future<void> initializeProgress() async {
    _currentProgress = await _storageService.loadProgress();

    if (_currentProgress >= 1.0) {
      _state = SharpeningState.completed;
    } else if (_currentProgress > 0.0) {
      _state = SharpeningState.paused;
    } else {
      _state = SharpeningState.initial;
    }
    notifyListeners();
  }

  void startSharpening() {
    if (_state == SharpeningState.completed) return;

    _state = SharpeningState.running;
    notifyListeners();

    _timer?.cancel();

    // Simülasyonu başlat
    _timer = Timer.periodic(_tickDuration, (timer) {
      if (_currentProgress < 1.0) {
        _currentProgress += _progressIncrement;

        if (_currentProgress >= 1.0) {
          _currentProgress = 1.0;
          timer.cancel();
          _completeSharpening();
        }
        notifyListeners();
      }
    });
  }

  void pauseSharpening() {
    if (_state == SharpeningState.running) {
      _timer?.cancel();
      _state = SharpeningState.paused;

      _storageService.saveProgress(_currentProgress);
      notifyListeners();
    }
  }

  void resetSharpening() {
    _timer?.cancel();
    _currentProgress = 0.0;
    _state = SharpeningState.initial;
    _storageService.saveProgress(0.0);
    notifyListeners();
  }

  void _completeSharpening() {
    _timer?.cancel();
    _state = SharpeningState.completed;
    _storageService.saveProgress(1.0);
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
