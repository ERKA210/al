import 'package:flutter/material.dart';
import 'package:login_page/pages/sign_in.dart';
import 'package:login_page/pages/sign_up.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Login',
      home: SignInScreen(),
      routes: {'/signup': (context) => SignUpScreen()},
    );
  }
}
