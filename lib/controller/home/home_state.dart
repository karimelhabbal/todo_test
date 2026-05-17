import 'package:todo_test/data/models/task.dart';

class HomeState {
  final List<Task> tasks;
  final bool tasksLoading;
  final String? tasksError;
  final int selectedCategoryIndex;
  HomeState({
    this.tasks = const [],
    this.tasksLoading = false,
    this.tasksError,
    this.selectedCategoryIndex = 0,
  });

  HomeState copyWith({
    List<Task>? tasks,
    bool? tasksLoading,
    String? tasksError,
    int? selectedCategoryIndex,
  }) {
    return HomeState(
      tasks: tasks ?? this.tasks,
      tasksLoading: tasksLoading ?? this.tasksLoading,
      tasksError: tasksError ?? this.tasksError,
      selectedCategoryIndex: selectedCategoryIndex ?? this.selectedCategoryIndex,
    );
  }
}
