import 'package:chess_flutter/models/chess_piece.dart';
import 'package:flutter/foundation.dart';

class GameProvider extends ChangeNotifier {
  List<List<ChessPiece?>> _board =
      List.generate(8, (index) => List.generate(8, (index) => null));
  List<ChessPiece> _whitePiecesTaken = [];
  List<ChessPiece> _blackPiecesTaken = [];

  void addWhitePiece(ChessPiece piece) {
    _whitePiecesTaken.add(piece);
    print(_whitePiecesTaken);
    notifyListeners();
  }

  void addBlackPiece(ChessPiece piece) {
    _blackPiecesTaken.add(piece);
    print(_blackPiecesTaken);
    notifyListeners();
  }

  void resetTakenPiece() {
    _whitePiecesTaken = [];
    _blackPiecesTaken = [];
    notifyListeners();
  }

  void updateBoard(List<List<ChessPiece?>> board) {
    _board = board;
    notifyListeners();
  }

  List<List<ChessPiece?>> get board => _board;
  List<ChessPiece> get whitePiecesTaken => _whitePiecesTaken;
  List<ChessPiece> get blackPiecesTaken => _blackPiecesTaken;

  int get calculatePoint {
    int whitePoint = 0;
    int blackPoint = 0;

    for (var row in _board) {
      for (var piece in row) {
        if (piece != null) {
          if (piece.isWhite) {
            whitePoint += piece.point;
          } else {
            blackPoint += piece.point;
          }
        }
      }
    }

    return whitePoint - blackPoint;
  }
}
