import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_test/controller/home/home_state.dart';
import 'package:todo_test/data/models/task.dart';
import 'package:todo_test/data/repository/task_app_repo.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._repository) : super(HomeState()) {
    loadtasks();
  }

  final TaskAppRepo _repository;

  static const categories = <({String label, TaskStatus? status})>[
    (label: 'All', status: null),
    (label: 'Inprogress', status: TaskStatus.inProgress),
    (label: 'Waiting', status: TaskStatus.waiting),
    (label: 'Finished', status: TaskStatus.finished),
  ];

  Future<void> loadtasks() async {
    emit(state.copyWith(tasksLoading: true));
    try {
      final status = categories[state.selectedCategoryIndex].status;
      var list = await _repository.fetchTasks(status: status);
      
      if (state.searchQuery.isNotEmpty) {
        final query = state.searchQuery.toLowerCase();
        list = list.where((task) {
          return task.taskTitle.toLowerCase().contains(query) ||
                 task.taskDesc.toLowerCase().contains(query);
        }).toList();
      }
      
      emit(state.copyWith(tasks: list, tasksLoading: false));
    } catch (e) {
      emit(state.copyWith(tasksLoading: false, tasksError: e.toString()));
    }
  }

  void searchChanged(String query) {
    emit(state.copyWith(searchQuery: query));
    loadtasks();
  }

  void categorySelected(int index) {
    if (index == state.selectedCategoryIndex) return;
    emit(state.copyWith(selectedCategoryIndex: index));
    loadtasks();
  }
}
