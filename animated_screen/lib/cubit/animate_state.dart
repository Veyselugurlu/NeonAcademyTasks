class AnimationState {
  final bool isVisible;
  final double yOffset;
  final double currentSize;
  final bool isRotating; // Rotasyon durumunu kontrol etmek için

  const AnimationState({
    required this.isVisible,
    required this.yOffset,
    required this.currentSize,
    required this.isRotating,
  });

  // Başlangıç durumu
  factory AnimationState.initial() => const AnimationState(
    isVisible: true,
    yOffset: 0.0,
    currentSize: 100.0,
    isRotating: false,
  );

  // Yeni durumu (state) kopyalamak ve değiştirmek için metot
  AnimationState copyWith({
    bool? isVisible,
    double? yOffset,
    double? currentSize,
    bool? isRotating,
  }) {
    return AnimationState(
      isVisible: isVisible ?? this.isVisible,
      yOffset: yOffset ?? this.yOffset,
      currentSize: currentSize ?? this.currentSize,
      isRotating: isRotating ?? this.isRotating,
    );
  }
}
