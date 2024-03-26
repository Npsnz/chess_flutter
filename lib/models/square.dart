import 'package:chess_flutter/models/chess_piece.dart';
import 'package:chess_flutter/services/style/color.dart';
import 'package:flutter/material.dart';
import 'package:simple_shadow/simple_shadow.dart';
import 'dart:math';

class Square extends StatelessWidget {
  final bool isWhite;
  final ChessPiece? piece;
  final bool isSelected;
  final bool isValidMove;
  final bool wasLastMove;
  final bool isKingInCheck;
  final bool haveCapturePiece;
  final bool rotateImage;
  final void Function()? onTap;

  const Square({
    super.key,
    required this.isWhite,
    required this.piece,
    required this.isSelected,
    required this.isValidMove,
    required this.wasLastMove,
    required this.isKingInCheck,
    required this.haveCapturePiece,
    required this.rotateImage,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color? squareColor;

    // if selected, square is green
    if (isKingInCheck) {
      squareColor = Color(0xffFF5A5A);
    } else if (wasLastMove) {
      squareColor = Color(0xffC3C077);
    } else if (isSelected) {
      squareColor = Color(0xff93DA86);
    } else {
      squareColor = isWhite ? foregroundColor : backgroundColor;
    }

    return InkWell(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            color: squareColor,
          ),
          if (isValidMove)
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              bottom: 0,
              child: Padding(
                padding: haveCapturePiece
                    ? const EdgeInsets.all(3.0)
                    : const EdgeInsets.all(16.0),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xff93DA86),
                  ),
                ),
              ),
            ),
          Center(
            child: piece != null
                ? Padding(
                    padding: piece?.type == ChessPieceType.queen
                        ? const EdgeInsets.all(3.5)
                        : piece?.type == ChessPieceType.pawn ||
                                piece?.type == ChessPieceType.rook
                            ? const EdgeInsets.all(6.0)
                            : const EdgeInsets.all(4.5),
                    child: SimpleShadow(
                      child: rotateImage
                          ? Transform.rotate(
                              angle: -pi,
                              child: Image.asset(piece!.imagePath),
                            )
                          : Image.asset(piece!.imagePath),
                      opacity: 0.45,
                      offset: rotateImage ? Offset(0, -4) : Offset(0, 4),
                    ),
                  )
                : null,
          )
        ],
      ),
    );
  }
}
