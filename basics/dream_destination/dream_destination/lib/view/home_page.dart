import 'package:dream_destination/viewmodel/destination_viewmodel.dart';
import 'package:dream_destination/widgets/text_fields.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<DreamDestinationViewModel>().loadAll());
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<DreamDestinationViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("MY DREAM DESTINATION"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Center(
          child: Column(
            children: [
              CustomTextField(
                controller: vm.nameController,
                label: "Place name",
                hint: "Enter a place name...",
                prefixIcon: Icons.place,
              ),
              SizedBox(height: 10),
              CustomTextField(
                controller: vm.visitCountController,
                label: "visit count",
                hint: "enter a visit count",
                prefixIcon: Icons.countertops,
              ),
              Row(
                children: [
                  const Text("Visited"),
                  Transform.scale(
                    scale: 1.3,
                    child: Checkbox(
                      value: vm.tempVisited,
                      onChanged: vm.toggleTempVisited,
                      activeColor: Colors.blueAccent,
                      checkColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: vm.saveAll,
                child: const Text("Save"),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                ),
              ),
              const SizedBox(height: 40),
              if (vm.savedName != null) ...[
                Text("Place: ${vm.savedName}"),
                Text("Visit count: ${vm.savedVisitCount}"),
                Text("Visited: ${vm.savedVisited}"),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
