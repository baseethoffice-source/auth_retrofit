import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/auth_bloc.dart';
import '../../logic/auth_state.dart';
import '../widgets/auth_form.dart';
import 'signup_success_page.dart';
import 'login_success_page.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthBloc, AuthState>(
        listenWhen: (prev, curr) =>
        prev.loading != curr.loading ||
            prev.message != curr.message ||
            prev.error != curr.error ||
            prev.isLogin != curr.isLogin,
        listener: (context, state) {
          // Only navigate on success with a message and no error
          if (!state.loading && state.error == null && (state.message?.isNotEmpty ?? false)) {
            if (state.isLogin) {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const LoginSuccessPage()),
              );
            } else {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SignupSuccessPage()),
              );
            }
          }
        },
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: AuthForm(),
            ),
          ),
        ),
      ),
    );
  }
}
