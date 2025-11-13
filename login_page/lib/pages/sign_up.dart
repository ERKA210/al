import 'package:flutter/material.dart';
import 'package:login_page/components/my_button.dart';
import 'package:login_page/components/my_textfield.dart';
import 'package:login_page/components/square_tile.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController fullnameController = TextEditingController();
  final TextEditingController companyController = TextEditingController();

  void signUpIn() {
    if (usernameController.text.isEmpty ||
        passwordController.text.isEmpty ||
        fullnameController.text.isEmpty ||
        companyController.text.isEmpty) {
      print('Хоосон талбар үлдээж болохгүй');
    } else {
      print('Амжилттай бүртгэгдлээ');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 50),

                SizedBox(height: 200, child: Image.asset('lib/img/second.jpg')),

                const SizedBox(height: 30),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Sign Up',
                    style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    SquareTile(imagePath: 'lib/img/google.png'),
                    SizedBox(width: 25),
                    SquareTile(imagePath: 'lib/img/github.png'),
                    SizedBox(width: 25),
                    SquareTile(imagePath: 'lib/img/facebook.jpg'),
                  ],
                ),

                const SizedBox(height: 25),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Divider(thickness: 0.5, color: Colors.grey),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Text(
                          'Or, register with email...',
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                      ),
                      Expanded(
                        child: Divider(thickness: 0.5, color: Colors.grey),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                Row(
                  children: [
                    const Icon(Icons.alternate_email, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: MyTextfield(
                        controller: usernameController,
                        hintText: 'Email ID',
                        obscureText: false,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    const Icon(Icons.lock, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: MyTextfield(
                        controller: passwordController,
                        hintText: 'Password',
                        obscureText: true,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    const Icon(Icons.person, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: MyTextfield(
                        controller: fullnameController,
                        hintText: 'Full name',
                        obscureText: false,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    const Icon(Icons.business, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: MyTextfield(
                        controller: companyController,
                        hintText: 'Company name',
                        obscureText: false,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                MyButton(onTap: signUpIn, text: "Register"),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Already have an account?'),
                    const SizedBox(width: 4),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        'Login',
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
