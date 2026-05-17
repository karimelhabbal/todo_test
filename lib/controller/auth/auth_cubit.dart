// import 'package:equatable/equatable.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../data/models/app_user.dart';

// import '../../data/repository/task_app_repo.dart';

// part 'auth_state.dart';

// class AuthCubit extends Cubit<AuthState> {
//   final TaskAppRepo _repo;
//   AuthCubit(this._repo) : super(AuthInitial());

//   Future<void> signUp({
//     required String name,
//     required String phone,
//     required String password,
//     required String address,
//     required String experienceYears,
//     required String experienceLevel,
//   }) async {
//     emit(AuthLoading());
//     try {
//       final user = await _repo.signUp(
//         name: name,
//         phone: phone,
//         password: password,
//         address: address,
//         experienceYears: experienceYears,
//         experienceLevel: experienceLevel,
//       );
//       emit(AuthSuccess(user));
//     } catch (e) {
//       emit(AuthFailure(e.toString().replaceAll('Exception: ', '')));
//     }
//   }

//   Future<void> signIn({
//     required String phone,
//     required String password,
//   }) async {
//     emit(AuthLoading());
//     try {
//       final user = await _repo.signIn(phone: phone, password: password);
//       emit(AuthSuccess(user));
//     } catch (e) {
//       emit(AuthFailure(e.toString().replaceAll('Exception: ', '')));
//     }
//   }
// }

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_test/data/models/app_user.dart';
import '../../data/repository/task_app_repo.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final TaskAppRepo _repo;

  AuthCubit(this._repo) : super(AuthInitial()) {
    checkAuth(); // أول ما يشتغل يشيك لو فيه يوزر
  }

  // يشيك لو فيه يوزر عامل Login ولا لا
  void checkAuth() {
    final user = _repo.getCurrentUser();
    if (user != null) {
      emit(AuthSuccess(user));
    } else {
      emit(AuthInitial());
    }
  }

  Future<void> signUp({
    required String name,
    required String phone,
    required String password,
    required String address,
    required String experienceYears,
    required String experienceLevel,
  }) async {
    emit(AuthLoading());
    try {
      final user = await _repo.signUp(
        name: name,
        phone: phone,
        password: password,
        address: address,
        experienceYears: experienceYears,
        experienceLevel: experienceLevel,
      );
      emit(AuthSuccess(user));
    } catch (e) {
      emit(AuthFailure(e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future<void> signIn({
    required String phone,
    required String password,
  }) async {
    emit(AuthLoading());
    try {
      final user = await _repo.signIn(phone: phone, password: password);
      emit(AuthSuccess(user));
    } catch (e) {
      emit(AuthFailure(e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future<void> signOut() async {
    emit(AuthLoading());
    await _repo.signOut();
    emit(AuthInitial());
  }
}
