import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:v2_smart_task_manager/features/tasks/presentation/cubit/tasks_cubit.dart';
import 'package:v2_smart_task_manager/features/tasks/presentation/widgets/task_card.dart';

/// Page for displaying a list of tasks
class TaskListPage extends StatefulWidget {
  /// Creates a [TaskListPage]
  const TaskListPage({super.key});

  @override
  State<TaskListPage> createState() => _TaskListPageState();
}

class _TaskListPageState extends State<TaskListPage> {
  @override
  void initState() {
    super.initState();
    // Load tasks when page is opened
    unawaited(context.read<TasksCubit>().loadTasks());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('Smart Task Manager'),
        backgroundColor: const Color(0xFF667eea),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              unawaited(context.read<TasksCubit>().loadTasks());
            },
          ),
        ],
      ),
      body: BlocBuilder<TasksCubit, TasksState>(
        builder: (context, state) {
          return state.when(
            initial: () => const Center(
              child: Text('Tap the + button to create a task'),
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
            creating: () => const Center(child: CircularProgressIndicator()),
            loaded: (tasks) {
              if (tasks.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.inbox_outlined,
                        size: 64,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No tasks yet',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tap the + button to create one',
                        style: TextStyle(
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: () async {
                  await context.read<TasksCubit>().loadTasks();
                },
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    final task = tasks[index];
                          return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: TaskCard(
                        task: task,
                        onTap: () {
                          if (task.id != null) {
                            // Use push so the previous page remains in the
                            // navigation stack and Back works as expected.
                            unawaited(context.push('/tasks/${task.id}'));
                          }
                        },
                      ),
                    );
                  },
                ),
              );
            },
            created: (_) => const Center(
              child: Text('Task created! Loading list...'),
            ),
            taskDetails: (_) => const Center(
              child: Text('Showing task details'),
            ),
            error: (message) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 64,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Error',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Text(
                        message,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () {
                        unawaited(context.read<TasksCubit>().loadTasks());
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Use push so CreateTaskPage is pushed on the stack and the
          // AppBar back button can pop back to this list.
          unawaited(context.push('/create-task'));
        },
        backgroundColor: const Color(0xFF667eea),
        icon: const Icon(Icons.add),
        label: const Text('New Task'),
      ),
    );
  }
}
