import 'package:chess_flutter/models/chess_piece.dart';

List<dynamic> hashBoardToString(
    List<List<ChessPiece?>> board, List<dynamic> lastDoubleMove) {
  List<dynamic> newBoard = List.generate(64, (index) => null);

  for (int i = 0; i < 8; i++) {
    for (int j = 0; j < 8; j++) {
      if (board[i][j] == null) {
        newBoard[i * 8 + j] = null;
      } else {
        newBoard[i * 8 + j] = board[i][j]!.toString();
      }
    }
  }
  if (lastDoubleMove[0] != -1) {
    String str = newBoard[lastDoubleMove[0] * 8 + lastDoubleMove[1]];
    str = str.substring(0, 3) + "t";
    newBoard[lastDoubleMove[0] * 8 + lastDoubleMove[1]] = str;
  }
  return newBoard;
}

List<List<ChessPiece?>> hashBoardFromStrings(List<dynamic> board) {
  List<List<ChessPiece?>> newBoard =
      List.generate(8, (index) => List.generate(8, (index) => null));
  for (int i = 0; i < 64; i++) {
    if (board[i] == null || board[i] == "") {
      newBoard[i ~/ 8][i % 8] = null;
    } else {
      bool isWhite;
      bool hasMoved;

      String index0 = board[i]![0];
      String index1 = board[i]![1];
      String index2 = board[i]![2];

      isWhite = index0 == "w";
      hasMoved = index2 == "m";
      switch (index1) {
        case "Q":
          newBoard[i ~/ 8][i % 8] = Queen(isWhite: isWhite);
          break;
        case "K":
          newBoard[i ~/ 8][i % 8] = King(isWhite: isWhite);
          break;
        case "P":
          bool doubledMove = board[i]![3] == "t";
          newBoard[i ~/ 8][i % 8] = Pawn(isWhite: isWhite);
          (newBoard[i ~/ 8][i % 8] as Pawn).setJustDoubleMoved(doubledMove);
          break;
        case "R":
          newBoard[i ~/ 8][i % 8] = Rook(isWhite: isWhite);
          break;
        case "N":
          newBoard[i ~/ 8][i % 8] = Knight(isWhite: isWhite);
          break;
        default:
          newBoard[i ~/ 8][i % 8] = Bishop(isWhite: isWhite);
          break;
      }
      newBoard[i ~/ 8][i % 8]!.hasMoved = hasMoved;
    }
  }
  return newBoard;
}
