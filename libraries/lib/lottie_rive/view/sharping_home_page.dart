import 'package:flutter/material.dart';
import 'package:libraries/lottie_rive/viewmodel/shareping_viewmodel.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class HomePageSharping extends StatefulWidget {
  const HomePageSharping({super.key});

  @override
  State<HomePageSharping> createState() => _HomePageSharpingState();
}

class _HomePageSharpingState extends State<HomePageSharping>
    with TickerProviderStateMixin {
  late final AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final viewModel = Provider.of<SharpeningViewModel>(
        context,
        listen: false,
      );
      viewModel.initializeProgress();
      _animationController.value = viewModel.currentProgress;
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _updateLottieProgress(SharpeningViewModel viewModel) {
    _animationController.value = viewModel.currentProgress;
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<SharpeningViewModel>(context);

    _updateLottieProgress(viewModel);

    final isRunning = viewModel.state == SharpeningState.running;
    final isCompleted =
        viewModel.state == SharpeningState.completed; // karşılaştırma
    final isInitial = viewModel.state == SharpeningState.initial;
    final progressPercent = (viewModel.currentProgress * 100).toStringAsFixed(
      0,
    );

    String buttonText =
        isCompleted
            ? "MISSION COMPLETE"
            : isRunning
            ? "PAUSE DECRYPTION"
            : (viewModel.currentProgress > 0.0
                ? "RESUME DECRYPTION"
                : "START DECRYPTION");

    IconData buttonIcon =
        isCompleted
            ? Icons.check_circle
            : isRunning
            ? Icons.pause
            : Icons.play_arrow;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "WWII Photo Sharpening",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.indigo,
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                isCompleted ? "IMAGE SHARPENED" : "SHARPENING IN PROGRESS...",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: isCompleted ? Colors.green : Colors.indigo,
                ),
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: 250,
                height: 250,
                child: Lottie.asset(
                  'assets/lottie/animation.json',
                  controller: _animationController,
                  repeat: false,
                  animate: true,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                "Progress: $progressPercent%",
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 40),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed:
                        isCompleted
                            ? null
                            : isRunning
                            ? viewModel.pauseSharpening
                            : viewModel.startSharpening,
                    icon: Icon(buttonIcon, color: Colors.white),
                    label: Text(
                      buttonText,
                      style: const TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isRunning ? Colors.orange : Colors.green,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const SizedBox(width: 20),

                  // Sıfırlama Düğmesi
                  if (!isRunning && !isInitial)
                    TextButton.icon(
                      onPressed: viewModel.resetSharpening,
                      icon: const Icon(Icons.refresh, color: Colors.red),
                      label: const Text(
                        "RESET",
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
