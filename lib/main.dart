import 'package:flutter/material.dart';
import 'package:la8iny/features/auth/presentation/pages/login_screen.dart';
import 'package:la8iny/core/di/servise_locator.dart';

void main() {
  initServiesLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}
