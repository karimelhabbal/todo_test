// import 'package:todo_test/data/models/task.dart';

// import '../models/app_user.dart';

// abstract class TaskAppRepo {
//   // ========== Auth ==========
//   Future<AppUser> signUp({
//     required String name,
//     required String email,
//     required String password,
//     required String phone,
//     required String address,
//     required String experienceYears,
//     required String experienceLevel,
//   });

//   Future<AppUser> signIn({
//     required String email,
//     required String password,
//   });

//   Future<void> signOut();
//   AppUser? getCurrentUser();
//   Stream<AppUser?> authStateChanges(); // مهم للـ Cubit بعدين

//   // ========== Tasks ==========
//   Future<List<Task>> fetchTasks({TaskStatus? status});
//   Future<Task> addTask({
//     required String taskTitle,
//     required String taskDesc,
//     required DateTime taskDueDate,
//     required TaskPriority taskPriority,
//     required TaskStatus taskStatus,
//   });
// }

// // class FakeTasksRepo implements TaskAppRepo {
// //   static final List<Task> _tasks = [
// //     Task(
// //       id: 't_1',
// //       taskTitle: 'Grocery shoping',
// //       taskDesc: 'taskDesc',
// //       taskPriority: TaskPriority.high,
// //       taskStatus: TaskStatus.waiting,
// //       taskDueDate: DateTime(2026, 4, 12),
// //     ),
// //     Task(
// //       id: 't_2',
// //       taskTitle: 'Grocery shoping',
// //       taskDesc: 'taskDesc',
// //       taskPriority: TaskPriority.medium,
// //       taskStatus: TaskStatus.inProgress,
// //       taskDueDate: DateTime(2026, 4, 12),
// //     ),
// //     Task(
// //       id: 't_3',
// //       taskTitle: 'Grocery shoping',
// //       taskDesc: 'taskDesc',
// //       taskPriority: TaskPriority.low,
// //       taskStatus: TaskStatus.finished,
// //       taskDueDate: DateTime(2026, 4, 12),
// //     ),
// //     Task(
// //       id: 't_4',
// //       taskTitle: 'Grocery shoping',
// //       taskDesc: 'taskDesc',
// //       taskPriority: TaskPriority.low,
// //       taskStatus: TaskStatus.waiting,
// //       taskDueDate: DateTime(2026, 4, 12),
// //     ),
// //   ];
// //   @override
// //   Future<List<Task>> fetchTasks({
// //     TaskStatus? status,
// //   }) async {
// //     await Future<void>.delayed(const Duration(milliseconds: 500));
// //     var list = List<Task>.from(_tasks);
// //     if (status != null) {
// //       list = list.where((t) => t.taskStatus == status).toList();
// //     }

// //     return list;
// //   }

// //   @override
// //   Future<Task> addTask({
// //     required String taskTitle,
// //     required String taskDesc,
// //     required DateTime taskDueDate,
// //     required TaskPriority taskPriority,
// //     required TaskStatus taskStatus,
// //   }) async {
// //     final task = Task(
// //       id: DateTime.now().toString(),
// //       taskTitle: taskTitle,
// //       taskDesc: taskDesc,
// //       taskDueDate: taskDueDate,
// //       taskPriority: taskPriority,
// //       taskStatus: taskStatus,
// //     );
// //     _tasks.add(task);
// //     return task;
// //   }

// class FakeTasksRepo implements TaskAppRepo {
//   // to save data when transfering between screens
//   FakeTasksRepo._();
//   static final FakeTasksRepo _instance = FakeTasksRepo._();
//   factory FakeTasksRepo() => _instance;

//   // ========== Fake DB ==========
//   final Map<String, Map<String, dynamic>> _users = {
//     'test@test.com': {
//       'id': 'u_1',
//       'password': '123456',
//       'name': 'Test User',
//       'phone': '+201234567890',
//       'address': 'Cairo, Egypt',
//       'experienceYears': '3',
//       'experienceLevel': 'Mid-Level',
//     },
//   };

//   final List<Task> _tasks = [
//     Task(
//       id: 't_1',
//       taskTitle: 'Grocery shopping',
//       taskDesc: 'Buy milk and eggs',
//       taskPriority: TaskPriority.high,
//       taskStatus: TaskStatus.waiting,
//       taskDueDate: DateTime(2026, 4, 12),
//       userId: 'u_1',
//     ),
//     Task(
//       id: 't_2',
//       taskTitle: 'Flutter Course',
//       taskDesc: 'Finish Bloc chapter',
//       taskPriority: TaskPriority.medium,
//       taskStatus: TaskStatus.inProgress,
//       taskDueDate: DateTime(2026, 4, 15),
//       userId: 'u_1',
//     ),
//   ];

//   AppUser? _currentUser;

//   // ========== Auth Implementation ==========
//   @override
//   AppUser? getCurrentUser() => _currentUser;

//   @override
//   Stream<AppUser?> authStateChanges() async* {
//     yield _currentUser; // بنرجع اليوزر الحالي كـ stream
//   }

//   @override
//   Future<AppUser> signUp({
//     required String name,
//     required String email,
//     required String password,
//     required String phone,
//     required String address,
//     required String experienceYears,
//     required String experienceLevel,
//   }) async {
//     await Future<void>.delayed(const Duration(milliseconds: 800));

//     if (_users.containsKey(email)) {
//       throw Exception('This email is already registered');
//     }

//     final newUser = AppUser(
//       id: 'u_${DateTime.now().millisecondsSinceEpoch}',
//       name: name,
//       email: email,
//       phone: phone,
//       address: address,
//       experienceYears: experienceYears,
//       experienceLevel: experienceLevel,
//     );

//     _users[email] = {
//       'id': newUser.id,
//       'password': password,
//       'name': name,
//       'phone': phone,
//       'address': address,
//       'experienceYears': experienceYears,
//       'experienceLevel': experienceLevel,
//     };

//     _currentUser = newUser;
//     return newUser;
//   }

//   @override
//   Future<AppUser> signIn({
//     required String email,
//     required String password,
//   }) async {
//     await Future<void>.delayed(const Duration(milliseconds: 800));

//     final userData = _users[email];
//     if (userData == null || userData['password'] != password) {
//       throw Exception('Invalid email or password');
//     }

//     _currentUser = AppUser(
//       id: userData['id'],
//       name: userData['name'],
//       email: email,
//       phone: userData['phone'],
//       address: userData['address'],
//       experienceYears: userData['experienceYears'],
//       experienceLevel: userData['experienceLevel'],
//     );
//     return _currentUser!;
//   }

//   @override
//   Future<void> signOut() async {
//     await Future<void>.delayed(const Duration(milliseconds: 300));
//     _currentUser = null;
//   }

//   // ========== Tasks Implementation ==========
//   @override
//   Future<List<Task>> fetchTasks({TaskStatus? status}) async {
//     await Future<void>.delayed(const Duration(milliseconds: 500));

//     if (_currentUser == null) throw Exception('User not logged in');

//     var list = _tasks.where((t) => t.userId == _currentUser!.id).toList();
//     // var list = List<Task>.from(_tasks);
//     if (status != null) {
//       list = list.where((t) => t.taskStatus == status).toList();
//     }
//     return list;
//   }

//   @override
//   Future<Task> addTask({
//     required String taskTitle,
//     required String taskDesc,
//     required DateTime taskDueDate,
//     required TaskPriority taskPriority,
//     required TaskStatus taskStatus,
//   }) async {
//     await Future<void>.delayed(const Duration(milliseconds: 300));

//     if (_currentUser == null) throw Exception('User not logged in');

//     final task = Task(
//       id: 't_${DateTime.now().millisecondsSinceEpoch}',
//       taskTitle: taskTitle,
//       taskDesc: taskDesc,
//       taskDueDate: taskDueDate,
//       taskPriority: taskPriority,
//       taskStatus: taskStatus,
//       userId: _currentUser!.id,
//     );
//     _tasks.add(task);
//     return task;
//   }
// }

import 'package:todo_test/data/models/app_user.dart';
import 'package:todo_test/data/models/task.dart';

abstract class TaskAppRepo {
  // ========== Auth ==========
  Future<AppUser> signUp({
    required String name,
    required String phone, // بدل email
    required String password,
    required String address,
    required String experienceYears,
    required String experienceLevel,
  });

  Future<AppUser> signIn({
    required String phone, // بدل email
    required String password,
  });

  Future<void> signOut();
  AppUser? getCurrentUser();
  // Stream<AppUser?> authStateChanges(); // مهم للـ Cubit بعدين

  // ========== Tasks ==========
  Future<List<Task>> fetchTasks({TaskStatus? status});
  Future<Task> addTask({
    required String taskTitle,
    required String taskDesc,
    required DateTime taskDueDate,
    required TaskPriority taskPriority,
    required TaskStatus taskStatus,
  });

  Future<Task> updateTask({
    required String taskId,
    String? taskTitle,
    String? taskDesc,
    DateTime? taskDueDate,
    TaskPriority? taskPriority,
    TaskStatus? taskStatus,
  });
  Future<void> deleteTask(String taskId);
}

class FakeTasksRepo implements TaskAppRepo {
  FakeTasksRepo._();
  static final FakeTasksRepo _instance = FakeTasksRepo._();
  factory FakeTasksRepo() => _instance;

  // ========== Fake DB ==========
  final Map<String, Map<String, dynamic>> _users = {
    '+201234567890': {
      'id': 'u_1',
      'password': '123456',
      'name': 'Test User',
      'address': 'Cairo, Egypt',
      'experienceYears': '3',
      'experienceLevel': 'Mid-Level',
    },
  };

  final List<Task> _tasks = [
    Task(
      id: 't_1',
      taskTitle: 'Grocery shopping',
      taskDesc: 'Buy milk and eggs',
      taskPriority: TaskPriority.high,
      taskStatus: TaskStatus.waiting,
      taskDueDate: DateTime(2026, 4, 12),
      userId: 'u_1',
    ),
    Task(
      id: 't_2',
      taskTitle: 'Flutter Course',
      taskDesc: 'Finish Bloc chapter',
      taskPriority: TaskPriority.medium,
      taskStatus: TaskStatus.inProgress,
      taskDueDate: DateTime(2026, 4, 15),
      userId: 'u_1',
    ),
    Task(
      id: 't_3',
      taskTitle: 'Grocery shopping',
      taskDesc: 'Buy milk and eggs',
      taskPriority: TaskPriority.high,
      taskStatus: TaskStatus.waiting,
      taskDueDate: DateTime(2026, 4, 12),
      userId: 'u_1',
    ),
    Task(
      id: 't_4',
      taskTitle: 'Grocery shopping',
      taskDesc: 'Buy milk and eggs',
      taskPriority: TaskPriority.low,
      taskStatus: TaskStatus.finished,
      taskDueDate: DateTime(2026, 4, 12),
      userId: 'u_1',
    ),
  ];

  AppUser? _currentUser;

  @override
  AppUser? getCurrentUser() => _currentUser;

  @override
  Future<AppUser> signUp({
    required String name,
    required String phone,
    required String password,
    required String address,
    required String experienceYears,
    required String experienceLevel,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 800));

    if (_users.containsKey(phone)) {
      throw Exception('This phone is already registered');
    }

    final newUser = AppUser(
      id: 'u_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      // email: '', // فاضي عشان مش بنستخدمه
      phone: phone,
      address: address,
      experienceYears: experienceYears,
      experienceLevel: experienceLevel,
    );

    _users[phone] = {
      'id': newUser.id,
      'password': password,
      'name': name,
      'address': address,
      'experienceYears': experienceYears,
      'experienceLevel': experienceLevel,
    };

    _currentUser = newUser;
    return newUser;
  }

  @override
  Future<AppUser> signIn({
    required String phone,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 800));
    final userData = _users[phone];

    if (userData == null || userData['password'] != password) {
      throw Exception('Invalid phone or password');
    }
    _currentUser = AppUser(
      id: userData['id'],
      name: userData['name'],
      // email: '',
      phone: phone,
      address: userData['address'],
      experienceYears: userData['experienceYears'],
      experienceLevel: userData['experienceLevel'],
    );
    return _currentUser!;
  }

  // @override
  // Stream<AppUser?> authStateChanges() async* {
  //   yield _currentUser;
  // }

  @override
  Future<void> signOut() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    _currentUser = null;
  }

  @override
  Future<List<Task>> fetchTasks({TaskStatus? status}) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (_currentUser == null) throw Exception('User not logged in');
    var list = _tasks.where((t) => t.userId == _currentUser!.id).toList();
    if (status != null) {
      list = list.where((t) => t.taskStatus == status).toList();
    }
    return list;
  }

  @override
  Future<Task> addTask({
    required String taskTitle,
    required String taskDesc,
    required DateTime taskDueDate,
    required TaskPriority taskPriority,
    required TaskStatus taskStatus,
  }) async {
    if (_currentUser == null) throw Exception('User not logged in');
    final task = Task(
      id: 't_${DateTime.now().millisecondsSinceEpoch}',
      taskTitle: taskTitle,
      taskDesc: taskDesc,
      taskDueDate: taskDueDate,
      taskPriority: taskPriority,
      taskStatus: taskStatus,
      userId: _currentUser!.id,
    );
    _tasks.add(task);
    return task;
  }

  @override
  Future<Task> updateTask({
    required String taskId,
    String? taskTitle,
    String? taskDesc,
    DateTime? taskDueDate,
    TaskPriority? taskPriority,
    TaskStatus? taskStatus,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final index = _tasks.indexWhere((t) => t.id == taskId);
    if (index == -1) throw Exception('Task not found');

    final oldTask = _tasks[index];
    final updatedTask = oldTask.copyWith(
      taskTitle: taskTitle,
      taskDesc: taskDesc,
      taskDueDate: taskDueDate,
      taskPriority: taskPriority,
      taskStatus: taskStatus,
    );

    _tasks[index] = updatedTask;
    return updatedTask;
  }

  @override
  Future<void> deleteTask(String taskId) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    _tasks.removeWhere((t) => t.id == taskId);
  }
}


// 