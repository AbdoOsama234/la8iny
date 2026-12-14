abstract class AuthRemoteDataSource {
  Future<dynamic> login(String email, String password);
  Future<dynamic> signup(String email, String password, String fullName);
}
