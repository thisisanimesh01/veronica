import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:veronica/providers/app_provider.dart';
import 'package:veronica/screens/progress_screen.dart';
import 'package:veronica/widgets/progress_bar.dart';
import 'package:veronica/widgets/task_tile.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Consumer<AppProvider>(
          builder: (context, provider, child) {
            double progress = 0.0;
            if (provider.tasks.isNotEmpty) {
              progress = provider.completedTasks.length / provider.tasks.length;
            }

            return ListView(
              padding: const EdgeInsets.all(20.0),
              children: [
                // Header
                Text('Hi, Hero!', style: textTheme.displayLarge),
                const SizedBox(height: 4),
                Text(
                  'You have ${provider.pendingTasks.length} pending task${provider.pendingTasks.length == 1 ? '' : 's'}',
                  style: textTheme.bodyMedium,
                ),
                const SizedBox(height: 24),

                // Weekly Progress
                const Text('Weekly Progress', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 12),
                ProgressBar(progress: progress),
                const SizedBox(height: 30),

                // Today's Tasks
                const Text('Today', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 12),
                if (provider.pendingTasks.isEmpty)
                  const Center(child: Text("You're all caught up! ✨", style: TextStyle(color: Colors.grey)))
                else
                  ...provider.pendingTasks.map((task) => TaskTile(task: task)).toList(),
                
                const SizedBox(height: 30),

                // Completed Tasks
                const Text('Completed', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 12),
                if (provider.completedTasks.isEmpty)
                  const Center(child: Text("No tasks completed yet.", style: TextStyle(color: Colors.grey)))
                else
                  ...provider.completedTasks.map((task) => TaskTile(task: task)).toList(),
              ],
            );
          },
        ),
      ),
    );
  }
}