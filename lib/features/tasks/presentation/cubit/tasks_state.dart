part of 'tasks_cubit.dart';

/// States for the tasks feature
@freezed
class TasksState with _$TasksState {
  /// Initial state
  const factory TasksState.initial() = _Initial;

  /// Loading state
  const factory TasksState.loading() = _Loading;

  /// Creating task state
  const factory TasksState.creating() = _Creating;

  /// Tasks loaded successfully
  const factory TasksState.loaded(List<Task> tasks) = _Loaded;

  /// Task created successfully
  const factory TasksState.created(Task task) = _Created;

  /// Task details loaded
  const factory TasksState.taskDetails(Task task) = _TaskDetails;

  /// Error state
  const factory TasksState.error(String message) = _Error;
}
