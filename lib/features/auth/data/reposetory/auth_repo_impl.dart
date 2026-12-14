import 'package:la8iny/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:la8iny/features/auth/data/models/users.dart';
import 'package:la8iny/features/auth/presentation/repo/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  final AuthRemoteDataSource authRemoteDataSource;

  AuthRepoImpl(this.authRemoteDataSource);
  @override
  Future<User> login(String email, String password) async {
    return await authRemoteDataSource.login(email, password);
  }

  @override
  Future<User> signup(String email, String password, String fullName) async {
    return await authRemoteDataSource.signup(email, password, fullName);
  }
}
