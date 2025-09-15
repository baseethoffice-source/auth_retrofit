import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/dio_client.dart';
import 'core/env.dart';
import 'features/auth/data/remote/auth_api.dart';
import 'features/auth/data/remote/auth_repository.dart';
import 'features/auth/logic/auth_bloc.dart';
import 'features/auth/presentation/pages/auth_page.dart';

void main() {
  final dio = DioClient.create();
  final api = AuthApi(dio, baseUrl: Env.baseUrl);
  final repo = AuthRepository(api);
  runApp(MyApp(repo: repo));
}

class MyApp extends StatelessWidget {
  final AuthRepository repo;
  const MyApp({super.key, required this.repo});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Auth Demo',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: BlocProvider(
        create: (_) => AuthBloc(repo),
        child: const AuthPage(),
      ),
    );
  }
}
