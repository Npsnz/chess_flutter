import 'package:chess_flutter/models/chess_piece.dart';
import 'package:provider/provider.dart';
import 'package:chess_flutter/provider/game_provider.dart';
import 'package:chess_flutter/services/widgets/lost_pieces_widget.dart';
import 'package:flutter/material.dart';

class BottomWidgetDetail extends StatefulWidget {
  final bool isWhitePlayer;

  const BottomWidgetDetail({super.key, required this.isWhitePlayer});

  @override
  State<BottomWidgetDetail> createState() => _BottomWidgetDetailState();
}

class _BottomWidgetDetailState extends State<BottomWidgetDetail> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(0, 16, 2, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(
                child: Row(
                  children: [
                    Text(
                      'Martin (1800)',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Text("")
                  // LostPiecesWidget(),
                ],
              )
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            height: 73,
            width: 73,
            decoration:
                BoxDecoration(borderRadius: BorderRadius.circular(11.0)),
            child: ClipRRect(
                borderRadius: BorderRadius.circular(11.0),
                child: Image.asset(
                  'assets/images/profile.jpg',
                  fit: BoxFit.cover,
                )),
          ),
        ),
      ],
    );
  }
}
