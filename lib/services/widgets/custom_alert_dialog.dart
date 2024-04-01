import 'dart:math';

import 'package:chess_flutter/models/room.dart';
import 'package:chess_flutter/screens/game_screen.dart';
import 'package:chess_flutter/services/manager/user_session_manager.dart';
import 'package:chess_flutter/services/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class CreateGameAlertDialog extends StatelessWidget {
  final String roomType;
  String uid;
  CreateGameAlertDialog({super.key, required this.roomType, this.uid = ""});
  int? playAs;

  @override
  Widget build(BuildContext context) {
    HighLightButton highLightButton = HighLightButton();
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return AlertDialog(
      title: const Center(child: Text("Play As")),
      content: SizedBox(
        height: height / 9.7,
        width: width,
        child: Center(child: highLightButton),
      ),
      actions: [
        CustomButton(
            onTap: () async {
              playAs = highLightButton.selectedIndex;
              if (playAs != null && playAs != -1) {
                bool isWhitePlayer = playAs == 1
                    ? Random().nextBool()
                    : playAs == 0
                        ? true
                        : false;
                Room room = await UserSessionManager.createRoom(isWhitePlayer);
                if (roomType == "private") {
                  UserSessionManager.requestMatch(uid, room.roomId);
                }
                print(room.roomName);
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => GameScreen(
                              room: room,
                            )));
              }
            },
            text: "Create Game")
      ],
    );
  }
}
