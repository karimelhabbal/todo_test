import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:todo_test/controller/home/home_cubit.dart';
import 'package:todo_test/data/models/task.dart';
import 'package:todo_test/data/repository/task_app_repo.dart';

class MockTaskAppRepo extends Mock implements TaskAppRepo {}

void main() {
  late HomeCubit homeCubit;
  late MockTaskAppRepo mockRepo;

  final tTasks = [
    Task(
      id: '1',
      userId: 'u1',
      taskTitle: 'Test Task 1',
      taskDesc: 'Desc 1',
      taskDueDate: DateTime(2026),
      taskPriority: TaskPriority.high,
      taskStatus: TaskStatus.waiting,
    ),
    Task(
      id: '2',
      userId: 'u1',
      taskTitle: 'Another Task',
      taskDesc: 'Desc 2',
      taskDueDate: DateTime(2026),
      taskPriority: TaskPriority.medium,
      taskStatus: TaskStatus.inProgress,
    ),
  ];

  setUp(() {
    mockRepo = MockTaskAppRepo();
    when(() => mockRepo.fetchTasks(status: any(named: 'status'))).thenAnswer((_) async => tTasks);
  });

  test('initial state is correct', () {
    homeCubit = HomeCubit(mockRepo);
    expect(homeCubit.state.tasks, []);
    expect(homeCubit.state.tasksLoading, true);
  });

  test('loadtasks emits tasks successfully', () async {
    homeCubit = HomeCubit(mockRepo);

    // Wait for the initial loadtasks() called in constructor
    await Future.delayed(const Duration(milliseconds: 600));

    expect(homeCubit.state.tasks, tTasks);
    expect(homeCubit.state.tasksLoading, false);
  });

  test('searchChanged filters tasks correctly', () async {
    homeCubit = HomeCubit(mockRepo);
    await Future.delayed(const Duration(milliseconds: 600));

    homeCubit.searchChanged('Another');
    await Future.delayed(const Duration(milliseconds: 600));

    expect(homeCubit.state.tasks.length, 1);
    expect(homeCubit.state.tasks.first.taskTitle, 'Another Task');
  });

  test('categorySelected updates index and loads tasks', () async {
    homeCubit = HomeCubit(mockRepo);
    await Future.delayed(const Duration(milliseconds: 600));

    when(
      () => mockRepo.fetchTasks(status: TaskStatus.inProgress),
    ).thenAnswer((_) async => [tTasks[1]]);

    homeCubit.categorySelected(1); // In Progress

    expect(homeCubit.state.selectedCategoryIndex, 1);
    await Future.delayed(const Duration(milliseconds: 600));
    expect(homeCubit.state.tasks.length, 1);
    expect(homeCubit.state.tasks.first.taskStatus, TaskStatus.inProgress);
  });
}
