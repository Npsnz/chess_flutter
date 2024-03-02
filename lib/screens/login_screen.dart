import 'package:chess_flutter/screens/home_screen.dart';
import 'package:chess_flutter/screens/sign_up_screen.dart';
import 'package:chess_flutter/services/widgets/custom_button.dart';
import 'package:chess_flutter/services/widgets/custom_textfield.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  static String routeName = '/login';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
  }

  String? validator(String? input) {
    //validate input
    if (input == null || input.isEmpty) {
      return "This field must be filled";
    } else {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Center(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(
                    height: 40,
                  ),
                  Image.asset(
                    "assets/images/logo.png",
                    height: 350,
                  ),
                  const SizedBox(
                    height: 34,
                  ),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Login to your Account",
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFFFFFFF)),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  CustomTextField(
                    controller: _usernameController,
                    hintText: 'Username',
                    validator: validator,
                  ),
                  const SizedBox(
                    height: 14,
                  ),
                  CustomTextField(
                    controller: _passwordController,
                    hintText: 'Password',
                    validator: validator,
                    isObscure: true,
                  ),
                  const SizedBox(
                    height: 14,
                  ),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "Forgot Password",
                        style: TextStyle(
                            fontSize: 16,
                            decorationThickness: 2.0,
                            decoration: TextDecoration.underline,
                            decorationColor: Color(0xFFDBDBDB),
                            color: Color(0xFFDBDBDB)),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 34,
                  ),
                  CustomButton(
                    onTap: () async {
                      if (_formKey.currentState!.validate()) {
                        var uid = await signInWithEmailAndPassword(
                            _usernameController.text, _passwordController.text);

                        if (uid != null && context.mounted) {
                          Navigator.pushReplacementNamed(context, HomeScreen.routeName);
                          await Future.delayed(
                              const Duration(microseconds: 10));
                          _passwordController.clear();
                          _usernameController.clear();
                        }
                      }
                    },
                    text: 'Login',
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Invalid Username or Password",
                        style:
                            TextStyle(fontSize: 17, color: Color(0xFFFF0000)),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Don’t have an account?",
                        style:
                            TextStyle(fontSize: 15, color: Color(0xFFFFFFFF)),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      GestureDetector(
                        onTap: () => {
                          Navigator.pushNamed(context, SignUpScreen.routeName)
                        },
                        child: const Text(
                          "Sign Up",
                          style: TextStyle(
                              fontSize: 18,
                              decorationThickness: 2.0,
                              decoration: TextDecoration.underline,
                              decorationColor: Color(0xFFDBDBDB),
                              color: Color(0xFFDBDBDB)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<String?> signInWithEmailAndPassword(
      String email, String password) async {
    try {
      final credential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      return credential.user?.uid;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        print('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        print('Wrong password provided for that user.');
      }
    }
    return null;
  }
}
