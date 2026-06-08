
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_week_one/repositories/auth_repository.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._authRepository) : super(LoginInitial());

  final AuthRepository _authRepository;


  Future<void> login({
    required String name,
    required String password,
  }) async {
    emit(LoginLoading());

    try {
      final trimmedName = name.trim();
      final trimmedPassword = password.trim();

      if (trimmedName.isEmpty) {
        throw Exception('Name is required');
      }

      if (trimmedPassword.isEmpty || trimmedPassword.length < 8) {
        throw Exception('Password must be at least 8 characters');
      }

      await _authRepository.login(trimmedName);

      emit(LoginSuccess(trimmedName));
    } catch (e) {
      emit(
        LoginFailure(
          e.toString().replaceFirst('Exception: ', ''),
        ),
      );
    }
  }
}

