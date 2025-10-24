import 'package:v2_smart_task_manager/features/tasks/domain/entities/task.dart';

/// Repository interface for tasks
abstract class TasksRepository {
  /// Creates a new task
  Future<Task> createTask(Task task);

  /// Retrieves a task by its ID
  Future<Task> getTaskDetails(int taskId);

  /// Retrieves all tasks
  Future<List<Task>> getAllTasks();
}
