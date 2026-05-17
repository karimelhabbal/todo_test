import 'package:flutter/widgets.dart';
import 'package:todo_test/data/models/task.dart';

class AddNewTaskState {
  final String title;
  final String description;
  final TaskPriority? priority;
  final DateTime? dueDate;
  final String? imagePath;

  AddNewTaskState({
    this.title = '',
    this.description = '',
    this.priority,
    this.dueDate,
    this.imagePath,
  });

  AddNewTaskState copyWith({
    String? title,
    String? description,
    TaskPriority? priority,
    DateTime? dueDate,
    String? imagePath,
    Widget? imageWidget,
  }) {
    return AddNewTaskState(
      title: title ?? this.title,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      dueDate: dueDate ?? this.dueDate,
      imagePath: imagePath ?? this.imagePath,
    );
  }
}
