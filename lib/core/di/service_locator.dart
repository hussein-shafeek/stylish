import 'package:get_it/get_it.dart';
import 'package:stylish/core/api/api_services.dart';
import 'package:stylish/core/api/api_services_implementation.dart';
import 'package:stylish/core/api/app_interceptors.dart';
import 'package:stylish/features/auth/data/repos/auth_repo.dart';
import 'package:stylish/features/auth/data/repos/auth_repo_impl.dart';

final GetIt getIt = GetIt.instance;

void setupServiceLocator() {
  // Network Services
  getIt.registerSingleton<AppInterceptors>(AppInterceptors());
  getIt.registerLazySingleton<ApiServices>(
    () => ApiServicesImplementation(getIt<AppInterceptors>()),
  );

  // Repositories
  getIt.registerLazySingleton<AuthRepo>(
    () => AuthRepoImpl(getIt<ApiServices>()),
  );
}
