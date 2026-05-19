import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_test/controller/add_new_task/add_new_task_state.dart';
import 'package:image_picker/image_picker.dart';
import 'package:todo_test/controller/home/home_cubit.dart';
import 'package:todo_test/data/repository/task_app_repo.dart';
import '../../data/models/task.dart';

class AddNewTaskCubit extends Cubit<AddNewTaskState> {
  AddNewTaskCubit(this._repo) : super(AddNewTaskState());

  final TaskAppRepo _repo;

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

  Future<void> addTask(BuildContext context) async {
    if (state.title.trim().isEmpty ||
        state.description.trim().isEmpty ||
        state.priority == null ||
        state.dueDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all required fields')),
      );
      return;
    }

    try {
      await _repo.addTask(
        taskTitle: state.title,
        taskDesc: state.description,
        taskDueDate: state.dueDate!,
        taskPriority: state.priority!,
        taskStatus: TaskStatus.waiting,
        imagePath: state.imagePath,
      );

      if (context.mounted) {
        context.read<HomeCubit>().loadtasks();
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Task added successfully')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    }
  }
}
