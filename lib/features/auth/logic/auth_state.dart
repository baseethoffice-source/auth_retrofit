import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState({
    @Default(true) bool isLogin,
    @Default('') String email,
    @Default('') String password,
    @Default('') String username,
    String? message,
    String? error,
    @Default(false) bool loading,
  }) = _AuthState;
}
