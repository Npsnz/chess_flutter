import 'package:chess_flutter/firebase_options.dart';
import 'package:chess_flutter/screens/create_game_screen.dart';
import 'package:chess_flutter/screens/set_username_screen.dart';
import 'package:chess_flutter/screens/home_screen.dart';
import 'package:chess_flutter/screens/login_screen.dart';
import 'package:chess_flutter/screens/sign_up_screen.dart';
import 'package:chess_flutter/services/style/color.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeFirebase();
      await FirebaseAppCheck.instance.activate(
    // Set androidProvider to `AndroidProvider.debug`
    androidProvider: AndroidProvider.debug,
  );
  runApp(const MyApp());
}

Future<void> initializeFirebase() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Chess',
      theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: appBgColor,
          bottomNavigationBarTheme: const BottomNavigationBarThemeData(
              backgroundColor: navigationBarBgColor)),
      home: const LoginScreen(),
      routes: {
        CreateRoomScreen.routeName: (context) => const CreateRoomScreen(),
        HomeScreen.routeName: (context) => const HomeScreen(),
        SignUpScreen.routeName: (context) => const SignUpScreen(),
        LoginScreen.routeName: (context) => const LoginScreen(),
        SetUsernameScreen.routeName: (context) => const SetUsernameScreen(),
      },
    );
  }
}
