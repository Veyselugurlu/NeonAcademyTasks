import 'package:animated_screen/cubit/aniamtion_cubit.dart';
import 'package:animated_screen/cubit/animate_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VikingAnimationsScreen extends StatefulWidget {
  const VikingAnimationsScreen({super.key});

  @override
  State<VikingAnimationsScreen> createState() => _VikingAnimationsScreenState();
}

class _VikingAnimationsScreenState extends State<VikingAnimationsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
  }

  // Cubit'in isRotating durumunu dinler ve Controller'ı yönetir
  void _listenRotationState(BuildContext context, AnimationState state) {
    if (state.isRotating && !_rotationController.isAnimating) {
      _rotationController.repeat(); // Sürekli döndür

      // 2 saniye sonra durdurup, Cubit'i de durdurulmuş duruma getir
      Future.delayed(const Duration(seconds: 2), () {
        if (_rotationController.isAnimating) {
          _rotationController.stop();
          // Cubit durumunu manuel olarak sıfırlıyoruz
          context.read<AnimationCubit>().toggleRotation();
        }
      });
    } else if (!state.isRotating && _rotationController.isAnimating) {
      _rotationController.stop();
    }
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // BlocListener, rotasyon kontrolü gibi yan etkileri (side effects) yönetmek için harika bir yoldur.
    return BlocListener<AnimationCubit, AnimationState>(
      listener: _listenRotationState,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('🛡️ Ulfr\'ın Cubit Büyüleri'),
          backgroundColor: Colors.brown[700],
        ),
        body: BlocBuilder<AnimationCubit, AnimationState>(
          builder: (context, state) {
            // Cubit'i buradan okuyoruz (state.isVisible, state.yOffset vb.)
            final cubit = context.read<AnimationCubit>();

            return Align(
              alignment: Alignment.topCenter,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // --- 1. Görünmezlik Büyüsü ---
                    _buildSectionTitle('1. Görünmezlik Büyüsü'),
                    AnimatedOpacity(
                      opacity: state.isVisible ? 1.0 : 0.0,
                      duration: const Duration(seconds: 1),
                      child: Container(
                        width: 150,
                        height: 50,
                        color: Colors.red[700],
                        alignment: Alignment.center,
                        child: const Text(
                          'Gizli Hazne',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: cubit.toggleVisibility,
                      child: const Text('Gizle/Göster'),
                    ),

                    // --- 2. Döndürme Büyüsü ---
                    _buildSectionTitle('2. Döndürme Büyüsü'),
                    RotationTransition(
                      turns: _rotationController.drive(
                        Tween<double>(begin: 0.0, end: 1.0),
                      ),
                      child: const Icon(
                        Icons.sports_martial_arts,
                        size: 80,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: cubit.toggleRotation,
                      child: const Text('Döndür!'),
                    ),

                    // --- 3. Hareket Büyüsü ---
                    _buildSectionTitle('3. Hareket Büyüsü'),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.easeInOut,
                      transform: Matrix4.translationValues(0, state.yOffset, 0),
                      child: const Text(
                        '⏫ Metin Yükseliyor ⏬',
                        style: TextStyle(fontSize: 20, color: Colors.blue),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: cubit.toggleMovement,
                      child: const Text('Yukarı/Aşağı'),
                    ),

                    // --- 4. Boyut Büyüsü ---
                    _buildSectionTitle('4. Boyut Büyüsü'),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.fastOutSlowIn,
                      width: state.currentSize,
                      height: state.currentSize,
                      decoration: BoxDecoration(
                        color: Colors.green[700],
                        borderRadius: BorderRadius.circular(
                          state.currentSize / 4,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '${state.currentSize.toInt()}x${state.currentSize.toInt()}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: cubit.toggleSize,
                      child: const Text('Büyüt/Küçült'),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 25.0, bottom: 8.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.brown[900],
        ),
      ),
    );
  }
}
