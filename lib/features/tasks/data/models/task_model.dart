import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:v2_smart_task_manager/features/tasks/domain/entities/task.dart';

part 'task_model.freezed.dart';
part 'task_model.g.dart';

/// Task model for JSON serialization
@freezed
class TaskModel with _$TaskModel {
  /// Creates a [TaskModel]
  const factory TaskModel({
    required String title,
    required String body,
    int? id,
    @Default(false) bool completed,
  }) = _TaskModel;

  const TaskModel._();

  /// Creates a [TaskModel] from JSON
  factory TaskModel.fromJson(Map<String, dynamic> json) =>
      _$TaskModelFromJson(json);

  /// Creates a [TaskModel] from a domain entity
  factory TaskModel.fromEntity(Task task) {
    return TaskModel(
      title: task.title,
      body: task.description,
      id: task.id,
      completed: task.completed,
    );
  }

  /// Converts this model to a domain entity
  Task toEntity() {
    return Task(
      title: title,
      description: body,
      id: id,
      completed: completed,
    );
  }
}
