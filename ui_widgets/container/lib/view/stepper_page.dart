import 'package:flutter/material.dart';

class StepperPage extends StatefulWidget {
  const StepperPage({super.key});

  @override
  State<StepperPage> createState() => _StepperPageState();
}

class _StepperPageState extends State<StepperPage> {
  int _currentStep = 0;
  int _currentValue = 0;

  final List<int> _values = [0, 5, 10, 15, 20, 25, 30, 35, 40, 45, 50];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 255, 248, 249),
              Color.fromARGB(255, 0, 0, 0),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text(
                "Sarah'nın Sihirli Stepper'ı ",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Center(
                  child: Card(
                    elevation: 10,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    color: Colors.white.withOpacity(0.9),
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          const Text(
                            "Değer 0 ile 50 arasında, 5'er artar ",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Color.fromARGB(255, 0, 0, 0),
                            ),
                          ),
                          const SizedBox(height: 10),

                          LinearProgressIndicator(
                            value: _currentStep / (_values.length - 1),
                            color: const Color.fromARGB(255, 155, 155, 155),
                            backgroundColor: const Color.fromARGB(
                              255,
                              112,
                              127,
                              255,
                            ),
                            minHeight: 10,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          const SizedBox(height: 20),

                          Expanded(
                            child: Stepper(
                              type: StepperType.vertical,
                              currentStep: _currentStep,
                              onStepContinue: () {
                                if (_currentStep < _values.length - 1) {
                                  setState(() {
                                    _currentStep++;
                                    _currentValue = _values[_currentStep];
                                  });
                                }
                              },
                              onStepCancel: () {
                                if (_currentStep > 0) {
                                  setState(() {
                                    _currentStep--;
                                    _currentValue = _values[_currentStep];
                                  });
                                }
                              },
                              steps: _values.map((value) {
                                return Step(
                                  title: Row(
                                    children: [
                                      const SizedBox(width: 8),
                                      Text(
                                        "Değer: $value",
                                        style: TextStyle(
                                          color: _currentValue >= value
                                              ? const Color.fromARGB(
                                                  255,
                                                  15,
                                                  8,
                                                  134,
                                                )
                                              : Colors.black54,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                  content: const SizedBox.shrink(),
                                  isActive: _currentValue >= value,
                                );
                              }).toList(),
                            ),
                          ),

                          const SizedBox(height: 10),
                          Text(
                            "Şu Anki Değer: $_currentValue",
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color.fromARGB(255, 6, 6, 6),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
