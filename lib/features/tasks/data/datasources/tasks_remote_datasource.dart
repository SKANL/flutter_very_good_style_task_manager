import 'package:v2_smart_task_manager/core/network/dio_client.dart';
import 'package:v2_smart_task_manager/features/tasks/data/models/task_model.dart';

/// Remote data source for tasks using JSONPlaceholder API
class TasksRemoteDataSource {
  /// Creates a [TasksRemoteDataSource]
  TasksRemoteDataSource(this._dioClient);

  final DioClient _dioClient;

  /// Creates a new task via POST request
  Future<TaskModel> createTask(TaskModel task) async {
    final response = await _dioClient.post(
      '/posts',
      data: task.toJson(),
    );
    return TaskModel.fromJson(response.data as Map<String, dynamic>);
  }

  /// Fetches task details by ID via GET request
  Future<TaskModel> getTaskDetails(int taskId) async {
    final response = await _dioClient.get('/posts/$taskId');
    return TaskModel.fromJson(response.data as Map<String, dynamic>);
  }

  /// Fetches all tasks via GET request
  Future<List<TaskModel>> getAllTasks() async {
    final response = await _dioClient.get('/posts');
    final data = response.data as List<dynamic>;
    return data
        .map((json) => TaskModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
