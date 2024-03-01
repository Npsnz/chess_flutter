import 'package:chess_flutter/screens/home_screen.dart';
import 'package:chess_flutter/screens/sign_up_screen.dart';
import 'package:chess_flutter/services/widgets/custom_button.dart';
import 'package:chess_flutter/services/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  static String routeName = '/login';
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Center(
            child: Container(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 40,
                  ),
                  Image.asset(
                    "assets/images/logo.png",
                    height: 350,
                  ),
                  SizedBox(
                    height: 34,
                  ),
                  Row(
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
                  SizedBox(
                    height: 30,
                  ),
                  CustomTextField(
                    controller: _usernameController,
                    hintText: 'Username',
                  ),
                  SizedBox(
                    height: 14,
                  ),
                  CustomTextField(
                    controller: _passwordController,
                    hintText: 'Password',
                  ),
                  SizedBox(
                    height: 14,
                  ),
                  Row(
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
                  SizedBox(
                    height: 34,
                  ),
                  CustomButton(
                    onTap: () {
                      Navigator.pushNamed(context, HomeScreen.routeName);
                    },
                    text: 'Login',
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Invalid Username or Password",
                        style:
                            TextStyle(fontSize: 17, color: Color(0xFFFF0000)),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 24,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don’t have an account?",
                        style:
                            TextStyle(fontSize: 15, color: Color(0xFFFFFFFF)),
                      ),
                      SizedBox(
                        width: 8,
                      ),
                      GestureDetector(
                        onTap: () => {Navigator.pushNamed(context, SignUpScreen.routeName)},
                        child: Text(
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
}
