import 'package:chess_flutter/firebase_options.dart';
import 'package:chess_flutter/screens/create_game_screen.dart';
import 'package:chess_flutter/screens/loading_screen.dart';
import 'package:chess_flutter/screens/set_username_screen.dart';
import 'package:chess_flutter/screens/home_screen.dart';
import 'package:chess_flutter/screens/login_screen.dart';
import 'package:chess_flutter/screens/sign_up_screen.dart';
import 'package:chess_flutter/services/style/color.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeFirebase();
  await FirebaseAppCheck.instance.activate(
    webProvider: ReCaptchaV3Provider('recaptcha-v3-site-key'),
    androidProvider: AndroidProvider.debug,
    appleProvider: AppleProvider.appAttest,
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

  Future<String> loadApp() async {
    await Future.delayed(Duration(seconds: 3)); // Adjust the loading time
    return "Loaded";
  }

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
      home: FutureBuilder<String>(
        future: loadApp(),
        builder: (BuildContext context, AsyncSnapshot<String> snapshot) {
          Widget screen;
          if (snapshot.connectionState == ConnectionState.waiting) {
            screen = LoadingScreen(); // Your loading screen
          } else {
            screen = LoginScreen(); // Your login page
          }
          return AnimatedSwitcher(
            duration: Duration(seconds: 1),
            transitionBuilder: (Widget child, Animation<double> animation) {
              return FadeTransition(child: child, opacity: animation);
            },
            child: screen,
          );
        },
      ),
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
