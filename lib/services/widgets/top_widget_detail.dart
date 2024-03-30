import 'package:chess_flutter/models/chess_piece.dart';
import 'package:chess_flutter/services/widgets/lost_pieces_widget.dart';
import 'package:flutter/material.dart';

class TopWidgetDetail extends StatefulWidget {
  const TopWidgetDetail({super.key});

  @override
  State<TopWidgetDetail> createState() => _TopWidgetDetailState();
}

class _TopWidgetDetailState extends State<TopWidgetDetail> {
  List<ChessPiece> deadPieces = [Queen(isWhite: true)];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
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
        Padding(
          padding: const EdgeInsets.fromLTRB(2, 0, 0, 0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 300,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Finding a Player...',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Text(""),
                  // LostPiecesWidget(),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }
}
