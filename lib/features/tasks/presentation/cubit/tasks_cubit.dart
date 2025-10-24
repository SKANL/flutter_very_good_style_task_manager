import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:v2_smart_task_manager/core/network/network_exceptions.dart';
import 'package:v2_smart_task_manager/features/tasks/domain/entities/task.dart';
import 'package:v2_smart_task_manager/features/tasks/domain/repositories/tasks_repository.dart';

part 'tasks_state.dart';
part 'tasks_cubit.freezed.dart';

/// Cubit for managing tasks state
class TasksCubit extends Cubit<TasksState> {
  /// Creates a [TasksCubit]
  TasksCubit(this._repository) : super(const TasksState.initial());

  final TasksRepository _repository;

  /// Loads all tasks
  Future<void> loadTasks() async {
    emit(const TasksState.loading());
    try {
      final tasks = await _repository.getAllTasks();
      emit(TasksState.loaded(tasks));
    } on NetworkException catch (e) {
      emit(TasksState.error(e.message));
    } on Exception catch (e) {
      emit(TasksState.error('Unexpected error: $e'));
    }
  }

  /// Creates a new task
  Future<Task?> createTask(String title, String description) async {
    emit(const TasksState.creating());
    try {
      final task = Task(title: title, description: description);
      final createdTask = await _repository.createTask(task);
      emit(TasksState.created(createdTask));
      return createdTask;
    } on NetworkException catch (e) {
      emit(TasksState.error(e.message));
      return null;
    } on Exception catch (e) {
      emit(TasksState.error('Failed to create task: $e'));
      return null;
    }
  }

  /// Loads task details by ID
  Future<void> loadTaskDetails(int taskId) async {
    emit(const TasksState.loading());
    try {
      final task = await _repository.getTaskDetails(taskId);
      emit(TasksState.taskDetails(task));
    } on NetworkException catch (e) {
      emit(TasksState.error(e.message));
    } on Exception catch (e) {
      emit(TasksState.error('Failed to load task: $e'));
    }
  }

  /// Resets state to initial
  void reset() {
    emit(const TasksState.initial());
  }
}
