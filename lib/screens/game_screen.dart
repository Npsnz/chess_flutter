import 'package:chess_flutter/models/chess_piece.dart';
import 'package:chess_flutter/models/game_board.dart';
import 'package:chess_flutter/services/style/color.dart';
import 'package:chess_flutter/services/widgets/bottom_widget_detail.dart';
import 'package:chess_flutter/services/widgets/lost_pieces_widget.dart';
import 'package:chess_flutter/services/widgets/top_widget_detail.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'dart:math';

class GameScreen extends StatefulWidget {
  final bool isWhitePlayer;

  const GameScreen({super.key, required this.isWhitePlayer});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  // int pointDifferent = calculatePoints();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bgColor,
        centerTitle: true,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.menu),
        ),
        title: Text(
          'Room 404',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        actions: [
          Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.remove_red_eye_outlined,
                  size: 35,
                ),
              ),
            ],
          ),
          Text(
            '3',
            style: TextStyle(fontSize: 24),
          ),
          SizedBox(
            width: 10,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TopWidgetDetail(),
            widget.isWhitePlayer
                ? GameBoard(
                    isWhitePlayer: true,
                  )
                : Transform.rotate(
                    angle: pi, // 180 degrees in radians
                    child: GameBoard(
                      isWhitePlayer: false,
                    ),
                  ),
            BottomWidgetDetail(
              isWhitePlayer: widget.isWhitePlayer,
            ),
          ],
        ),
      ),
    );
  }
}
