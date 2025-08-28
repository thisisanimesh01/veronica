import 'package:flutter/material.dart';
import '../utils/db_helper.dart';
import '../models/task.dart';
import '../services/notification_service.dart';

class AddTask extends StatefulWidget {
  const AddTask({super.key});

  @override
  State<AddTask> createState() => _AddTaskState();
}

class _AddTaskState extends State<AddTask> {
  final titleController = TextEditingController();
  final descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Task")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          TextField(
            controller: titleController,
            decoration: const InputDecoration(labelText: "Title"),
          ),
          TextField(
            controller: descController,
            decoration: const InputDecoration(labelText: "Description"),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () async {
              final task = Task(
                title: titleController.text,
                description: descController.text,
                date: DateTime.now().toString(),
              );
              await DBHelper.insertTask(task);

              // Schedule weekly reminder
              await NotificationService.scheduleWeeklyNotification(
                "Weekly Task Check",
                "Check progress on: ${task.title}",
              );

              Navigator.pop(context);
            },
            child: const Text("Save Task"),
          ),
        ]),
      ),
    );
  }
}
