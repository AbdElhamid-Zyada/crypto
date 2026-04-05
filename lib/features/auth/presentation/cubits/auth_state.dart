import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

enum AuthStatus { initial, loading, success, failure }

@freezed
class AuthState with _$AuthState {
  const factory AuthState({
    @Default(AuthStatus.initial) AuthStatus status,
    @Default(true) bool isLogin,
    @Default(true) bool isEmailMethod,
    String? errorMessage,
  }) = _AuthState;
}
