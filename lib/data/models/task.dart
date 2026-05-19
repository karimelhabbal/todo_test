import 'dart:convert';

enum TaskPriority {
  high,
  medium,
  low;

  static TaskPriority fromString(String? value) {
    switch (value) {
      case ('low'):
        return TaskPriority.low;
      case ('medium'):
        return TaskPriority.medium;

      default:
        return TaskPriority.high;
    }
  }

  String toJson() => name;
}

enum TaskStatus {
  waiting,
  inProgress,
  finished;

  static TaskStatus fromString(String? value) {
    switch (value) {
      case ('waiting'):
        return TaskStatus.waiting;
      case ('inProgress'):
        return TaskStatus.inProgress;

      default:
        return TaskStatus.finished;
    }
  }

  String toJson() => name;
}

class Task {
  final String id;
  final String userId;
  final String taskTitle;
  final String taskDesc;
  final DateTime taskDueDate;
  final TaskPriority taskPriority;
  final TaskStatus taskStatus;
  final String? imagePath;

  Task({
    required this.id,
    required this.userId,
    required this.taskTitle,
    required this.taskDesc,
    required this.taskDueDate,
    required this.taskPriority,
    required this.taskStatus,
    this.imagePath,
  });

  Task copyWith({
    String? id,
    String? userId,
    String? taskTitle,
    String? taskDesc,
    DateTime? taskDueDate,
    TaskPriority? taskPriority,
    TaskStatus? taskStatus,
    String? imagePath,
  }) {
    return Task(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      taskTitle: taskTitle ?? this.taskTitle,
      taskDesc: taskDesc ?? this.taskDesc,
      taskDueDate: taskDueDate ?? this.taskDueDate,
      taskPriority: taskPriority ?? this.taskPriority,
      taskStatus: taskStatus ?? this.taskStatus,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'userId': userId,
      'taskTitle': taskTitle,
      'taskDesc': taskDesc,
      'taskDueDate': taskDueDate.toIso8601String(),
      'taskPriority': taskPriority.toJson(),
      'taskStatus': taskStatus.toJson(),
      'imagePath': imagePath,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'] as String,
      userId: map['userId'] as String,
      taskTitle: map['taskTitle'] as String,
      taskDesc: map['taskDesc'] as String,
      taskDueDate: map['taskDueDate'] != null ? DateTime.parse(map['taskDueDate']) : DateTime.now(),
      taskPriority: TaskPriority.fromString(map['taskPriority'] as String?),
      taskStatus: TaskStatus.fromString(map['taskStatus'] as String?),
      imagePath: map['imagePath'] as String?,
    );
  }

  String toJson() => json.encode(toMap());

  factory Task.fromJson(String source) => Task.fromMap(json.decode(source) as Map<String, dynamic>);
}
