import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:todo_test/controller/add_new_task/add_new_task_cubit.dart';
import 'package:todo_test/controller/add_new_task/add_new_task_state.dart';
import 'package:todo_test/data/models/task.dart';

import '../../core/constant/app_color.dart';
import '../widgets/custom_button.dart';

class AddNewTask extends StatelessWidget {
  const AddNewTask({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Add new task',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: BlocBuilder<AddNewTaskCubit, AddNewTaskState>(
          builder: (context, state) {
            return ListView(
              children: [
                _PickImage(state: state),
                SizedBox(height: 20),
                Text('Task title'),
                SizedBox(height: 20),
                TextField(
                  onChanged: (value) => context.read<AddNewTaskCubit>().updateTitle(value),

                  decoration: InputDecoration(
                    hintText: 'Enter title here...',
                    hintStyle: TextStyle(color: Colors.grey),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text('Task description'),
                SizedBox(height: 20),
                TextField(
                  maxLines: 6,
                  onChanged: (value) => context.read<AddNewTaskCubit>().updateDescription(value),
                  decoration: InputDecoration(
                    hintText: 'Enter description here...',
                    hintStyle: TextStyle(color: Colors.grey),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text('Priority'),
                SizedBox(height: 20),
                _SelectPriority(),
                SizedBox(height: 20),
                Text('Due date'),
                SizedBox(height: 20),
                _SelectDueDate(state: state),
                SizedBox(height: 20),
                CustomButton(
                  txt: 'Add Task',
                  onPressed: () {
                    context.read<AddNewTaskCubit>().addTask(context);
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SelectDueDate extends StatelessWidget {
  const _SelectDueDate({required this.state});
  final AddNewTaskState state;

  @override
  Widget build(BuildContext context) {
    return TextField(
      readOnly: true,
      controller: TextEditingController(
        text: state.dueDate == null ? '' : DateFormat('yyyy/M/dd').format(state.dueDate!),
      ),
      // onChanged: context.read<AddNewTaskCubit>().updateDueDate(picked),
      decoration: InputDecoration(
        suffixIcon: InkWell(
          child: Icon(Icons.calendar_month_outlined, color: AppColor.main),
          onTap: () async {
            final now = DateTime.now();
            final picked = await showDatePicker(
              context: context,
              firstDate: now,
              lastDate: now.add(const Duration(days: 365)),
            );
            if (context.mounted && picked != null) {
              context.read<AddNewTaskCubit>().updateDueDate(picked);
            }
          },
        ),
        hintText: 'Choose due date...',
        hintStyle: TextStyle(color: Colors.grey),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
      ),
    );
  }
}

class _SelectPriority extends StatelessWidget {
  const _SelectPriority();

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<TaskPriority>(
      initialValue: TaskPriority.medium,
      items: TaskPriority.values
          .map(
            (s) => DropdownMenuItem(
              value: s,
              child: Text(
                '🏳 ${s.name[0].toUpperCase()}${s.name.substring(1)} Priority',
                style: TextStyle(color: AppColor.inProgressText),
              ),
            ),
          )
          .toList(),
      onChanged: (v) {
        context.read<AddNewTaskCubit>().updatePriority(v!);
      },
      decoration: InputDecoration(
        fillColor: AppColor.inProgress,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),

      // dropdownColor: const Color.fromARGB(255, 151, 130, 236),
    );
  }
}

class _PickImage extends StatelessWidget {
  const _PickImage({required this.state});

  final AddNewTaskState state;

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      options: RoundedRectDottedBorderOptions(
        color: AppColor.main,
        radius: Radius.circular(10),
      ),
      child: SizedBox(
        height: 50,
        child: Center(
          child: state.imagePath == null
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: () {
                        context.read<AddNewTaskCubit>().pickImage();
                        if (state.imagePath != null) {
                          Image.file(File(state.imagePath!));
                        }
                      },
                      icon: Icon(FontAwesomeIcons.image, color: AppColor.main),
                    ),
                    Text(
                      'Add Img',
                      style: TextStyle(
                        color: AppColor.main,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                )
              : InkWell(
                  onTap: () => context.read<AddNewTaskCubit>().pickImage(),
                  child: Image.file(File(state.imagePath!)),
                ),
        ),
      ),
    );
  }
}
