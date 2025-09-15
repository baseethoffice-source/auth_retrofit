import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_event.dart';
import 'auth_state.dart';
import '../../auth/data/remote/auth_repository.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repo;

  AuthBloc(this.repo) : super(const AuthState()) {
    on<AuthEvent>((event, emit) async {
      await event.when(
        toggleMode: () {
          emit(state.copyWith(
            isLogin: !state.isLogin,
            message: null,
            error: null,
            email: '',
            password: '',
            username: '',
          ));        },
        emailChanged: (email) {
          emit(state.copyWith(email: email));
        },
        passwordChanged: (password) {
          emit(state.copyWith(password: password));
        },
        usernameChanged: (username) {
          emit(state.copyWith(username: username));
        },
        submitted: () async {
          await _onSubmitted(event, emit);
        },
      );
    });
  }

  Future<void> _onSubmitted(AuthEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(loading: true, message: null, error: null));
    if (state.isLogin) {
      final res = await repo.login(state.email, state.password);
      if (res.error != null) {
        emit(state.copyWith(loading: false, error: res.error));
      } else {
        emit(state.copyWith(loading: false, message: res.message ?? 'Success!'));
      }
    } else {
      final res = await repo.register(state.username, state.email, state.password);
      if (res.error != null) {
        emit(state.copyWith(loading: false, error: res.error));
      } else {
        emit(state.copyWith(loading: false, message: res.message ?? 'Success!'));
      }
    }
  }
}