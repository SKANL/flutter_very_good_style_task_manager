import 'package:flutter/foundation.dart';

/// Task entity representing a task in the domain layer
@immutable
class Task {
  /// Creates a [Task]
  const Task({
    required this.title,
    required this.description,
    this.id,
    this.completed = false,
  });

  /// Task ID (optional, assigned by server)
  final int? id;

  /// Task title
  final String title;

  /// Task description
  final String description;

  /// Task completion status
  final bool completed;

  /// Creates a copy of this task with the given fields replaced
  Task copyWith({
    String? title,
    String? description,
    int? id,
    bool? completed,
  }) {
    return Task(
      title: title ?? this.title,
      description: description ?? this.description,
      id: id ?? this.id,
      completed: completed ?? this.completed,
    );
  }

  @override
  String toString() {
    return 'Task(id: $id, title: $title, '
        'description: $description, completed: $completed)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Task &&
        other.id == id &&
        other.title == title &&
        other.description == description &&
        other.completed == completed;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        title.hashCode ^
        description.hashCode ^
        completed.hashCode;
  }
}
