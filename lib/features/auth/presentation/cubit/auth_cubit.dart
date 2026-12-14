import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:la8iny/features/auth/data/models/repository/user_repo.dart';
import 'package:la8iny/features/auth/data/models/users.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this.userRepoImpl) : super(AuthInitial());
  final UserRepo userRepoImpl;

  Future<void> login(String email, String password) async {
    emit(AuthLoading());

    try {
      final user = await userRepoImpl.login(email, password);
      emit(AuthLoaded(user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> signup(String email, String password) async {
    emit(AuthLoading());

    try {
      final user = await userRepoImpl.login(email, password);
      emit(AuthLoaded(user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
}
