import 'package:animated_screen/cubit/animate_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnimationCubit extends Cubit<AnimationState> {
  AnimationCubit() : super(AnimationState.initial());

  // 1. Görünmezlik Büyüsü (Hide/Show)
  void toggleVisibility() {
    emit(state.copyWith(isVisible: !state.isVisible));
  }

  // 2. Döndürme Büyüsü (Rotation)
  void toggleRotation() {
    // Rotasyonu başlatır veya durdurur. Rotasyon döngüsü (repeat) Widget'ta yönetilecektir.
    emit(state.copyWith(isRotating: !state.isRotating));
  }

  // 3. Hareket Büyüsü (Movement)
  void toggleMovement() {
    final newOffset = state.yOffset == 0.0 ? -100.0 : 0.0;
    emit(state.copyWith(yOffset: newOffset));
  }

  // 4. Boyut Büyüsü (Size)
  void toggleSize() {
    final newSize = state.currentSize == 100.0 ? 200.0 : 100.0;
    emit(state.copyWith(currentSize: newSize));
  }
}
