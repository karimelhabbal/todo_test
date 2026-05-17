// class TaskDetailState {
//   final String taskTitle;
//   final String taskDesc;
//   final String taskDateText;
//   final DateTime? taskSelctedDate;

//   TaskDetailState({
//     this.taskTitle = '',
//     this.taskDesc = '',
//     this.taskDateText = '',
//     this.taskSelctedDate,
//   });

//   TaskDetailState copyWith({
//     String? taskTitle,
//     String? taskDesc,
//     String? taskDateText,
//     DateTime? taskSelctedDate,
//   }) {
//     return TaskDetailState(
//       taskTitle: taskTitle ?? this.taskTitle,
//       taskDesc: taskDesc ?? this.taskDesc,
//       taskDateText: taskDateText ?? this.taskDateText,
//       taskSelctedDate: taskSelctedDate ?? this.taskSelctedDate,
//     );
//   }
// }

import 'package:equatable/equatable.dart';

import '../../data/models/task.dart';

abstract class TaskDetailsState extends Equatable {
  const TaskDetailsState();
  @override
  List<Object> get props => [];
}

class TaskDetailsInitial extends TaskDetailsState {}

class TaskDetailsLoaded extends TaskDetailsState {
  final Task task;
  const TaskDetailsLoaded(this.task);
  @override
  List<Object> get props => [task];
}

class TaskDetailsUpdating extends TaskDetailsState {
  final Task task;
  const TaskDetailsUpdating(this.task);
  @override
  List<Object> get props => [task];
}

class TaskDetailsUpdateSuccess extends TaskDetailsState {
  final String message;
  const TaskDetailsUpdateSuccess(this.message);
  @override
  List<Object> get props => [message];
}

class TaskDetailsUpdateFailure extends TaskDetailsState {
  final String error;
  const TaskDetailsUpdateFailure(this.error);
  @override
  List<Object> get props => [error];
}

class TaskDetailsDeleting extends TaskDetailsState {
  final Task task;
  const TaskDetailsDeleting(this.task);
  @override
  List<Object> get props => [task];
}

class TaskDetailsDeleteSuccess extends TaskDetailsState {}

class TaskDetailsDeleteFailure extends TaskDetailsState {
  final String error;
  const TaskDetailsDeleteFailure(this.error);
  @override
  List<Object> get props => [error];
}
