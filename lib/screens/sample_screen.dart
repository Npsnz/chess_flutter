import 'package:chess_flutter/models/chess_piece.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class SampleScreen extends StatefulWidget {
  const SampleScreen({super.key});

  @override
  State<SampleScreen> createState() => _SampleScreenState();
}

class _SampleScreenState extends State<SampleScreen> {
  List<ChessPiece> whitePieces = [Queen(isWhite: true)];
  List<ChessPiece> blackPieces = [Queen(isWhite: false)];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Transform.rotate(
              angle: 3.14, // 180 degrees in radians
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 8,
                ),
                itemCount: 64,
                itemBuilder: (context, index) {
                  // ... return a widget representing the square at this position ...
                },
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 8,
              ),
              itemCount: 64,
              itemBuilder: (context, index) {
                // ... return a widget representing the square at this position ...
              },
            ),
          ),
        ],
      ),
    );
  }
}
