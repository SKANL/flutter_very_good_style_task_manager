import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:v2_smart_task_manager/features/tasks/presentation/cubit/tasks_cubit.dart';
import 'package:v2_smart_task_manager/features/tasks/presentation/widgets/app_back_button.dart';
import 'package:v2_smart_task_manager/features/tasks/presentation/widgets/task_form.dart';


/// Page for creating a new task
class CreateTaskPage extends StatelessWidget {
  /// Creates a [CreateTaskPage]
  const CreateTaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        leading: const AppBackButton(),
        title: const Text('Create New Task'),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: BlocConsumer<TasksCubit, TasksState>(
        listener: (context, state) {
          state.when(
            initial: () {},
            loading: () {},
            creating: () {},
            loaded: (_) {},
            created: (task) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('✅ Task created successfully! ID: ${task.id}'),
                  backgroundColor: Colors.green,
                ),
              );
              // Navigate to task details. Use push so Back returns to
              // the Create screen or previous route instead of replacing it.
              unawaited(context.push('/tasks/${task.id}'));
            },
            taskDetails: (_) {},
            error: (message) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('❌ $message'),
                  backgroundColor: Colors.red,
                ),
              );
            },
          );
        },
        builder: (context, state) {
          final isLoading = state.maybeWhen(
            creating: () => true,
            orElse: () => false,
          );

          return Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(24),
                child: TaskForm(
                  onSubmit: (title, description) {
                    unawaited(
                      context.read<TasksCubit>().createTask(title, description),
                    );
                  },
                ),
              ),
              if (isLoading)
                const ColoredBox(
                  color: Colors.black26,
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
