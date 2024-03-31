import 'package:chess_flutter/models/chess_piece.dart';

List<List<String?>> hashBoardToString(List<List<ChessPiece?>> board) {
  List<List<String?>> newBoard =
      List.generate(8, (index) => List.generate(8, (index) => null));
  for (int i = 0; i < 8; i++) {
    for (int j = 0; j < 8; j++) {
      if (board[i][j] == null) {
        newBoard[i][j] = null;
      } else {
        newBoard[i][j] = board[i][j]!.toString();
      }
    }
  }
  return newBoard;
}

List<List<ChessPiece?>> hashBoardFromStrings(List<List<String?>> board) {
  List<List<ChessPiece?>> newBoard =
      List.generate(8, (index) => List.generate(8, (index) => null));
  for (int i = 0; i < 8; i++) {
    for (int j = 0; j < 8; j++) {
      if (board[i][j] == null || board[i][j] == "") {
        newBoard[i][j] = null;
      } else {
        bool isWhite;
        bool hasMoved;

        String index0 = board[i][j]![0];
        String index1 = board[i][j]![1];
        String index2 = board[i][j]![2];

        isWhite = index0 == "w";
        hasMoved = index2 == "m";
        switch (index1) {
          case "Q":
            newBoard[i][j] = Queen(isWhite: isWhite);
            break;
          case "K":
            newBoard[i][j] = King(isWhite: isWhite);
            break;
          case "P":
            bool doubledMove = board[i][j]![3] == "t";
            newBoard[i][j] = Pawn(isWhite: isWhite);
            (newBoard[i][j] as Pawn).setJustDoubleMoved(doubledMove);
            break;
          case "R":
            newBoard[i][j] = Rook(isWhite: isWhite);
            break;
          case "N":
            newBoard[i][j] = Knight(isWhite: isWhite);
            break;
          default:
            newBoard[i][j] = Bishop(isWhite: isWhite);
            break;
        }
        newBoard[i][j]!.hasMoved = hasMoved;
      }
    }
  }
  return newBoard;
}
