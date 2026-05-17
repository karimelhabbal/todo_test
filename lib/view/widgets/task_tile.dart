// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:todo_test/controller/home/home_cubit.dart';
import 'package:todo_test/data/models/task.dart';
import 'package:todo_test/view/screens/task_details.dart';

import '../../core/constant/app_color.dart';

class TaskTile extends StatelessWidget {
  const TaskTile({
    super.key,
    required this.task,
  });

  final Task task;

  @override
  Widget build(BuildContext context) {
    final (statusColor, statusColorText) = switch (task.taskStatus) {
      TaskStatus.waiting => (AppColor.waiting, AppColor.waitingText),
      TaskStatus.inProgress => (AppColor.inProgress, AppColor.inProgressText),
      TaskStatus.finished => (AppColor.finished, AppColor.finishedText),
    };
    final (priorityColor) = switch (task.taskPriority) {
      TaskPriority.high => (AppColor.waitingText),
      TaskPriority.medium => (AppColor.inProgressText),
      TaskPriority.low => (AppColor.finishedText),
    };
    return InkWell(
      onTap: () => _openTaskDetails(task, context),

      child: ListTile(
        leading: Image.asset('assets/images/image1.png', width: 50),
        title: Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                task.taskTitle,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10),
              ),
              Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  task.taskStatus.name,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                    color: statusColorText,
                  ),
                ),
              ),
            ],
          ),
        ),
        subtitle: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              task.taskDesc,

              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 10, color: Colors.grey),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '🏳 ${task.taskPriority.name}',
                  style: TextStyle(fontSize: 10, color: priorityColor),
                ),
                Text(
                  DateFormat('M/d/y').format(task.taskDueDate),
                  style: TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [IconButton(onPressed: () {}, icon: Icon(Icons.more_vert))],
        ),
        contentPadding: EdgeInsets.zero,
      ),
    );
  }

  void _openTaskDetails(Task task, BuildContext context) async {
    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TaskDetails(task: task),
      ),
    );

    // لو رجع true يبقى حصل تعديل أو حذف، نعمل refresh
    if (result == true) {
      await context.read<HomeCubit>().loadtasks(); // أو الفانكشن اللي بتجيب التاسكات
    }
  }
}
