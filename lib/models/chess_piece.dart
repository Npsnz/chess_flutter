abstract class ChessPiece {
  final ChessPieceType type;
  final bool isWhite;
  final String imagePath;
  final int point;

  bool wasMoved = false;

  bool get hasMoved => wasMoved;

  @override
  String toString();


  set hasMoved(bool point) {
    wasMoved = point;
  }

  ChessPiece({
    required this.type,
    required this.isWhite,
    required this.imagePath,
    required this.point,
  });
}

enum ChessPieceType {
  rook,
  knight,
  bishop,
  queen,
  king,
  pawn,
}

// Concrete implementation for Rook
class Rook extends ChessPiece {
  Rook({required bool isWhite})
      : super(
          type: ChessPieceType.rook,
          isWhite: isWhite,
          point: 5,
          imagePath:
              isWhite ? 'assets/images/w_rook.png' : 'assets/images/b_rook.png',
        );
  @override
  String toString() {
    // TODO: implement toString
    String str = isWhite ? 'wRn' : 'bRn';
    if (hasMoved) {
      str.replaceAll("n", "m");
    }
    return str;
  }
}

// Concrete implementation for Knight
class Knight extends ChessPiece {
  Knight({required bool isWhite})
      : super(
          type: ChessPieceType.knight,
          isWhite: isWhite,
          point: 3,
          imagePath: isWhite
              ? 'assets/images/w_knight.png'
              : 'assets/images/b_knight.png',
        );
  @override
  String toString() {
    // TODO: implement toString
    String str = isWhite ? 'wNn' : 'bNn';
    if (hasMoved) {
      str.replaceAll("n", "m");
    }
    return str;
  }
}

// Concrete implementation for Bishop
class Bishop extends ChessPiece {
  Bishop({required bool isWhite})
      : super(
          type: ChessPieceType.bishop,
          isWhite: isWhite,
          point: 3,
          imagePath: isWhite
              ? 'assets/images/w_bishop.png'
              : 'assets/images/b_bishop.png',
        );
  @override
  String toString() {
    // TODO: implement toString
    String str = isWhite ? 'wBn' : 'bBn';
    if (hasMoved) {
      str.replaceAll("n", "m");
    }
    return str;
  }
}

// Concrete implementation for Queen
class Queen extends ChessPiece {
  Queen({required bool isWhite})
      : super(
          type: ChessPieceType.queen,
          isWhite: isWhite,
          point: 9,
          imagePath: isWhite
              ? 'assets/images/w_queen.png'
              : 'assets/images/b_queen.png',
        );
  @override
  String toString() {
    // TODO: implement toString
    String str = isWhite ? 'wQn' : 'bQn';
    if (hasMoved) {
      str.replaceAll("n", "m");
    }
    return str;
  }
}

// Concrete implementation for King
class King extends ChessPiece {
  King({required bool isWhite})
      : super(
          type: ChessPieceType.king,
          isWhite: isWhite,
          point: 0,
          imagePath:
              isWhite ? 'assets/images/w_king.png' : 'assets/images/b_king.png',
        );
    @override
  String toString() {
    // TODO: implement toString
    String str = isWhite ? 'wKn' : 'bKn';
    if (hasMoved) {
      str.replaceAll("n", "m");
    }
    return str;
  }
}

// Concrete implementation for Pawn
class Pawn extends ChessPiece {
  bool wasDoubleMoved = false;

  bool get justDoubleMoved => wasDoubleMoved;
  void setJustDoubleMoved(bool point) {
    wasDoubleMoved = point;
  }

  Pawn({required bool isWhite})
      : super(
          type: ChessPieceType.pawn,
          isWhite: isWhite,
          point: 1,
          imagePath:
              isWhite ? 'assets/images/w_pawn.png' : 'assets/images/b_pawn.png',
        );
    @override
  String toString() {
    // TODO: implement toString
    String str = isWhite ? 'wPnf' : 'bPnf';
    if (hasMoved) {
      str.replaceAll("n", "m");
    }
    if(justDoubleMoved){
      str.replaceAll("f", "t");
    }
    return str;
  }
}
