// import 'package:flutter/material.dart';
// import 'package:hive_flutter/adapters.dart';
// import 'package:others/hive/model/hive.dart';
// import 'package:others/main.dart';

// class TaskScreen extends StatefulWidget {
//   const TaskScreen({super.key});

//   @override
//   State<TaskScreen> createState() => _TaskScreenState();
// }

// class _TaskScreenState extends State<TaskScreen> {
//   void addTask(String title, String description) {
//     final newTask = Task(
//       title: title,
//       description: description,
//       creationDate: DateTime.now(),
//     );
//     taskBox.add(newTask);
//     setState(() {});
//   }

//   List<Task> getAllTasks() {
//     return taskBox.values.toList();
//   }

//   void toggleTaskStatus(Task task) {
//     task.isCompleted = !task.isCompleted;

//     task.save();
//     setState(() {});
//   }

//   void deleteTask(Task task) {
//     task.delete();
//     setState(() {});
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         centerTitle: true,
//         title: const Text('TaskMaster (Hive Örneği)'),
//       ),
//       body: ValueListenableBuilder(
//         // Hive kutusundaki değişiklikleri dinle
//         valueListenable: taskBox.listenable(),
//         builder: (context, Box<Task> box, _) {
//           if (box.values.isEmpty) {
//             return const Center(
//               child: Text('Hiç görev yok. Bir görev ekleyin!'),
//             );
//           }

//           final tasks = box.values.toList();

//           return ListView.builder(
//             itemCount: tasks.length,
//             itemBuilder: (context, index) {
//               final task = tasks[index];
//               return ListTile(
//                 title: Text(
//                   task.title,
//                   style: TextStyle(
//                     decoration:
//                         task.isCompleted ? TextDecoration.lineThrough : null,
//                   ),
//                 ),
//                 subtitle: Text(task.description),
//                 leading: Checkbox(
//                   value: task.isCompleted,
//                   onChanged: (_) => toggleTaskStatus(task),
//                 ),
//                 trailing: IconButton(
//                   icon: const Icon(Icons.delete, color: Colors.red),
//                   onPressed: () => deleteTask(task),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () => _showAddTaskDialog(context),
//         child: const Icon(Icons.add),
//       ),
//     );
//   }

//   void _showAddTaskDialog(BuildContext context) {
//     final titleController = TextEditingController();
//     final descController = TextEditingController();

//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text('Yeni Görev Ekle'),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               TextField(
//                 controller: titleController,
//                 decoration: const InputDecoration(labelText: 'Başlık'),
//               ),
//               TextField(
//                 controller: descController,
//                 decoration: const InputDecoration(labelText: 'Açıklama'),
//               ),
//             ],
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.of(context).pop(),
//               child: const Text('İptal'),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 if (titleController.text.isNotEmpty) {
//                   addTask(titleController.text, descController.text);
//                   Navigator.of(context).pop();
//                 }
//               },
//               child: const Text('Ekle'),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
