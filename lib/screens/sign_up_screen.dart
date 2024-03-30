import 'package:chess_flutter/screens/set_username_screen.dart';
import 'package:chess_flutter/screens/home_screen.dart';
import 'package:chess_flutter/screens/login_screen.dart';
import 'package:chess_flutter/services/manager/firebase_firestore_manager.dart';
import 'package:chess_flutter/services/manager/user_session_manager.dart';
import 'package:chess_flutter/services/method/show_snack_bar.dart';
import 'package:chess_flutter/services/widgets/custom_button.dart';
import 'package:chess_flutter/services/widgets/custom_textfield.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' hide User;
import 'package:flutter/material.dart';
import 'package:chess_flutter/models/user.dart';

class SignUpScreen extends StatefulWidget {
  static String routeName = '/sign-up';
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  @override
  void dispose() {
    super.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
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
                    "assets/images/loading_logo.png",
                    height: 350,
                  ),
                  const SizedBox(
                    height: 34,
                  ),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Create your Account",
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
                    validator: (input) {
                      if (input == null || input.isEmpty) {
                        return "This field must be filled";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(
                    height: 14,
                  ),
                  CustomTextField(
                    controller: _passwordController,
                    hintText: 'Password',
                    isObscure: true,
                    validator: (input) {
                      if (input == null || input.isEmpty) {
                        return "This field must be filled";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(
                    height: 14,
                  ),
                  CustomTextField(
                    controller: _confirmPasswordController,
                    hintText: 'Confirm Password',
                    isObscure: true,
                    validator: (input) {
                      if (input == null || input.isEmpty) {
                        return "This field must be filled";
                      }
                      if (input != _passwordController.text) {
                        return "Password do not match";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(
                    height: 34,
                  ),
                  CustomButton(
                    onTap: () async {
                      if (_formKey.currentState!.validate()) {
                        try {
                          await UserSessionManager()
                              .createUserWithEmailAndPassword(
                                  _usernameController.text,
                                  _confirmPasswordController.text);
                          /*await FirebaseFirestoreManager()
                              .createMessageDocForNewUser();*/
                          if (UserSessionManager.user != null &&
                              context.mounted) {
                            Navigator.pushNamedAndRemoveUntil(
                                context,
                                SetUsernameScreen.routeName,
                                (route) =>
                                    route.settings.name ==
                                    LoginScreen.routeName);
                          }
                        } on FirebaseAuthException catch (e) {
                          if (context.mounted) {
                            showSnackBar(context, e.message!);
                          }
                        }
                      }
                    },
                    text: 'Sign Up',
                  ),
                  const SizedBox(
                    height: 15,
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
