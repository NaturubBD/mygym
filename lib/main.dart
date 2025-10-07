import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'features/Home/presentation/screen/home_screen.dart';
import 'features/auth/cubit/login_cubit.dart';
import 'features/auth/domain/login_usecase.dart';
import 'features/auth/data/login_data_source.dart';
import 'features/auth/presentation/screens/login_screen.dart';

void main() {
  
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final client = http.Client();
    final loginDataSource = LoginDataSource(client);
    final loginUseCase = LoginUseCase(loginDataSource);

    return BlocProvider(
      create: (_) => LoginCubit(loginUseCase: loginUseCase),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: AuthGate(),
      ),
    );
  }
}

class AuthGate extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        if (state is LoginSuccess && state.token != null && state.token!.isNotEmpty) {
          return HomeMain();
        } else {
          return LoginScreen();
        }
      },
    );
  }
}