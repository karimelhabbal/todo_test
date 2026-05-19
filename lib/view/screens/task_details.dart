// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:qr_flutter/qr_flutter.dart';
// import 'package:todo_test/data/models/task.dart';
// import '../../core/constant/app_color.dart';

// class TaskDetails extends StatelessWidget {
//   const TaskDetails({super.key, required this.task});

//   final Task task;

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => TaskDetailCubit(),
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text('Task Details'),
//           actions: [
//             PopupMenuButton<String>(
//               onSelected: (String value) {
//                 if (value == 'edit') {
//                   debugPrint('edit');
//                 } else if (value == 'delete') {
//                   debugPrint('delete');
//                 }
//               },
//               itemBuilder: (context) => [
//                 PopupMenuItem<String>(value: 'edit', child: Text('Edit')),
//                 PopupMenuDivider(),
//                 PopupMenuItem<String>(
//                   value: 'delete',
//                   child: Text(
//                     'Delete',
//                     style: TextStyle(color: Colors.deepOrangeAccent),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//         body: BlocBuilder<TaskDetailCubit, TaskDetailState>(
//           builder: (context, state) {
//             return Padding(
//               padding: const EdgeInsets.all(16),
//               child: ListView(
//                 children: [
//                   Image.asset('assets/images/image1.png', height: 150),
//                   SizedBox(height: 10),
//                   Text(
//                     task.taskTitle,
//                     style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(height: 10),
//                   Text(
//                     task.taskDesc,
//                     style: TextStyle(fontSize: 10, color: Colors.grey),
//                   ),
//                   SizedBox(height: 10),
//                   TextField(
//                     // style: TextStyle(fontSize: 10),
//                     readOnly: true,
//                     controller: TextEditingController(text: state.taskDateText),
//                     decoration: InputDecoration(
//                       suffixIcon: InkWell(
//                         child: Icon(Icons.date_range_outlined, color: AppColor.main),
//                         onTap: () {
//                           context.read<TaskDetailCubit>().selectDate(context);
//                         },
//                       ),
//                       hintText: 'Choose due date...',

//                       hintStyle: TextStyle(color: Colors.grey),
//                       enabledBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10),
//                         borderSide: BorderSide(color: Colors.grey.shade400),
//                       ),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10),
//                         borderSide: BorderSide(color: Colors.grey.shade400),
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 10),
//                   _ChooseStatus(),
//                   SizedBox(height: 10),
//                   _SelectPriority(),
//                   SizedBox(height: 10),
//                   Padding(
//                     padding: const EdgeInsets.all(16),
//                     child: QrImageView(data: task.id, version: QrVersions.auto),
//                   ),
//                 ],
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

// class _SelectPriority extends StatelessWidget {
//   const _SelectPriority();

//   @override
//   Widget build(BuildContext context) {
//     return DropdownButtonFormField<TaskPriority>(
//       initialValue: TaskPriority.medium,
//       items: TaskPriority.values
//           .map(
//             (s) => DropdownMenuItem(
//               value: s,
//               child: Text(
//                 '🏳 ${s.name[0].toUpperCase()}${s.name.substring(1)} Priority',
//                 style: TextStyle(color: AppColor.inProgressText),
//               ),
//             ),
//           )
//           .toList(),
//       onChanged: (v) {},
//       decoration: InputDecoration(
//         fillColor: AppColor.inProgress,
//         filled: true,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//           borderSide: BorderSide.none,
//         ),
//       ),

//       // dropdownColor: const Color.fromARGB(255, 151, 130, 236),
//     );
//   }
// }

// class _ChooseStatus extends StatelessWidget {
//   const _ChooseStatus();

//   @override
//   Widget build(BuildContext context) {
//     return DropdownButtonFormField<TaskStatus>(
//       initialValue: TaskStatus.waiting,
//       items: TaskStatus.values
//           .map(
//             (s) => DropdownMenuItem(
//               value: s,
//               child: Text(
//                 '🏳 ${s.name[0].toUpperCase()}${s.name.substring(1)}',
//                 style: TextStyle(color: AppColor.inProgressText),
//               ),
//             ),
//           )
//           .toList(),
//       onChanged: (v) {},
//       decoration: InputDecoration(
//         fillColor: AppColor.inProgress,
//         filled: true,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//           borderSide: BorderSide.none,
//         ),
//       ),

//       // dropdownColor: const Color.fromARGB(255, 151, 130, 236),
//     );
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:todo_test/data/models/task.dart';

import '../../controller/task_detail_cubit/task_detail_cubit.dart';
import '../../controller/task_detail_cubit/task_detail_state.dart';
import '../../core/constant/app_color.dart';
import '../../data/repository/task_app_repo.dart';

class TaskDetails extends StatefulWidget {
  const TaskDetails({super.key, required this.task});
  final Task task;

  @override
  State<TaskDetails> createState() => _TaskDetailsState();
}

class _TaskDetailsState extends State<TaskDetails> {
  bool _isEditMode = false;
  late TextEditingController _titleController;
  late TextEditingController _descController;
  late DateTime _selectedDate;
  late TaskStatus _selectedStatus;
  late TaskPriority _selectedPriority;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task.taskTitle);
    _descController = TextEditingController(text: widget.task.taskDesc);
    _selectedDate = widget.task.taskDueDate;
    _selectedStatus = widget.task.taskStatus;
    _selectedPriority = widget.task.taskPriority;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  void _saveChanges(BuildContext context) {
    context.read<TaskDetailsCubit>().updateTask(
      taskId: widget.task.id,
      title: _titleController.text.trim(),
      desc: _descController.text.trim(),
      dueDate: _selectedDate,
      status: _selectedStatus,
      priority: _selectedPriority,
    );
    setState(() => _isEditMode = false);
    // if (mounted) Navigator.of(context).pop(true);
  }

  void _deleteTask(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Task'),
        content: const Text('Are you sure you want to delete this task?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              context.read<TaskDetailsCubit>().deleteTask(widget.task.id);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TaskDetailsCubit(context.read<FakeTasksRepo>())..loadTask(widget.task),
      child: BlocConsumer<TaskDetailsCubit, TaskDetailsState>(
        listener: (context, state) {
          if (state is TaskDetailsUpdateSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.green),
            );
            Navigator.of(context).pop(true);
          } else if (state is TaskDetailsUpdateFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red),
            );
          } else if (state is TaskDetailsDeleteSuccess) {
            Navigator.of(context).pop(true); // نرجع للصفحة اللي فاتت
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Task deleted successfully'),
                backgroundColor: Colors.green,
              ),
            );
          } else if (state is TaskDetailsDeleteFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          final task = state is TaskDetailsLoaded
              ? state.task
              : state is TaskDetailsUpdating
              ? state.task
              : widget.task;

          final isLoading = state is TaskDetailsUpdating || state is TaskDetailsDeleting;

          return Scaffold(
            appBar: AppBar(
              title: const Text('Task Details'),
              actions: [
                if (_isEditMode)
                  IconButton(
                    icon: const Icon(Icons.save),
                    onPressed: isLoading ? null : () => _saveChanges(context),
                  )
                else
                  PopupMenuButton<String>(
                    onSelected: (String value) {
                      if (value == 'edit') {
                        setState(() => _isEditMode = true);
                      } else if (value == 'delete') {
                        _deleteTask(context);
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem<String>(value: 'edit', child: Text('Edit')),
                      const PopupMenuDivider(),
                      const PopupMenuItem<String>(
                        value: 'delete',
                        child: Text(
                          'Delete',
                          style: TextStyle(color: Colors.deepOrangeAccent),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
            body: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: ListView(
                    children: [
                      if (task.imagePath != null && task.imagePath!.isNotEmpty)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.file(
                            File(task.imagePath!),
                            height: 225,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Image.asset(
                              'assets/images/image1.png',
                              height: 150,
                              fit: BoxFit.cover,
                            ),
                          ),
                        )
                      else
                        Image.asset('assets/images/image1.png', height: 150),
                      const SizedBox(height: 20),
                      // Title
                      _isEditMode
                          ? TextFormField(
                              controller: _titleController,
                              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                              decoration: const InputDecoration(
                                labelText: 'Title',
                                border: OutlineInputBorder(),
                              ),
                            )
                          : Text(
                              task.taskTitle,
                              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                            ),
                      const SizedBox(height: 10),
                      // Description
                      _isEditMode
                          ? TextFormField(
                              controller: _descController,
                              maxLines: 3,
                              style: const TextStyle(fontSize: 12),
                              decoration: const InputDecoration(
                                labelText: 'Description',
                                border: OutlineInputBorder(),
                              ),
                            )
                          : Text(
                              task.taskDesc,
                              style: const TextStyle(fontSize: 12, color: Colors.grey),
                            ),
                      const SizedBox(height: 10),
                      // Date
                      TextFormField(
                        readOnly: true,
                        controller: TextEditingController(
                          text: DateFormat('dd MMM yyyy').format(_selectedDate),
                        ),
                        decoration: InputDecoration(
                          labelText: 'Due Date',
                          suffixIcon: _isEditMode
                              ? InkWell(
                                  child: Icon(Icons.date_range_outlined, color: AppColor.main),
                                  onTap: () => _selectDate(context),
                                )
                              : null,
                          border: const OutlineInputBorder(),
                        ),
                        enabled: _isEditMode,
                      ),
                      const SizedBox(height: 10),
                      // Status
                      _ChooseStatus(
                        initialValue: _selectedStatus,
                        enabled: _isEditMode,
                        onChanged: (v) => setState(() => _selectedStatus = v!),
                      ),
                      const SizedBox(height: 10),
                      // Priority
                      _SelectPriority(
                        initialValue: _selectedPriority,
                        enabled: _isEditMode,
                        onChanged: (v) => setState(() => _selectedPriority = v!),
                      ),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: QrImageView(data: task.id, version: QrVersions.auto),
                      ),
                    ],
                  ),
                ),
                if (isLoading)
                  Container(
                    color: Colors.black26,
                    child: const Center(child: CircularProgressIndicator()),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SelectPriority extends StatelessWidget {
  const _SelectPriority({
    required this.initialValue,
    required this.enabled,
    required this.onChanged,
  });

  final TaskPriority initialValue;
  final bool enabled;
  final ValueChanged<TaskPriority?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<TaskPriority>(
      initialValue: initialValue,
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

      onChanged: enabled ? onChanged : null,
      decoration: InputDecoration(
        labelText: 'Priority',
        fillColor: AppColor.inProgress,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class _ChooseStatus extends StatelessWidget {
  const _ChooseStatus({
    required this.initialValue,
    required this.enabled,
    required this.onChanged,
  });

  final TaskStatus initialValue;
  final bool enabled;
  final ValueChanged<TaskStatus?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<TaskStatus>(
      initialValue: initialValue,
      items: TaskStatus.values
          .map(
            (s) => DropdownMenuItem(
              value: s,
              child: Text(
                '🏳 ${s.name[0].toUpperCase()}${s.name.substring(1)}',
                style: TextStyle(color: AppColor.inProgressText),
              ),
            ),
          )
          .toList(),
      onChanged: enabled ? onChanged : null,
      decoration: InputDecoration(
        labelText: 'Status',
        fillColor: AppColor.inProgress,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
