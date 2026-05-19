import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_test/controller/add_new_task/add_new_task_cubit.dart';
import 'package:todo_test/controller/auth/auth_cubit.dart';
import 'package:todo_test/controller/home/home_cubit.dart';
import 'package:todo_test/data/repository/task_app_repo.dart';
import './view/screens/onboarding.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final repo = FakeTasksRepo();
  await repo.init();

  runApp(
    MyApp(repo: repo),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.repo,
  });

  final FakeTasksRepo repo;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: repo,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => AuthCubit(repo),
          ),
          BlocProvider(
            create: (context) => HomeCubit(repo),
          ),
          BlocProvider(
            create: (context) => AddNewTaskCubit(repo),
          ),
          // BlocProvider(
          //   create: (context) => TaskDetailsCubit(repo),
          // ),
        ],
        child: MaterialApp(
          title: 'Flutter Demo',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          debugShowCheckedModeBanner: false,
          home: const Onboarding(),
        ),
      ),
    );
  }
}
