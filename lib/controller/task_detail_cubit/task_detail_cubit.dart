// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:intl/intl.dart';
// import 'package:todo_test/controller/task_detail_cubit/task_detail_state.dart';

// class TaskDetailCubit extends Cubit<TaskDetailState> {
//   TaskDetailCubit() : super(TaskDetailState());

//   void selectDate(BuildContext context) async {
//     DateTime? selDate = await showDatePicker(
//       context: context,
//       firstDate: DateTime(2026),
//       lastDate: DateTime(2100),
//     );
//     if (selDate != null) {
//       emit(
//         state.copyWith(
//           taskSelctedDate: selDate,
//           taskDateText: DateFormat('dd MMMM ,yyyy').format(selDate),
//         ),
//       );
//     }
//   }

//   void initDate(DateTime? date) {
//     if (date != null) {
//       final formatttedDate = DateFormat('yyyy-MM-dd').format(date);
//       emit(state.copyWith(taskDateText: formatttedDate));
//     }
//   }

//   void updaetTaskDetails(String taskTitle, String taskDesc) {
//     emit(state.copyWith(taskTitle: taskTitle, taskDesc: taskDesc));
//   }
// }

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:todo_test/data/models/task.dart';

import '../../data/repository/task_app_repo.dart';
import 'task_detail_state.dart';

class TaskDetailsCubit extends Cubit<TaskDetailsState> {
  final TaskAppRepo _repo;

  TaskDetailsCubit(this._repo) : super(TaskDetailsInitial());

  void loadTask(Task task) {
    emit(TaskDetailsLoaded(task));
  }

  Future<void> updateTask({
    required String taskId,
    String? title,
    String? desc,
    DateTime? dueDate,
    TaskPriority? priority,
    TaskStatus? status,
  }) async {
    if (state is! TaskDetailsLoaded) return;
    final currentTask = (state as TaskDetailsLoaded).task;

    emit(TaskDetailsUpdating(currentTask));

    try {
      final updatedTask = await _repo.updateTask(
        taskId: taskId,
        taskTitle: title,
        taskDesc: desc,
        taskDueDate: dueDate,
        taskPriority: priority,
        taskStatus: status,
        imagePath: currentTask.imagePath,
      );
      emit(TaskDetailsLoaded(updatedTask));
      emit(TaskDetailsUpdateSuccess('Task updated successfully'));
    } catch (e) {
      emit(TaskDetailsUpdateFailure(e.toString().replaceAll('Exception: ', '')));
      emit(TaskDetailsLoaded(currentTask)); // نرجع التاسك القديمة
    }
  }

  Future<void> deleteTask(String taskId) async {
    if (state is! TaskDetailsLoaded) return;
    final currentTask = (state as TaskDetailsLoaded).task;

    emit(TaskDetailsDeleting(currentTask));

    try {
      await _repo.deleteTask(taskId);
      emit(TaskDetailsDeleteSuccess());
    } catch (e) {
      emit(TaskDetailsDeleteFailure(e.toString().replaceAll('Exception: ', '')));
      emit(TaskDetailsLoaded(currentTask));
    }
  }
}
