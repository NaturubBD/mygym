import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:my_gym/features/auth/domain/login_usecase.dart';

abstract class LoginState extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginInitial extends LoginState {}
class LoginLoading extends LoginState {}
class LoginSuccess extends LoginState {
  final String? token;
  LoginSuccess({this.token});
  @override
  List<Object?> get props => [token];
}
class LoginError extends LoginState {
  final String message;
  LoginError(this.message);
  @override
  List<Object?> get props => [message];
}

class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase loginUseCase;
  final String sig = 'q3gACxtJvY4Hj6yuWLRFErzPTp8ZK9bdNDsBnh2emcUkwG5Saf';

  LoginCubit({required this.loginUseCase}) : super(LoginInitial());

  Future<void> login(String uid, String password) async {
    emit(LoginLoading());
    final result = await loginUseCase.execute(uid, password, sig);
    result.fold(
      (failure) => emit(LoginError(failure.toString())),
      (response) {
        final token = response['data']?['token'];
        if (token != null && token.isNotEmpty) {
          emit(LoginSuccess(token: token));
        } else {
          emit(LoginError('Invalid token received'));
        }
      },
    );
  }
}