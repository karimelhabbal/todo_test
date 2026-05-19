import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_test/data/models/app_user.dart';
import 'package:todo_test/data/models/task.dart';

abstract class TaskAppRepo {
  // ========== Auth ==========
  Future<AppUser> signUp({
    required String name,
    required String phone,
    required String password,
    required String address,
    required String experienceYears,
    required String experienceLevel,
  });

  Future<AppUser> signIn({
    required String phone,
    required String password,
  });

  Future<void> signOut();
  AppUser? getCurrentUser();

  // ========== Tasks ==========
  Future<List<Task>> fetchTasks({TaskStatus? status});
  Future<Task> addTask({
    required String taskTitle,
    required String taskDesc,
    required DateTime taskDueDate,
    required TaskPriority taskPriority,
    required TaskStatus taskStatus,
    String? imagePath,
  });

  Future<Task> updateTask({
    required String taskId,
    String? taskTitle,
    String? taskDesc,
    DateTime? taskDueDate,
    TaskPriority? taskPriority,
    TaskStatus? taskStatus,
    String? imagePath,
  });
  Future<void> deleteTask(String taskId);

  // Initialize persistence
  Future<void> init();
}

class FakeTasksRepo implements TaskAppRepo {
  FakeTasksRepo._();
  static final FakeTasksRepo _instance = FakeTasksRepo._();
  factory FakeTasksRepo() => _instance;

  SharedPreferences? _prefs;
  static const String _tasksKey = 'persisted_tasks';
  static const String _usersKey = 'persisted_users';
  static const String _currentUserKey = 'current_user';

  // ========== Local Cache ==========
  Map<String, Map<String, dynamic>> _users = {};
  List<Task> _tasks = [];
  AppUser? _currentUser;

  @override
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _loadFromPrefs();
  }

  void _loadFromPrefs() {
    // Load Users
    final usersJson = _prefs?.getString(_usersKey);
    if (usersJson != null) {
      final Map<String, dynamic> decoded = json.decode(usersJson);
      _users = decoded.map((key, value) => MapEntry(key, Map<String, dynamic>.from(value)));
    } else {
      // Default user if none exists
      _users = {
        '+201234567890': {
          'id': 'u_1',
          'password': '123456',
          'name': 'Test User',
          'address': 'Cairo, Egypt',
          'experienceYears': '3',
          'experienceLevel': 'Mid-Level',
        },
      };
    }

    // Load Current User
    final currentUserJson = _prefs?.getString(_currentUserKey);
    if (currentUserJson != null) {
      _currentUser = AppUser.fromJson(currentUserJson);
    }

    // Load Tasks
    final tasksJson = _prefs?.getString(_tasksKey);
    if (tasksJson != null) {
      final List<dynamic> decoded = json.decode(tasksJson);
      _tasks = decoded.map((e) => Task.fromMap(e)).toList();
    } else {
      // Default tasks if none exist
      _tasks = [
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
      ];
    }
  }

  Future<void> _saveToPrefs() async {
    await _prefs?.setString(_usersKey, json.encode(_users));
    await _prefs?.setString(_tasksKey, json.encode(_tasks.map((e) => e.toMap()).toList()));
    if (_currentUser != null) {
      await _prefs?.setString(_currentUserKey, _currentUser!.toJson());
    } else {
      await _prefs?.remove(_currentUserKey);
    }
  }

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
    await _saveToPrefs();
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
      phone: phone,
      address: userData['address'],
      experienceYears: userData['experienceYears'],
      experienceLevel: userData['experienceLevel'],
    );
    await _saveToPrefs();
    return _currentUser!;
  }

  @override
  Future<void> signOut() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    _currentUser = null;
    await _saveToPrefs();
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
    String? imagePath,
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
      imagePath: imagePath,
    );
    _tasks.add(task);
    await _saveToPrefs();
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
    String? imagePath,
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
      imagePath: imagePath,
    );

    _tasks[index] = updatedTask;
    await _saveToPrefs();
    return updatedTask;
  }

  @override
  Future<void> deleteTask(String taskId) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    _tasks.removeWhere((t) => t.id == taskId);
    await _saveToPrefs();
  }
}



// 