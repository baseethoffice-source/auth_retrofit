
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/auth_bloc.dart';
import '../../logic/auth_event.dart';
import '../../logic/auth_state.dart';

class AuthForm extends StatefulWidget {
  const AuthForm({super.key});

  @override
  State<AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<AuthForm> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _usernameController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _usernameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      // We only listen for the mode change
      listenWhen: (prev, curr) => prev.isLogin != curr.isLogin,
      listener: (context, state) {
        // Clear all text controllers when the mode is toggled
        _emailController.clear();
        _passwordController.clear();
        _usernameController.clear();
      },
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          // Sync BLoC state with form controllers
          _emailController.text = state.email;
          _passwordController.text = state.password;
          _usernameController.text = state.username;

          return Form(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  state.isLogin ? 'Login' : 'Sign Up',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                if (!state.isLogin)
                  TextFormField(
                    controller: _usernameController,
                    decoration: const InputDecoration(labelText: 'Username'),
                    onChanged: (v) => context
                        .read<AuthBloc>()
                        .add(AuthEvent.usernameChanged(v)),
                  ),
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(labelText: 'Email'),
                  keyboardType: TextInputType.emailAddress,
                  onChanged: (v) =>
                      context.read<AuthBloc>().add(AuthEvent.emailChanged(v)),
                ),
                TextFormField(
                  controller: _passwordController,
                  decoration: const InputDecoration(labelText: 'Password'),
                  obscureText: true,
                  onChanged: (v) => context
                      .read<AuthBloc>()
                      .add(AuthEvent.passwordChanged(v)),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: state.loading
                        ? null
                        : () => context
                        .read<AuthBloc>()
                        .add(const AuthEvent.submitted()),
                    child: Text(
                      state.loading
                          ? 'Please wait...'
                          : (state.isLogin ? 'Login' : 'Sign Up'),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => context
                      .read<AuthBloc>()
                      .add(const AuthEvent.toggleMode()),
                  child: Text(state.isLogin
                      ? 'Create an account'
                      : 'Already have an account? Login'),
                ),
                if (state.message != null) ...[
                  const SizedBox(height: 8),
                  Text(state.message!,
                      style: const TextStyle(color: Colors.green)),
                ],
                if (state.error != null) ...[
                  const SizedBox(height: 8),
                  Text(state.error!,
                      style: const TextStyle(color: Colors.red)),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}