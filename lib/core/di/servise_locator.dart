import 'package:get_it/get_it.dart';
import 'package:la8iny/features/auth/data/reposetory/auth_repo_impl.dart';
import 'package:la8iny/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:la8iny/features/auth/presentation/repo/auth_repo.dart';

final sl = GetIt.instance;

void initServiesLocator() {
  sl.registerLazySingleton<AuthRepo>(() => AuthRepoImpl());
  sl.registerFactory(() => AuthCubit(sl.call()));
}
