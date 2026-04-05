import 'package:crypto_tarde/core/database/database_helper.dart';
import 'package:crypto_tarde/core/storage/preferences_helper.dart';
import 'package:crypto_tarde/features/auth/presentation/cubits/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(const AuthState());

  void toggleAuthMode(bool isLogin) {
    emit(state.copyWith(isLogin: isLogin, errorMessage: null));
  }

  void toggleMethod(bool isEmailMethod) {
    emit(state.copyWith(isEmailMethod: isEmailMethod, errorMessage: null));
  }

  Future<void> authenticate(String identifier, String password) async {
    if (identifier.isEmpty || password.isEmpty) {
      emit(state.copyWith(
          status: AuthStatus.failure, errorMessage: 'Please fill all fields'));
      return;
    }

    emit(state.copyWith(status: AuthStatus.loading, errorMessage: null));

    try {
      final dbHelper = DatabaseHelper();
      bool success = false;

      if (state.isLogin) {
        success = await dbHelper.authenticateUser(
          identifier: identifier,
          password: password,
        );
        if (!success) {
          emit(state.copyWith(
              status: AuthStatus.failure, errorMessage: 'Invalid credentials'));
          return;
        }
      } else {
        success = await dbHelper.registerUser(
          method: state.isEmailMethod ? 'email' : 'mobile',
          identifier: identifier,
          password: password,
        );
        if (!success) {
          emit(state.copyWith(
              status: AuthStatus.failure, errorMessage: 'User already exists'));
          return;
        }
      }

      if (success) {
        await PreferencesHelper().setLoggedIn(true);
        await PreferencesHelper().setUserIdentifier(identifier);
        emit(state.copyWith(status: AuthStatus.success));
      }
    } catch (e) {
      emit(state.copyWith(
          status: AuthStatus.failure, errorMessage: e.toString()));
    }
  }
}
