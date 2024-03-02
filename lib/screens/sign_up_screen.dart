import 'package:chess_flutter/screens/home_screen.dart';
import 'package:chess_flutter/screens/login_screen.dart';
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

  void initState() {
    super.initState();
  }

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
                        var uid = await createUserWithEmailAndPassword(
                            _usernameController.text,
                            _confirmPasswordController.text);
                        if (uid != null && context.mounted) {
                          var db = FirebaseFirestore.instance;
                          final user = User(
                              username: "JIMMY",
                              totalGamesPlayed: 0,
                              totalGamesWin: 0,
                              totalGamesLose: 0);
                          db
                              .collection("users")
                              .add(user.toMap())
                              .then((DocumentReference doc) => print(doc.id));
                          Navigator.pushNamedAndRemoveUntil(
                              context,
                              HomeScreen.routeName,
                              (route) =>
                                  route.settings.name == LoginScreen.routeName);
                        }
                      }
                    },
                    text: 'Sign Up',
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Invalid Password and Confirm Password",
                        style:
                            TextStyle(fontSize: 17, color: Color(0xFFFF0000)),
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

  Future<String?> createUserWithEmailAndPassword(
      String email, String password) async {
    try {
      final credential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user?.uid;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        print('The account already exists for that email.');
      }
    } catch (e) {
      print(e);
    }
    return null;
  }
}
