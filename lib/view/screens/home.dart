import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_test/controller/home/home_cubit.dart';
import 'package:todo_test/controller/home/home_state.dart';
import 'package:todo_test/view/screens/login.dart';
import 'package:todo_test/view/screens/qr_scan.dart';
import 'package:todo_test/view/widgets/task_tile.dart';

import '../../controller/auth/auth_cubit.dart';
import '../../core/constant/app_color.dart';
import 'add_new_task.dart';
import 'profile.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthInitial) {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (_) => const Login(),
            ),
            (route) => false,
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Logo',
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey[800]),
              ),
            ],
          ),
          actions: [
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => Profile()));
                  },
                  icon: Icon(Icons.account_circle_outlined),
                ),
                IconButton(
                  onPressed: () {
                    _signOut(context);
                  },
                  icon: Icon(Icons.logout_outlined, color: AppColor.main),
                ),
              ],
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              return SingleChildScrollView(
                child: Column(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'My Tasks',
                          style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 10),
                        SizedBox(
                          height: 40,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: List.generate(
                              HomeCubit.categories.length,
                              (index) {
                                final selected = index == state.selectedCategoryIndex;
                                return FilterChip(
                                  side: BorderSide.none,
                                  color: WidgetStatePropertyAll(
                                    selected ? AppColor.main : Colors.grey[200],
                                  ),
                                  labelStyle: TextStyle(
                                    color: selected ? Colors.white : Colors.grey,
                                  ),
                                  selectedColor: selected ? AppColor.main : Colors.grey,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(24),
                                  ),
                                  label: Text(
                                    HomeCubit.categories[index].label,
                                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                                  ),
                                  onSelected: (_) {
                                    context.read<HomeCubit>().categorySelected(index);
                                  },
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),

                    _TasksList(state: state),
                  ],
                ),
              );
            },
          ),
        ),
        floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            CircleAvatar(
              child: IconButton(
                onPressed: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => QRScannerScreen()),
                  );

                  if (result != null) {
                    // result دي فيها الـ JSON بتاع التاسك
                    // final taskMap = jsonDecode(result);
                    // final newTask = Task.fromJson(taskMap);

                    // افتح شاشة AddNew والداتا مليانة
                    // Navigator.push(context, MaterialPageRoute(
                    //   builder: (_) => AddNewTask(prefilledTask: newTask),
                    // ));
                  }

                  // Navigator.of(context).push(
                  //   MaterialPageRoute(builder: (context) => QrScan()),
                  // );
                },
                icon: Icon(Icons.qr_code_rounded, color: AppColor.main),
              ),
            ),
            SizedBox(height: 10),
            FloatingActionButton(
              shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(50)),
              backgroundColor: AppColor.main,
              foregroundColor: Colors.white,
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => AddNewTask()));
              },
              child: Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}

void _signOut(BuildContext context) {
  // Dialog تأكيد قبل الخروج
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Sign Out'),
      content: const Text('Are you sure you want to sign out?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(ctx).pop();
            // هنا بننادي signOut من الـ Cubit
            context.read<AuthCubit>().signOut();
          },
          child: const Text(
            'Sign Out',
            style: TextStyle(color: Colors.red),
          ),
        ),
      ],
    ),
  );
}

class _TasksList extends StatelessWidget {
  const _TasksList({
    required this.state,
  });

  final HomeState state;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 500,
      child: state.tasksError != null
          ? Center(
              child: Text('Can\'t load tasks'),
            )
          : state.tasksLoading
          ? Center(
              child: CircularProgressIndicator(),
            )
          : ListView.builder(
              itemCount: state.tasks.length,
              itemBuilder: (context, index) => TaskTile(task: state.tasks[index]),
            ),
    );
  }
}
