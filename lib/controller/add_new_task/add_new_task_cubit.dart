import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_test/controller/add_new_task/add_new_task_state.dart';
import 'package:image_picker/image_picker.dart';
import 'package:todo_test/controller/home/home_cubit.dart';
import 'package:todo_test/data/repository/task_app_repo.dart';
import '../../data/models/task.dart';

class AddNewTaskCubit extends Cubit<AddNewTaskState> {
  AddNewTaskCubit(this._repo) : super(AddNewTaskState());

  final TaskAppRepo? _repo;

  Future<void> pickImage() async {
    final XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      emit(
        state.copyWith(imagePath: image.path),
      );
    }
  }

  void updateTitle(String title) => emit(state.copyWith(title: title));
  void updateDescription(String description) => emit(state.copyWith(description: description));
  void updatePriority(TaskPriority priority) => emit(state.copyWith(priority: priority));
  void updateDueDate(DateTime dueDate) => emit(state.copyWith(dueDate: dueDate));
  void updateImagePath(String imagePath) => emit(state.copyWith(imagePath: imagePath));
  // Future showDatePicker(BuildContext context) async {
  //     DateTime? date = await showDatePicker(
  //                         context: context,
  //                         initialDate: DateTime.now(),
  //                         firstDate: DateTime(2026),
  //                         lastDate: DateTime(2030),
  //                       );

  // }
  // void updateDueDate(DateTime date) {
  //   String dueDateString = '${date.day}/${date.month}/${date.year}';
  //   emit(state.copyWith(dueDate: date, dueDateString: dueDateString));
  // }

  void addTask(BuildContext context) {
    // هنا هتضيف المهمة لل database أو تتعامل معاها
    if (kDebugMode) {
      print('Adding task: ${state.imagePath}');
      print('Adding task: ${state.title}');
      print('Adding task: ${state.description}');
      print('Adding task: ${state.priority}');
      print('Adding task: ${state.dueDate}');

      if (state.title.isEmpty ||
          state.description.isEmpty ||
          state.priority == null ||
          state.dueDate == null ||
          state.imagePath == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            // behavior: SnackBarBehavior.floating,
            content: Text('fields are empty!'),
          ),
        );
        return;
      }
      _repo!.addTask(
        taskTitle: state.title,
        taskDesc: state.description,
        taskDueDate: state.dueDate!,
        taskPriority: state.priority!,
        taskStatus: TaskStatus.waiting,
      );
      context.read<HomeCubit>().loadtasks();

      Navigator.of(context).pop();
    }
  }
}
