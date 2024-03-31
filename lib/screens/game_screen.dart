import 'package:chess_flutter/models/game_board.dart';
import 'package:chess_flutter/models/room.dart';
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
  final Room room;

  const GameScreen({super.key, required this.room});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  // int pointDifferent = calculatePoints();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    FirebaseFirestore.instance.collection("rooms").doc(widget.room.roomId).snapshots().listen((event) {
      setState(() {
        
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bgColor,
        centerTitle: true,
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.menu),
        ),
        title: const Text(
          'Room 404',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        actions: [
          Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.remove_red_eye_outlined,
                  size: 35,
                ),
              ),
            ],
          ),
          const Text(
            '3',
            style: TextStyle(fontSize: 24),
          ),
          const SizedBox(
            width: 10,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const TopWidgetDetail(),
            widget.room.whitePlayerUid == FirebaseAuth.instance.currentUser!.uid
                ? const GameBoard(
                    isWhitePlayer: true,
                  )
                : widget.room.blackPlayerUid ==
                        FirebaseAuth.instance.currentUser!.uid
                    ? Transform.rotate(
                        angle: pi, // 180 degrees in radians
                        child: const GameBoard(
                          isWhitePlayer: false,
                        ),
                      )
                    : const GameBoard(
                        isWhitePlayer: true,
                      ),
            const BottomWidgetDetail(),
          ],
        ),
      ),
    );
  }
}
