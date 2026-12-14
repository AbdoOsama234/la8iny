import 'package:la8iny/features/auth/data/models/users.dart';

abstract class UserRepo {
  Future<User> login(String email, String password);
}

class UserRepoImpl implements UserRepo {
  @override
  Future<User> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2));
    //throw Exception("ERRORRRRRRRRRR");

    return User(
      email: "Bodyosamaa3 90@gmail.com",
      password: "123456",
      fullName: 'abdelrahman osama',
    );
  }
}
