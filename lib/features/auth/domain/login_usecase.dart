import 'package:my_gym/core/errors/failures.dart';
import 'package:my_gym/features/auth/data/login_data_source.dart';
import 'package:dartz/dartz.dart';

class LoginUseCase {
  final LoginDataSource loginDataSource;

  LoginUseCase(this.loginDataSource);

  Future<Either<Failure, Map<String, dynamic>>> execute(String uid, String password, String sig) async {
    try {
      final response = await loginDataSource.login(uid, password, sig);
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(message: 'Login failed: ${e.toString()}'));
    }
  }
}