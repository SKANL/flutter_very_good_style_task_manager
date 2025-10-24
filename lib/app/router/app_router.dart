import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:v2_smart_task_manager/features/tasks/presentation/pages/create_task_page.dart';
import 'package:v2_smart_task_manager/features/tasks/presentation/pages/task_details_page.dart';
import 'package:v2_smart_task_manager/features/tasks/presentation/pages/task_list_page.dart';

/// Application router configuration
class AppRouter {
  /// Creates the [GoRouter] instance
  static GoRouter createRouter() {
    return GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const TaskListPage(),
        ),
        GoRoute(
          path: '/create-task',
          builder: (context, state) => const CreateTaskPage(),
        ),
        GoRoute(
          path: '/tasks/:id',
          builder: (context, state) {
            final id = int.tryParse(state.pathParameters['id'] ?? '');
            if (id == null) {
              return const Scaffold(
                body: Center(child: Text('Invalid task ID')),
              );
            }
            return TaskDetailsPage(taskId: id);
          },
        ),
      ],
      errorBuilder: (context, state) => Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                'Page not found: ${state.matchedLocation}',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => context.go('/'),
                child: const Text('Go Home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
