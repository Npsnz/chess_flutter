import 'package:chess_flutter/models/chess_piece.dart';
import 'package:chess_flutter/models/square.dart';
import 'package:chess_flutter/services/style/seperate_square_method.dart';
import 'package:flutter/material.dart';

class GameBoard extends StatefulWidget {
  const GameBoard({super.key});

  @override
  State<GameBoard> createState() => _GameBoardState();
}

class _GameBoardState extends State<GameBoard> {
  late List<List<ChessPiece?>> board;

  int selectedRow = -1;
  int selectedCol = -1;

  @override
  void initState() {
    super.initState();
    _initializeBoard();
  }

  // INITIALIZE BOARD
  void _initializeBoard() {
    List<List<ChessPiece?>> newBoard =
        List.generate(8, (index) => List.generate(8, (index) => null));

    for (int i = 0; i < 8; i++) {
      newBoard[6][i] = Pawn(isWhite: true);
      newBoard[1][i] = Pawn(isWhite: false);
    }

    newBoard[7][0] = Rook(isWhite: true);
    newBoard[7][7] = Rook(isWhite: true);
    newBoard[0][0] = Rook(isWhite: false);
    newBoard[0][7] = Rook(isWhite: false);

    newBoard[7][1] = Knight(isWhite: true);
    newBoard[7][6] = Knight(isWhite: true);
    newBoard[0][1] = Knight(isWhite: false);
    newBoard[0][6] = Knight(isWhite: false);

    newBoard[7][2] = Bishop(isWhite: true);
    newBoard[7][5] = Bishop(isWhite: true);
    newBoard[0][2] = Bishop(isWhite: false);
    newBoard[0][5] = Bishop(isWhite: false);

    newBoard[7][4] = Queen(isWhite: true);
    newBoard[0][3] = Queen(isWhite: false);

    newBoard[7][3] = King(isWhite: true);
    newBoard[0][4] = King(isWhite: false);

    board = newBoard;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 10.0),
      ),
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: GridView.builder(
          itemCount: 8 * 8,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 8),
          itemBuilder: (context, index) {
            // get the row and col position of this square
            int row = index ~/ 8;
            int col = index % 8;

            // check if this square is selected
            bool isSelected = selectedRow == row && selectedCol == col;

            // check if this square is a valid move
            bool isValidMove = false;

            return Square(
              isWhite: isWhite(index),
              piece: board[row][col],
              isSelected: isSelected,
              isValidMove: isValidMove,
              // onTap: () => pieceSelected(row, col),
            );
          },
        ),
      ),
    );
  }
}
