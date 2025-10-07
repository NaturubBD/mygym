import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:my_gym/features/auth/cubit/login_cubit.dart';
import 'package:my_gym/features/auth/data/login_data_source.dart';
import 'package:my_gym/features/auth/domain/login_usecase.dart';
final sl = GetIt.instance;

void init() {
  // Register the HTTP client
  sl.registerLazySingleton<http.Client>(() => http.Client());

  // Register the data sources, use cases, and cubit
  sl.registerLazySingleton<LoginDataSource>(() => LoginDataSource(sl()));
  sl.registerLazySingleton<LoginUseCase>(() => LoginUseCase(sl()));
  sl.registerFactory<LoginCubit>(() => LoginCubit(loginUseCase: sl()));
}
