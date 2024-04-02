import 'package:chess_flutter/models/chess_piece.dart';

List<List<ChessPiece?>> initializeBoard() {
    List<List<ChessPiece?>> newBoard =
        List.generate(8, (index) => List.generate(8, (index) => null));

    // place random piece in middle to test
    // newBoard[3][3] = ChessPiece(type: ChessPieceType.bishop, isWhite: true, imagePath: 'lib/images/bishop.png');

    // Place pawns
    /*for (int i = 0; i < 8; i++) {
      newBoard[6][i] = Pawn(isWhite: true);
      newBoard[1][i] = Pawn(isWhite: false);
    }*/

    /*newBoard[7][0] = Rook(isWhite: true);
    newBoard[7][7] = Rook(isWhite: true);
    newBoard[0][0] = Rook(isWhite: false);
    newBoard[0][7] = Rook(isWhite: false);
    // // newBoard[0][6] = Rook(isWhite: false);
    // // newBoard[0][5] = Rook(isWhite: false);
    // // newBoard[0][3] = Rook(isWhite: false);

    newBoard[7][1] = Knight(isWhite: true);
    newBoard[7][6] = Knight(isWhite: true);
    newBoard[0][1] = Knight(isWhite: false);
    newBoard[0][6] = Knight(isWhite: false);

    newBoard[7][2] = Bishop(isWhite: true);
    newBoard[7][5] = Bishop(isWhite: true);
    newBoard[0][2] = Bishop(isWhite: false);
    newBoard[0][5] = Bishop(isWhite: false);*/

    newBoard[7][3] = Queen(isWhite: true);
    newBoard[0][3] = Queen(isWhite: false);

    newBoard[7][4] = King(isWhite: true);
    newBoard[0][4] = King(isWhite: false);

    return newBoard;
  }