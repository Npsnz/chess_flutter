import 'package:chess_flutter/models/game_board.dart';
import 'package:chess_flutter/models/room.dart';
import 'package:chess_flutter/screens/home_screen.dart';
import 'package:chess_flutter/services/manager/firebase_firestore_manager.dart';
import 'package:chess_flutter/services/manager/user_session_manager.dart';
import 'package:chess_flutter/services/style/color.dart';
import 'package:chess_flutter/services/widgets/bottom_widget_detail.dart';
import 'package:chess_flutter/services/widgets/top_widget_detail.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'dart:math';

class GameScreen extends StatefulWidget {
  Room room;

  GameScreen({super.key, required this.room});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late Room room;
  String playerImgUrl1 = "";
  String playerImgUrl2 = "";
  // int pointDifferent = calculatePoints();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    room = widget.room;
    if (room.blackPlayerUid == FirebaseAuth.instance.currentUser!.uid) {
      playerImgUrl1 = UserSessionManager.user.profileImagesUrl;
    }
    else{
      playerImgUrl2 = UserSessionManager.user.profileImagesUrl;
    }
    FirebaseFirestore.instance
        .collection("rooms")
        .doc(room.roomId)
        .snapshots()
        .listen((event) {
      Room newRoom = Room.fromMap(event.data()!);
      print(newRoom);
      if (room.whitePlayerUid != newRoom.whitePlayerUid ||
          room.blackPlayerUid != newRoom.blackPlayerUid) {
        print("เข้า");

        setState(() {
          room = newRoom;
        });
      }
    });
  }

  Future<void> fetchImgUrl() async {
    if (room.status == "waiting") return;
    if(playerImgUrl1 == ""){
      await FirebaseFirestoreManager().getUserByUid(room.blackPlayerUid).then((value) => playerImgUrl1 = value["profileImagesUrl"]);
    }else{
      playerImgUrl2 = UserSessionManager.user.profileImagesUrl;
    }
  }

  @override
  Widget build(BuildContext context) {
    print(room.toMap());
    return PopScope(
        canPop: false,
        onPopInvoked: (didpop) {
          showExitDialog(context);
        },
        child: FutureBuilder(
          future: fetchImgUrl(),
          builder: (BuildContext context, AsyncSnapshot<void> snapshot) {
            return Scaffold(
              appBar: AppBar(
                automaticallyImplyLeading: false,
                backgroundColor: bgColor,
                centerTitle: true,
                actions: [
                  IconButton(
                    onPressed: () {
                      showExitDialog(context);
                    },
                    icon: Icon(
                      room.status == "waiting" ? Icons.close : Icons.flag,
                      size: 30,
                    ),
                  ),
                ],
                title: Text(
                  room.roomName,
                  style: const TextStyle(
                      fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              body: Padding(
                padding: const EdgeInsets.all(6.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    (room.status == "waiting")
                        ? TopWidgetDetail(uid: "")
                        : (room.whitePlayerUid ==
                                FirebaseAuth.instance.currentUser?.uid)
                            ? TopWidgetDetail(uid: room.blackPlayerUid)
                            : TopWidgetDetail(uid: room.whitePlayerUid),
                    room.whitePlayerUid ==
                            FirebaseAuth.instance.currentUser!.uid
                        ? GameBoard(
                            isWhitePlayer: true,
                            room: room,
                            playerImgUrl2: playerImgUrl2,
                          )
                        : room.blackPlayerUid ==
                                FirebaseAuth.instance.currentUser!.uid
                            ? Transform.rotate(
                                angle: pi, // 180 degrees in radians
                                child: GameBoard(
                                  isWhitePlayer: false,
                                  room: room,
                                  playerImgUrl2: playerImgUrl2,
                                ),
                              )
                            : GameBoard(
                                isWhitePlayer: true,
                                room: room,
                                playerImgUrl2: playerImgUrl2,
                              ),
                    const BottomWidgetDetail(),
                  ],
                ),
              ),
            );
          },
        ));
  }

  void showExitDialog(BuildContext context) {
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
              title: Text('Confirm Action'),
              content: Text(room.status == "waiting"
                  ? 'Are you sure you want to exit?'
                  : 'Are you sure you want to resign?'),
              actions: [
                TextButton(
                  onPressed: room.status == "waiting"
                      ? () {
                          Navigator.pop(context);
                          Navigator.pushReplacementNamed(
                              context, HomeScreen.routeName);
                          UserSessionManager.deleteRoom(room.roomId);
                        }
                      : () async {
                          Navigator.pop(context);
                          Map<String, dynamic> myOpponent =
                              await FirebaseFirestoreManager().getUserByUid(
                                  FirebaseAuth.instance.currentUser!.uid ==
                                          room.whitePlayerUid
                                      ? room.blackPlayerUid
                                      : room.whitePlayerUid);
                          await FirebaseFirestore.instance
                              .collection("rooms")
                              .doc(room.roomId)
                              .update(
                            {
                              "gameConditions": {
                                'resign': true,
                              },
                              "turn": FirebaseAuth.instance.currentUser!.uid ==
                                      room.whitePlayerUid
                                  ? "White"
                                  : "Black",
                              "roomType": myOpponent["profileImagesUrl"]
                            },
                          );
                        },
                  child: Text('Yes'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('No'),
                ),
              ],
            ));
  }
}
