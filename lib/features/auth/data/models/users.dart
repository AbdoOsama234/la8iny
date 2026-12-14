class User {
  final String fullName;
  final String email;
  final String password;
  User({required this.email, required this.password, required this.fullName});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      email: json['email'],
      password: json['password'],
      fullName: json['fullName'],
    );
  }
}
