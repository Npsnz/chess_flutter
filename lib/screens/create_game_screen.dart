import 'dart:math';

import 'package:chess_flutter/models/room.dart';
import 'package:chess_flutter/screens/game_screen.dart';
import 'package:chess_flutter/services/manager/user_session_manager.dart';
import 'package:chess_flutter/services/style/color.dart';
import 'package:chess_flutter/services/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class CreateRoomScreen extends StatefulWidget {
  static String routeName = "/create-game";
  const CreateRoomScreen({super.key});

  @override
  State<CreateRoomScreen> createState() => _CreateRoomScreenState();
}

class _CreateRoomScreenState extends State<CreateRoomScreen> {
  HighLightButton highLightButton = HighLightButton();
  int? playAs;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
      child: Column(
        children: [
          const SizedBox(
            height: 70,
          ),
          const Text(
            "Create Game",
            style: TextStyle(
                fontSize: 50, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(
            height: 30,
          ),
          roomSettingsContainer(),
          const SizedBox(
            height: 20,
          ),
          SizedBox(
            width: 382,
            height: 55,
            child: CustomButton(
              onTap: () async {
                playAs = highLightButton.selectedIndex;
                if (playAs != null && playAs != -1) {
                  bool isWhitePlayer = playAs == 1
                      ? Random().nextBool()
                      : playAs == 0
                          ? true
                          : false;
                  Room room = 
                      await UserSessionManager.createRoom(isWhitePlayer, "public");
                  print(room.roomName);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => GameScreen(
                                room: room,
                              )));
                }
              },
              text: "Create",
              radius: 14,
            ),
          )
        ],
      ),
    ));
  }

  Widget roomSettingsContainer() {
    return Container(
        width: 370,
        height: 400,
        decoration: BoxDecoration(
            color: navigationBarBgColor,
            borderRadius: BorderRadius.circular(20)),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Mode",
                      style:
                          TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                  TextButton(
                    onPressed: () {},
                    style: ButtonStyle(
                        backgroundColor:
                            const MaterialStatePropertyAll(Color(0xffE8E8E8)),
                        shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10))),
                        fixedSize:
                            const MaterialStatePropertyAll(Size(160, 42))),
                    child: const Text(
                      "Classic",
                      style: TextStyle(fontSize: 17, color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Time",
                      style:
                          TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                  TextButton(
                    onPressed: () {},
                    style: ButtonStyle(
                        backgroundColor:
                            const MaterialStatePropertyAll(Color(0xffE8E8E8)),
                        shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10))),
                        fixedSize:
                            const MaterialStatePropertyAll(Size(160, 42))),
                    child: const Text(
                      "10 min",
                      style: TextStyle(fontSize: 17, color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Spectators",
                      style:
                          TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                  TextButton(
                    onPressed: () {},
                    style: ButtonStyle(
                        backgroundColor:
                            const MaterialStatePropertyAll(Color(0xffE8E8E8)),
                        shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10))),
                        fixedSize:
                            const MaterialStatePropertyAll(Size(160, 42))),
                    child: const Text(
                      "Public",
                      style: TextStyle(fontSize: 17, color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
            const Text("Play as",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(
              height: 20,
            ),
            SizedBox(
              height: 62,
              width: 212,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  highLightButton,
                ],
              ),
            ),
          ],
        ));
  }
}
