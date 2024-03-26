import 'package:chess_flutter/provider/game_provider.dart';
import 'package:chess_flutter/screens/create_game_screen.dart';
import 'package:chess_flutter/screens/home_screen.dart';
import 'package:chess_flutter/screens/login_screen.dart';
import 'package:chess_flutter/screens/sample_screen.dart';
import 'package:chess_flutter/screens/sign_up_screen.dart';
import 'package:provider/provider.dart';
import 'package:chess_flutter/services/style/color.dart';
import 'package:chess_flutter/screens/game_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => GameProvider(),
      child: MyApp(), // MyApp should be the root of your widget tree
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chess',
      theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: appBgColor,
          bottomNavigationBarTheme: const BottomNavigationBarThemeData(
              backgroundColor: navigationBarBgColor)),
      home: const GameScreen(
        isWhitePlayer: true,
      ),
      routes: {
        CreateRoomScreen.routeName: (context) => const CreateRoomScreen()
      },
    );
  }
}
